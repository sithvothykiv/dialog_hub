import { IBaseDialogOptions } from './IBaseDialogOptions';
import { ButtonOptions } from '../system/ButtonOptions';
import { IPickerDialogStyle } from '../style/IPickerDialogStyle';
import { CustomButtonOptions } from '../CustomButtonOptions';
import { ActionDateCallback, ActionValueCheckCallback } from '../../utils/Constraint';
import { ICheckboxOptions } from './ICheckboxOptions';

/**
 * 弹窗Picker参数
 */
export interface IBasePickerOptions extends IBaseDialogOptions {
  /**
   * 弹框样式
   */
  style?: IPickerDialogStyle;

  /**
   * 弹框标题
   */
  title?: ResourceStr;

  /**
   * 弹框左侧按钮。
   */
  primaryButton?: ButtonOptions | ResourceStr | CustomButtonOptions;

  /**
   *弹框右侧按钮。
   */
  secondaryButton?: ButtonOptions | ResourceStr | CustomButtonOptions;

  /**
   * 设置是否可循环滚动。
   */
  canLoop?: boolean;

  /**
   * 底部复选框，为空则不展示
   */
  bottomCheck?: ICheckboxOptions
}
