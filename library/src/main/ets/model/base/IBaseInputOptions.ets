import { ActionStrCallback, StringCallback } from '../../utils/Constraint';
import { ButtonOptions } from '../system/ButtonOptions'
import { InputFilter } from '../modifier/InputFilter';
import { IBaseContentOptions } from '../system/IBaseContentOptions';
import { IInputDialogStyle } from '../style/IInputDialogStyle';
import { InputObserved } from '../observe/InputObserved';

/**
 * 输入弹框基础参数配置接口
 * @extends BaseContentOptions
 */
export interface IBaseInputOptions extends IBaseContentOptions {
  /**
   * 输入弹框的样式配置（可选）
   */
  style?: IInputDialogStyle;

  /**
   * Input/InputArea观察的数据(内部已构建该实例)
   * @description 即经过@ObservedV2修饰过的实例
   */
  observedData: InputObserved
  /**
   * 输入框的默认文本内容（可选）
   */
  text?: ResourceStr;

  /**
   * 输入框的占位提示文本（可选）
   */
  placeholder?: ResourceStr;

  /**
   * 是否默认聚焦输入框并弹出输入法（可选）
   * @default false
   * @description 设置为 `true` 时，弹窗打开后自动聚焦输入框并弹出输入法
   */
  defaultFocus?: boolean;

  /**
   * 输入框允许的最大字符数（可选）
   * @default Infinity
   */
  maxLength?: number;

  /**
   * 通过正则表达式设置输入过滤器（可选）
   * @description 通过正则表达式设置输入过滤器
   */
  inputFilter?: InputFilter;

  /**
   * 输入内容变化时的回调函数（可选）
   * StringCalBack = (content: string) => void
   */
  onChange?: StringCallback;

  /**
   * 弹框底部操作按钮配置（可选）
   * @description 支持字符串（按钮文本）或 `ButtonOptions` 对象，最多支持 4 个按钮
   */
  buttons?: Array<ResourceStr | ButtonOptions>;

  /**
   * 按钮点击事件回调函数
   */
  onAction: ActionStrCallback;
}