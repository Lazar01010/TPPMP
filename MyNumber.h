// Лабка 3 (Лекція 5), Завдання 3 (Optional): MMR в Objective-C
// Файли треба компілювати з прапорцем -fno-objc-arc
// (Xcode: Target > Build Phases > Compile Sources > Compiler Flags: -fno-objc-arc).

#import <Foundation/Foundation.h>

@interface MyNumber : NSObject {
    NSNumber *_value;       // ivar для property (потрібна для старого рантайму; у сучасному Xcode можна не вказувати)
}

// retain: об'єкт-значення належить MyNumber, тому сеттер робить retain нового і release старого
@property (nonatomic, retain) NSNumber *value;

@end
