#import "MyNumber.h"

@implementation MyNumber

@synthesize value = _value;

- (void)dealloc {
    NSLog(@"MyNumber dealloc, value = %@", _value);
    [_value release];       // звільняємо власність на value
    [super dealloc];        // обов'язково в кінці
}

@end
