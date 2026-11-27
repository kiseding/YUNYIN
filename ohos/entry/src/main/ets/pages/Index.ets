import { FlutterPage } from '@ohos/flutter_ohos';

// FlutterPage 不是容器组件，@Entry 的 build() 必须有一个容器根节点，
// 所以外面包一层 Column；viewId 通过共享 LocalStorage 传给 FlutterPage。
let storage = LocalStorage.getShared();

@Entry(storage)
@Component
struct Index {
  @LocalStorageLink('viewId') viewId: string = '';

  build() {
    Column() {
      FlutterPage({ viewId: this.viewId })
    }
    .width('100%')
    .height('100%')
  }
}
