//
//  OpenPlist.m
//  iBIRParser
//
//  Created by Stanley Benoit on 1/20/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "OpenPlist.h"

@implementation OpenPlist
@synthesize plistPath;
@synthesize plistXML;
@synthesize dictionaryFromPlist;
@synthesize plistInformationArray;


//
// Open plist and return its info
- (NSMutableArray *)openPlistFileSectionsOfBIR:(NSString *)plistFilePath
{
    plistInformationArray = [[NSMutableArray alloc] init];
    NSString *errorDesc = nil;
    NSPropertyListFormat format;
    plistPath = [[NSBundle mainBundle] pathForResource:@"Section_Information" ofType:@"plist"];
    plistXML = [[NSFileManager defaultManager] contentsAtPath:plistPath];
    dictionaryFromPlist = (NSDictionary *)[NSPropertyListSerialization
                                              propertyListFromData:plistXML
                                              mutabilityOption:NSPropertyListMutableContainersAndLeaves
                                              format:&format
                                              errorDescription:&errorDesc];
    if (!dictionaryFromPlist) {
        NSLog(@"Error reading plist: %@, format: %lu", errorDesc, format);
    }    

    plistInformationArray = [NSMutableArray arrayWithArray:[dictionaryFromPlist
                                                           objectForKey:@"Sections"]];
    NSLog(@"Sections of the RTM = %@", [plistInformationArray description]);

    return plistInformationArray;
}



@end
