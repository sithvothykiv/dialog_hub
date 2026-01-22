import { IDialogStyle } from "./IDialogStyle";

export interface IBottomActionSheetDialogStyle extends IDialogStyle {
  /**
   * 标题字体颜色
   */
  titleFontColor?: ResourceColor;

  /**
   * 标题字体大小
   * @default 默认 16vp
   */
  titleFontSize?: Length;

  /**
   * 标题内边距
   * @default 默认：{ left: 10, right: 10, bottom: 15, top: 15 }
   */
  titlePadding?: Padding | Length
  /**
   * 取消按钮的字体颜色
   */
  cancelFontColor?: ResourceColor;

  /**
   * 取消字体粗细
   */
  cancelFontWeight?: FontWeight;

  /**
   * 底部取消按钮是否 分离样式
   * @default true-分离
   */
  isSeparateBottom?: boolean
}