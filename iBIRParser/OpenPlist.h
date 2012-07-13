//
//  OpenPlist.h
//  iBIRParser
//
//  Created by Stanley Benoit on 1/20/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//



@interface OpenPlist : NSObject
{
    NSString *plistPath;
    NSData *plistXML;
    NSDictionary *dictionaryFromPlist;
    NSMutableArray *plistInformationArray;
    
}
@property (retain)NSString *plistPath;
@property (retain)NSData *plistXML;
@property (retain)NSDictionary *dictionaryFromPlist;
@property (retain)NSMutableArray *plistInformationArray;


- (NSMutableArray *)openPlistFileSectionsOfBIR:(NSString *)plistFilePath;


@end
