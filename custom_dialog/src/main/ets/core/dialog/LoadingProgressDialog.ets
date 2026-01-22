import { BaseLoadingDialog } from "./BaseLoadingDialog";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { LoadingProgressBuilder } from "../DialogBuilder";
import { ILoadingProgressOptions } from "../../model/ILoadingProgressOptions";
import { DialogHub } from "../DialogHub";

export class LoadingProgressDialog extends BaseLoadingDialog<ILoadingProgressOptions> {
  extraInit(options: ILoadingProgressOptions): void {
    if(!options.style){
      return
    }

    if (options.style.progressFontSize || DialogHub.config.loadingSpecifyOptions.style.progressFontSize) {
      options.style.progressFontSize =
        options.style.progressFontSize ?? DialogHub.config.loadingSpecifyOptions.style.progressFontSize; //加载动画的文字颜色。
    }

    if (options.style.progressColor || DialogHub.config.loadingSpecifyOptions.style.progressColor) {
      options.style.progressColor =
        options.style.progressColor ?? DialogHub.config.loadingSpecifyOptions.style.progressColor; //加载动画的文字颜色。
    }

    if (options.style.progressBackgroundColor || DialogHub.config.loadingSpecifyOptions.style.progressBackgroundColor) {
      options.style.progressBackgroundColor =
        options.style.progressBackgroundColor ?? DialogHub.config.loadingSpecifyOptions.style.progressBackgroundColor; //加载动画的文字颜色。
    }

    if (options.style.progressStyle || DialogHub.config.loadingSpecifyOptions.style.progressStyle) {
      options.style.progressStyle =
        options.style.progressStyle ?? DialogHub.config.loadingSpecifyOptions.style.progressStyle; //加载动画的文字颜色。
    }
  }

  protected getBuilder(): WrappedBuilder<[IBaseDialogOptions]> {
    return wrapBuilder(LoadingProgressBuilder) as WrappedBuilder<[IBaseDialogOptions]>
  }
}