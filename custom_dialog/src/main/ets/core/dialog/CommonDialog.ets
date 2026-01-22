import { GenericOnAction, PresetAttachHelper } from "../../../../../Index";
import { CloseReason } from "../../model/base/CloseReason";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IDialog } from "../../model/base/IDialog";
import { CommonObservedData } from "../../model/observe/CommonObservedData";
import { IDialogStyle } from "../../model/style/IDialogStyle";
import { ObjectUtil } from "../../utils/ObjectUtil";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { DialogHub } from "../DialogHub";
import { BaseDialogBuilder } from "../DialogBuilder";

export abstract class CommonDialog<T extends IBaseDialogOptions, ShowR extends (boolean | Promise<void>)> implements IDialog {
  public readonly dialogId: string;
  protected builderOptions?: T;
  protected isShown: boolean = false;
  protected ignoreDefaultSize: boolean
  protected isIgnoreStyle: boolean

  constructor(options: T, ignoreDefaultSize: boolean = false, isIgnoreStyle: boolean = false) {
    this.ignoreDefaultSize = ignoreDefaultSize
    this.isIgnoreStyle = isIgnoreStyle
    this.dialogId = options.dialogId ?? dialogCoreHandler.generateDialogId();
    this.initBaseOptions(options)
    // CommonDialog.initObserveData(options)
    this.builderOptions = this.initOptions(options);
    if (!this.builderOptions) {
      console.error('【dialog】弹窗参数初始化失败')
      return
    }

    this.setActionAfterInit(options)

    this.builderOptions.dialogId = this.dialogId
  }

  getOptions() {
    return this.builderOptions
  }

  public close(dialogId?: string, reason: CloseReason = CloseReason.CLOSE_BUTTON): boolean {
    dialogCoreHandler.closeCustomDialog((dialogId || this.dialogId) ?? "", reason);
    return true
  }

