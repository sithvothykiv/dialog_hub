import { IBuilderProxy } from "./IBuilderProxy";
import { ITextInputOptions } from "../../model/ITextInputOptions";
import { TextInputDialog } from "../dialog/TextInputDialog";
import { BaseInputBuilderProxy } from "./BaseInputBuilderProxy";

/**
 * 文本输入弹窗代理
 */
export class TextInputBuilderProxy extends BaseInputBuilderProxy<ITextInputOptions, TextInputDialog> implements IBuilderProxy {
  create(options: ITextInputOptions) {
    return new TextInputDialog(options);
  }

  /**
   * 输入框类型
   * @default InputType.Normal 、InputType.Password
   */
  inputType(inputType: InputType) {
    this.builderOptions.inputType = inputType;
    return this
  }

  /**
   * 是否以明文显示密码
   * @description 仅在 `inputType` 为 `InputType.Password` 时生效
   * @default false
   * @returns
   */
  showPassword(isShow: boolean) {
    this.builderOptions.showPassword = isShow;
    return this
  }

  // setShowPasswordIcon(isShow:boolean){
  //   this.builderOptions.showPasswordIcon = isShow;
  //   return this
  // }

  /**
   * 密码输入模式下的自定义图标
   * @description 支持 `jpg`、`png`、`bmp`、`heic` 和 `webp` 格式的图片资源
   * @param passwordIcon
   * @returns
   */
  showPasswordIcon(passwordIcon: PasswordIcon) {
    this.builderOptions.showPasswordIcon = true;
    this.builderOptions.passwordIcon = passwordIcon;
    return this
  }

  /**
   * 密码生成规则
   * @description 触发自动填充时，该规则会传递给密码保险箱用于生成新密码
   * @param passwordRules
   * @returns
   */
  passwordRules(passwordRules: string) {
    this.builderOptions.passwordRules = passwordRules;
    return this
  }

  /**
   * 清除按钮样式配置
   * @description 设置输入框右侧的清除按钮样式
   * @param cancelButton
   * @returns
   */
  cancelButton(cancelButton: CancelButtonOptions) {
    this.builderOptions.cancelButton = cancelButton;
    return this
  }
}