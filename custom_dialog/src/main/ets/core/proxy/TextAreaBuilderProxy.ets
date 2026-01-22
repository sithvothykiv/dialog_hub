import { IBuilderProxy } from "./IBuilderProxy";
import { ITextAreaOptions } from "../../model/ITextAreaOptions";
import { TextAreaDialog } from "../dialog/TextAreaDialog";
import { BaseInputBuilderProxy } from "./BaseInputBuilderProxy";
import { TextAlignment } from "../../utils/Constraint";

/**
 * 多行文本框（TextArea）代理
 */
export class TextAreaBuilderProxy extends BaseInputBuilderProxy<ITextAreaOptions, TextAreaDialog> implements IBuilderProxy {
  create(options: ITextAreaOptions) {
    return new TextAreaDialog(options);
  }

  /**
   * 文本框类型
   * @default TextAreaType.Normal
   */
  inputType(inputType: TextAreaType) {
    this.builderOptions.inputType = inputType;
    return this
  }

  /**
   * 文本行高
   * @default false
   * @returns
   */
  inputLineHeight(inputLineHeight: number | string | Resource) {
    this.builderOptions.inputLineHeight = inputLineHeight;
    return this
  }

  /**
   * 文本水平对齐方式
   * @description 控制文本在输入框内的水平对齐（如左对齐、居中、右对齐）
   * @returns
   */
  textAlign(textAlign: TextAlign) {
    this.builderOptions.textAlign = textAlign;
    return this
  }

  /**
   * 文本框整体对齐方式
   * @description 控制文本框在其容器内的对齐方式
   * @returns
   */
  textAlignment(align: TextAlignment) {
    this.builderOptions.align = align;
    return this
  }
}