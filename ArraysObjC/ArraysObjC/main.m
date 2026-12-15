#import <Foundation/Foundation.h>
#include <stdio.h>

int main(void) {
    @autoreleasepool {
        NSMutableArray<NSNumber *> *fibArray = [@[@0, @1] mutableCopy];

        while (fibArray.count < 10) {
            NSUInteger n = fibArray.count;
            NSInteger next = [fibArray[n - 2] integerValue]
                           + [fibArray[n - 1] integerValue];
            [fibArray addObject:@(next)];
        }

        NSArray *revArray = [[fibArray reverseObjectEnumerator] allObjects];

        NSMutableArray<NSNumber *> *snglArray = [NSMutableArray array];

        for (NSInteger n = 2; n <= 100; n++) {
            BOOL isPrime = YES;

            for (NSInteger d = 2; d * d <= n; d++) {
                if (n % d == 0) {
                    isPrime = NO;
                    break;
                }
            }

            if (isPrime) {
                [snglArray addObject:@(n)];
            }
        }

        NSNumber *tenth = snglArray[9];
        NSArray *slice = [snglArray subarrayWithRange:NSMakeRange(14, 6)];

        NSMutableArray *rptArray = [NSMutableArray arrayWithCapacity:10];

        for (NSUInteger i = 0; i < 10; i++) {
            [rptArray addObject:tenth];
        }

        NSLog(@"1: %@", fibArray);
        NSLog(@"2: %@", revArray);
        NSLog(@"3: %@", snglArray);
        NSLog(@"4: %lu", (unsigned long)snglArray.count);
        NSLog(@"5: %@", tenth);
        NSLog(@"6: %@", slice);
        NSLog(@"7: %@", rptArray);

        NSMutableArray *oddArray = [@[@1, @3, @5, @7, @9] mutableCopy];

        [oddArray addObject:@11];
        [oddArray addObjectsFromArray:@[@15, @17, @19]];
        [oddArray insertObject:@13 atIndex:6];
        [oddArray removeObjectsInRange:NSMakeRange(4, 3)];

        NSNumber *removed = oddArray.lastObject;
        [oddArray removeLastObject];
        NSLog(@"13: %@", removed);

        NSRange tail = NSMakeRange(1, oddArray.count - 1);
        [oddArray replaceObjectsInRange:tail
                  withObjectsFromArray:@[@2, @3, @4]];

        [oddArray removeObject:@3];

        printf("16: %s\n", [oddArray containsObject:@3] ? "true" : "false");
        NSLog(@"17: %@", oddArray.description);
    }

    return 0;
}
