import { IBaseDialogOptions } from "./IBaseDialogOptions"
import { IObservedData } from "../observe/IObservedData"

/**
 * navigation弹窗页面参数
 */
export interface IDialogParams<T extends IBaseDialogOptions> {//, V extends IObservedData
  builder?: WrappedBuilder<[T]>
  options?: T
  // observedData?: V
}