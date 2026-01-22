import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { IBuilderProxy } from "./IBuilderProxy";
import { ButtonOptions } from "../../model/system/ButtonOptions";
import { CustomButtonOptions } from "../../model/CustomButtonOptions";
import { ICheckboxOptions } from "../../model/base/ICheckboxOptions";
import { IBasePickerOptions } from "../../model/base/IBasePickerOptions";
import { IPickerDialogStyle } from "../../model/style/IPickerDialogStyle";
import { IDialog } from "../../model/base/IDialog";

export abstract class BasePickerBuilderProxy<T extends IBasePickerOptions, D extends IDialog> extends BaseBuilderProxy<T, D, IPickerDialogStyle> implements IBuilderProxy {
  /**
   * 弹窗按钮 位于标题栏
   * @param primaryButton 左侧按钮
   * @param secondaryButton 右侧按钮
   * @returns
   */
  buttons(primaryButton: ButtonOptions | ResourceStr | CustomButtonOptions,
    secondaryButton?: ButtonOptions | ResourceStr | CustomButtonOptions) {
    this.builderOptions.primaryButton = primaryButton
    this.builderOptions.secondaryButton = secondaryButton
    return this;
  }

  /**
   * 弹窗底部check复选按钮
   * @param bottomCheck 复选配置
   * @returns
   */
  check(bottomCheck: ICheckboxOptions) {
    this.builderOptions.bottomCheck = bottomCheck
    return this;
  }

  /**
   * 是否允许循环
   * @param canLoop
   * @returns
   */
  canLoop(canLoop: boolean) {
    this.builderOptions.canLoop = canLoop
    return this;
  }

  /**
   * 弹窗标题
   * @param title
   * @returns
   */
  title(title: string) {
    this.builderOptions.title = title
    return this;
  }
}