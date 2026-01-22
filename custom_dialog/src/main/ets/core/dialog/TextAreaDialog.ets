import { TextAreaDialogBuilder } from "../DialogBuilder";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { BaseTextInputDialog } from "./BaseTextInputDialog";

export class TextAreaDialog extends BaseTextInputDialog {

  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(TextAreaDialogBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }
}