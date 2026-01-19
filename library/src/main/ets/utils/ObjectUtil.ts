/**
 * 对象帮助类
 */
export class ObjectUtil {
  /**
   * 深度拷贝
   * @param obj 被拷贝对象
   * @returns
   */
  static deepCopy<T>(obj: T): T {
    let newObj: Record<string, Object> | Object[] = Array.isArray(obj) ? [] : {};
    for (let key of Object.keys(obj)) {
      if (typeof obj[key] === 'object') {
        newObj[key] = ObjectUtil.deepCopy(obj[key]);
      } else {
        newObj[key] = obj[key];
      }
    }
    return newObj as T;
  }


  /**
   * 合并两个或多个对象
   * @param target
   * @param source
   * @returns
   */
  static assign(target: Object, ...source: Object[]): Object {
    for (const items of source) {
      for (const key of Object.keys(items)) {
        target[key] = Reflect.get(items, key)
      }
    }
    return target;
  }

  /**
   * 合并两个或多个对象[忽略target有属性，不赋值]
   * @param target
   * @param source
   * @returns
   */
  static assignIgnoreTargetExist(target: Object, ...source: Object[]): Object {
    for (const items of source) {
      for (const key of Object.keys(items)) {
        if (target[key] === undefined) {
          target[key] = Reflect.get(items, key)
        }
      }
    }
    return target;
  }

  /**
   * obj转class ，解决obj as class 后丢失方法的问题
   * @param clazz
   * @param obj
   * @returns
   */
  static objToClass<T>(clazz: new (...args: any[]) => T, obj: any): T {
    const instance = new clazz();
    Object.assign(instance, obj);
    return instance;
  }
}