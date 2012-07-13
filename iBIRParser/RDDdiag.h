//
//  RDDdiag.h
//  iBIRParser
//
//  Created by Stanley Benoit on 7/8/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RDDdiag : NSObject{
    NSMutableArray *LED_ON_OFF_Array;
}


// Methods
// RDD evaluation as follows
// Returns a BOOL to called to turn on RED LED With Fault
//
- (NSMutableArray *) StartRDDUnitEval:(NSArray *)sectionText;
- (BOOL) ParsePrepareCPP:(NSArray *)sectionText;
- (BOOL) RddUnitCPP:(NSArray *)sectionText;
- (BOOL) DiskProbeCPP:(NSArray *)sectionText;

//  Eval the RDDUx info files
- (BOOL) tRDDU1Info:(NSArray *)sectionText;
- (BOOL) tRDDU2Info:(NSArray *)sectionText;
- (BOOL) tRDDU3Info:(NSArray *)sectionText;
- (BOOL) tRDDU4Info:(NSArray *)sectionText;



@end
