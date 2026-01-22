import { CommonObservedData } from "./CommonObservedData";
import { IObservedData } from "./IObservedData";

/**
 * 输入框Observed数据
 * @author pll
 * @create 2025-06-06 09:05
 */
@ObservedV2
export class InputObserved extends CommonObservedData implements IObservedData {
  @Trace
  text: string = ''
}

/**
 * 接口定义
 */
export interface IInputObserved extends IObservedData {
  text: string
}