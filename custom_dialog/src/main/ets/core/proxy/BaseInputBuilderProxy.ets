import { IBuilderProxy } from "./IBuilderProxy";
import { IBaseInputOptions } from "../../model/base/IBaseInputOptions";
import { BaseCustomBuilderProxy } from "./BaseCustomBuilderProxy";
import { InputFilter } from "../../model/modifier/InputFilter";
import { StringCallback } from "../../utils/Constraint";
import { IInputDialogStyle } from "../../model/style/IInputDialogStyle";
import { IDialog } from "../../model/base/IDialog";

export abstract class BaseInputBuilderProxy<T extends IBaseInputOptions, D extends IDialog> extends BaseCustomBuilderProxy<T, D, IInputDialogStyle> implements IBuilderProxy {

  /**
   * 设置默认文本
   * @param defaultText 默认文本
   * @returns
   */
  text(defaultText: ResourceStr) {
    this.builderOptions.text = defaultText;
    return this
  }

  /**
   * 输入框的占位提示文本
   * @param placeholder
   * @returns
   */
  placeholder(placeholder: ResourceStr) {
    this.builderOptions.placeholder = placeholder;
    return this
  }


  /**
   * 是否默认聚焦输入框并弹出输入法
   * @description 设置为 `true` 时，弹窗打开后自动聚焦输入框并弹出输入法
   * @param placeholder
   * @returns
   */
  defaultFocus(defaultFocus: boolean) {
    this.builderOptions.defaultFocus = defaultFocus;
    return this
  }

  /**
   * 输入框允许的最大字符数
   * @param maxLength
   * @returns
   */
  maxLength(maxLength: number) {
    this.builderOptions.maxLength = maxLength;
    return this
  }

  /**
   * 通过正则表达式设置输入过滤器
   * @description 通过正则表达式设置输入过滤器
   * @param inputFilter
   * @returns
   */
  inputFilter(inputFilter: InputFilter) {
    this.builderOptions.inputFilter = inputFilter;
    return this
  }

  /**
   * 输入内容变化时的回调函数
   * @param onChange StringCalBack = (content: string) => void
   * @returns
   */
  onChange(onChange: StringCallback) {
    this.builderOptions.onChange = onChange;
    return this
  }
}