import {
  CustomContentDialog,
  TipsDialog,
  SelectDialog,
  ConfirmDialog,
  AlertDialog
} from '@kit.ArkUI'; //LoadingDialog, PopoverDialog, AlertDialog

// views
import { TextInputDialogView } from '../component/TextInputDialogView'
import { TextAreaDialogView } from '../component/TextAreaDialogView'
import { ActionSheetDialogView } from '../component/ActionSheetDialogView'
import { TextPickerDialogView } from '../component/TextPickerDialogView'
import { DatePickerDialogView } from '../component/DatePickerDialogView'
import { LoadingProgressView } from '../component/LoadingProgressView'
import { LoadingView } from '../component/LoadingView'
import { GuideDialogView } from '../component/GuideDialogView'
import { ToastIconView } from '../component/ToastIconView'
import { CustomContentAndButtonView } from '../component/CustomContentAndButtonView'

//options
import { ITextInputOptions } from '../model/ITextInputOptions'
import { ITextAreaOptions } from '../model/ITextAreaOptions'
import { IBottomSheetOptions } from '../model/IBottomSheetOptions'
import { ITextPickerOptions } from '../model/ITextPickerOptions'
import { IDateTimePickerOptions } from '../model/IDateTimePickerOptions'
import { ILoadingOptions } from '../model/ILoadingOptions'
import { IToastIconOptions } from '../model/IToastIconOptions'
import { IGuideDialogOptions } from '../model/IGuideDialogOptions'
import { ILoadingProgressOptions } from '../model/ILoadingProgressOptions'
import { ICustomContentOptions } from '../model/ICustomContentOptions'
import { CustomButtonOptions } from '../model/CustomButtonOptions'
import { ITipsDialogOptions } from '../model/system/ITipsDialogOptions'
import { ISelectDialogOptions } from '../model/system/ISelectDialogOptions'
import { IConfirmDialogOptions } from '../model/system/IConfirmDialogOptions'
import { IAlertDialogOptions } from '../model/system/IAlertDialogOptions';
import { IImageDialogOptions } from '../model/IImageDialogOptions';
import { ImageDialogView } from '../component/ImageDialogView';
import { AttachType, IPresetAttachImage } from '../model/attach/PresetAttachHelper';
import { NumberCallback } from '../utils/Constraint';
import { IBaseDialogOptions } from '../model/base/IBaseDialogOptions';
import { BaseView } from '../component/BaseView';

@Builder
export function BaseDialogBuilder(options: IBaseDialogOptions) {
  BaseView({ options })
}

/**
 * 挂件
 */
@Builder
export function DialogAttachBuilder(dialogId: string, w: Length, h: Length,
  attaches: AttachType[],
  attachAction?: NumberCallback,) {
  RelativeContainer() {
    ForEach(attaches, (item: IPresetAttachImage, index) => {
      if (item) {
        Column() {
          Image(item.image)
            .width(item.width)
            .height(item.height)
            .draggable(false)
        }
        .markAnchor(item.markAnchor)
        .margin(item.margin)
        .padding(item.padding)
        .alignRules(item.alignRules)
        .responseRegion({
          width: '200%',
          height: '200%',
          x: '-50%',
          y: '-50%',
        })
        .onClick(() => {
          attachAction?.(index, dialogId ?? '')
        })
      }
    })
  }
  .width(w)
  .height(h)
  .hitTestBehavior(HitTestMode.Transparent)
}


/**
 * 【系统】ConfirmDialog 确认弹窗
 * @param options
 */
@Builder
export function ConfirmDialogBuilder(options: IConfirmDialogOptions | IAlertDialogOptions) {
  if ((options as IConfirmDialogOptions).checkTips || (options as IConfirmDialogOptions).isChecked !== undefined ||
    (options as IConfirmDialogOptions).onCheckedChange !== undefined) {
    ConfirmDialog(options as ESObject)
      .height(options.style?.height)
      .width(options.style?.width)
      .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
      .backgroundColor(options.style?.backgroundColor)
      .backgroundBlurStyle(options.style?.backgroundBlurStyle)
      .border(options.style?.border)
      .borderRadius(options.style?.borderRadius)
      .markAnchor(options.markAnchor)
      .padding(options?.style?.padding)
      .onClick(() => {
      })
      .clip(true)
  } else {
    AlertDialog(options as ESObject)
      .height(options.style?.height)
      .width(options.style?.width)
      .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
      .backgroundColor(options.style?.backgroundColor)
      .backgroundBlurStyle(options.style?.backgroundBlurStyle)
      .border(options.style?.border)
      .borderRadius(options.style?.borderRadius)
      .markAnchor(options.markAnchor)
      .padding(options?.style?.padding)
      .onClick(() => {
      })
      .clip(true)
  }

}

// /**  后续支持，目前，这个二次封装有点麻烦
//  * 系统PopoverDialog 跟手弹窗
//  * @param options
//  * @description 在点击区域弹窗，点击区域外弹窗消失
//  */
// @Builder
// export function PopoverDialogBuilder(options: IPopoverDialogOptions) {
//   PopoverDialog(options as ESObject)
//     .height(options.style?.height)
//     .width(options.style?.width)
//     .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
//     .backgroundColor(options.style?.backgroundColor)
//     .backgroundBlurStyle(options.style?.backgroundBlurStyle)
//     .border(options.style?.border)
//     .borderRadius(options.style?.borderRadius)
//     .markAnchor(options.markAnchor)
//     .onClick(() => {
//     })
//     .clip(true)
// }

