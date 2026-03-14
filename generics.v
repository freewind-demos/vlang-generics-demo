// V 语言泛型示例

// 泛型函数
fn swap[T](a T, b T) (T, T) {
    return b, a
}

// 泛型结构体
struct Container[T] {
    value T
}

fn (mut c Container[T]) set(val T) {
    c.value = val
}

fn (c Container[T]) get() T {
    return c.value
}

// 泛型数组
fn print_array[T](arr []T) {
    for item in arr {
        println(item)
    }
}

fn main() {
    // 泛型函数
    a, b := swap(5, 10)
    println('swap(5, 10) = (${a}, ${b})')

    s1, s2 := swap('hello', 'world')
    println('swap(hello, world) = (${s1}, ${s2})')

    // 泛型结构体
    mut int_container := Container[int]{value: 42}
    println('int_container: ${int_container.get()}')

    mut str_container := Container[string]{value: 'V语言'}
    println('str_container: ${str_container.get()}')

    // 泛型数组
    nums := [1, 2, 3, 4, 5]
    println('\n整数数组:')
    print_array(nums)

    strs := ['a', 'b', 'c']
    println('\n字符串数组:')
    print_array(strs)
}
