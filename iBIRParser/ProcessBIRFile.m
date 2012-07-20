//
//  ProcessBIRFile.m
//  iBIRParser
//
//  Created by Stanley Benoit on 1/21/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "ProcessBIRFile.h"
#import "OpenPlist.h"


@implementation ProcessBIRFile


@synthesize birContents;
@synthesize locationOfSectionInformation;
@synthesize results;

- (id) init
{
    if ( self = [super init] )
    {
        birContents = @"";
        Version_Info = @"";
        locationOfSectionInformation = [[NSMutableArray alloc] init];
        stuff = [[NSMutableDictionary alloc] init];
        openplist = [[OpenPlist alloc] init];
        
        
        
        sectionList = [NSMutableArray arrayWithArray:[ openplist openPlistFileSectionsOfBIR:
                                                      @"Section_Information"]];
        // GCD stuff
        sectionq = dispatch_queue_create("com.iBIRParser.valid", NULL);
        fileMakerGroup = dispatch_group_create();
        thread = 0;
        
        //redirect NSLog to file
        /*  NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,
         NSUserDomainMask, YES);
         NSString *documentsDirectory = [paths objectAtIndex:0];
         NSString *logPath = [documentsDirectory stringByAppendingPathComponent:@"iBIRParse_console.log"];
         freopen([logPath fileSystemRepresentation],"a+",stderr);
         */
    }
    return self;
}

