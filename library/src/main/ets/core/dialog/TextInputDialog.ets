import { TextInputDialogBuilder } from "../DialogBuilder";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { BaseTextInputDialog } from "./BaseTextInputDialog";

export class TextInputDialog extends BaseTextInputDialog {
  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(TextInputDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }
}