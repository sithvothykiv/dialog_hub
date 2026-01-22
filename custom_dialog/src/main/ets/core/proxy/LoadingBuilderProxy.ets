import { BaseLoadingBuilderProxy } from "./BaseLoadingBuilderProxy";
import { ILoadingOptions } from "../../model/ILoadingOptions";
import { LoadingDialog } from "../dialog/LoadingDialog";
import { ILoadingDialogStyle } from "../../model/style/ILoadingDialogStyle";

/**
 * 加载弹窗代理
 */
export class LoadingBuilderProxy extends BaseLoadingBuilderProxy<ILoadingOptions, LoadingDialog,ILoadingDialogStyle> {
  constructor(content?: string,uiContext?: UIContext) {
    super(uiContext)
    this.builderOptions.content = content
  }

  create(options: ILoadingOptions) {
    return new LoadingDialog(options);
  }
}