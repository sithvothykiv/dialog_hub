import { CustomContentDialog } from '@kit.ArkUI';
import { IBaseContentOptions } from '../model/system/IBaseContentOptions';
import { ITextAreaOptions } from '../model/ITextAreaOptions';
import { TextAlignment } from '../utils/Constraint';
import { TextAreaInputFilterModifier } from '../model/modifier/TextAreaInputFilterModifier';

/**
 * TextArea文本输入
 */
@ComponentV2
export struct TextAreaDialogView {
  private controller: TextInputController = new TextInputController()
  @Require @Param options: ITextAreaOptions;
  @Local customOptions: IBaseContentOptions | undefined = undefined;
  @Local modifier: TextAreaInputFilterModifier = new TextAreaInputFilterModifier();
  @Local text: ResourceStr = '';
  @Local textAlignment: Alignment = Alignment.Top;

  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();

  aboutToAppear(): void {
    this.text = this.options.text ?? "";
    this.modifier.inputFilter = this.options.inputFilter;
    if (this.options.align == TextAlignment.Bottom) {
      this.textAlignment = Alignment.Bottom;
    } else if (this.options.align == TextAlignment.Center) {
      this.textAlignment = Alignment.Center;
    } else {
      this.textAlignment = Alignment.Top;
    }
    this.customOptions = (this.options as IBaseContentOptions);
    this.customOptions.contentBuilder = () => {
      this.InputBuilder()
    }

    // LRUCacheHelper.put(`${LRUCacheHelper.PRE_KEY}${this.options.dialogId ?? ""}`, this.text);
    if(this.options.observedData){
      this.options.observedData.text = this.text as string;
    }
  }

  @Builder
  buildContent() {
    CustomContentDialog(this.customOptions as ESObject)
      .height(this.options.style?.height)
      .width(this.options.style?.width)
      .constraintSize({ maxWidth: this.options.style?.maxWidth, maxHeight: this.options.style?.maxHeight })
      .backgroundColor(this.options.style?.backgroundColor)
      .backgroundBlurStyle(this.options.style?.backgroundBlurStyle)
      .border(this.options.style?.border)
      .borderRadius(this.options.style?.borderRadius)
      .backgroundImage(this.options.backgroundImage)
      .backgroundImageSize(this.options.backgroundImage ? (this.options.backgroundImageSize ?? ImageSize.FILL) :
        undefined)
      .padding(this.options?.style?.padding)
      .clip(true)
      .onClick(() => {
        //用于阻止点击冒泡，让点击mask遮罩事件能正常
        focusControl.requestFocus('closeKeyboard'); //TODO:待确认点击没有关闭弹窗
      })
  }

  build() {
    this.buildContent()
  }

  @Builder
  InputBuilder() {
    // WithTheme({ colorMode: this.themeColorMode }) {//@ComponentV2不支持WithTheme
    TextArea({
      controller: this.controller,
      text: $$this.text,
      placeholder: this.options.placeholder ?? '请输入'
    })
      .type(this.options.inputType ?? TextAreaType.NORMAL)
      .defaultFocus(this.options.defaultFocus)
      .fontSize(this.options.style?.fontSize)
      .fontColor(this.options.style?.fontColor)
      .fontSize(this.options.style?.fontSize)
      .placeholderColor(this.options.style?.placeholderColor)
      .textAlign(this.options.textAlign)
      .align(this.textAlignment)
      .lineHeight(this.options.inputLineHeight)
      .backgroundColor(this.options.style?.inputBackgroundColor)
      .border(this.options.style?.inputBorder ?? { radius: 8 })
      .maxLength(this.options.maxLength == 0 ? Infinity : this.options.maxLength)
      .attributeModifier(this.modifier)
      .width('100%')
      .height(this.options.style?.inputHeight ?? 155)//默认155
      .padding({ top: 12, bottom: 12 })
      .onChange((value: string, previewText?: PreviewText) => {
        // LRUCacheHelper.put(`${LRUCacheHelper.PRE_KEY}${this.options.dialogId ?? ""}`, value ?? "");
        if(this.options.observedData){
          this.options.observedData.text = value;
        }
        if (this.options.onChange) {
          this.options.onChange(value, this.options.dialogId ?? '');
        }
      })
  }
}