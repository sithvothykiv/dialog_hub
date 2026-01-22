import { ActionCallback } from "../utils/Constraint";
import { IBaseContentOptions } from "./system/IBaseContentOptions";
import { IBaseDialogOptions } from "./base/IBaseDialogOptions";
import { IGuideTarget, IGuideTargetComponentId } from "./base/IGuideTarget"

/**
 * 引导弹窗参数配置
 */
export interface IGuideDialogOptions extends IBaseDialogOptions {
  // /**
  //  * 目标引导区域点击事件（不传则：actionCancel为true时【默认true】，点击任意区域直接关闭）
  //  */
  // onAction?: ActionCallback;

  /**
   * 点击区域是否自动关闭
   * @default 默认值：true。
   */
  actionCancel?: boolean;
  guidMaskColor?: ResourceColor;

  /**
   * 目标组件配置
   * @Area：通过 onAreaChange 获取
   * @IGuideTargetFromComponentID: 通过组件ID 获取组件坐标
   * @IGuideTarget 自定义坐标
   */
  targetPositionOptions?: Area | IGuideTargetComponentId | IGuideTarget;

  // /**
  //  * 无需设置（组件内通过Area | IGuideTargetFromComponentID 获取区域信息）
  //  */
  // _resultTargetPositionOptions?: IGuideTarget;

  /**
   * 目标区域圆角，单位vp
   */
  targetBorderRadius?: number;

  /**
   * 用于引导区域旁边、底部，创建自定义builder（如：引导文本、图片）
   */
  customContent?: IGuideCustomContentOptions;
}

export interface IGuideCustomContentOptions {
  /**
   * 引导自定义内容（默认位于引导区域下方）、支持自定义内容或图片资源
   */
  contentBuilder?: WrappedBuilder<[IGuideContentParams]> | IBaseContentOptions | ResourceStr;

  /**
   * 自定义引导内容参数（可自定义参数customData, 默认包含引导区域信息targetPosition，如宽高、坐标）
   */
  contentParams?: IGuideContentParams
  /**
   * 自定义引导内容位置，为空时，默认目标镂空区域下方
   */
  contentPosition?: Position | Edges
  /**
   * 自定义引导内容绘制宽度（可空时，宽度默认不限制）
   */
  contentWidth?: Length
  /**
   * 自定义引导内容绘制高度（可空时，宽度默认不限制）
   */
  contentHeight?: Length
}

export interface IGuideContentParams {
  targetPosition?: IGuideTarget
  customData?: ESObject
}