- (void)applicationDidFinishLaunchingWithOptions{
    // [self redirectConsoleLogToDocumentFolder];
}
- (void) redirectConsoleLogToDocumentFolder
{
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,
                                                         NSUserDomainMask, YES);
    NSString *documentsDirectory = [paths objectAtIndex:0];
    NSString *logPath = [documentsDirectory stringByAppendingPathComponent:@"iBIRParser_console_Log.log"];
    freopen([logPath fileSystemRepresentation],"a+",stderr);
}
//
// Get things started
// process NSString that represents bir file
// 
// process section information for text files 
// stored in ~/Documents/iBIRParse
//
- (BOOL)validateFileContents:(NSString *)birLogFileContents :(NSString *)fileName :(NSString *)filePath{
    
    NSString *blah = @"";
    
    
    NSLog(@"File Name:%@", fileName);
    NSLog(@"File Path:%@", filePath);
    
    fileBeingParsed = fileName;
    filePathBeingParsed = filePath;
    
    //q = dispatch_queue_create("com.iBIRParser.valid", NULL);
    //__block BOOL localResults;
    __block NSString *string = @"Bootup Printfs and Last Printfs Logged on the RTM";
    __block int x = 0;
    
    birContents = birLogFileContents;
    
    NSCharacterSet *newlinespaces = [NSCharacterSet newlineCharacterSet];
    parts = [birLogFileContents componentsSeparatedByCharactersInSet:newlinespaces];
    //for (x = 0; x < [sectionList count]; x++) {
     //   string = [sectionList objectAtIndex:x];
    for (NSString *sectionString in sectionList) {
     
        [parts enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
            
            //if([obj localizedCaseInsensitiveCompare:string] == NSOrderedSame){
            if([obj localizedCaseInsensitiveCompare:sectionString] == NSOrderedSame){
                //NSLog(@"Object Found: %@ at index: %lu",obj, index);
                NSString *location = [NSString stringWithFormat:@"%d", index];
                [locationOfSectionInformation addObject:obj];
                [locationOfSectionInformation addObject:location];
                //*stop=YES;
            }          
            
        }];
    }
    //NSLog(@"contents %@", [locationOfSectionInformation description]);
    //NSLog(@"contents %@", [stuff description]);
    //NSLog(@"size = %lu", [locationOfSectionInformation count]);
    [self findRack1Data:birLogFileContents];
    [self findRack2Data:birLogFileContents];
    
    //NSString *dateStampString = [self timeStamp];
    //blah = [self getItemsFromArray:parts :@"tRDDU1"];
    //NSLog(@"Blah = %@", blah);
    
    blah = [self getItemsFromArray:parts :@"tRDDU1"];
    blah = [self getItemsFromArray:parts :@"tRDDU1    | Disk"];
    //NSLog(@"Blah = %@", blah);
    //[self saveStringToDocuments:blah fileName:[NSString stringWithFormat:@"RDDU1_Info_%@.txt", dateStampString]];
    // Path to the plist (in the application bundle)
    NSString *path = [[NSBundle mainBundle] pathForResource:
                      @"C_Calls" ofType:@"plist"];
    
    // Build the array from the plist  
    NSMutableArray *array2 = [[NSMutableArray alloc] initWithContentsOfFile:path];
    
    // Show the string values  
    for (NSString *str in array2){
        NSLog(@"--%@", str);
        
        //
        // get C process info
        [self getCprocessInformation:str];
    }
    // set file valid flip-flop
    fileValid = YES;
    
    // Versions Information
    [self ParseSectionInfo:@"Version Info" :@"Board Configuration"];
    
    // Board Configuration
    [self ParseSectionInfo:@"Board Configuration" :@"Mode History"];
    
    // Mode History
    [self ParseSectionInfo:@"Mode History" :@"Errors Found"];
    
    // Errors Found
    [self ParseSectionInfo:@"Errors Found" :@"Warnings Found"];
    
    // Warnings Found
    [self ParseSectionInfo:@"Warnings Found" :@"BIR LOG FILE"];
    
    //
    // BIR LOG FILE
    [self ParseSectionInfo:@"BIR LOG FILE" :@"RTM Section"];
    
    // Versions and Current Time on RTM
    // needs special config 
    [self ParseSectionInfo:@"Versions and Current Time on RTM" :@"Bootup Printfs and Last Printfs Logged on the RTM"];
    
    // Bootup Printfs and Last Printfs Logged on the RTM
    [self ParseSectionInfo:@"Bootup Printfs and Last Printfs Logged on the RTM" :@"Logs of messages sent and received on the RTM"];
    
    // Logs of messages sent and received on the RTM
    [self ParseSectionInfo:@"Logs of messages sent and received on the RTM" :@"ReconTask Information on RTM"];
    
    // ReconTask Information on RTM
    [self ParseSectionInfo:@"ReconTask Information on RTM" :@"PreTask Information on RTM"];
    
    // PreTask Information on RTM
    [self ParseSectionInfo:@"PreTask Information on RTM" : @"MemTask Information on RTM"];
    
    // MemTask Information on RTM
    [self ParseSectionInfo:@"MemTask Information on RTM" :@"Files Loaded into Node Memory"];
    
    // Files Loaded into Node Memory
    [self ParseSectionInfo:@"Files Loaded into Node Memory" :@"RTM Vxworks System Information"];
    
    // RTM Vxworks System Information
    [self ParseSectionInfo:@"RTM Vxworks System Information" :@"Drive Information"];
    
    //
    //Drive Information
    [self ParseSectionInfo:@"Drive Information" : @"STAR Section"];
    
    // 
    // Star Section
    [self ParseSectionInfo:@"STAR Section" : @"Node Log and Printfs sorted in time order"];
    
    //Rack 1
    //Node Log and Printfs sorted in time order
    [self ParseSectionInfo:@"Node Log and Printfs sorted in time order" :@"**                          Log for Rack #2                            **"];
    
    //Rack 2    
    // Node Log and Printfs sorted in time order
    [self ParseSectionInfo:@"Node Log and Printfs sorted in time order" :@"END OF FILE"];
    
    
    dispatch_group_notify(fileMakerGroup, sectionq, ^{
        [self allTasksDone:@"done"]; 
    });
    return fileValid;
}


//
// Ok lets get the status of our RDD Units
//
-(NSMutableArray *)checkAllRDDUnitsForStatus:(NSString *)birRep
{
    
    NSMutableArray *rddstatusArray = [[NSMutableArray alloc] init];
    NSString *temp = birContents;
    //
    // check RDD U1
    //
    if([temp length] != 0){
        
        NSRange textRange;
        textRange =[temp rangeOfString:@"RDD1 Disk 120 is BROKEN"];
        
        if(textRange.location != NSNotFound)
        {
            
            [rddstatusArray addObject:@"RDD1 Disk 120 is BROKEN"];
        }
        
    }else{
        [rddstatusArray addObject:@"birContents is 0"];
    }
    
    return  rddstatusArray;
}

