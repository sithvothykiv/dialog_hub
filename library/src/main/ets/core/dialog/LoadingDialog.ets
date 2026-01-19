import { BaseLoadingDialog } from "./BaseLoadingDialog";
import { ILoadingOptions } from "../../model/ILoadingOptions";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { LoadingBuilder } from "../DialogBuilder";
import { CommonDialog } from "./CommonDialog";

export class LoadingDialog extends BaseLoadingDialog<ILoadingOptions> {
  extraInit(options: ILoadingOptions): void {
    // loading无需执行extraInit
  }

  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(LoadingBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }

  public static showLoading(content?: string | Resource, dialogId?: string, options?: ILoadingOptions) {
    options = options ?? {} as ILoadingOptions;
    options.content = content;
    if (dialogId) {
      options.dialogId = dialogId
    }
    BaseLoadingDialog.initLoadingDefault(options);
    CommonDialog.show<ILoadingOptions>(wrapBuilder(LoadingBuilder) as WrappedBuilder<[IBaseDialogOptions]>, options)
  }
}