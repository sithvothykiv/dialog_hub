import { InputFilter } from './InputFilter';

/**
 * 给TextInput 设置InputFilter过滤器
 */
export class TextInputInputFilterModifier implements AttributeModifier<TextInputAttribute> {
  inputFilter?: InputFilter;

  applyNormalAttribute(instance: TextInputAttribute): void {
    if (this.inputFilter) {
      instance.inputFilter(this.inputFilter.value, this.inputFilter.error);
    }
  }
}