//
// Time Stamp
//  Time stamp used for file names
//
- (NSString *)timeStamp
{
    //
    // parse out section information and send to files
    //Set the required date format
    NSDate* date = [NSDate date];
    
    //Create the dateformatter object
    
    NSDateFormatter* formatter = [[NSDateFormatter alloc] init];
    
    //Set the required date format
    [formatter setDateFormat: @"MM-dd HH:mm"]; 
    
    //Get the string date
    
    NSString* str = [formatter stringFromDate:date];
    
    //NSLog(@"%@", str);
    NSString *stringWithoutSpaces = [str  stringByReplacingOccurrencesOfString:@":" withString:@""];
    str = [stringWithoutSpaces stringByReplacingOccurrencesOfString:@" " withString:@""];
    str = [str  stringByReplacingOccurrencesOfString:@"-" withString:@""];
    return str;
}

//
// Parse by Section Tags
//
- (void)ParseSectionInfo:(NSString *)section1 : (NSString*)section2
{
    //NSMutableArray *processDataArray = [[NSMutableArray alloc] init];
    NSMutableArray *processDataArray = nil;
    
    NSLog(@"\n\n/*****     Section Parse Start     *****/");
    //NSLog(@"ProcessDataArray %@", [processDataArray description]);
    NSLog(@"RTM Section 1: %@   ", section1);
    NSLog(@"RTM Section 2: %@   ", section2);
    
    __block NSString *parsedStringResults = @"";
    __block NSString *dateStampString = @"";
    
    __block int start = 0;
    __block int stop = 0;
    
    // setup the section search
    processDataArray = [self getstartAndStopPoints:section1 : section2];
    
    //  If Bir log is valid we should have two start points and two stop 
    //  points, if not bail
    if ([processDataArray count] == 4) {
        dateStampString = [self timeStamp];
        
        //
        // GCD for time expensive processes
        dispatch_async(sectionq, ^{  
            // Rack 1
            start = [[processDataArray objectAtIndex:0]intValue];
            stop = [[processDataArray objectAtIndex:2] intValue];
            parsedStringResults = [self processSectionInfo:start : stop];
            
            [self saveStringToDocuments:parsedStringResults fileName:[NSString stringWithFormat: @"%@_R1_%@.txt",section1, fileBeingParsed]]; 
            
            // Rack 2
            start = [[processDataArray objectAtIndex:1]intValue];
            stop = [[processDataArray objectAtIndex:3] intValue];
            parsedStringResults = [self processSectionInfo:start : stop];
            
            [self saveStringToDocuments:parsedStringResults fileName:[NSString stringWithFormat: @"%@_R2_%@.txt",section1, fileBeingParsed]];
            //      NSLog(@"%@ section done", section1);
        });
    }else{
        NSLog(@"\n\nFailed to find matched section pair for:\n%@\n%@\n\n", section1, section2);
        NSLog(@"Processed Data Array Info: %@\n\n", [processDataArray description] );
        NSLog(@"%@\nFailed to Find Matched Section Pairs\n/****  END OF Section Processing     *****/\n\n\n", [processDataArray description] );
        
        fileValid = NO;
    }
    NSLog(@"%@\nSuccessful Parse\n/****  END OF Section Processing     *****/\n\n\n", [processDataArray description] );
}

