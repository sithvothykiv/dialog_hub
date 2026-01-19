import { BaseBuilderProxy } from "./BaseBuilderProxy";
import { IBuilderProxy } from "./IBuilderProxy";
import { IToastIconOptions, IToastIconStyle } from "../../model/IToastIconOptions";
import { ToastIconDialog } from "../dialog/ToastIconDialog";
import { Orientation } from "../../utils/Constraint";

/**
 * 吐司带图标 弹窗代理
 */
export class ToastIconBuilderProxy extends BaseBuilderProxy<IToastIconOptions, ToastIconDialog,IToastIconStyle> implements IBuilderProxy {
  create(options: IToastIconOptions) {
    return new ToastIconDialog(options)
  }

  /**
   * 提示内容（可选）
   * @description 支持字符串或Resource
   */
  message(message: ResourceStr) {
    this.builderOptions.message = message
    return this
  }

  /**
   * 显示时长
   * @param duration 默认：2000ms
   * @returns
   */
  duration(duration: number) {
    this.builderOptions.duration = duration
    return this
  }

  /**
   * 吐司图标与文本排列方向
   * @param orientation
   * @returns
   */
  orientation(orientation: Orientation) {
    this.builderOptions.orientation = orientation
    return this
  }

  /**
   * 展示的图片资源
   * @param icon 支持ResourceStr或PixelMap对象
   * @param iconSize 图片尺寸 默认：{ width: 64vp, height: 64vp }
   * @returns
   */
  icon(icon: ResourceStr | PixelMap, iconSize?: SizeOptions) {
    this.builderOptions.icon = icon
    this.builderOptions.iconSize = iconSize
    return this
  }
}