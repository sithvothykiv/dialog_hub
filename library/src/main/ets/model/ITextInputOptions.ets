import { IBaseInputOptions } from './base/IBaseInputOptions';

/**
 * 文本输入框（TextInput）参数配置接口
 * @extends BaseInputOptions
 */
export interface ITextInputOptions extends IBaseInputOptions {
  /**
   * 输入框类型（可选）
   * @default InputType.Normal
   */
  inputType?: InputType;

  /**
   * 是否以明文显示密码（可选）
   * @description 仅在 `inputType` 为 `InputType.Password` 时生效
   * @default false
   */
  showPassword?: boolean;

  /**
   * 是否显示密码切换图标（可选）
   * @description 仅在 `inputType` 为 `InputType.Password` 时生效
   * @default false
   */
  showPasswordIcon?: boolean;

  /**
   * 密码输入模式下的自定义图标（可选）
   * @description 支持 `jpg`、`png`、`bmp`、`heic` 和 `webp` 格式的图片资源
   */
  passwordIcon?: PasswordIcon;

  /**
   * 密码生成规则（可选）
   * @description 触发自动填充时，该规则会传递给密码保险箱用于生成新密码
   */
  passwordRules?: string;

  /**
   * 清除按钮样式配置（可选）
   * @description 设置输入框右侧的清除按钮样式
   */
  cancelButton?: CancelButtonOptions;
}