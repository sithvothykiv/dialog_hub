import { ITextInputOptions } from '../model/ITextInputOptions';
import { IBaseContentOptions } from '../model/system/IBaseContentOptions';
import { TextInputInputFilterModifier } from '../model/modifier/TextInputInputFilterModifier';
import { CustomContentDialog } from '@kit.ArkUI';

/**
 * 文本输入组件
 */
@ComponentV2
export struct TextInputDialogView {
  private controller: TextInputController = new TextInputController();
  @Require @Param options: ITextInputOptions;
  @Local customOptions: IBaseContentOptions | undefined = undefined;
  @Local modifier: TextInputInputFilterModifier = new TextInputInputFilterModifier();
  @Local text: ResourceStr = '';
  @Local showPassword: boolean = false; //是否显示密码
  @Local cancelButton: CancelButtonOptions =
    { style: CancelButtonStyle.INPUT, icon: { size: '16vp', color: '#99ffffff', src: '' } }; //右侧清除按钮样式

  // @Local buttons?: Array<CustomButtonOptions>
  // private title: ResourceStr | undefined
  // @Local themeColorMode: ThemeColorMode = DialogHub.getThemeColorMode();//@ComponentV2不支持WithTheme

  aboutToAppear(): void {
    this.text = this.options.text ?? "";
    this.modifier.inputFilter = this.options.inputFilter;
    this.showPassword = this.options.showPassword ?? false;
    if (this.options.cancelButton) {
      this.cancelButton = this.options.cancelButton;
    }
    this.customOptions = (this.options as IBaseContentOptions);
    this.customOptions.contentBuilder = () => {
      this.InputBuilder()
    }

    // TODO: 支持input自定义标题+按钮区域样式
    // const builder = this.options.contentBuilder
    //
    // // 自定义标题栏样式，需清除 系统自定义标题
    // if (this.options?.style?.customHeader) {
    //   this.title = this.options.title || this.options.primaryTitle
    //   this.options.title = '' // 置空标题，以免 系统自定义内容组件，显示额外一个标题
    //   this.options.primaryTitle = ''
    // }
    //
    // this.options.contentBuilder = () => {
    //   if (this.options?.style?.customHeader) {
    //     this.buildHeader()
    //   }
    //
    //   this.InputBuilder()
    //
    //   if (this.buttons?.length) {
    //     this.buildFooter()
    //   }
    // }

    // LRUCacheHelper.put(`${LRUCacheHelper.PRE_KEY}${this.options.dialogId ?? ""}`, this.text);
    if(this.options.observedData){
      this.options.observedData.text = this.text as string;
    }
  }

  build() {
    this.buildContent()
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

  @Builder
  InputBuilder() {
    // WithTheme({ colorMode: this.themeColorMode }) {
    TextInput({
      controller: this.controller,
      text: $$this.text,
      placeholder: this.options.placeholder ?? '请输入'
    })
      .type(this.options.inputType ?? InputType.Normal)
      .showPassword(this.showPassword)
      .showPasswordIcon(this.options.showPasswordIcon)
      .passwordIcon(this.options.passwordIcon)
      .passwordRules(this.options.passwordRules)
      .cancelButton(this.cancelButton)
      .defaultFocus(this.options.defaultFocus)
      .fontColor(this.options.style?.fontColor)
      .fontSize(this.options.style?.fontSize)
      .placeholderColor(this.options.style?.placeholderColor)
      .backgroundColor(this.options.style?.inputBackgroundColor)
      .border(this.options.style?.inputBorder)
      .maxLength(this.options.maxLength == 0 ? Infinity : this.options.maxLength)
      .height(this.options.style?.inputHeight)
      .attributeModifier(this.modifier)
      .onChange((value: string, previewText?: PreviewText) => {
        // LRUCacheHelper.put(`${LRUCacheHelper.PRE_KEY}${this.options.dialogId ?? ""}`, value ?? "");
        if(this.options.observedData){
          this.options.observedData.text = value;
        }
        if (this.options.onChange) {
          this.options.onChange(value, this.options.dialogId ?? '');
        }
      })
      .onSecurityStateChange(show => {
        this.showPassword = show;
      })
  }

  //
  // @Builder
  // buildHeader() {
  //   DialogHeaderBuilder(this.title, this.options.style?.customHeader)
  // }
  //
  // @Builder
  // buildFooter() {
  //   DialogButtonBuilder({
  //     buttons: this.buttons,
  //     buttonOrientation: this.options.buttonOrientation,
  //     buttonFlexAlign: this.options.buttonFlexAlign,
  //     buttonAlignItems: this.options.buttonAlignItems
  //   })
  // }
}