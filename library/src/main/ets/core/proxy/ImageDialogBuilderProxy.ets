import { IBuilderProxy } from "./IBuilderProxy";
import { IImageDialogOptions } from "../../model/IImageDialogOptions";
import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { ImageDialog } from "../dialog/ImageDialog";
import { ActionCallback } from "../../utils/Constraint";
import { IImageDialogStyle } from "../../model/style/IImageDialogStyle";

/**
 * 图片弹窗构建器代理
 */
export class ImageDialogBuilderProxy extends BaseBuilderProxy<IImageDialogOptions, ImageDialog, IImageDialogStyle> implements IBuilderProxy {
  constructor(imageURI: ResourceStr) {
    super()
    this.builderOptions.imageURI = imageURI
  }

  create(options: IImageDialogOptions) {
    return new ImageDialog(options);
  }

  /**
   * 点击图片时回调
   * @param action
   * @returns
   */
  onAction(action: ActionCallback) {
    this.builderOptions.onAction = action
    return this;
  }

  /**
   * 弹窗底部关闭按钮 点击回调
   * @param action
   * @returns
   */
  onBottomClose(action: ActionCallback) {
    this.builderOptions.attachAction = action
  }

  /**
   * 是否显示 弹窗底部关闭按钮
   * @param isShowClose 默认true
   * @returns
   */
  isShowClose(isShowClose: boolean) {
    this.builderOptions.isShowClose = isShowClose
    return this
  }


  /**
   * 是否在关闭弹窗后清理缓存图片
   * @param isClearCacheAfterShow 默认false
   * @returns
   */
  isClearCacheAfterShow(isClearCacheAfterShow: boolean) {
    this.builderOptions.isClearCacheAfterShow = isClearCacheAfterShow
    return this
  }
}