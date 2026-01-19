import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { IGuideTarget, IGuideTargetComponentId } from "../../model/base/IGuideTarget";
import { IGuideCustomContentOptions, IGuideDialogOptions } from "../../model/IGuideDialogOptions";
import { IBuilderProxy } from "./IBuilderProxy";
import { GuideDialog } from "../dialog/GuideDialog";
import { ActionCallback } from "../../utils/Constraint";
import { IDialogStyle } from "../../model/style/IDialogStyle";

/**
 * 引导弹窗代理
 */
export class GuideBuilderProxy extends BaseBuilderProxy<IGuideDialogOptions, GuideDialog, IDialogStyle> implements IBuilderProxy {
  create(options: IGuideDialogOptions) {
    return new GuideDialog(options);
  }

  /**
   * 目标组件配置
   * @param targetPositionOptions Area：通过onAreaChange获取;IGuideTargetFromComponentID: 通过组件ID获取组件坐标; IGuideTarget 自定义坐标
   * @param targetBorderRadius
   * @returns
   */
  target(targetPositionOptions?: Area | IGuideTargetComponentId | IGuideTarget, targetBorderRadius?: number) {
    this.builderOptions.targetPositionOptions = targetPositionOptions
    this.builderOptions.targetBorderRadius = targetBorderRadius
    return this;
  }

  /**
   * 自定义内容
   * @param customContent
   * @returns
   */
  customContent(customContent: IGuideCustomContentOptions) {
    this.builderOptions.customContent = customContent;
    return this;
  }

  /**
   * 操作事件 （action:点击高亮=0；点击自定义内容builder=1）
   * @param action
   * @returns
   */
  onAction(action: ActionCallback) {
    this.builderOptions.onAction = action
    return this;
  }
}