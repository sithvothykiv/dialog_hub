import { ITextStyle } from "./ITextStyle";

/**
 * 弹窗基础样式
 */
export interface IDialogStyle {
  /**
   * 设置弹窗的内边距
   * @default 0
   */
  padding?: Padding | Length
  // themeColorMode: ThemeColorMode
  /**
   * 设置弹窗的高度；
   * 大部分弹框都是自适应高度，无需设置该值。
   */
  height?: Dimension | Length;

  /**
   * 设置弹窗的宽度
   * 弹窗宽度默认值：'calc(100% - 32vp)'、100%。
   */
  width?: Dimension | Length;

  /**
   * 设置弹窗高度默认最大值；很多弹框都是自适应高度，谨慎设置该值。
   */
  maxHeight?: Dimension | Length;

  /**
   * 弹窗宽度默认最大值
   * 默认值：360vp。
   */
  maxWidth?: Length;

  /**
   * 弹窗背板颜色。默认值：Color.White
   */
  backgroundColor?: ResourceColor;

  /**
   * 弹窗背板模糊材质。默认值：无
   */
  backgroundBlurStyle?: BlurStyle;

  /**
   * 设置背板的圆角半径。可分别设置4个圆角的半径。
   * @default 12vp（当为picker底部弹窗时，默认：{ topLeft: 12, topRight: 12 }）
   */
  borderRadius?: Length | BorderRadiuses;

  // border?: BorderOptions

  /**
   * 通用分割线颜色
   * @default 浅色模式 默认 #E8E8E8 （后续支持 深色模式切换后，默认值：#282828）
   */
  commonDividerColor?: ResourceColor
  /**
   * 自定义标题栏（可传入自定样式ID，或者 完整自定义样式）
   * @description 仅用于modal类型的弹窗，如：文本输入框、自定义内容、确认弹窗等
   * TODO：
   */
  customHeader?: ITextStyle
}