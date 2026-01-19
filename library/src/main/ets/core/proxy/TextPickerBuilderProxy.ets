import { TextPickerDialog } from "../dialog/TextPickerDialog";
import { ITextPickerOptions } from "../../model/ITextPickerOptions";
import { BasePickerBuilderProxy } from "./BasePickerBuilderProxy";
import { ActionValueCheckCallback } from "../../utils/Constraint";

/**
 * 文本选择器弹窗代理
 */
export class TextPickerBuilderProxy extends BasePickerBuilderProxy<ITextPickerOptions, TextPickerDialog> {
  create(options: ITextPickerOptions) {
    return new TextPickerDialog(options);
  }

  /**
   * 选择数据集合
   * @param range
   * @returns
   */
  range(range: string[] | string[][] | TextPickerRangeContent[] | TextCascadePickerRangeContent[]) {
    this.builderOptions.range = range
    return this
  }

  /**
   * 默认选中项
   * @param value
   * @returns
   */
  value(value: string | string[]) {
    this.builderOptions.value = value
    return this
  }

  /**
   * 左边标题（固定在当前选项的左侧）
   * @param selectedLeftText
   * @returns
   */
  selectedLeftText(selectedLeftText: string) {
    this.builderOptions.selectedLeftText = selectedLeftText
    return this
  }

  /**
   * 右边标题（固定在当前选项的右侧，注意：当二维数组时，为第二维数组的选中项左侧）
   * @param selectedRightText
   * @returns
   */
  selectedRightText(selectedRightText: string) {
    this.builderOptions.selectedRightText = selectedRightText
    return this
  }

  onAction(action: ActionValueCheckCallback) {
    this.builderOptions.onAction = action
    return this;
  }

  /**
   * 选项改变回调
   * @param onChange
   * @returns
   */
  onChange(onChange: (value: string | string[], index: number | number[]) => void) {
    this.builderOptions.onChange = onChange
    return this
  }
}