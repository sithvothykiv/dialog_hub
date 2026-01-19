/**
 * 文本样式
 */
export interface ITextStyle {
  /**
   * 自定义样式标识（用来区分样式 ID）
   * @description 如果已设置 ID，还设置其他样式，如：borderRadius、height、fontWeight、fontSize等，将以当前对象字段优先
   */
  customStyleId?: string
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
   */
  fontSize?: number;

  /**
   * 行高 可选
   * @description 默认为 20
   */
  lineHeight?: Length
  /**
   * 最大行数
   */
  maxLines?: number
  /**
   * 文本溢出方式
   */
  textOverflow?: TextOverflow
  /**
   * 文本对齐方式
   */
  margin?: Margin
  /**
   * 文本内边距
   */
  padding?: Padding | Length
  /**
   * 文本对齐方式
   */
  textAlign?: TextAlign
  /**
   * 文本宽度
   */
  width?: Length
  /**
   * 文本高度
   */
  height?: Length
  /**
   * 按钮背景颜色（可选）
   */
  background?: ResourceColor;

  /**
   * 按钮边框样式（可选）
   */
  border?: BorderOptions;

  /**
   * 按钮圆角半径（可选）
   */
  borderRadius?: Length | BorderRadiuses
}