  public show(): ShowR {
    if (!this.builderOptions) {
      return false as ShowR
    }
    if (this.isShown) {
      return true as ShowR;
    }

    if (!this.builderOptions.dialogId) {
      this.builderOptions.dialogId = this.dialogId
    }

    this.initObserveData(this.builderOptions)
    // this.checkMakeObserved(this.builderOptions)
    return !!dialogCoreHandler.openCustomDialog(this.getBaseView(this.getBuilder<IBaseDialogOptions>()),
      this.builderOptions) as ShowR;
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/

  protected static show<T extends IBaseDialogOptions>(builder: WrappedBuilder<[T]>, builderOptions?: T) {
    if (!builderOptions) {
      return false
    }
    CommonDialog.initObserveData(builderOptions)
    return !!dialogCoreHandler.openCustomDialog(builder, builderOptions)
  }

  protected initObserveData<T extends IBaseDialogOptions>(options: T) {
    CommonDialog.initObserveData(options)
  }

  private static initObserveData<T extends IBaseDialogOptions>(options: T) {
    if (!options.observedData) {
      options.observedData = new CommonObservedData()
      options.observedData.dialogId = options.dialogId
    } //else if(options.observedData)
  }

  protected abstract getBuilder<T extends IBaseDialogOptions>(): WrappedBuilder<[T]>;

  protected abstract initOptions(options: T): T | undefined

  /**
   * 初始化BaseDialogOptions参数
   * @param options
   */
  protected initBaseOptions(options: T) {

    options.autoCancel = options.autoCancel ?? DialogHub.config.autoCancel; //点击遮障层时，是否关闭弹窗。
    // options.backCancel =
    //   options.backCancel ?? DialogHub.config.backCancel; //点击返回键或手势返回时，是否关闭弹窗；实现onWillDismiss函数时，该参数不起作用。
    if (options.alignment || DialogHub.config.alignment) {
      options.alignment = options.alignment ?? DialogHub.config.alignment; //弹窗的对齐方式。
    }

    if (options.levelMode || DialogHub.config.levelMode) {
      options.levelMode = options.levelMode ?? DialogHub.config.levelMode; //弹窗的层级模式
    }


    if (options.maskColor || DialogHub.config.maskColor) {
      options.maskColor = options.maskColor ?? DialogHub.config.maskColor; //弹框自定义蒙层颜色。
    }
    if (options.onWillDismiss || DialogHub.config.onWillDismiss) {
      options.onWillDismiss = options.onWillDismiss ?? DialogHub.config.onWillDismiss; //交互式关闭回调函数。
    }
    if (options.onDidDisappear || DialogHub.config.onDidDisappear) {
      options.onDidDisappear = options.onDidDisappear ?? DialogHub.config.onDidDisappear; //弹窗消失时的事件回调。
    }
    options.actionCancel =
      options.actionCancel ?? DialogHub.config.actionCancel; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。

    if (this.isIgnoreStyle) {
      return
    }

    options.style = CommonDialog.makeStyle(options) as IDialogStyle

    if (options.style?.width || !this.ignoreDefaultSize && DialogHub.config.width) {
      options.style.width = options.style.width ?? DialogHub.config.width; //设置弹窗的宽度。
    }

    if (options.style.maxWidth || !this.ignoreDefaultSize && DialogHub.config.maxWidth) {
      options.style.maxWidth = options.style.maxWidth ??
        (options.alignment === DialogAlignment.Center || options.alignment === DialogAlignment.CenterStart ||
          options.alignment === DialogAlignment.CenterEnd) ? DialogHub.config.maxWidth : undefined; //弹窗的高度最大宽度。
    }
    if (options.maskColor || DialogHub.config.maskColor) {
      options.maskColor = options.maskColor ?? DialogHub.config.maskColor; //弹框自定义蒙层颜色。
    }

    if (options.style.borderRadius || DialogHub.config.borderRadius) {
      options.style.borderRadius = options.style.borderRadius ?? DialogHub.config.borderRadius; //弹框圆角半径。
    }

    if (options.style.backgroundColor || DialogHub.config.backgroundColor) {
      options.style.backgroundColor = options.style.backgroundColor ?? DialogHub.config.backgroundColor; //弹窗背板颜色。
    }
    if (options.style.backgroundBlurStyle || DialogHub.config.backgroundBlurStyle) {
      options.style.backgroundBlurStyle =
        options.style.backgroundBlurStyle ?? DialogHub.config.backgroundBlurStyle; //弹窗背板模糊材质。
    }
    if (options.style.commonDividerColor || DialogHub.config.commonDividerColor) {
      options.style.commonDividerColor =
        options.style.commonDividerColor ?? DialogHub.config.commonDividerColor; //主题信息。
    }
    // if (options.themeColorMode || DialogHub.config.themeColorMode) {
    //   options.themeColorMode = options.themeColorMode ?? DialogHub.config.themeColorMode; //设置深色浅色，默认跟随系统。
    // }

    // 添加自定义挂件
    if(DialogHub.config.attaches){
      PresetAttachHelper.addAttaches(DialogHub.config.attaches)
    }
  }

  /**
   * 统一设置onAction和attachAction
   * @param options
   */
  private setActionAfterInit(options: IBaseDialogOptions) {
    if (options.onAction) {
      if (options.actionCancel) {
        const oldAction = options.onAction as GenericOnAction<ESObject>;
        options.onAction = ((...args: ESObject[]) => {
          const dialogId: string = args[1]; // 第二个参数统一是 dialogId
          dialogCoreHandler.closeCustomDialog(dialogId, CloseReason.ACTION);
          oldAction?.(...args);
        }) as GenericOnAction<ESObject>;
      }
    }

    if (options.attaches?.length) {
      options.attaches = PresetAttachHelper.getConfigs(options?.attaches)
      if (!options.attachAction) {
        if (options.actionCancel) {
          options.attachAction = (index: number) => {
            dialogCoreHandler.closeCustomDialog(options.dialogId, CloseReason.ACTION);
          }
        }
      } else if (options.attachAction) {
        if (options.actionCancel) {
          const oldAttachAction = options.attachAction
          options.attachAction = (index: number, dialogId: string) => {
            dialogCoreHandler.closeCustomDialog(options.dialogId, CloseReason.ACTION);
            oldAttachAction?.(index, dialogId)
          }
        }
      }
    }
  }

  protected static makeStyle(options: IBaseDialogOptions): IDialogStyle {
    if (options.style === undefined) {
      options.style = {} as IDialogStyle
    }

    const newOptions: IDialogStyle = {} as IDialogStyle;
    ObjectUtil.assign(newOptions, options.style)
    return newOptions
  }

  protected getBaseView(targetBuilder: WrappedBuilder<[IBaseDialogOptions]>) {
    const options = this.getOptions()
    if (options) {
      options._targetBuilder = targetBuilder
    }
    return wrapBuilder(BaseDialogBuilder)
  }

  // private checkMakeObserved(builderOptions?: T) {
  //   if (!builderOptions?.observedData) {
  //     return
  //   }
  //   const keys = Object.keys(builderOptions.observedData)
  //   if (keys.some(o => o.startsWith('__ob_'))) {
  //     return
  //   }
  //   builderOptions.observedData = UIUtils.makeObserved(builderOptions.observedData)
  // }
}