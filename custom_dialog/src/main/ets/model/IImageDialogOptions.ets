import { IBaseDialogOptions } from "./base/IBaseDialogOptions";
import { IImageDialogStyle } from "./style/IImageDialogStyle";

/**
 * 图片弹窗基础参数
 * @description 图片的挂件，设置[]时，才不显示默认关闭按钮
 */
export interface IImageDialogOptions extends IBaseDialogOptions {
  /**
   * 是否显示关闭按钮
   * @default 默认true显示
   */
  isShowClose?: boolean
  /**
   * 弹窗样式
   */
  style?: IImageDialogStyle
  /**
   * 本地图片地址 或 在线图片地址
   */
  imageURI: ResourceStr | PixelMap
  /**
   * 是否在线图片
   */
  isOnlineImage?: boolean
  /**
   * 是否清除缓存(显示完成后)
   */
  isClearCacheAfterShow?: boolean
  /**
   * 图片加载失败回调
   */
  onError?: ImageErrorCallback
  /**
   * 图片加载完成回调
   */
  onComplete?: ImageCompleteCallback
}
