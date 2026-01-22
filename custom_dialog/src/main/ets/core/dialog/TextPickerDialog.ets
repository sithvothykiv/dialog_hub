import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { ITextPickerOptions } from "../../model/ITextPickerOptions";
import { BaseTextPickerDialog } from "./BaseTextPickerDialog";
import { TextPickerDialogBuilder } from "../DialogBuilder";

export class TextPickerDialog extends BaseTextPickerDialog<ITextPickerOptions> {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(TextPickerDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }
}