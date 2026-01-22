import { InputFilter } from './InputFilter';

/**
 * 给TextArea 设置InputFilter过滤器
 */
export class TextAreaInputFilterModifier implements AttributeModifier<TextAreaAttribute> {
  inputFilter?: InputFilter;

  applyNormalAttribute(instance: TextAreaAttribute): void {
    if (this.inputFilter) {
      instance.inputFilter(this.inputFilter.value, this.inputFilter.error);
    }
  }
}