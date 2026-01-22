import { Orientation } from '../utils/Constraint';
import { IBaseContentOptions } from './system/IBaseContentOptions';
import { CustomButtonOptions } from './CustomButtonOptions';

/**
 * 自定义内容弹窗参数
 */
export interface ICustomContentOptions extends IBaseContentOptions {
  /**
   * 自定义内容弹窗按钮【定制按钮样式（非系统按钮）】
   * @description ⚠️注意：当前不是CustomContentDialog内的非系统按钮，为当前组件高度自定义样式按钮
   * @description1 ⚠️注意：只有输入框类型buttons为空时，会默认提供“取消+确认”按钮（系统样式）
   */
  buttons?: Array<CustomButtonOptions>;

  /**
   * 多个按钮的容器对齐方式
   * @description 请根据Orientation设置对应值
   */
  buttonFlexAlign?: FlexAlign
  /**
   * Orientation为VERTICAL时，垂直排列，使用HorizontalAlign;
   * Orientation为HORIZONTAL时，垂直排列，使用VerticalAlign
   * @description 请根据Orientation设置对应值
   */
  buttonAlignItems?: HorizontalAlign | VerticalAlign
  /**
   * 按钮排列方式
   * @default 默认 水平排列
   */
  buttonOrientation?: Orientation
  // /**
  //  * 自定义内容弹窗内padding（可选）
  //  * @default 为空时，系统默认{ top:24vp, bottom:24vp, right:24vp, left:24vp }
  //  */
  // customContentPadding?: Padding
}