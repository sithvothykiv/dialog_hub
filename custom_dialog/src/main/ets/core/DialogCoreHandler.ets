import { ComponentContent, LevelMode, promptAction, typeNode, window } from '@kit.ArkUI';
import { IBaseDialogArgs } from '../model/base/IBaseDialogArgs';
import { BusinessError, systemDateTime } from '@kit.BasicServicesKit';
import { IToastOptions } from '../model/IToastOptions';
import { ObjectUtil } from '../utils/ObjectUtil';
import { IBaseDialogOptions } from '../model/base/IBaseDialogOptions';
import { IObservedData } from '../model/observe/IObservedData';
import { CloseReason } from '../model/base/CloseReason';

/**
 * 弹窗核心功能类
 */
class DialogCoreHandler {
  private dialogArgs: Array<IBaseDialogArgs> = new Array<IBaseDialogArgs>();

  /**
   * 创建并弹出dialogContent对应的自定义弹窗
   * @param contentView 自定义弹窗中显示的组件内容。
   * @param options 弹窗样式。
   */
  showToast(options: IToastOptions) {
    const showToastOptions: promptAction.ShowToastOptions = options as promptAction.ShowToastOptions
    if (options.uiContext) {
      options.uiContext.getPromptAction().showToast(showToastOptions);
    } else {
      window.getLastWindow(getContext()).then((result: window.Window) => {
        result.getUIContext().getPromptAction().showToast(showToastOptions);
      })
    }
  }

  /**
   * 创建并弹出dialogContent对应的自定义弹窗
   * @param contentView 自定义弹窗中显示的组件内容。
   * @param options 弹窗样式。
   */
  openCustomDialog<T extends IBaseDialogOptions>(contentView: WrappedBuilder<[T]>,
    options: T): string {
    if (!options.dialogId) {
      options.dialogId = this.generateDialogId();
    }

    if (options.uiContext) {
      this.openBaseCustomDialog(options.uiContext, contentView, options);
    } else {
      window.getLastWindow(getContext()).then((result: window.Window) => {
        this.openBaseCustomDialog(result.getUIContext(), contentView, options);
      })
    }

    return options.dialogId;
  }

  /**
   * 创建并弹出dialogContent对应的自定义弹窗
   * @param uiContext UIContext。
   * @param wrappedBuilder 自定义弹窗中显示的组件内容。
   * @param options 弹窗样式。
   */
  private openBaseCustomDialog<T extends IBaseDialogOptions>(uiContext: UIContext, wrappedBuilder: WrappedBuilder<[T]>,
    options: T) {
    if (this.exist(options.dialogId ?? "")) { //判断dialogId是否存在
      // LogUtil.error(`该弹框已存在，dialogId：${options.dialogId}`);
      return
    }

    const newOptions: IBaseDialogOptions = {} as IBaseDialogOptions
    ObjectUtil.assign(newOptions, options)

    const observedData = options.observedData ?? {} as IObservedData
    newOptions.onWillDismiss = (action: DismissDialogAction) => { //交互式关闭回调函数。
      if (options.onWillDismiss && typeof options.onWillDismiss === 'function') {
        options.onWillDismiss(action);
      } else {
        if (options.autoCancel) {
          switch (action.reason) {
            case DismissReason.PRESS_BACK:
            case DismissReason.TOUCH_OUTSIDE:
              if (observedData) {
                observedData._isShowing = false
              }

              action.dismiss();
              break;
            default:
              break
          }
        }
      }
    }

    newOptions.onDidAppear = () => {
      if (observedData) { // 增加条件检查
        observedData._isShowing = true;
      }
      options.onDidAppear?.();
    };

    newOptions.onDidDisappear = () => { //弹窗消失时的事件回调。
      this.removeArg(options.dialogId ?? '');
      // this.onDestroy(options.dialogId ?? '');

      if (observedData) {
        observedData._isShowing = false
      }

      options.onDidDisappear?.(DialogCoreHandler._closeReason);
      DialogCoreHandler._closeReason = undefined
    }

    const promptAction = uiContext.getPromptAction();

    // 目前会闪退，暂时关闭 { nestingBuilderSupported: true }嵌套wrapper，nestingBuilderSupported一定要开启，否则，参数将被最上层覆盖
    const componentContent =
      new ComponentContent(uiContext, wrappedBuilder, newOptions as T);


    if (newOptions.levelMode === LevelMode.EMBEDDED && newOptions.uiContext && newOptions.levelModeEmbeddedTargetId &&
      !options.levelUniqueId) {
      try {
        const node: FrameNode | null =
          newOptions.uiContext.getFrameNodeById(newOptions.levelModeEmbeddedTargetId) || null;
        if (node) {
          newOptions.levelUniqueId = node.getUniqueId()
        }
      } catch (e) {
        console.error(`[Dialog] openBaseCustomDialog-Error ~ code: ${e?.code} -·- message: ${e?.message}`);
      }
    }
    DialogCoreHandler._closeReason = undefined
    promptAction.openCustomDialog(componentContent, newOptions);
    this.addArg(options._dialogType ?? 'modal', options.dialogId ?? "", uiContext, componentContent,
      options.observedData);
  }

