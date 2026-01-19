import { DialogHub, IGuideContentParams, IGuideTarget } from "@pll/dialog_hub"

@Builder
function buildGuideImage(data?: object) {
  Image($r("app.media.guide_tip_demo"))
    .width(270)
    .height(145)
    .draggable(false)
    .position({ x: 50, y: 300 })
}

@Builder
export function buildGuideDemoContent(options: IGuideContentParams) {
  Column() {
    Image($r("app.media.guide_tip_demo"))
      .width(270)
      .height(145)
      .draggable(false)
      .markAnchor({
        x: (55 - ((options?.targetPosition?.targetAreaWidth ?? 0) / 2 - 19)) -
          ((options?.targetPosition?.targetAreaX ?? 0) ?? 0),
        y: -8
      }) //55-手指距离下面对话框左边的距离；19为手指的一半

    Column() {
      Text(`⬆️这是新功能引导\n采用WrappedBuilder\nw:${options.targetPosition!.targetAreaWidth},h:${options.targetPosition!.targetAreaHeight}\n点我也可以关闭`)
        .fontSize(16)
        .padding(5)
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .height(120)
    .width(220)
    .margin({ top: 20, left: 20 })
    .borderRadius(20)
    .backgroundColor(Color.White)
  }
  .onClick(() => {
    DialogHub.closeDialog('guide1')
  })
}

/**
 * 全局引导
 */
export class GuideDemoContentBuilder {
  private static _WrappedBuilder?: WrappedBuilder<[IGuideContentParams]> = undefined;

  static getBuilder() {
    if (!GuideDemoContentBuilder._WrappedBuilder) {
      GuideDemoContentBuilder._WrappedBuilder = wrapBuilder(buildGuideDemoContent)
    }
    return GuideDemoContentBuilder._WrappedBuilder
  }
}


/**
 * 全局引导
 */
export class GuideImageDemoContentBuilder {
  private static _WrappedBuilder?: WrappedBuilder<[]> = undefined;

  static getBuilder() {
    if (!GuideImageDemoContentBuilder._WrappedBuilder) {
      GuideImageDemoContentBuilder._WrappedBuilder = wrapBuilder(buildGuideImage)
    }
    return GuideImageDemoContentBuilder._WrappedBuilder
  }
}


@Builder
export function buildHistory(options: IGuideContentParams) {
  Column() {
    Stack() {
      Column() {
        Text(`History`)
          .fontSize(16)
          .padding(5)
          .fontWeight(700)
          .fontColor(Color.White)

        Text(`Get list of your Check IMEIs here`)
          .fontSize(12)
          .padding(5)
          .fontWeight(400)
          .fontColor(Color.White)
      }
      .padding(8)
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)
      .height(120)
      .width('100%')
      .borderRadius(20)
      .backgroundColor('#1E4076')

      // Close Button - Top Right Corner
      Row() {
        Image($r('sys.media.ohos_ic_public_close'))
          .width(16)
          .height(16)
          .fillColor(Color.Red)
      }
      .width(28)
      .height(28)
      .borderRadius(14) // Half of width/height = perfect circle
      .backgroundColor(Color.White)
      .justifyContent(FlexAlign.Center)
      .alignItems(VerticalAlign.Center)
      .position({ x: '92%', y: 0 }) // Adjust positioning
      .onClick(() => {
        DialogHub.closeDialog();
        console.log('Close button clicked')
      })
    }
    .width('100%')
    .alignSelf(ItemAlign.Center)
    .margin({ top: 20, left: 20, right: 20 })
  }
  .offset({ x: 0, y: 220 })
  .padding({ left: 20, right: 20 })
}

export class HistoryContentBuilder {
  private static _WrappedBuilder?: WrappedBuilder<[IGuideContentParams]> = undefined;

  static getBuilder() {
    if (!HistoryContentBuilder._WrappedBuilder) {
      HistoryContentBuilder._WrappedBuilder = wrapBuilder(buildHistory)
    }
    return HistoryContentBuilder._WrappedBuilder
  }
}