//
// Find Rack 1 Start
// End position is Rack 2 Label
//
- (void)findRack1Data:(NSString *) birLogFileContents {
    
    // NSString *dateStampString = [self timeStamp];
    //NSArray *birByLine = [[NSArray alloc] init];
    
    NSArray *birByLine = nil;
    // break up contents by new lines
    NSCharacterSet *newline = [NSCharacterSet newlineCharacterSet];
    
    // break up the file 
    birByLine = [birLogFileContents componentsSeparatedByCharactersInSet:newline];
    
    // Rack 1 log info
    __block NSUInteger start_position = 0;
    __block NSUInteger stop_position = 0;
    
    NSString *rack1 = @"**                          Log for Rack #1                            **";
    NSString *endRack1 = @"**                          Log for Rack #2                            **";
    //__block NSString *final_String = @"";
    
    // enumerate and build string
    [birByLine enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        
        if([obj localizedCaseInsensitiveCompare:rack1] == NSOrderedSame){
            //    NSLog(@"Object Found: %@ at index: %lu",obj, index);
            start_position = index;
            *stop=YES;
        }          
        
    }];
    
    [birByLine enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        
        if([obj localizedCaseInsensitiveCompare:endRack1] == NSOrderedSame){
            //  NSLog(@"Object Found: %@ at index: %lu",obj, index);
            stop_position = index;
            *stop = YES;
        }          
        
    }];
    
    // get the string
    NSRange range = NSMakeRange(start_position, stop_position - start_position);
    
    // NSLog (@"Rack 1 String: %@", [birByLine  subarrayWithRange:range]);
    NSArray *array = [[NSArray alloc] initWithArray:[birByLine subarrayWithRange:range]];
    
    NSMutableString * result = [[NSMutableString alloc] init];
    for (NSObject * obj in array)
    {
        [result appendString:[obj description]];
        [result appendString:@"\n"];
    }
    //NSLog(@"The concatenated string is %@", result);
    //[self saveStringToDocuments:result fileName:[NSString stringWithFormat:@"Rack 1_%@.txt", dateStampString]];
    [self saveStringToDocuments:result fileName:[NSString stringWithFormat:@"Rack 1_%@.txt", fileBeingParsed]];
}

//
// Find rack 2 Start
// END OF FILE label added marks end of bir
//
- (void)findRack2Data:(NSString *) birLogFileContents{
    // NSString *dateStampString = [self timeStamp];
    //NSArray *birByLine = [[NSArray alloc] init];
    
    NSArray *birByLine = nil;
    
    // break up contents by new lines
    NSCharacterSet *newline = [NSCharacterSet newlineCharacterSet];
    
    // break up the file 
    birByLine = [birLogFileContents componentsSeparatedByCharactersInSet:newline];
    
    // Rack 1 log info
    __block NSUInteger start_position = 0;
    __block NSUInteger stop_position = 0;
    
    NSString *rack1 = @"**                          Log for Rack #2                            **";
    NSString *endRack1 = @"END OF FILE";
    //  __block NSString *final_String = @"";
    
    // enumerate and build string
    [birByLine enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        
        if([obj localizedCaseInsensitiveCompare:rack1] == NSOrderedSame){
            //NSLog(@"Object Found: %@ at index: %lu",obj, index);
            start_position = index;
            *stop=YES;
        }          
    }];
    
    [birByLine enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        if([obj localizedCaseInsensitiveCompare:endRack1] == NSOrderedSame){
            //NSLog(@"Object Found: %@ at index: %lu",obj, index);
            stop_position = index;
            *stop = YES;
        }          
    }];
    
    
    // get the string
    NSRange range = NSMakeRange(start_position, stop_position - start_position);
    
    //NSLog (@"Rack 2 String: %@", [birByLine  subarrayWithRange:range]);
    NSArray *array = [[NSArray alloc] initWithArray:[birByLine subarrayWithRange:range]];
    
    NSMutableString * result = [[NSMutableString alloc] init];
    for (NSObject * obj in array)
    {
        [result appendString:[obj description]];
        [result appendString:@"\n"];
    }
    //NSLog(@"The concatenated string is %@", result);
    //[self saveStringToDocuments:result fileName:[NSString stringWithFormat:@"Rack 2_%@.txt", dateStampString ] ];
    [self saveStringToDocuments:result fileName:[NSString stringWithFormat:@"Rack 2_%@.txt", fileBeingParsed] ];
}

//
// print data
-(void)printdata:(NSString *)data{
    
    NSLog(@"Data: %@", data);
}

// Get section strings
//
- (NSString *)processSectionInfo:(int)start: (int)stop{
    NSString *temp = @" ";
    
    NSRange rangeForView;
    // NSArray *itemsForView = [[NSArray alloc] init];
    NSArray *itemsForView = nil;
    
    rangeForView = NSMakeRange( start, stop - start);
    itemsForView = [parts subarrayWithRange: rangeForView];
    
    temp = [self processStringFromArray:itemsForView];
    
    
    return temp;
}

//
// take and array and get the String's 
// combine them and return a NSMutableString
// for processing
- (NSString *)processStringFromArray:(NSArray *) items
{
    NSMutableString * result = [[NSMutableString alloc] init];
    for (NSObject * obj in items)
    {
        [result appendString:[obj description]];
        [result appendString:@"\n"];
    }
    return result;
}