  private static _closeReason: CloseReason | undefined = undefined

  /**
   * 关闭已弹出的dialogContent对应的自定义弹窗
   * @param dialogId 不传时，默认关闭最后打开的弹窗
   */
  closeCustomDialog(dialogId?: string, reason: CloseReason = CloseReason.CLOSE_BUTTON) {
    try {
      DialogCoreHandler._closeReason = reason
      let id = dialogId
      if (dialogId) {
        const actionArg = this.getArgById(dialogId);
        if (actionArg) {
          if (actionArg.observedData) {
            actionArg.observedData._isShowing = false
          }

          this.closeByContext(actionArg)
        }
      } else {
        const actionArg = this.getLastArg();
        if (actionArg) {
          id = actionArg?.dialogId
          this.closeByContext(actionArg)
        }
        if (actionArg?.observedData) {
          actionArg.observedData._isShowing = false
        }
      }

      this.removeArg(id ?? '')
    } catch (e) {
      const error = e as BusinessError;
      console.info(`closeCustomDialog-Error ~ code: ${error.code} -·- message: ${error.message}`);
    }
  }

  private closeByContext(actionArg: IBaseDialogArgs | undefined) {
    if (!actionArg || !actionArg.uiContext) {
      return
    }
    const promptAction = actionArg.uiContext.getPromptAction();
    const componentContent = actionArg.componentContent;
    if (componentContent) {
      promptAction.closeCustomDialog(componentContent).then(() => {
        componentContent.dispose(); //立即释放当前ComponentContent
      });
    }
  }

  /**
   * 是否存在自定义弹窗
   */
  exist(dialogId: string): boolean {
    const arg = this.getArgById(dialogId);
    return arg != undefined;
  }

  /**
   * 获取生成弹框的ID
   * @returns
   */
  generateDialogId(): string {
    return `${systemDateTime.getTime(true)}${Math.floor(Math.random() * 10)}`;
  }

  /**
   * 根据dialogId获取actionArg
   * @param dialogId
   * @returns
   */
  getArgById(dialogId: string): IBaseDialogArgs | undefined {
    return this.dialogArgs.find(item => dialogId == item.dialogId);
  }

  /**
   * 没有对话框 ID 时，自动获取第一个
   * @returns
   */
  getLastArg(): IBaseDialogArgs | undefined {
    return this.dialogArgs[0];
  }

  /**
   * 添加
   * @param dialogId
   * @param componentContent
   */
  private addArg(_dialogType: 'loading' | 'toast' | 'modal' | 'guide', dialogId: string,
    uiContext: UIContext | undefined,
    componentContent: ComponentContent<Object>,
    observedData?: IObservedData) {
    const arg: IBaseDialogArgs = {
      dialogId: dialogId,
      observedData,
      dialogType: _dialogType,
      uiContext: uiContext,
      componentContent: componentContent,
    }
    this.dialogArgs.unshift(arg);
  }

  /**
   * 移除
   * @param dialogId
   */
  private removeArg(dialogId: string) {
    const args = dialogCoreHandler.dialogArgs;
    const index = args.findIndex((item) => item.dialogId == dialogId);
    if (index >= 0) {
      args.splice(index, 1);
    }
  }
}

export let dialogCoreHandler: DialogCoreHandler = new DialogCoreHandler()