import {
  IPickerDialogStyle,
  IPickerTextStyle,
  ISelectedFixStyle,
  ITextPickerSelectedStyle
} from "./IPickerDialogStyle";
import { ITextStyle } from "./ITextStyle";

/**
 * 文本选择器 样式
 */
export class PickerStyle implements IPickerDialogStyle {
  /**
   * 弹窗标题区域 按钮 字体大小
   * @default 16
   */
  buttonFontSize: Length = 16
  /**
   * 左侧按钮的字体颜色（即：取消）
   */
  buttonFontColorPrimary: ResourceColor = $r("app.color.harmony_dialog_title_color");
  /**
   * 右侧按钮的字体颜色（即：确定）
   */
  buttonFontColorSecondary: ResourceColor = $r("app.color.harmony_dialog_title_color");
  /**
   * 弹窗头部标题栏样式
   * @default 默认样式 background: #FFF；fontColor：#333333
   */
  headerStyle: ITextStyle = {
    background: $r("app.color.harmony_dialog_header_background"),
    fontColor: $r("app.color.harmony_dialog_title_color")
  }
  // /**
  //  * 头部背景颜色
  //  * @default #FFFFFF
  //  */
  // headerBackground: ResourceColor = $r("app.color.harmony_dialog_header_background");
  // /**
  //  * 弹框标题的字体颜色
  //  * @default #333333
  //  */
  // titleFontColor: ResourceColor = $r("app.color.harmony_dialog_title_color");
  /**
   * 设置所有选项中除了最上、最下及选中项以外的文本颜色、字号、字体粗细。
   * @default 未设置系统默认样式
   */
  textStyle?: IPickerTextStyle;
  /**
   * 设置选中项的文本颜色、字号、字体粗细。
   * @default 未设置系统默认样式
   */
  selectedTextStyle?: IPickerTextStyle;
  /**
   * 设置所有选项中最上和最下两个选项的文本颜色、字号、字体粗细。
   * @default 未设置系统默认样式
   */
  disappearTextStyle?: IPickerTextStyle;
  /**
   * 选中项额外定制样式。
   * 支持：背景色，背景圆角，背景宽度等
   * @default 空，无额外定制样式
   */
  selectedStyle?: ITextPickerSelectedStyle;
  /**
   * 设置分割线样式，
   * @default 不设置为系统默认分割线样式
   */
  divider?: DividerOptions | null;
  /**
   * TextPicker系统组件边距。
   */
  pickerMargin?: Margin;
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
