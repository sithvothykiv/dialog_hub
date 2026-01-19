import { BaseLoadingBuilderProxy } from "./BaseLoadingBuilderProxy";
import { ILoadingProgressOptions, ILoadingProgressStyle } from "../../model/ILoadingProgressOptions";
import { LoadingProgressDialog } from "../dialog/LoadingProgressDialog";

export class LoadingProgressBuilderProxy extends BaseLoadingBuilderProxy<ILoadingProgressOptions, LoadingProgressDialog, ILoadingProgressStyle> {
  create(options: ILoadingProgressOptions) {
    return new LoadingProgressDialog(options);
  }

  /**
   * 进度初始值
   * @default 默认 0
   * @param progress 默认 0
   * @returns
   */
  progress(progress: number) {
    this.builderOptions.progress = progress;
    return this;
  }
}