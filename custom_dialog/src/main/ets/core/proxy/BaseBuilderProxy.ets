import { PresetAttach } from "../../model/attach/PresetAttach";
import { AttachType, IPresetAttachImage } from "../../model/attach/PresetAttachHelper";
import { CloseReason } from "../../model/base/CloseReason";
import { IBaseDialogOptions, IDialogBehavior } from "../../model/base/IBaseDialogOptions";
import { IDialog } from "../../model/base/IDialog";
import { IObservedData } from "../../model/observe/IObservedData";
import { IDialogStyle } from "../../model/style/IDialogStyle";
import { GenericOnAction, NumberCallback } from "../../utils/Constraint";
import { ObjectUtil } from "../../utils/ObjectUtil";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { DialogHub } from "../DialogHub";
import { IBuilderProxy } from "./IBuilderProxy";

export abstract class BaseBuilderProxy<T extends IBaseDialogOptions, D extends IDialog, S extends IDialogStyle> implements IBuilderProxy {
  protected uiContext?: UIContext;
  protected builderOptions: T;

  constructor(uiContext?: UIContext) {
    this.uiContext = uiContext;
    this.builderOptions = {} as ESObject
  }

  /**
   * 创建弹窗
   * @param options
   * @returns
   */
  abstract create(options: IBaseDialogOptions): D

  /**
   * 构建弹窗 可设置全部弹窗样式
   * @param allOptions
   * @returns
   */
  build(allOptions?: T): D {
    let options = this.builderOptions as T
    if (allOptions) {
      options = ObjectUtil.assignIgnoreTargetExist(allOptions, this.builderOptions) as T
      if (!options.uiContext && this.uiContext) {
        options.uiContext = this.uiContext
      }
    }

    return this.create(options);
  }

  /**
   * 获取弹窗配置builderOptions
   * @returns
   */
  getOptions() {
    return this.builderOptions
  }

  // baseOptions(dialogBase: IDialogBehavior) {
  //   ObjectUtil.assign(this.builderOptions, dialogBase)
  //   return this;
  // }

  /**
   * 设置弹窗ID 标识弹窗唯一
   * @param dialogId
   * @returns
   */
  dialogId(dialogId: string) {
    this.builderOptions.dialogId = dialogId
    return this;
  }

  /**
   * 弹窗样式
   * @param style
   * @returns
   */
  style(style: S) {
    if (this.builderOptions.style) {
      ObjectUtil.assign(this.builderOptions.style, style)
    } else {
      this.builderOptions.style = style;
    }
    return this;
  }

  /**
   * 观察的数据(支持弹窗数据实时变更)
   * @description 即经过@ObservedV2修饰过的实例
   */
  observedData(observedData: IObservedData) {
    this.builderOptions.observedData = observedData;
    return this;
  }

  /**
   * 弹窗滑出方向
   * @description 默认为true
   * @param autoCancel
   * @returns
   */
  alignment(alignment: DialogAlignment) {
    this.builderOptions.alignment = alignment;
    return this;
  }

  /**
   * 是否自动取消
   * @description 默认为true
   * @param autoCancel
   * @returns
   */
  autoCancel(autoCancel: boolean) {
    this.builderOptions.autoCancel = autoCancel;
    return this;
  }

  /**
   * 点击操作时，是否自动取消
   * @description 默认为true
   * @param autoCancel
   * @returns
   */
  actionCancel(actionCancel: boolean) {
    this.builderOptions.actionCancel = actionCancel;
    return this;
  }

  /**
   * 弹窗背景遮罩颜色
   * @param maskColor 不设置获取config默认
   * @returns
   */
  maskColor(maskColor: ResourceColor) {
    this.builderOptions.maskColor = maskColor;
    return this;
  }

