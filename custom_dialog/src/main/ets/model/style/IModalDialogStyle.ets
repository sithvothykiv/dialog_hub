import { IDialogStyle } from "./IDialogStyle";

export interface IModalDialogStyle extends IDialogStyle {
  // /**
  //  * 弹窗自定义内容区域的布局权重（不影响系统标题和底部自定义按钮区域）
  //  * @description 建议：限制宽高后设置
  //  */
  // layoutWeight?: number
  /**
   * 弹窗的边框
   */
  border?: BorderOptions
  /**
   * 【系统】设置弹窗背板的阴影。
   */
  shadow?: ShadowOptions | ShadowStyle;

  /**
   * 【系统】主题信息，可以是CustomTheme或从onWillApplyTheme中获取的Theme实例。
   */
  theme?: Theme | CustomTheme;
}