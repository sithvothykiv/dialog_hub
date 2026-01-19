import { BaseTextPickerDialog } from "./BaseTextPickerDialog";
import { IDateTimePickerOptions } from "../../model/IDateTimePickerOptions";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { DatePickerDialogBuilder } from "../DialogBuilder";

export class DatePickerDialog extends BaseTextPickerDialog<IDateTimePickerOptions> {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(DatePickerDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }
}