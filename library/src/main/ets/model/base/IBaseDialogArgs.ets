import { IObservedData } from "../observe/IObservedData";

/**
 * BaseDialogArgs参数
 */
export interface IBaseDialogArgs {
  dialogId: string;
  dialogType: 'loading' | 'modal' | 'toast' | 'guide'
  // stackIndex: number[];
  observedData?: IObservedData
  uiContext?: UIContext;
  componentContent: ComponentContent<Object>
}