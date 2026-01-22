
import { Orientation } from "../../utils/Constraint";
import { IToastIconStyle } from "../IToastIconOptions";

export class ToastStyle implements IToastIconStyle {
  /**
   * 显示时长(1500ms-10000ms)
   * @default 默认 2000ms
   */
  duration: number = 2000;
  /**
   * 文字大小
   * @default 默认 16vp
   */
  fontSize: number | string | Resource = 16;
  /**
   * 文字颜色
   * @default 默认 Color.White
   */
  fontColor: ResourceColor = Color.White;
  /**
   * 背景颜色，建议八位色值前两位为透明度
   * @default 默认 'rgba(0, 0, 0, 0.65)'
   */
  backgroundColor: ResourceColor = 'rgba(0, 0, 0, 0.65)';
  /**
   * 该值仅对Toast有效，对ToastIcon无效。当该值为undefined时alignment值起作用。
   */
  alignment: Alignment | undefined = undefined;
  /**
   * 背景圆角，该值仅对ToastIcon。
   * @default 默认 12vp
   */
  borderRadius: Length | BorderRadiuses = 12;
  /**
   * Padding
   * @default 默认 { left: 16, right: 16, top: 12, bottom: 12 }
   */
  padding: Padding | Length = {
    left: 16,
    right: 16,
    top: 12,
    bottom: 12
  };
}

export class ToastIconStyle extends ToastStyle {
  /**
   * 吐司布局方向，默认垂直。设置该值时，请重新设置imageSize和margin
   */
  orientation: Orientation = Orientation.VERTICAL;
  /**
   * Tip图片尺寸。垂直默认值：45*45vp，水平建议值：24*24vp
   */
  iconSize: SizeOptions = { width: 45, height: 45 };
  /**
   * 吐司的图片与文字间距
   */
  margin: number = 10;
}
