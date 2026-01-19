import { IToastIconStyle } from "../IToastIconOptions";

/**
 * 文本选择器 样式
 */
export class ToastIconStyle implements IToastIconStyle {
  /**
   * 文字大小（可选）
   */
  fontSize?: number | string | Resource;
  /**
   * 文字颜色（可选）
   */
  fontColor?: ResourceColor;
  /**
   * 背景颜色（可选）
   */
  backgroundColor?: ResourceColor;
  /**
   * 背景圆角（可选）
   * @description 支持长度值或系统BorderRadiuses对象
   */
  borderRadius?: Length | BorderRadiuses;
  /**
   * 内边距（可选）
   * @description 支持Padding对象或Length
   */
  padding?: Padding | Length;
  /**
   * 图片与文字间距（可选）
   * @description 布局方向改变时需要调整此值
   */
  margin?: number;
  /**
   * 图片尺寸（可选）
   * @default { width: 64vp, height: 64vp }
   * @description 默认64*64vp
   */
  iconSize: SizeOptions = { width: '64vp', height: '64vp' };
}
