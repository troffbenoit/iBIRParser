//
//  ApplicationDelegate.m
//  iBIRParser
//
//  Created by Stanley Benoit on 9/3/12.
//
//

#import "ApplicationDelegate.h"

@implementation ApplicationDelegate
// Delegate methods
- (void)applicationDidFinishLaunching:(NSNotification *)notification {
    NSLog(@"Started app");
}

- (BOOL)applicationShouldOpenUntitledFile:(NSApplication *)sender
{
    return NO;
}
@end
