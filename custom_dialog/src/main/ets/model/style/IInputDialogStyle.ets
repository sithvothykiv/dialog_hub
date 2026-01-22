import { IModalDialogStyle } from "./IModalDialogStyle";

export interface IInputDialogStyle extends IModalDialogStyle {
  fontColor?: ResourceColor; //字体颜色
  fontSize?: Length; //字体大小
  placeholderColor ?: ResourceColor //设置placeholder文本颜色。
  inputBorder?: BorderOptions
  inputBackgroundColor?: ResourceColor
  inputHeight?: Length
}
