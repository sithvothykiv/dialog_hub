import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { IModalDialogOptions } from "../../model/base/IModalDialogOptions";
import { IModalDialogStyle } from "../../model/style/IModalDialogStyle";
import { ObjectUtil } from "../../utils/ObjectUtil";
import { CommonDialog } from "./CommonDialog";
import { DialogHub } from "../DialogHub";
import { common } from "@kit.AbilityKit";
import { SysUtil } from "../../utils/SysUtil";
import { DialogAction } from "../../utils/Constraint";
import { CustomButtonOptions } from "../../model/CustomButtonOptions";
import { ButtonOptions } from '../../model/system/ButtonOptions';
import { IInputObserved, InputObserved } from "../../model/observe/InputObserved";
import { CloseReason } from "../../model/base/CloseReason";

export abstract class BaseModalDialog extends CommonDialog<IModalDialogOptions, boolean> {
  protected initOptions(options: IBaseDialogOptions): IBaseDialogOptions | undefined {
    this.initDialogDefault(options as IModalDialogOptions);
    return this.initModalOptions(options as IModalDialogOptions)
  }

  protected abstract initModalOptions(options: IModalDialogOptions): IModalDialogOptions | undefined

  protected uiAbilityContext?: common.UIAbilityContext

  constructor(options: IModalDialogOptions, uiAbilityContext?: common.UIAbilityContext) {
    super(options)
    this.uiAbilityContext = uiAbilityContext
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/

  /**
   * 初始化DialogOptions参数
   * @param options
   */
  protected initDialogDefault(options: IModalDialogOptions) {
    options.transitionType = options.transitionType
    options.actionCancel =
      options.actionCancel ?? DialogHub.config.actionCancel; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。
    if (options.title || DialogHub.config.title) {
      options.title = options.title ?? DialogHub.config.title; //弹框标题。
    }

    options._dialogType = 'modal'
    options.style = CommonDialog.makeStyle(options) as IModalDialogStyle

    // if (options.style.theme || DialogHub.config.theme) {
    //   options.style.theme = options.style.theme ?? DialogHub.config.theme; //主题信息。
    // }
    if (options.style.commonDividerColor || DialogHub.config.commonDividerColor) {
      options.style.commonDividerColor =
        options.style.commonDividerColor ?? DialogHub.config.commonDividerColor; //主题信息。
    }

    if (options.backgroundImage || DialogHub.config.backgroundImage) {
      options.backgroundImage =
        options.backgroundImage ?? DialogHub.config.backgroundImage;
    }

    if (options.backgroundImageSize || DialogHub.config.backgroundImageSize) {
      options.backgroundImageSize =
        options.backgroundImageSize ?? DialogHub.config.backgroundImageSize;
    }

    //自定义标题栏，有配置 ID 时，使用 ID 内
    if (options.style?.customHeader?.customStyleId) {
      const headerStyle =
        DialogHub.config.customStyles?.find(o => o.customStyleId === options.style?.customHeader?.customStyleId)
      if (headerStyle) {
        ObjectUtil.assignIgnoreTargetExist(options.style.customHeader, headerStyle)
      }
    }
    return options
  }

  /**
   * 自定义弹框，按钮，初始化参数
   */
  protected initButton(options: IModalDialogOptions, btn: ButtonOptions | ResourceStr | SheetInfo,
    blInput: boolean, index: number): ButtonOptions | SheetInfo {

    const btnResStr = SysUtil.getResourceStr(btn); //TODO： 目前ICustomContentOptions - buttons移除了文本
    if (btnResStr) {
      return {
        value: btn as ResourceStr,
        action: () => {
          if (options.actionCancel) { //点击操作按钮时，是否关闭弹窗。
            DialogHub.closeDialog(options.dialogId, CloseReason.ACTION); //这里关闭DismissReason设置99，用于区分
          }
          if (options.onAction) {
            if (blInput) {
              // 由于TextInput/Area、CustomContent使用到CustomContent组件，内部定义系统按钮，无法在view内处理触发
              // 这里采用input onChange时设置CacheHelper.put，触发后CacheHelper.get
              // let text = LRUCacheHelper.get<string>(`${LRUCacheHelper.PRE_KEY}${options.dialogId ?? ""}`);
              const text = (options.observedData as IInputObserved)?.text ?? '';

              options.onAction(this.getDialogAction(index), options.dialogId ?? "", text);
            } else {
              options.onAction(this.getDialogAction(index), options.dialogId ?? "", "");
            }
          }
        }
      } as ButtonOptions;
    }

    btn = btn as ButtonOptions

    if ((btn as CustomButtonOptions).customStyleId) {
      const style =
        DialogHub.config.customStyles?.find(o => o.customStyleId === (btn as CustomButtonOptions).customStyleId)
      if (style) {
        ObjectUtil.assignIgnoreTargetExist(btn, style)
      }
    }

    let btnAction = btn.action;
    btn.action = () => {
      if (options.actionCancel) { //点击操作按钮时，是否关闭弹窗。
        DialogHub.closeDialog(options.dialogId, CloseReason.ACTION);
      }
      if (btnAction) {
        btnAction();
      }

      if (options.onAction) {
        if (blInput) {
          // let text = LRUCacheHelper.get<string>(`${LRUCacheHelper.PRE_KEY}${options.dialogId ?? ""}`);
          const text = (options.observedData as InputObserved)?.text ?? '';
          options.onAction(this.getDialogAction(index), options.dialogId ?? "", text);
        } else {
          options.onAction(this.getDialogAction(index), options.dialogId ?? "", "");
        }
      }
    };
    return btn;
  }

  /**
   * 获取DialogAction
   */
  protected getDialogAction(action: number) {
    if (action == 0) {
      return DialogAction.ONE;
    } else if (action == 1) {
      return DialogAction.TWO;
    } else if (action == 2) {
      return DialogAction.THREE;
    } else if (action == 3) {
      return DialogAction.FOUR;
    } else if (action == 4) {
      return DialogAction.FIVE;
    } else {
      return DialogAction.SIX;
    }
  }

  // /**
  //  * 获取状态栏的高度，单位为px。 //TODO
  //  * @returns
  //  */
  // private  getStatusBarHeight(uiContext?: common.UIAbilityContext): number {
  //   try {
  //     if (!uiContext) {
  //       uiContext = DialogHub.getUIAbilityContext();
  //     }
  //     let height = uiContext.windowStage.getMainWindowSync()
  //       .getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM)
  //       .topRect.height;
  //     if (height > 0) {
  //       return px2vp(height);
  //     }
  //     return 32;
  //   } catch (err) {
  //     return 32;
  //   }
  // }
  //
  //
  // /**
  //  * 获取底部导航条的高度，单位为vp。
  //  * @returns
  //  */
  // private getIndicatorHeight(uiContext?: common.UIAbilityContext): number {
  //   try {
  //     if (!uiContext) {
  //       uiContext = DialogHub.getUIAbilityContext();
  //     }
  //     let height = uiContext.windowStage.getMainWindowSync()
  //       .getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR)
  //       .topRect.height;
  //     if (height > 0) {
  //       return px2vp(height);
  //     }
  //     return 28;
  //   } catch (err) {
  //     return 28;
  //   }
  // }
}