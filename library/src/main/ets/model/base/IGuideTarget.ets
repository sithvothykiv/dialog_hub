//IGuideTargetOptions

export interface IGuideTarget {
  targetAreaWidth: number
  targetAreaHeight: number
  targetAreaX: number
  targetAreaY: number
}


export interface IGuideTargetComponentId {
  /**
   * target组件的ID
   */
  id: string
  /**
   * 偏移量设置X
   */
  targetAreaXOffset?: number
  /**
   * 偏移量设置Y
   */
  targetAreaYOffset?: number
}
