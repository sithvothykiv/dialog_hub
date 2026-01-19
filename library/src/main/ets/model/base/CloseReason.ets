/**
 *
 * @author pll
 * @create 2025-07-17 10:57
 */
export enum CloseReason {
 ACTION = 99,


 /** -------------- 以下为官方 ------------------ **/
 /**
  * Press back
  *
  * @syscap SystemCapability.ArkUI.ArkUI.Full
  * @crossplatform
  * @atomicservice
  * @since 12
  */
 PRESS_BACK = 0,
 /**
  * Touch component outside
  *
  * @syscap SystemCapability.ArkUI.ArkUI.Full
  * @crossplatform
  * @atomicservice
  * @since 12
  */
 TOUCH_OUTSIDE = 1,
 /**
  * Close button
  *
  * @syscap SystemCapability.ArkUI.ArkUI.Full
  * @crossplatform
  * @atomicservice
  * @since 12
  */
 CLOSE_BUTTON = 2,
 /**
  * Slide down
  *
  * @syscap SystemCapability.ArkUI.ArkUI.Full
  * @crossplatform
  * @atomicservice
  * @since 12
  */
 SLIDE_DOWN = 3
}