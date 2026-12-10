// Лабка 1 (Лекція 3), Завдання 1: «Hello, World!» (Objective-C, Command Line Tool)
// У Xcode: File > New > Project > macOS > Command Line Tool > Language: Objective-C.
// Мінімальний набір компонентів проекту: main.m (точка входу) + налаштування таргета.
// Запуск з терміналу: clang -framework Foundation Task1_HelloWorld.m -o hello && ./hello

#import <Foundation/Foundation.h>

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSLog(@"Hello, World!");
    }
    return 0;
}
