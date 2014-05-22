//
//  ProcessBIRFile.h
//  iBIRParser
//
//  Created by Stanley Benoit on 1/21/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//


@class OpenPlist;


@interface ProcessBIRFile : NSObject{
    
    OpenPlist *openplist;
   
    
    NSString *birContents;
    BOOL results;
    BOOL fileValid;
    NSMutableArray *locationOfSectionInformation;
    
    NSMutableArray *sectionList;
    
    NSArray *parts;
    
    NSMutableDictionary *stuff;
    
    // GCD
    dispatch_group_t fileMakerGroup;
    dispatch_queue_t q;
    dispatch_queue_t sectionq;
    NSInteger thread;
    
    // section strings
    NSString *Version_Info;
    
    
    // notify 
    NSString *notify;
   
    // File Name string
    NSString *fileBeingParsed;
    NSString *filePathBeingParsed;
}
//
//
@property (retain)NSString *birContents;
@property (retain)NSMutableArray *locationOfSectionInformation;
@property (nonatomic) BOOL results;


// Methods

// starts entire process
- (BOOL)validateFileContents:(NSString *)birLogFileContents : (NSString *)fileName : (NSString *)filePath;
- (void)allTasksDone:(NSString *)message;
//- (void)setTriggerForAllDone;
- (void)saveStringToDocuments:(NSString*) stringToSave fileName:(NSString *)filename;
- (NSMutableArray *)getstartAndStopPoints:(NSString *)label_1 :(NSString *)label_2;
- (NSString *)processStringFromArray:(NSArray *) items;
- (NSString *)processSectionInfo:(int)start : (int)stop;
- (void)printdata:(NSString *)data;
- (NSString *)timeStamp;
- (void)ParseSectionInfo:(NSString *)section1 : (NSString*)section2;
- (void)findRack1Data:(NSString *) birLogFileContents;
- (void)findRack2Data:(NSString *) birLogFileContents;
- (NSString *)getItemsFromArray:(NSArray *) items : (NSString *)item;
- (void)getCprocessInformation:(NSString *)findString;

@end