//
// get specific Items
// ie; URDD etc
//
- (NSString *)getItemsFromArray:(NSArray *) items : (NSString *)item
{
    NSRange textRange;
    NSMutableString *tempString= [[NSMutableString alloc] initWithString:@""];
    //NSMutableString *tempString = @"Foo";
    
    //NSMutableString * result = [[NSMutableString alloc] init];
    for (NSObject * obj in items)
    {
        //[result appendString:[obj description]];
        textRange =[[obj description] rangeOfString:item];    
        
        if(textRange.location != NSNotFound)
        {
            //Does contain the substring
            [tempString appendString:[obj description]];
            [tempString appendString:@"\n"];   
        }
    }
    return tempString;
}

//
// Get start and stop pointers from section label parse
//
-(NSMutableArray *)getstartAndStopPoints:(NSString *)label_1 :(NSString *)label_2{
    
    NSLog(@" First Section: %@", label_1);
    NSLog(@"Second Section: %@", label_2);
    
    __block NSString *startLocation = @"";
    __block NSString *endLocation = @"";
    
    __block NSMutableArray *dataStartStops = [[NSMutableArray alloc] init];
    
    [locationOfSectionInformation enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        if([obj localizedCaseInsensitiveCompare:label_1] == NSOrderedSame){
            NSLog(@"Object Found: %@ at index: %lu",obj, index);
            startLocation = [locationOfSectionInformation objectAtIndex:index +1];
            [dataStartStops addObject:startLocation];
        }
    }];
    
    [locationOfSectionInformation enumerateObjectsUsingBlock:^(id obj, NSUInteger index, BOOL *stop){
        if([obj localizedCaseInsensitiveCompare:label_2] == NSOrderedSame){
            NSLog(@"Object Found: %@ at index: %lu",obj, index);
            endLocation =  [locationOfSectionInformation objectAtIndex:index +1];
            [dataStartStops addObject:endLocation];
        }
    }];
    return dataStartStops;
}

//
// get process information
//
- (void)getCprocessInformation:(NSString *)findString
{
    // NSString *dateStampString = [self timeStamp];
    __block NSString *returnString;
    
    dispatch_async(sectionq, ^{
        returnString = [self getItemsFromArray:parts :findString];
        //NSLog(@"Blah = %@", blah);
        [self saveStringToDocuments:returnString fileName:
         [NSString stringWithFormat:@"%@_Info_%@.txt", findString,fileBeingParsed]];
    });
}

//
// SAVE section data;
//
- (void)saveStringToDocuments:(NSString*) stringToSave fileName:(NSString *)filename {
    
    dispatch_queue_t fileq = dispatch_queue_create("com.iBIRParser.valid", NULL);
    //  NSString* documentsFolder = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents/iBIRParser"];
    //  NSString* documentsFolder = [NSHomeDirectory() stringByAppendingPathComponent:filePathBeingParsed];
    
    NSString *documentsFolder = filePathBeingParsed;
    NSString* fileName = [NSString stringWithString:filename];
    
    NSString* path = [documentsFolder stringByAppendingPathComponent:fileName];
    NSLog(@"Path to Store data too: %@", path);
    
    dispatch_async(fileq, ^{
        if ([[NSFileManager defaultManager] createFileAtPath:path 
                                                    contents:[stringToSave dataUsingEncoding:NSUTF8StringEncoding] 
                                                  attributes:nil]){
            NSLog(@"File %@ created sucessfully!", path);   
           
            //
            // file size
            
            NSError *error = nil;
            NSDictionary *fileAttributes = [[NSFileManager defaultManager] attributesOfItemAtPath:path error:&error];
            
            NSNumber *fileSizeNumber = [fileAttributes objectForKey:NSFileSize];
            long long fileSize = [fileSizeNumber longLongValue];
            NSLog(@"file size: %lld error: %@", fileSize, error);
        }
    });
    dispatch_release(fileq);
}

//
// All background task have completed 
//
- (void)allTasksDone:(NSString *)message{
    NSLog(@"All Background Tasks Done Message: %@", message);
    notify = message;
    
    [[NSNotificationCenter defaultCenter] 
     postNotificationName:@"TestNotification" 
     object:self];
}


@end
