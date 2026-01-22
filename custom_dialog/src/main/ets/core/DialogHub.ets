import { dialogCoreHandler } from './DialogCoreHandler';
import { ActionSheetItemOptions } from '../model/IBottomSheetOptions';
import { ButtonOptions } from '../model/system/ButtonOptions';
import { common } from '@kit.AbilityKit';
import { DialogConfig } from '../model/DialogConfig';
import { CustomContentBuilderProxy } from './proxy/CustomContentBuilderProxy';
import { ConfirmBuilderProxy } from './proxy/ConfirmBuilderProxy';
import { GuideBuilderProxy } from './proxy/GuideBuilderProxy';
import { TextPickerBuilderProxy } from './proxy/TextPickerBuilderProxy';
import { DatePickerBuilderProxy } from './proxy/DatePickerBuilderProxy';
import { TipsBuilderProxy } from './proxy/TipsBuilderProxy';
import { SelectBuilderProxy } from './proxy/SelectBuilderProxy';
import { TextInputBuilderProxy } from './proxy/TextInputBuilderProxy';
import { TextAreaBuilderProxy } from './proxy/TextAreaBuilderProxy';
import { ActionSheetBuilderProxy } from './proxy/ActionSheetBuilderProxy';
import { LoadingBuilderProxy } from './proxy/LoadingBuilderProxy';
import { LoadingProgressBuilderProxy } from './proxy/LoadingProgressBuilderProxy';
import { ToastIconBuilderProxy } from './proxy/ToastIconBuilderProxy';
import { ToastDialog } from './dialog/ToastDialog';
import { ImageDialogBuilderProxy } from './proxy/ImageDialogBuilderProxy';
import { LoadingDialog } from './dialog/LoadingDialog';
import { ILoadingOptions } from '../model/ILoadingOptions';
import { CloseReason } from '../model/base/CloseReason';

/**
 * 弹窗中心DialogHub
 *
 * @author pll
 * @create 2025-05-20
 * @modify 2025-05-30
 */
export class DialogHub {
  private static isInit = false;
  /**
   * 默认配置
   */
  static config: DialogConfig = new DialogConfig();

  /**
   * 设置默认统一样式
   * @param configs 配置
   */
  static init(configs: (config: DialogConfig) => void): void {
    if (DialogHub.isInit) {
      // 后续有监听，这边要开启，如：多端适配监听屏幕变化xs、md、lg等
      return
    }
    configs(DialogHub.config);
    DialogHub.isInit = true
    //TODO: 是否根据 xs md lg 各自保存一份DialogConfig，即：<'xs'|'md'|'lg', DialogConfig>
  }

  // /* ---------------------- 系统弹窗[Start] ------------------------ */
  /**
   * 【系统】确认弹窗（支持标题、内容、按钮、复选框）
   * @description 该弹窗自动适配 系统ConfirmDialog 和 AlertDialog(无check)
   * @returns
   */
  static getConfirm(uiContext?: UIContext): ConfirmBuilderProxy {
    return new ConfirmBuilderProxy(uiContext);
  }

  /**
   * 【系统】提示弹窗（支持设置图标、标题、内容、按钮、复选框）
   * @returns
   */
  static getTips(uiContext?: UIContext): TipsBuilderProxy {
    return new TipsBuilderProxy(uiContext);
  }

  /**
   * 【系统】单选弹窗（支持设置标题、内容、确认按钮、单选列表内容设置）
   * @returns
   */
  static getSelect(title: ResourceStr, confirm: ButtonOptions, radioContent: Array<SheetInfo>,
    uiContext?: UIContext): SelectBuilderProxy {
    return new SelectBuilderProxy(title, confirm, radioContent, uiContext)
  }

  /**
   * 【系统】显示吐司（该方法可设置样式）
   * @param options
   * @returns
   */
  static getToast(message: ResourceStr): ToastDialog {
    return new ToastDialog(message)
  }

  /**
   * 【系统】显示吐司（可在init内预设toast样式）
   * @param message 吐司内容
   */
  static showToast(message: string | Resource) {
    ToastDialog.show(message);
  }

  // 待支持popover系统弹窗

  // /* ---------------------- 系统弹窗[End] ------------------------ */

  /**
   * 吐司 + 图标
   * @description 图标与文字可垂直 或 水平排列
   * @returns
   */
  static getToastIcon(uiContext?: UIContext): ToastIconBuilderProxy {
    return new ToastIconBuilderProxy(uiContext)
  }

  /**
   * 显示单行文本输入弹框
   * @returns
   */
  static getTextInput(uiContext?: UIContext): TextInputBuilderProxy {
    return new TextInputBuilderProxy(uiContext)
  }

