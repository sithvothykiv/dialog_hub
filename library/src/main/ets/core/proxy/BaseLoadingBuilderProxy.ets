import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { ILoadingOptions } from "../../model/ILoadingOptions";
import { IBuilderProxy } from "./IBuilderProxy";
import { ILoadingDialogStyle } from "../../model/style/ILoadingDialogStyle";
import { IDialog } from "../../model/base/IDialog";

export abstract class BaseLoadingBuilderProxy<T extends ILoadingOptions, D extends IDialog,S extends ILoadingDialogStyle> extends BaseBuilderProxy<T, D, S> implements IBuilderProxy {
  /**
   * 弹窗加载中内容文本
   * @param content
   * @returns
   */
  content(content: ResourceStr) {
    this.builderOptions.content = content;
    return this;
  }
}