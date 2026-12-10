// Запуск з терміналу (macOS):
//   clang -fno-objc-arc -framework Foundation main.m MyNumber.m -o mmr && ./mmr

#import <Foundation/Foundation.h>
#import "MyNumber.h"

int main(int argc, const char *argv[]) {
    @autoreleasepool {      // стандартний pool з шаблону Command Line Tool

        // 4-7. Ручне звільнення: alloc/init -> використання -> release
        MyNumber *first = [[MyNumber alloc] init];            // retain count = 1
        first.value = [NSNumber numberWithInt:10];            // 5. присвоїли value
        NSLog(@"first.value = %@", first.value);              // 6. вивели в консоль
        [first release];                                      // 7. retain count = 0 -> dealloc

        // 8. Альтернатива: autorelease + власний autorelease pool
        @autoreleasepool {
            MyNumber *second = [[[MyNumber alloc] init] autorelease];
            second.value = [NSNumber numberWithInt:20];
            NSLog(@"second.value = %@", second.value);
        }   // pool звільняє second -> dealloc
    }
    return 0;
}
