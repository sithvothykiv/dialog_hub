import { IModalDialogStyle } from "./IModalDialogStyle";
import { ITextStyle } from "./ITextStyle";

export interface IPickerDialogStyle extends IModalDialogStyle {
  /**
   * 标题区域样式
   */
  headerStyle?: ITextStyle
  /**
   * 设置所有选项中除了最上、最下及选中项以外的文本颜色、字号、字体粗细。
   */
  textStyle?: IPickerTextStyle;

  /**
   * 设置选中项的文本颜色、字号、字体粗细。
   */
  selectedTextStyle?: IPickerTextStyle;

  /**
   * 选中项额外定制样式。
   * 支持：背景色，背景圆角，背景宽度等
   */
  selectedStyle?: ITextPickerSelectedStyle;

  /**
   * 设置所有选项中最上和最下两个选项的文本颜色、字号、字体粗细。
   */
  disappearTextStyle?: IPickerTextStyle;

  /**
   * 设置分割线样式，不设置该属性则按“默认值”展示分割线。
   */
  divider?: DividerOptions | null;

  /**
   * TextPicker系统组件边距。
   */
  pickerMargin?: Margin | Length;

  /**
   * TextPicker系统组件内边距。
   */
  pickerPadding?: Padding | Length;

  /**
   * 固定当前选项左右侧的文本样式
   * （固定文本将计算选项最长的文本长度，自适应显示左右侧）
   */
  selectedFixTextStyle?: ISelectedFixStyle
  /**
   * 设置选项高度（注意⚠️，设置此项后，覆盖系统高度。将每个选项都固定同一个高度，目前为鸿蒙API问题）
   * @default 系统高度（支持高度大到小 ：中间高度=>两边、最边缘。覆盖后不支持）
   */
  defaultPickerItemHeight?: string | number
}

export interface ITextPickerSelectedStyle {
  /**
   * 选中的背景宽度
   * @default 100%
   */
  backgroundWidth?: number | string
  /**
   * 选中的背景圆角
   * @默认： 0 即无圆角
   */
  borderRadius?: number
  /**
   * 中间选择的背景色
   * @default '#F5F9FC'
   */
  backgroundColor: ResourceColor
}

export interface ISelectedFixStyle extends IPickerTextStyle {
  /**
   * 固定选项
   * - 固定左侧时（与右侧选中文本间距）
   * - 固定右侧时（与左侧选中文本间距）
   * @默认： 6
   */
  marginText?: number
}

export interface IPickerTextStyle {
  /**
   * 字体颜色
   */
  color?: ResourceColor;

  /**
   * 字体粗细
   */
  fontWeight?: FontWeight;

  /**
   * 字号
   */
  fontSize?: number;
}

