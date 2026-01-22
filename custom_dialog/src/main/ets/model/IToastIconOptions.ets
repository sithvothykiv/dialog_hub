import { Orientation } from '../utils/Constraint';
import { IBaseDialogOptions } from './base/IBaseDialogOptions';

export interface IToastIconStyle {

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
  iconSize?: SizeOptions;
}

/**
 * Toast提示框参数配置接口
 * @extends IBaseDialogOptions
 */
export interface IToastIconOptions extends IBaseDialogOptions {
  /**
   * 样式
   */
  style?: IToastIconStyle
  /**
   * 提示内容（可选）
   * @description 支持字符串或Resource
   */
  message?: ResourceStr;

  /**
   * 显示持续时间（可选，单位：毫秒）
   * @default 2000ms
   * @range 1500-10000ms
   */
  duration?: number;

  /**
   * 布局方向（可选）
   * @description 修改此值需同步调整imageSize和margin
   * @default Orientation.HORIZONTAL
   */
  orientation?: Orientation;

  /**
   * 展示的图片资源（必需）
   * @description 支持ResourceStr或PixelMap对象
   */
  icon?: ResourceStr | PixelMap;

  /**
   * 图片尺寸（可选）
   * @default { width: 64vp, height: 64vp }
   * @description 默认64*64vp
   */
  iconSize?: SizeOptions;

}
