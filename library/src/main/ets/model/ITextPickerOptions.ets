import { ActionValueCheckCallback } from '../utils/Constraint';
import { IBasePickerOptions } from './base/IBasePickerOptions';

/**
 * 弹窗TextPicker参数类
 */
export interface ITextPickerOptions extends IBasePickerOptions {
  /**
   * 默认选中的值
   */
  value?: string | string[];

  /**
   * 选项内容
   */
  range: string[] | string[][] | TextPickerRangeContent[] | TextCascadePickerRangeContent[];

  /**
   * 滑动选中TextPicker文本内容后，触发该回调。
   * @param value
   * @param index
   */
  onChange?: (value: string | string[], index: number | number[]) => void;

  /**
   * 按钮的Callback事件。
   */
  onAction: ActionValueCheckCallback;

  /**
   * 选中项左侧文本
   */
  selectedLeftText?: string
  /**
   * 选中项右侧文本
   */
  selectedRightText?: string
}
