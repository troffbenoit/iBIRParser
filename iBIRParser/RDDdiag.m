//
//  RDDdiag.m
//  iBIRParser
//
//  Created by Stanley Benoit on 7/8/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "RDDdiag.h"

@implementation RDDdiag

//dasdf

- (NSMutableArray *) StartRDDUnitEval:(NSArray *)sectionText{
    BOOL result = FALSE;

    
    // reset our led array
    LED_ON_OFF_Array  =  nil;
    
    [LED_ON_OFF_Array removeAllObjects];
    
    
    // Call evaluation methods
    if ([sectionText count] != 0) {
        if(![self ParsePrepareCPP:sectionText]){
            result = FALSE;
            //NSLog(@"blah = %c", result);
            NSLog(@"blah = %s" ? @"Yes" : @"No");
            NSLog(result ? @"Yes" : @"No");
        }else {
            result = TRUE;
            NSLog(@"blah = %c", result);
        }
    }else {
        result = FALSE;
        NSLog(@"blah = %c", result);
    }
    NSLog(@"blah = %c", result);
    return LED_ON_OFF_Array;
}

//
// Parse PrepareCPP.txt file data 
// Values used to eval data:
// Listed is the order in which data is stored LED_ON_ARRAY
//          Disk 120 BROKEN
//          Disk 121 BROKEN
//          Disk 122 BROKEN
//          Disk 123 BROKEN
//          Disk 124 BROKEN

- (BOOL) ParsePrepareCPP:(NSArray *)sectionText{
    BOOL result = FALSE;
    LED_ON_OFF_Array = [[NSMutableArray alloc] initWithObjects:@"GREEN", @"GREEN", @"GREEN", @"GREEN", @"GREEN", nil ];
    // Disk 120
    for (NSString *searchString in sectionText){
        if ([searchString rangeOfString:@"Disk 120 BROKEN"].location != NSNotFound) {
            [LED_ON_OFF_Array addObject:@"RED"];
            [LED_ON_OFF_Array removeObjectAtIndex:0];
            [LED_ON_OFF_Array insertObject:@"RED" atIndex:0]; 
            break;
        }else {
            [LED_ON_OFF_Array addObject:@"RED"];
        }
    }
    
    // Disk 121
    for (NSString *searchString in sectionText){
        if ([searchString rangeOfString:@"Disk 121 BROKEN"].location != NSNotFound) {
            [LED_ON_OFF_Array addObject:@"RED"];
            [LED_ON_OFF_Array removeObjectAtIndex:1];
            [LED_ON_OFF_Array insertObject:@"RED" atIndex:1]; 
        }else {
            [LED_ON_OFF_Array addObject:@"RED"];
        }
    }
    
    // Disk 122
    for (NSString *searchString in sectionText){
        if ([searchString rangeOfString:@"Disk 122 BROKEN"].location != NSNotFound) {
            [LED_ON_OFF_Array addObject:@"RED"];
            [LED_ON_OFF_Array removeObjectAtIndex:2];
            [LED_ON_OFF_Array insertObject:@"RED" atIndex:2]; 
        }else {
            [LED_ON_OFF_Array addObject:@"RED"];
        }
    }
    
    // Disk 123
    for (NSString *searchString in sectionText){
        if ([searchString rangeOfString:@"Disk 123 BROKEN"].location != NSNotFound) {
            [LED_ON_OFF_Array addObject:@"GREEN"];
        }else {
            [LED_ON_OFF_Array addObject:@"RED"];
        }
    }
    
    // Disk 124
    for (NSString *searchString in sectionText){
        if ([searchString rangeOfString:@"Disk 124 BROKEN"].location != NSNotFound) {
            [LED_ON_OFF_Array addObject:@"GREEN"];
        }else {
            [LED_ON_OFF_Array addObject:@"RED"];
        }
    }
    NSLog(@"LED Array Results: %@", [LED_ON_OFF_Array description]);
    
    
    return result;
}




- (BOOL) RddUnitCPP:(NSArray *)sectionText{
    BOOL result = TRUE;
    
    return result;
}
- (BOOL) DiskProbeCPP:(NSArray *)sectionText{
    BOOL result = FALSE;
    
    return result;
}

//  Eval the RDDUx info files
- (BOOL) tRDDU1Info:(NSArray *)sectionText{
    BOOL result = FALSE;
    
    return result;
}
- (BOOL) tRDDU2Info:(NSArray *)sectionText{
    BOOL result = FALSE;
    
    return result;
}
- (BOOL) tRDDU3Info:(NSArray *)sectionText{
    BOOL result = FALSE;
    
    return result;
}
- (BOOL) tRDDU4Info:(NSArray *)sectionText{
    BOOL result = FALSE;
    
    return result;
}

@end
