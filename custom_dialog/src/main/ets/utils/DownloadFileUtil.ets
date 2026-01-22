import { BusinessError, request } from "@kit.BasicServicesKit"
import { http } from "@kit.NetworkKit"
import { image } from "@kit.ImageKit"
import fs from '@ohos.file.fs';
import { buffer } from '@kit.ArkTS';
import { FileUtil } from "./FileUtil";
import { MD5 } from "./MD5";
import { fileUri } from "@kit.CoreFileKit";

export interface IFileInfo {
  path: string
  file: fs.File
}

export interface IDownloadFileOptions {
  // /**
  //  * UIContext上下文
  //  */
  // uiContext: UIContext;

  /**
   * 在线文件地址
   */
  fileUrl: string
  /**
   * 文件名（为空时，则自动生成文件名）
   */
  fileName?: string
  /**
   * 文件后缀（不传则读取url上的文件后缀，如：http://www.domain.com/xxx.png）
   */
  fileExtension?: string
  /**
   * 是否已下载文件，直接读取
   * @默认 true 下载过，直接读取，不再次下载
   */
  isCache?: boolean
  /**
   * 下载进度回调
   * @param receivedSize
   * @param totalSize
   */
  onProgress?: (receivedSize: number, totalSize: number) => void
}

export class DownloadFileUtil {
  static isOnlineUri(uri: ResourceStr | PixelMap): boolean {
    if (typeof uri !== 'string') {
      return false
    }
    const urlRegex = /^(https?):\/\/[^\s/$.?#].[^\s]*$/i;
    return urlRegex.test(uri);
  }

  static download(options: IDownloadFileOptions,): Promise<IFileInfo | undefined> {
    return new Promise<IFileInfo | undefined>((resolve, reject) => {
      try {

        const context = getContext();
        const fileExtension = options.fileExtension || FileUtil.getFileExtention(options.fileUrl)

        const fileName = options.fileName ||
          `${MD5.digestSync(options.fileUrl)}${fileExtension ? `.${fileExtension}` : ''}`

        const filePath = `${context.filesDir}/${fileName}`
        const resultPath = `file://${filePath}`;

        try {
          let fileState = fs.statSync(filePath).isFile();
          if (fileState) {
            let file = fs.openSync(filePath, fs.OpenMode.READ_ONLY);
            fs.closeSync(file);
            resolve({ path: resultPath, file: file } as IFileInfo)
            return
          }
        } catch (e) { //文件不存在会抛异常，这里直接捕获
        }

        request.downloadFile(context, {
          url: options.fileUrl,
          filePath: filePath
        }).then((downloadTask: request.DownloadTask) => {

          downloadTask.on('complete', () => {
            let file = fs.openSync(filePath, fs.OpenMode.READ_WRITE);

            let arrayBuffer = new ArrayBuffer(1024);

            let readLen = fs.readSync(file.fd, arrayBuffer);

            buffer.from(arrayBuffer, 0, readLen);

            fs.closeSync(file);

            resolve({ path: resultPath, file: file } as IFileInfo)
          })

        }).catch((err: BusinessError) => {
          console.error(`Invoke downloadFile ${err.code}, message is ${err.message}`);
          reject()
        });

      } catch (error) {
        let err: BusinessError = error as BusinessError;
        console.error(`Invoke downloadFile failed, code is ${err.code}, message is ${err.message}`);
        reject()
      }
    })
  }

  static async removeImageCache(file:IFileInfo) {
    try {
      const fileUriObj = new fileUri.FileUri(file.path);
      const sandboxPath = fileUriObj.path; // 获取沙箱路径
      return fs.unlink(sandboxPath)
    } catch (e) {
      console.error(`【DialogHub】删除图片缓存失败，错误信息为：${e?.message}`)
    }
  }

  static downloadPixelMap(options: IDownloadFileOptions,): Promise<PixelMap | undefined> {
    return new Promise<PixelMap | undefined>((resolve, reject) => {
      http.createHttp() // 显示网络图片的地址
        .request(options.fileUrl, (error: BusinessError, data: http.HttpResponse) => {
          if (error) {
            reject()
            return
          }
          DownloadFileUtil.transcodePixelMap(data).then(pixelMap => {
            resolve(pixelMap)
          }).catch(() => {
            reject()
          })
        })
    })
  }


  private static async transcodePixelMap(data: http.HttpResponse) {
    if (http.ResponseCode.OK !== data.responseCode) {
      return undefined
    }
    const imageData: ArrayBuffer = data.result as ArrayBuffer;
    // 通过ArrayBuffer创建图片源实例。
    const imageSource: image.ImageSource = image.createImageSource(imageData);
    const options: image.InitializationOptions = {
      'alphaType': 0, // 透明度
      'editable': false, // 是否可编辑
      'pixelFormat': 3, // 像素格式
      'scaleMode': 1, // 缩略值
      'size': { height: 100, width: 100 } // 创建图片大小
    };

    // 通过属性创建PixelMap
    return imageSource.createPixelMap(options)
  }
}