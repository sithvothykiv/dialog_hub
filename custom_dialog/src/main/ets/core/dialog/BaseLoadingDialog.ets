import { DialogHub } from "../DialogHub";
import { ILoadingOptions } from "../../model/ILoadingOptions";
import { CommonDialog } from "./CommonDialog";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { ILoadingDialogStyle } from "../../model/style/ILoadingDialogStyle";

export abstract class BaseLoadingDialog<T extends ILoadingOptions> extends CommonDialog<T, boolean> {
  constructor(options: T) {
    super(options, false, true);
  }

  protected initOptions(options: T): T | undefined {
    this.extraInit(options)
    return BaseLoadingDialog.initLoadingDefault(options) as T
  }

  abstract extraInit(options: T): void

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/

  /**
   * 初始化LoadingDialogOptions参数
   * @param options
   */
  protected static initLoadingDefault(options: ILoadingOptions) {
    options.isHideMask = options.isHideMask ?? true
    options.transitionType = options.transitionType ?? NavigationSystemTransitionType.FADE;
    options.alignment = DialogAlignment.Center; //弹窗的对齐方式。
    options.autoCancel = options.autoCancel ?? false; //点击遮障层时，是否关闭弹窗。
    // options.backCancel =
    //   options.backCancel ?? DialogHub.config.backCancel; //点击返回键或手势返回时，是否关闭弹窗；实现onWillDismiss函数时，该参数不起作用。

    if (options.maskColor || DialogHub.config.maskColor) {
      options.maskColor = options.maskColor ?? DialogHub.config.maskColor; //弹框自定义蒙层颜色。
    }
    if (options.onWillDismiss || DialogHub.config.onWillDismiss) {
      options.onWillDismiss = options.onWillDismiss ?? DialogHub.config.onWillDismiss; //交互式关闭回调函数。
    }
    if (options.onDidDisappear || DialogHub.config.onDidDisappear) {
      options.onDidDisappear = options.onDidDisappear ?? DialogHub.config.onDidDisappear; //弹窗消失时的事件回调。
    }

    options.style = CommonDialog.makeStyle(options) as ILoadingDialogStyle
    options._dialogType = 'loading'
    if (options.style.loadType || DialogHub.config.loadingSpecifyOptions.style.loadType) {
      options.style.loadType =
        options.style.loadType ?? DialogHub.config.loadingSpecifyOptions.style.loadType; //加载动画的类型。
    }
    if (options.style.loadSize || DialogHub.config.loadingSpecifyOptions.style.loadSize) {
      options.style.loadSize =
        options.style.loadSize ?? DialogHub.config.loadingSpecifyOptions.style.loadSize; //加载动画的大小。
    }
    if (options.style.loadColor || DialogHub.config.loadingSpecifyOptions.style.loadColor) {
      options.style.loadColor =
        options.style.loadColor ?? DialogHub.config.loadingSpecifyOptions.style.loadColor; //加载动画的颜色。
    }
    if (options.content || DialogHub.config.loadingSpecifyOptions.content) {
      options.content = options.content ?? DialogHub.config.loadingSpecifyOptions.content; //加载动画的提示文字。
    }
    if (options.style.fontSize || DialogHub.config.loadingSpecifyOptions.style.fontSize) {
      options.style.fontSize =
        options.style.fontSize ?? DialogHub.config.loadingSpecifyOptions.style.fontSize; //提示文字大小。
    }
    if (options.style.fontColor || DialogHub.config.loadingSpecifyOptions.style.fontColor) {
      options.style.fontColor =
        options.style.fontColor ?? DialogHub.config.loadingSpecifyOptions.style.fontColor; //加载动画的文字颜色。
    }
    if (options.style.backgroundColor || DialogHub.config.loadingSpecifyOptions.style.backgroundColor ||
    DialogHub.config.maskColor) {
      options.style.backgroundColor =
        options.style.backgroundColor ?? DialogHub.config.loadingSpecifyOptions.style.backgroundColor ??
        DialogHub.config.maskColor; //加载动画背景颜色。
    }
    if (options.style.borderRadius || DialogHub.config.loadingSpecifyOptions.style.borderRadius) {
      options.style.borderRadius =
        options.style.borderRadius ?? DialogHub.config.loadingSpecifyOptions.style.borderRadius; //加载动画背景圆角。
    }
    if (options.style.textMarginTop || DialogHub.config.loadingSpecifyOptions.style.textMarginTop) {
      options.style.textMarginTop =
        options.style.textMarginTop ?? DialogHub.config.loadingSpecifyOptions.style.textMarginTop; //文字与动画的间距。
    }
    if (options.style.padding || DialogHub.config.loadingSpecifyOptions.style.padding) {
      options.style.padding =
        options.style.padding ?? DialogHub.config.loadingSpecifyOptions.style.padding; //padding。
    }

    options.style.maxLine = options.style.maxLine ?? DialogHub.config.loadingSpecifyOptions.style.maxLine; //maxLine。
    options.style.maxWidth = options.style.maxWidth ?? DialogHub.config.loadingSpecifyOptions.style.maxWidth; //maxLine。

    // if (options.style.constraintSize || DialogHub.config.loadingSpecifyOptions.styleLoading.constraintSize) {
    //   options.style.constraintSize =
    //     options.style.constraintSize ??
    //     DialogHub.config.loadingSpecifyOptions.styleLoading.constraintSize; //constraintSize。
    // }

    options.style.shadow = options.style.shadow ?? ShadowStyle.OUTER_DEFAULT_SM;

    return options
  }
}