import { SpinType } from "@pura/spinkit";
import { ILoadingDialogStyle } from "./ILoadingDialogStyle";

export class LoadingStyle implements ILoadingDialogStyle {
  // /**
  //  * 最大、最小宽高限制（可选）
  //  * @default loading默认最小60
  //  */
  // constraintSize?: ConstraintSizeOptions
  /**
   * 动画类型 TODO： 是否移除，改为 使用官方 loading动画
   * @default SpinType.spinZ
   */
  loadType: SpinType = SpinType.spinZ;
  /**
   * 加载动画 或 圆形进度条的大小
   * @default 46vp
   */
  loadSize: number = 46;
  /**
   * 加载动画的颜色
   * @default Color.White
   */
  loadColor: ResourceColor = Color.White;
  /**
   * 加载进度条中间，进度文本大小
   * @default 15vp
   */
  progressFontSize?: Length = 15;
  /**
   * 加载动画背景颜色
   * @default 默认 config的统一弹窗maskColor
   */
  backgroundColor?: ResourceColor;
  /**
   * 文本间距（如：文本与图标之间的间距）
   * @default 14vp
   */
  textMarginTop: Length = 14;
  /**
   * 文本大小
   * @default 15vp
   */
  fontSize: Length = 15;
  /**
   * 文本颜色
   * @default Color.White
   */
  fontColor: ResourceColor = Color.White;
  /**
   * 内容最大行数，超出则显示...
   * @default 默认最大 1 行
   */
  maxLine: number = 1;

  /**
   * 最大宽度，用于限制文本宽度，超出宽度省略...
   * @default 默认最大 160
   */
  maxWidth: Length = 160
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
   * @default 默认 12vp
   */
  borderRadius: Length | BorderRadiuses = 12;
  /**
   * padding
   * @default 20vp
   */
  padding?: Padding | Length = 20;
  /**
   * 阴影
   */
  shadow?: ShadowOptions | ShadowStyle;
}