  /**
   * 弹窗挂件（可选） （类型为PresetAttach枚举时，使用预设的挂件；IPresetAttachImage时，为自定义挂件）
   * @description 目前预设挂件：1. 弹窗内部关闭按钮，如右上角；2. 弹窗外关闭按钮，如弹窗底部中间
   * @description1 可自定义挂件，继承IPresetAttachImage接口即可
   * @param attaches 弹窗挂件
   * @param attachAction 挂件点击回调 @NumberCallback (index:number)=>void （index为attaches数组顺序）
   */
  attaches(attaches: AttachType[], attachAction?: NumberCallback) {
    this.builderOptions.attaches = attaches;
    this.builderOptions.attachAction = attachAction;

    return this;
  }

  maskRect(maskRect: Rectangle) {
    this.builderOptions.maskRect = maskRect;
    return this;
  }

  offset(offset: Offset) {
    this.builderOptions.offset = offset;
    return this;
  }

  showInSubWindow(showInSubWindow: boolean) {
    this.builderOptions.showInSubWindow = showInSubWindow;
    return this;
  }

  isModal(isModal: boolean) {
    this.builderOptions.isModal = isModal;
    return this;
  }

  transition(transition: TransitionEffect) {
    this.builderOptions.transition = transition;
    return this;
  }

  enableHoverMode(enableHoverMode: boolean) {
    this.builderOptions.enableHoverMode = enableHoverMode;
    return this;
  }

  hoverModeArea(hoverModeAreaType: HoverModeAreaType) {
    this.builderOptions.hoverModeArea = hoverModeAreaType;
    return this;
  }

  keyboardAvoidDistance(keyboardAvoidDistance: LengthMetrics) {
    this.builderOptions.keyboardAvoidDistance = keyboardAvoidDistance;
    return this;
  }

  levelMode(levelMode: LevelMode) {
    this.builderOptions.levelMode = levelMode;
    return this;
  }

  levelUniqueId(levelUniqueId: number) {
    this.builderOptions.levelUniqueId = levelUniqueId;
    return this;
  }

  immersiveMode(immersiveMode: ImmersiveMode) {
    this.builderOptions.immersiveMode = immersiveMode;
    return this;
  }

  levelOrder(levelOrder: LevelOrder) {
    this.builderOptions.levelOrder = levelOrder;
    return this
  }

  // 后续看是否直接设置关闭
  // setInsiderTopClose(onClose?:  VoidCallback){
  //   if(this.builderOptions.attaches?.length){
  //     this.builderOptions.attaches.push(PresetAttach.insideTopRightClose)
  //   }else{
  //     this.builderOptions.attaches = [PresetAttach.insideTopRightClose]
  //   }
  //   this.builderOptions.attachAction = attachAction;
  // }

  /**
   * 弹窗消失时回调
   * @param action
   */
  onDidDisappear(action: (reason?: CloseReason) => void) {
    this.builderOptions.onDidDisappear = action
    return this
  }

  /**
   * 弹窗显示时回调
   * @param action
   */
  onDidAppear(action: () => void) {
    this.builderOptions.onDidAppear = action
    return this
  }

  /**
   * 弹窗显示前回调
   * @param action
   */
  onWillAppear(action: () => void) {
    this.builderOptions.onWillAppear = action
    return this
  }

  /**
   * 弹窗消失前回调【目前暂且支持】
   * @param action
   */
  onWillDisappear(action?: () => void) {
    this.builderOptions.onWillDisappear = action
    return this
  }

  /**
   * 弹窗关闭前的回调函数
   * @param action
   */
  onWillDismiss(action?: (reasonAction: DismissDialogAction) => void) {
    this.builderOptions.onWillDismiss = action
    return this
  }

  /**
   * 添加、覆盖字段到弹窗内置observedData中，用于弹窗数据实时变更
   */
  assignToObservedData(newObj: object) {
    if (!newObj || !this.builderOptions.observedData) {
      return
    }
    ObjectUtil.assign(this.builderOptions.observedData, newObj)
  }

  // observedDataBuilded(targetObj:object){
  //   if (!targetObj || !this.builderOptions.observedData) {
  //     return
  //   }
  //
  // }
}