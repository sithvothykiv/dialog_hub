import { Orientation } from "../../utils/Constraint";
import { IDialogStyle } from "./IDialogStyle";

export interface IToastStyle extends IDialogStyle {
  /**
   * 显示时长(1500ms-10000ms)
   */
  duration: number;

  // /**
  //  * 显示时长(10000ms)
  //  */
  // durationLong: number = 10000;
  /**
   * 文字大小
   */
  fontSize: number | string | Resource;

  /**
   * 文字颜色
   */
  fontColor: ResourceColor;

  /**
   * 背景颜色，建议八位色值前两位为透明度
   */
  backgroundColor: ResourceColor;

  /**
   * 该值仅对Toast有效，对ToastIcon无效。当该值为undefined时alignment值起作用。
   */
  alignment: Alignment | undefined;

  /**
   * 背景圆角，该值仅对ToastIcon。
   */
  borderRadius: Length | BorderRadiuses;

  /**
   * Padding，该值仅对ToastIcon。
   */
  padding: Padding | Length;

  /**
   * 吐司布局方向，默认垂直。设置该值时，请重新设置imageSize和margin。该值仅对ToastIcon。
   */
  orientation: Orientation;

  /**
   * Tip图片尺寸。垂直默认值：45*45vp，水平建议值：24*24vp。该值仅对ToastIcon。
   */
  imageSize: SizeOptions;

  /**
   * 吐司的图片与文字间距，该值仅对ToastIcon。
   */
  margin: number;
}