/**
 * 【系统】TipsDialog弹窗
 * @param options
 */
@Builder
export function TipsDialogBuilder(options: ITipsDialogOptions) {
  TipsDialog(options as ESObject)
    .height(options.style?.height)
    .width(options.style?.width)
    .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
    .backgroundColor(options.style?.backgroundColor)
    .backgroundBlurStyle(options.style?.backgroundBlurStyle)
    .border(options.style?.border)
    .borderRadius(options.style?.borderRadius)
    .padding(options?.style?.padding)
    .onClick(() => {
    })
    .clip(true)
}

/**
 * 【系统】SelectDialog弹窗
 * @param options
 */
@Builder
export function SelectDialogBuilder(options: ISelectDialogOptions) {
  SelectDialog(options as ESObject)
    .height(options.style?.height)
    .width(options.style?.width)
    .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
    .backgroundColor(options.style?.backgroundColor)
    .backgroundBlurStyle(options.style?.backgroundBlurStyle)
    .border(options.style?.border)
    .borderRadius(options.style?.borderRadius)
    .padding(options?.style?.padding)
    .onClick(() => {
    })
    .clip(true)
}

/**
 * 自定义内容弹框builder
 * 不设置自定义样式（如：标题、按钮时）将直接使用系统组件CustomContentDialog
 */
@Builder
export function CustomContentDialogBuilder(options: ICustomContentOptions) {
  if (options.buttons?.[0] instanceof CustomButtonOptions
    || options.buttons?.[0] && (options.buttons?.[0] as CustomButtonOptions)?.customStyleId
    || options.style?.customHeader //自定义标题栏
    || options.attaches?.length
    || !options.contentBuilder //未设置自定义内容builder会导致CustomContentDialog崩溃
    || options.contentBuilder instanceof WrappedBuilder
    || options.alignment !== DialogAlignment.Center
  ) {
    CustomContentAndButtonView({ options })
  } else {
    //【系统】
    CustomContentDialog(options as ESObject)
      .height(options.style?.height)
      .width(options.style?.width)
      .constraintSize({ maxWidth: options.style?.maxWidth, maxHeight: options.style?.maxHeight })
      .backgroundColor(options.style?.backgroundColor)
      .backgroundBlurStyle(options.style?.backgroundBlurStyle)
      .border(options.style?.border)
      .borderRadius(options.style?.borderRadius)
      .backgroundImage(options.backgroundImage)
      .backgroundImageSize(options.backgroundImage ? (options.backgroundImageSize ?? ImageSize.FILL) :
        undefined)
      .padding(options?.style?.padding)
      .clip(true)
  }
}

/**
 * 文本输入弹窗view （内部使用系统自定义内容弹窗）
 * @param options
 */
@Builder
export function TextInputDialogBuilder(options: ITextInputOptions) {
  TextInputDialogView({ options: options });
}

/**
 * TextArea文本输入弹窗view （内部使用系统自定义内容弹窗）
 * @param options
 */
@Builder
export function TextAreaDialogBuilder(options: ITextAreaOptions) {
  TextAreaDialogView({ options: options });
}

// /**
//  * 底部滑出菜单弹窗view
//  * @param options
//  */
// @Builder
// export function BottomSheetDialogBuilder(options: IBottomSheetOptions) {
//   BottomSheetDialogView({ options: options });
// }

/**
 * 菜单弹窗view
 * @param options
 */
@Builder
export function ActionSheetDialogBuilder(options: IBottomSheetOptions) {
  ActionSheetDialogView({ options: options });
}

/**
 * TextPicker文本选择器弹窗view
 * @param options
 */
@Builder
export function TextPickerDialogBuilder(options: ITextPickerOptions) {
  TextPickerDialogView({ options: options })
}

/**
 * DatePicker日期选择器弹窗view
 * @param options
 */
@Builder
export function DatePickerDialogBuilder(options: IDateTimePickerOptions) {
  DatePickerDialogView({ options: options })
}

/**
 * Loading加载中弹窗view
 */
@Builder
export function LoadingBuilder(options: ILoadingOptions) { //, observedData: LoadingObserved
  LoadingView({ options: options });
}

/**
 * LoadingProgress加载进度弹窗view
 */
@Builder
export function LoadingProgressBuilder(options: ILoadingProgressOptions) { //, observedData: LoadingProgressObserved
  LoadingProgressView({ options: options });
}

/**
 * Toast带图标弹窗view
 */
@Builder
export function ToastIconBuilder(options: IToastIconOptions) {
  ToastIconView({ options: options });
}

/**
 * Guide功能引导弹窗view
 */
@Builder
export function GuideBuilder(options: IGuideDialogOptions) {
  GuideDialogView({ options: options });
}

/**
 * 水平布局 弹窗按钮
 * @param confirmBtn
 * @param cancelBtn
 */
@Builder
export function ImageDialogBuilder(options: IImageDialogOptions) {
  ImageDialogView({ options: options })
}