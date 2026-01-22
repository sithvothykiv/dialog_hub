import { DialogHub } from "../DialogHub";
import { dialogCoreHandler } from "../DialogCoreHandler";
import { IToastOptions } from "../../model/IToastOptions";
import { promptAction } from "@kit.ArkUI";
import { SysUtil } from "../../utils/SysUtil";
import { ObjectUtil } from "../../utils/ObjectUtil";

export class ToastDialog {
  protected builderOptions: IToastOptions;

  constructor(message: ResourceStr) {
    this.builderOptions = {} as IToastOptions;
    this.builderOptions.message = message
    ToastDialog.initToastDefault(this.builderOptions)
  }

  build(allOptions?: IToastOptions) {
    ObjectUtil.assign(this.builderOptions, allOptions) as IToastOptions
    return this
  }

  // /**
  //  * 提示内容（可选）
  //  * @description 支持字符串或Resource
  //  */
  // setMessage(message: ResourceStr) {
  //   this.builderOptions.message = message
  //   return this
  // }

  // setDuration(duration: number) {
  //   this.builderOptions.duration = duration
  //   return this
  // }

  public show(): boolean {
    dialogCoreHandler.showToast(this.builderOptions);
    return true
  }

  public static show(message: string | Resource, options?: IToastOptions) {
    options = options ?? {} as IToastOptions;
    options.message = message;
    options.duration = options.duration ?? DialogHub.config.toastSpecifyOptions.style.duration;
    ToastDialog.initToastDefault(options);
    dialogCoreHandler.showToast(options);
  }

  /*-------------------------  保护、私有方法 protected | private methods -------------------------*/
  /**
   * 初始化ToastOptions参数
   * @param options
   */
  private static initToastDefault(options: IToastOptions) {
    // options.uiContext = options.uiContext ?? DialogHub.getMainUIContext();
    if (options.textColor || DialogHub.config.toastSpecifyOptions.style.fontColor) {
      options.textColor = options.textColor ?? DialogHub.config.toastSpecifyOptions.style.fontColor; //文字颜色。
    }
    if (options.backgroundColor || DialogHub.config.toastSpecifyOptions.style.backgroundColor) {
      options.backgroundColor =
        options.backgroundColor ?? DialogHub.config.toastSpecifyOptions.style.backgroundColor; //背景颜色，建议八位色值前两位为透明度。
    }
    options.backgroundBlurStyle = options.backgroundBlurStyle ??
    BlurStyle.NONE; //文本提示框背板模糊材质。默认值：BlurStyle.COMPONENT_ULTRA_THICK。说明：设置为BlurStyle.NONE即可关闭背景虚化。当设置了backgroundBlurStyle为非NONE值时，则不要设置backgroundColor，否则颜色显示将不符合预期效果。。
    options.shadow = options.shadow ?? ShadowStyle.OUTER_DEFAULT_MD; //文本提示框背板阴影。默认值：ShadowStyle.OUTER_DEFAULT_MD
    options.showMode =
      options.showMode ?? promptAction.ToastShowMode.DEFAULT; //设置弹窗是否显示在应用之上。默认值：ToastShowMode.DEFAULT，默认显示在应用内。
    options.bottom = options.bottom ??
      "80vp"; //设置弹窗底部边框距离导航条的高度，ToastShowMode.TOP_MOST模式下，软键盘拉起时，如果bottom值过小，toast要被软键盘遮挡时，会自动避让至距离软键盘80vp处。ToastShowMode.DEFAULT模式下，软键盘拉起时，会上移软键盘的高度。默认值：80vp。说明：当底部没有导航条时，bottom为设置弹窗底部边框距离窗口底部的高度。设置对齐方式alignment后，bottom不生效。
    options.offset =
      options.offset ?? { dx: 0, dy: 0 }; //在对齐方式上的偏移。默认值：{ dx: 0, dy: 0 }，默认没有偏移。说明： 只支持设置px类型的数值，如需设置vp，可以将vp改成px传入。
    if (DialogHub.config.toastSpecifyOptions.style.alignment) {
      options.alignment = options.alignment ?? DialogHub.config.toastSpecifyOptions.style.alignment; //对齐方式。
    } else {
      options.alignment =
        options.alignment ?? SysUtil.getAlignment(DialogHub.config.alignment); //对齐方式。默认值：undefined，默认底部偏上位置。
    }
  }
}