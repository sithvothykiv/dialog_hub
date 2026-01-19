import { DialogHub } from "../DialogHub";
import { GuideBuilder } from "../DialogBuilder";
import { IGuideContentParams, IGuideDialogOptions } from "../../model/IGuideDialogOptions";
import { IGuideTarget, IGuideTargetComponentId } from "../../model/base/IGuideTarget";
import { componentUtils } from "@kit.ArkUI";
import { CommonDialog } from "./CommonDialog";

export class GuideDialog extends CommonDialog<IGuideDialogOptions, boolean> {
  protected ignoreDefaultSize: boolean = false

  protected initOptions(options: IGuideDialogOptions): IGuideDialogOptions | undefined {
    return this.initGuideDefault(options)
  }

  protected getBuilder(): WrappedBuilder<[IGuideDialogOptions]> {
    return wrapBuilder(GuideBuilder)
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * 引导弹窗 初始设置
   * @param options
   */
  private initGuideDefault(options: IGuideDialogOptions): IGuideDialogOptions | undefined {

    options._dialogType = 'guide'
    options.actionCancel =
      options.actionCancel ?? DialogHub.config.actionCancel; //点击操作按钮时，是否关闭弹窗。false表示不关闭弹窗。默认值：true。
    options.transitionType = options.transitionType ?? NavigationSystemTransitionType.FADE
    if (options.onWillDismiss || DialogHub.config.onWillDismiss) {
      options.onWillDismiss = options.onWillDismiss ?? DialogHub.config.onWillDismiss; //交互式关闭回调函数。
    }
    if (options.onDidDisappear || DialogHub.config.onDidDisappear) {
      options.onDidDisappear = options.onDidDisappear ?? DialogHub.config.onDidDisappear; //弹窗消失时的事件回调。
    }

    let isNeedHideMask: boolean = false
    if ((options.targetPositionOptions as Area)?.globalPosition) {
      isNeedHideMask = true
      options.targetPositionOptions = options.targetPositionOptions as Area
      options.targetPositionOptions = {
        targetAreaWidth: options.targetPositionOptions.width as number ?? 0,
        targetAreaHeight: options.targetPositionOptions.height as number ?? 0,
        targetAreaX: options.targetPositionOptions.globalPosition.x as number ?? 0,
        targetAreaY: options.targetPositionOptions.globalPosition.y as number ?? 0,
      }
    } else if ((options.targetPositionOptions as IGuideTargetComponentId)?.id) {
      isNeedHideMask = true
      const result = this.setFromComponentID(options)
      if (!result) {
        console.error('【dialog】guide id找不到组件 setFromComponentID error')
        return undefined
      }
      options.targetPositionOptions = result
    } else if ((options.targetPositionOptions as IGuideTarget)?.targetAreaWidth) {
      isNeedHideMask = true
      options.targetPositionOptions = options.targetPositionOptions as IGuideTarget
    }

    if (options.customContent) {
      if (!options.customContent?.contentParams) {
        options.customContent.contentParams = {} as IGuideContentParams
      }
      options.customContent.contentParams.targetPosition = options.targetPositionOptions as IGuideTarget
    }

    if (isNeedHideMask) {
      options.isHideMask = true
      options.guidMaskColor = options.maskColor
      options.maskColor = Color.Transparent
    }

    // if (!options.canvasContext) {
    //   const settings: RenderingContextSettings = new RenderingContextSettings(true);
    //   const context: CanvasRenderingContext2D = new CanvasRenderingContext2D(settings);
    //   options.canvasContext = context
    // }
    return options
  }

  private setFromComponentID(options: IGuideDialogOptions): IGuideTarget | undefined {
    options.targetPositionOptions = options.targetPositionOptions as IGuideTargetComponentId
    const target = componentUtils.getRectangleById(options.targetPositionOptions.id)
    if (!target) {
      return
    }

    if (!(target.size.width > 0 && target.size.height > 0)) {
      return
    }

    if (!(target.windowOffset.x >= 0 && target.windowOffset.y >= 0)) {
      return
    }

    const w = px2vp(target.size.width)
    const h = px2vp(target.size.height)
    const x = px2vp(target.windowOffset.x + (options.targetPositionOptions.targetAreaXOffset ?? 0))
    const y = px2vp(target.windowOffset.y) + (options.targetPositionOptions.targetAreaYOffset ?? 0)
    return {
      targetAreaWidth: w,
      targetAreaHeight: h,
      targetAreaX: x,
      targetAreaY: y,
    }
  }
}