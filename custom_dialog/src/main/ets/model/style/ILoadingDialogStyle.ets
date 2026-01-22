import { SpinType } from "@pura/spinkit";
import { IDialogStyle } from "./IDialogStyle";

export interface ILoadingDialogStyle extends IDialogStyle {
  // /**
  //  * 最大、最小宽高限制（可选）
  //  * @default loading默认最小60
  //  */
  // constraintSize?: ConstraintSizeOptions
  /**
   * 动画类型 TODO： 是否移除，改为 使用官方 loading动画
   * @default SpinType.spinZ
   */
  loadType?: SpinType;

  /**
   * 加载动画 或 圆形进度条的大小
   * @default 46vp
   */
  loadSize?: number;

  /**
   * 加载动画的颜色
   * @default Color.White
   */
  loadColor?: ResourceColor;

  /**
   * 加载动画背景颜色
   * @default 默认 'rgba(0, 0, 0, 0.65)'
   */
  backgroundColor?: ResourceColor; //加载动画背景颜色，建议八位色值前两位为透明度
  /**
   * 文本间距（如：文本与图标之间的间距）
   * @default 默认 16vp
   */
  textMarginTop?: Length
  /**
   * 文本大小
   * @default 15vp
   */
  fontSize?: Length;

  /**
   * 文本颜色
   * @default Color.White
   */
  fontColor?: ResourceColor;

  /**
   * 内容最大行数，超出则显示...
   * @default 默认最大 1 行
   */
  maxLine?: number;

  /**
   * 图标宽度
   */
  iconWidth?: Length;

  /**
   * 图标高度
   */
  iconHeight?: Length;

  /**
   * toast背景圆角
   * @default 默认 10vp
   */
  borderRadius?: Length | BorderRadiuses;

  /**
   * padding
   * @default 20vp
   */
  padding?: Padding | Length;

  /**
   * 阴影效果
   */
  shadow?: ShadowOptions | ShadowStyle;

  /**
   * 最大宽度，用于限制文本宽度，超出宽度省略...
   * @default 默认最大 160
   */
  maxWidth?: Length
}