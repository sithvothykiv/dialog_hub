import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { ActionSheetItemOptions, BottomActionSheetStyle, IBottomSheetOptions } from "../../model/IBottomSheetOptions";
import { IBuilderProxy } from "./IBuilderProxy";
import { ActionSheetDialog } from "../dialog/ActionSheetDialog";
import { ActionCallback } from "../../utils/Constraint";
import { IBottomActionSheetDialogStyle } from "../../model/style/IBottomActionSheetDialogStyle";

export class ActionSheetBuilderProxy extends BaseBuilderProxy<IBottomSheetOptions, ActionSheetDialog, IBottomActionSheetDialogStyle> implements IBuilderProxy {
  constructor(sheets: Array<ActionSheetItemOptions> | Array<ResourceStr>, uiContext?: UIContext) {
    super(uiContext)
    this.builderOptions.sheets = sheets
  }

  create(options: IBottomSheetOptions) {
    return new ActionSheetDialog(options);
  }

  /**
   * 弹窗标题
   * @param title
   * @returns
   */
  title(title: ResourceStr) {
    this.builderOptions.title = title
    return this
  }

  cancelText(cancelText: ResourceStr) {
    this.builderOptions.cancelText = cancelText;
    return this;
  }

  /**
   * 点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。
   * @default 默认值：true。
   * @param actionCancel 默认值：true。
   * @returns
   */
  actionCancel(actionCancel: boolean) {
    this.builderOptions.actionCancel = actionCancel;
    return this;
  }

  /**
   * 底部取消按钮是否 分离样式，默认true。否则连接
   * @param isSeparateBottom 默认true-分离
   * @returns
   */
  isSeparateBottom(isSeparateBottom: boolean) {
    if (!this.builderOptions.style) {
      this.builderOptions.style = new BottomActionSheetStyle()
    }
    this.builderOptions.style.isSeparateBottom = isSeparateBottom
    return this
  }

  isFullWidth(isFullWidth: boolean){
    if(isFullWidth){
      if (!this.builderOptions.style) {
        this.builderOptions.style = new BottomActionSheetStyle()
      }
      this.builderOptions.style.width = '100%'
      this.builderOptions.style.maxWidth = '100%'
    }
    return this
  }

  onAction(action: ActionCallback) {
    this.builderOptions.onAction = action
    return this;
  }
}