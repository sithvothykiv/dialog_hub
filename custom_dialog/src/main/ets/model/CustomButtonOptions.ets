import { ObjectUtil } from '../utils/ObjectUtil';
import { ILinearGradient } from './style/ILinearGradient';
import { ButtonOptions } from './system/ButtonOptions'

/**
 * 自定义按钮
 */
export class CustomButtonOptions extends ButtonOptions {
  /**
   * 用来区分样式 ID
   * @description 如果已设置 ID，还设置其他样式，如：borderRadius、height、fontWeight、fontSize等，将以当前对象字段优先
   */
  customStyleId?: string
  /**
   * 按钮点击事件回调函数（可选）
   */
  action?: (index?: number) => void;
  /**
   * 按钮边框样式（可选）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  border?: BorderOptions;
  /**
   * 按钮圆角半径（可选）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  borderRadius?: Length | BorderRadiuses
  /* -------------- 以下为非系统的自定义字段（不影响自定义容器） --------------*/

  /**
   * 按钮背景颜色 渐变（可选）
   * @description1 ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  linearGradient?: ILinearGradient;
  /**
   * 按钮字体大小（可选）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  fontSize?: Length;
  /**
   * 按钮字体粗细（可选）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  fontWeight?: FontWeight;
  /**
   * 按钮间距
   */
  margin?: Margin
  /**
   * 按钮高度（可选）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  height?: Length
  /**
   * 按钮宽度（可选）
   * @default 默认宽度为系统按钮默认左右padding（16vp）
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   */
  width?: Length
  /**
   * 按钮布局权重
   * @description ⚠️注意：自定义字段，不影响自定义容器，如（TextInput、TextArea、CustomContent这三个弹窗）
   * @description1 ⚠️注意：设置该值最好设置宽或高其一
   */
  layoutWeight?: number | string
  /**
   * 最大、最小宽高限制（可选）
   */
  constraintSizeOptions?: ConstraintSizeOptions

  static create(buttonOptions: CustomButtonOptions | undefined): CustomButtonOptions | undefined {
    if (!buttonOptions) {
      return
    }
    return ObjectUtil.objToClass(CustomButtonOptions, buttonOptions)
  }
}