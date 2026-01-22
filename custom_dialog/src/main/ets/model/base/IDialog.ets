

export interface IDialog {

  readonly dialogId: string;

  show(): boolean | Promise<void>;

  close(dialogId?: string): boolean;
}