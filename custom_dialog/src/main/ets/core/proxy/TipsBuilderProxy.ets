import { ButtonOptions } from "../../model/system/ButtonOptions";
import { ITipsDialogOptions } from "../../model/system/ITipsDialogOptions";
import { TipsDialog } from "../dialog/TipsDialog";
import { BaseModalBuilderProxy } from "./BaseModalBuilderProxy";

/**
 * 【系统】TipsDialog 提示弹窗代理（可带图标）
 */
export class TipsBuilderProxy extends BaseModalBuilderProxy<ITipsDialogOptions, TipsDialog> {
  create(options: ITipsDialogOptions) {
    return new TipsDialog(options);
  }

  /**
   * 弹窗内容
   * @param content
   * @returns
   */
  content(content: ResourceStr) {
    this.builderOptions.content = content
    return this;
  }

  /**
   * 弹窗图标
   * @param imageRes
   * @returns
   */
  imageRes(imageRes: ResourceStr) {
    this.builderOptions.imageRes = imageRes
    return this;
  }

  /**
   * 弹窗图标大小
   * @param imageSize
   * @returns
   */
  imageSize(imageSize: SizeOptions) {
    this.builderOptions.imageSize = imageSize
    return this;
  }

  /**
   * 弹窗按钮
   * @param primaryButton 左侧按钮
   * @param secondaryButton 右侧按钮
   * @returns
   */
  buttons(primaryButton: ButtonOptions, secondaryButton?: ButtonOptions) {
    this.builderOptions.primaryButton = primaryButton
    this.builderOptions.secondaryButton = secondaryButton
    return this;
  }

  /**
   * 底部复选框配置
   * @param isChecked 是否默认选中
   * @param onCheckedChange 选中状态改变回调
   * @param tips 复选右侧提示文案
   * @returns
   */
  check(isChecked: boolean, onCheckedChange?: Callback<boolean>, tips?: ResourceStr) {
    this.builderOptions.checkTips = tips
    this.builderOptions.isChecked = isChecked
    this.builderOptions.onCheckedChange = onCheckedChange
    return this;
  }
}