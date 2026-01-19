import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IImageDialogOptions } from "../../model/IImageDialogOptions";
import { IImageDialogStyle } from "../../model/style/IImageDialogStyle";
import { CommonDialog } from "./CommonDialog";
import { ImageDialogBuilder } from "../DialogBuilder";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { DownloadFileUtil } from "../../utils/DownloadFileUtil";
import { PresetAttach } from "../../model/attach/PresetAttach";

export class ImageDialog extends CommonDialog<IImageDialogOptions, Promise<void>> {
  protected getBuilder<T extends IBaseDialogOptions>(): WrappedBuilder<[T]> {
    return wrapBuilder(ImageDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  protected initOptions(options: IImageDialogOptions): IImageDialogOptions | undefined {
    return this.initDialogDefault(options as IImageDialogOptions)
  }

  public show(): Promise<void> {
    return new Promise((resolve, reject) => {
      if (!this.builderOptions) {
        reject()
        return
      }

      if (this.isShown) {
        resolve()
        return
      }

      if (!this.builderOptions.imageURI) {
        reject()
        return
      }

      if (!this.builderOptions.dialogId) {
        this.builderOptions.dialogId = this.dialogId
      }

      this.initObserveData(this.builderOptions)
      if (!this.builderOptions.isOnlineImage) {
        dialogCoreHandler.openCustomDialog(this.getBaseView(this.getBuilder<IImageDialogOptions>() as WrappedBuilder<[IBaseDialogOptions]>),
          this.builderOptions);
        resolve()
        return
      }

      try {
        DownloadFileUtil.download({ fileUrl: this.builderOptions.imageURI as string }).then(result => {
          if (!result || !result.path) {
            reject()
            return
          }

          if (this.builderOptions) {
            if (!this.builderOptions.onError) {
              this.builderOptions.onError = (error) => {
                console.error(`【DialogHub】ImageDialog 弹窗失败，id:[${this.dialogId}] 异常消息：${error?.message}`)
                this.close(this.dialogId)
                reject()
                DownloadFileUtil.removeImageCache(result)
                return
              }
            }

            this.builderOptions.imageURI = result.path
            dialogCoreHandler.openCustomDialog(this.getBaseView(this.getBuilder<IImageDialogOptions>() as WrappedBuilder<[IBaseDialogOptions]>),
              this.builderOptions);

            if (this.builderOptions.isClearCacheAfterShow) {
              this.builderOptions.onDidDisappear = () => {
                DownloadFileUtil.removeImageCache(result)
              }
            }
            resolve()
            return
          } else {
            reject()
            return
          }
        })

      } catch (err) {
        reject()
        return
      }
    })
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/


  /**
   * 初始化DialogOptions参数
   * @param options
   */
  protected initDialogDefault(options: IImageDialogOptions) {
    if (options.isOnlineImage === undefined && DownloadFileUtil.isOnlineUri(options.imageURI)) {
      options.isOnlineImage = true
    }

    options._dialogType = 'modal'
    // 未设置图片关闭，默认添加
    if (options.attaches === undefined && options.isShowClose || options.isShowClose === undefined) {
      options.attaches = [PresetAttach.outsideBottomCenterClose]
    }

    options.transitionType = options.transitionType ?? NavigationSystemTransitionType.EXPLODE
    options.style = CommonDialog.makeStyle(options) as IImageDialogStyle

    return options
  }
}