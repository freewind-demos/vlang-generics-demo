# V 语言泛型

## 简介

展示 V 语言的泛型编程能力。

## 启动

```bash
v run generics.v
```

## 教程

### 泛型函数

```v
fn swap[T](a T, b T) (T, T) {
    return b, a
}
```

### 泛型结构体

```v
struct Container[T] {
    value T
}

fn (mut c Container[T]) set(val T) {
    c.value = val
}
```

### 泛型数组

```v
fn print_array[T](arr []T) {
    for item in arr {
        println(item)
    }
}
```

### 特点

- 语法简洁
- 编译时类型检查
- 无运行时开销
