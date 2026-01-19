import { BaseCustomDialog } from "./BaseCustomDialog";
import { IBaseDialogOptions } from "../../model/base/IBaseDialogOptions";
import { InputObserved } from "../../model/observe/InputObserved";

export abstract class BaseTextInputDialog extends BaseCustomDialog {
  /**
   * Input定义自己的观察数据
   * 覆盖基类的initObserveData
   * @param options
   */
  protected initObserveData<T extends IBaseDialogOptions>(options: T) {
    if (!options.observedData || !(options.observedData instanceof InputObserved)) {
      options.observedData = new InputObserved()
      options.observedData.dialogId = options.dialogId
    }
  }

  protected getIsInput(): boolean {
    return true
  }
}