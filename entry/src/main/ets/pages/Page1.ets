/**
 * Page1
 */
@Entry
@ComponentV2
struct Page1 {
  @Local image: string = ''

  aboutToAppear(): void {

  }

  build() {
    Column() {
      Text('Page1')
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .height(30)
        .margin({ bottom: 5 })
      Text(`这是新页面`)
        .fontSize(15)
        .height(20)
        .fontColor(Color.Orange)
        .margin({ bottom: 10 })

    }
    .padding({ top: 50 })
    .constraintSize({ minHeight: '100%' })
    .width('100%')
    .backgroundColor('#fff')
  }
}