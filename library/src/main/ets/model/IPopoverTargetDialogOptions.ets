import { IBaseDialogOptions } from "./base/IBaseDialogOptions";
import { IGuideCustomContentOptions } from "./IGuideDialogOptions";

/**
 * 目标组件旁弹窗参数配置 TODO： 待实现
 */
export interface IPopoverTargetDialogOptions extends IBaseDialogOptions {

  /**
   * 目标组件id
   */
  componentId: string;

  /**
   * 点击区域是否自动关闭
   * @default 默认值：true。
   */
  actionCancel?: boolean;

  /**
   * 位于目标组件位置（可选目标下发、左侧、右侧等）
   * @default 默认为目标组件下方 Placement.Bottom
   */
  placement?: Placement;

  /**
   * 用于目标区域旁边、底部，创建自定义builder（如：引导文本、图片）
   *
   * TODO: 待确认使用customBuilder，还是直接整个弹窗（如：自定义内容、确认弹窗等等？）
   *
   */
  customContent?: IGuideCustomContentOptions;
}

