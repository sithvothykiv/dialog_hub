import { DatePickerDialog } from "../dialog/DatePickerDialog";
import { BasePickerBuilderProxy } from "./BasePickerBuilderProxy";
import { IDateTimePickerOptions } from "../../model/IDateTimePickerOptions";
import { ActionDateCallback, DateType } from "../../utils/Constraint";

export class DatePickerBuilderProxy extends BasePickerBuilderProxy<IDateTimePickerOptions, DatePickerDialog> {
  create(options: IDateTimePickerOptions) {
    return new DatePickerDialog(options);
  }

  /**
   * 时间类型
   * @param dateType 枚举：YmdHms-年月日时分秒;  YmdHm-年月日时分;  YmdH-年月日时;  Ymd-年月日;  Ym-年月;  Y-年;  Hms-时分秒;  Hm-时分;  Ms-分秒
   * @returns
   */
  dateType(dateType: DateType) {
    this.builderOptions.dateType = dateType
    return this
  }

  /**
   * 默认选中的时间
   * @param date
   * @returns
   */
  selected(date: Date) {
    this.builderOptions.selected = date
    return this
  }

  /**
   * 范围选择 - 起始时间
   * @param date
   * @returns
   */
  start(date: Date) {
    this.builderOptions.start = date
    return this
  }

  /**
   * 范围选择 - 结束时间
   * @param date
   * @returns
   */
  end(date: Date) {
    this.builderOptions.end = date
    return this
  }

  onAction(action: ActionDateCallback) {
    this.builderOptions.onAction = action
    return this;
  }
}