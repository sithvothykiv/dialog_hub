import { ActionDateCallback, DateType } from '../utils/Constraint';
import { IBasePickerOptions } from './base/IBasePickerOptions';

/**
 * 日期时间选择器（DatePicker）参数配置接口
 * @extends BasePickerOptions
 */
export interface IDateTimePickerOptions extends IBasePickerOptions {
  /**
   * 日期选择类型
   * @description 格式化类型（如：YmdHms、YmdHm等）
   */
  dateType: DateType;

  /**
   * 当前选中日期（可选）
   * @description 未设置时默认使用系统当前日期
   */
  selected?: Date;

  /**
   * 可选日期范围起始值（可选）
   * @default 1900-01-01 00:00:00
   */
  start?: Date;

  /**
   * 可选日期范围结束值（可选）
   * @default 2199-12-31 23:59:59
   */
  end?: Date;

  /**
   * 按钮的Callback事件
   */
  onAction: ActionDateCallback;
}