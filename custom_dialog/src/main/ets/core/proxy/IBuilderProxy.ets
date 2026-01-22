import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IDialog } from "../../model/base/IDialog";

export interface IBuilderProxy {
  build(allOptions?: IBaseDialogOptions): IDialog;

  create(options: IBaseDialogOptions): IDialog;
}