  /**
   * 显示多行文本输入弹框
   * @returns
   */
  static getTextArea(uiContext?: UIContext): TextAreaBuilderProxy {
    return new TextAreaBuilderProxy(uiContext)
  }

  /**
   * 显示自定义内容弹框
   * @returns
   */
  static getCustom(uiContext?: UIContext): CustomContentBuilderProxy {
    return new CustomContentBuilderProxy(uiContext);
  }

  /**
   * 显示底部操作菜单弹框
   * @param sheets 菜单项
   * @returns
   */
  static getActionSheet(sheets: Array<ActionSheetItemOptions> | Array<ResourceStr>,
    uiContext?: UIContext): ActionSheetBuilderProxy {
    return new ActionSheetBuilderProxy(sheets, uiContext);
  }

  /**
   * 文本选择 弹窗
   * @param sheets 菜单项
   * @returns
   */
  static getTextPicker(uiContext?: UIContext): TextPickerBuilderProxy {
    return new TextPickerBuilderProxy(uiContext)
  }

  /**
   * 日期选择 弹窗
   * @returns
   */
  static getDatePicker(uiContext?: UIContext): DatePickerBuilderProxy {
    return new DatePickerBuilderProxy(uiContext)
  }

  /**
   * 功能引导 弹窗（如：指定组件、指定区域 高亮显示）
   * @returns
   */
  static getGuide(uiContext?: UIContext): GuideBuilderProxy {
    return new GuideBuilderProxy(uiContext)
  }

  /**
   * 加载中弹窗
   * @returns
   */
  static getLoading(content?: string, uiContext?: UIContext): LoadingBuilderProxy {
    return new LoadingBuilderProxy(content, uiContext)
  }

  /**
   * 显示加载中弹窗
   * @param options 弹窗配置
   */
  static showLoading(options?: ILoadingOptions)

  /**
   * 显示加载中弹窗
   * @param content 内容
   * @param dialogId 弹窗id
   * @param options 加载弹窗配置
   */
  static showLoading(content?: string | Resource, dialogId?: string, options?: ILoadingOptions)

  /**
   * 显示加载中弹窗
   * @param contentOrOptions 内容或者配置
   * @param dialogId 弹窗id
   * @param options 加载弹窗配置
   */
  static showLoading(contentOrOptions?: string | Resource | ILoadingOptions, dialogId?: string,
    options?: ILoadingOptions) {
    if (typeof contentOrOptions === 'object') {
      contentOrOptions = contentOrOptions as ILoadingOptions
      LoadingDialog.showLoading(contentOrOptions.content, contentOrOptions.dialogId, contentOrOptions)
    } else {
      LoadingDialog.showLoading(contentOrOptions as string, dialogId, options)
    }
  }

  /**
   * 加载进度弹窗
   * @returns
   */
  static getLoadingProgress(uiContext?: UIContext): LoadingProgressBuilderProxy {
    return new LoadingProgressBuilderProxy(uiContext)
  }

  /**
   * 图片弹窗（支持在线图片、本地图片展示）
   * @description 在线图片支持下载后展示（也可展示时下载-弱网时将先出现遮罩后，再显示图片）
   * @returns
   */
  static getImage(imageURI: ResourceStr): ImageDialogBuilderProxy {
    return new ImageDialogBuilderProxy(imageURI)
  }

  //ImageDialogBuilderProxy
  /**
   * 当前弹窗是否显示
   * @param dialogId 目前弹框id
   */
  static isShowing(dialogId: string): boolean {
    return dialogCoreHandler.exist(dialogId);
  }

  /**
   * 关闭弹框
   * @param dialogId 目前弹框id，为空时默认最后打开的弹窗
   */
  static closeDialog(dialogId?: string, reason: CloseReason = CloseReason.CLOSE_BUTTON) {
    dialogCoreHandler.closeCustomDialog(dialogId ?? "", reason);
  }

  // /** @ComponentV2不支持 WithTheme组件
  //  * 获取深色/浅色 模式
  //  * @returns
  //  */
  // static getThemeColorMode(): ThemeColorMode {
  //   return DialogHub.config.dialogTheme.themeColorMode;
  // }
  //
  // /**
  //  * 设置深色/浅色 模式
  //  * @returns
  //  */
  // static setThemeColorMode(mode: ThemeColorMode): void {
  //   DialogHub.config.dialogTheme.themeColorMode = mode
  // }
  //

  /**
   * 获取UIAbilityContext
   * @returns
   */
  static getUIAbilityContext(): common.UIAbilityContext {
    if (DialogHub.config?.uiAbilityContext) {
      return DialogHub.config?.uiAbilityContext;
    }
    return getContext() as common.UIAbilityContext; //兜底
  }

  /**
   * 生成弹框id
   */
  static generateId() {
    return dialogCoreHandler.generateDialogId();
  }
}