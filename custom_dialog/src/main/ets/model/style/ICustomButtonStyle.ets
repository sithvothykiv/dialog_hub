import { ILinearGradient } from "./ILinearGradient";

/**
 * 自定义按钮样式
 */
export interface ICustomButtonStyle {
  /**
   * 自定义预设样式Id，用来区分样式 ID
   */
  customStyleId: string
  /**
   * 按钮背景颜色（可选）
   */
  background?: ResourceColor;

  /**
   * 按钮背景颜色 渐变（可选）
   */
  linearGradient?: ILinearGradient;

  /**
   * 按钮边框样式（可选）
   */
  border?: BorderOptions;

  /**
   * 按钮文本颜色（可选）
   */
  fontColor?: ResourceColor;

  /**
   * 按钮字体大小（可选）
   */
  fontSize?: Length;

  /**
   * 按钮字体粗细（可选）
   */
  fontWeight?: FontWeight;

  /**
   * 按钮圆角半径（可选）
   */
  borderRadius?: Length | BorderRadiuses;

  /**
   * 按钮高度（可选）
   */
  height?: Length;

  /**
   * 按钮宽度（可选）
   */
  width?: Length;
  /**
   * 按钮权重（可选）
   */
  layoutWeight?: number | string;
}