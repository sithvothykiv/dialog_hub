import { BaseCustomDialog } from "./BaseCustomDialog";
import { ICustomContentOptions } from "../../model/ICustomContentOptions";
import { CustomContentDialogBuilder } from "../DialogBuilder";

export class CustomDialog extends BaseCustomDialog {
  protected getIsInput(): boolean {
    return false
  }

  protected getBuilder(): WrappedBuilder<[ICustomContentOptions]> {
    return wrapBuilder(CustomContentDialogBuilder)
  }
}