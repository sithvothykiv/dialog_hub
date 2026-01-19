import { DialogHub } from "@pll/dialog_hub";
import { ObservedV2Data } from "../../Index";

/**
 * 全局引导
 */
export class CustomContentDemoContentBuilder {
  private static _WrappedBuilder?: WrappedBuilder<[]> = undefined;

  static getBuilder() {
    if (!CustomContentDemoContentBuilder._WrappedBuilder) {
      CustomContentDemoContentBuilder._WrappedBuilder = wrapBuilder(buildCustomContent)
    }
    return CustomContentDemoContentBuilder._WrappedBuilder
  }
}

@Builder
function buildCustomContent(observeData?: ObservedV2Data) {
  Column() {

    Image($r('sys.media.textformat_size_square_fill')).width('130vp').height('130vp')

    Text('点击我关闭').margin({ top: 10 })//flag:' + (observeData?.flag ?? '')
  }
  .onClick(() => {
    DialogHub.closeDialog()
  })
}