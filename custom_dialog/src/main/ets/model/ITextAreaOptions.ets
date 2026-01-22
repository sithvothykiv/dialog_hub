import { TextAlignment } from '../utils/Constraint';
import { IBaseInputOptions } from './base/IBaseInputOptions';

/**
 * 多行文本框（TextArea）参数配置接口
 * @extends BaseInputOptions
 */
export interface ITextAreaOptions extends IBaseInputOptions {
  /**
   * 文本框类型（可选）
   * @default TextAreaType.Normal
   */
  inputType?: TextAreaType;

  /**
   * 文本行高（可选）
   */
  inputLineHeight?: number | string | Resource;

  /**
   * 文本水平对齐方式（可选）
   * @description 控制文本在输入框内的水平对齐（如左对齐、居中、右对齐）
   */
  textAlign?: TextAlign;

  /**
   * 文本框整体对齐方式（可选）
   * @description 控制文本框在其容器内的对齐方式
   */
  align?: TextAlignment;
}