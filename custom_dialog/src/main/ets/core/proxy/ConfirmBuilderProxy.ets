import { IConfirmDialogOptions } from "../../model/system/IConfirmDialogOptions";
import { ButtonOptions } from "../../model/system/ButtonOptions";
import { IBuilderProxy } from "./IBuilderProxy";
import { ConfirmDialog } from "../dialog/ConfirmDialog";
import { BaseModalBuilderProxy } from "./BaseModalBuilderProxy";
import { IAlertDialogOptions } from "../../model/system/IAlertDialogOptions";

export class ConfirmBuilderProxy extends BaseModalBuilderProxy<IConfirmDialogOptions | IAlertDialogOptions, ConfirmDialog> implements IBuilderProxy {
  create(options: IConfirmDialogOptions | IAlertDialogOptions) {
    return new ConfirmDialog(options);
  }

  /**
   * 弹窗标题（目前使用系统弹窗标题primaryTitle）
   * @param title
   * @returns
   */
  title(title: ResourceStr) {
    this.builderOptions.title = title;
    (this.builderOptions as IAlertDialogOptions).primaryTitle = title;
    return this;
  }

  /**
   * 弹窗副标题
   * @param title
   * @returns
   */
  secondaryTitle(secondaryTitle: ResourceStr) {
    (this.builderOptions as IAlertDialogOptions).secondaryTitle = secondaryTitle;
    return this;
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
   * 设置弹窗按钮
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
   * 设置弹窗复选框
   * @param isChecked 默认是否勾选
   * @param onCheckedChange 勾选变化回调
   * @param checkTips 复选框右侧文本
   * @returns
   */
  check(isChecked: boolean, onCheckedChange?: Callback<boolean>, checkTips?: ResourceStr) {
    (this.builderOptions as IConfirmDialogOptions).checkTips = checkTips;
    (this.builderOptions as IConfirmDialogOptions).isChecked = isChecked;
    (this.builderOptions as IConfirmDialogOptions).onCheckedChange = onCheckedChange;
    return this;
  }
}