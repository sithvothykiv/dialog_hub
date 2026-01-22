export interface ICheckboxStyle {
  /**
   * 外边距
   */
  margin?: Margin
  /**
   * 内边距
   * @默认 { top: 25vp}
   */
  padding?: Padding | Length
  /**
   * 对齐方式
   * @default FlexAlign.Center
   */
  flexAlign?: FlexAlign
  /**
   * 已勾选颜色
   * @默认：系统默认样式
   */
  selectedColor?: ResourceColor
  /**
   * 勾选框样式
   * @默认：系统默认
   * @CheckBoxShape.CIRCLE 圆形
   * @CheckBoxShape.ROUNDED_SQUARE 方形
   */
  shape?: CheckBoxShape
  /**
   * 复选框 宽高
   * @default 16vp
   */
  size?: Length
  /**
   * 字体颜色
   */
  fontColor?: ResourceColor;

  /**
   * 字体粗细
   */
  fontWeight?: FontWeight;

  /**
   * 字号
   * @default 14vp
   */
  fontSize?: number;
}