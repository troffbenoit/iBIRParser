//
//  Document.m
//  iBIRParser
//
//  Created by Stanley Benoit on 1/17/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "Document.h"
#import "ProcessBIRFile.h"
#import "ReconSummaryViewController.h"


@implementation Document
@synthesize processIndicator;
@synthesize BIRLogValid_LED;
@synthesize Status_LED;
@synthesize documentTextView;
@synthesize documentScrollView;
@synthesize documentView;
@synthesize storage;
@synthesize temp;
@synthesize content;
@synthesize BirContentsCopyString;

//
// Initialize
//
- (id)init
{
    self = [super init];
    if (self) {
        //
        // create directories
        //[self makeFileStorageDirectory];
        //
        // processBIRFile
        processbirfile = [[ProcessBIRFile alloc] init];
        
        temp = @" ";
        [BIRLogValid_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        //[processIndicator setHidden:NO];
        //[processIndicator startAnimation:self];
        progressIndicatorRunning = FALSE;
        [_parseProcessIndicator setHidden:YES];
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(receiveTestNotification:)
                                                     name:@"TestNotification"
                                                   object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(receiveProgressIndicatorStart:)
                                                     name:@"ProgressIndicatorStart"
                                                   object:nil];
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(receiveProgressIndicatorStop:)
                                                     name:@"ProgressIndicatorStop"
                                                   object:nil];
        
        NSDateFormatter *dateFormat = [[NSDateFormatter alloc] init];
        
        [dateFormat setDateFormat: @"yyyy-MM-dd HH:mm:ss zzz"];
        
        start  = [NSDate date];
        NSLog(@"Start = %@", start);
        
        start_time = [dateFormat stringFromDate:[NSDate date]];
        NSLog(@"Start Time: %@", start_time);
        
        //[self GetPathUserLibrary];
        
        //
        // test area for sensekey plist
        NSPropertyListFormat format;
        NSString *errorDesc = nil;
        NSMutableArray *plistInformationArray = nil;
        NSString *plistPath = [[NSBundle mainBundle] pathForResource:@"SenseKey" ofType:@"plist"];
        NSData *plistXML = [[NSFileManager defaultManager] contentsAtPath:plistPath];
        NSDictionary *dictionaryFromPlist = (NSDictionary *)[NSPropertyListSerialization
                                                             propertyListFromData:plistXML
                                                             mutabilityOption:NSPropertyListMutableContainersAndLeaves
                                                             format:&format
                                                             errorDescription:&errorDesc];
        if (!dictionaryFromPlist) {
            NSLog(@"Error reading plist: %@, format: %lu", errorDesc, format);
        }
        
        plistInformationArray = [NSMutableArray arrayWithArray:dictionaryFromPlist[@"No Sense"]];
        NSLog(@"No Sense = %@", [plistInformationArray description]);    }
    
    return self;
}

//
// Get Path to library
//
- (void)GetPathUserLibrary
{
    NSArray* paths = NSSearchPathForDirectoriesInDomains( NSLibraryDirectory, NSUserDomainMask, YES );
    NSString *errorDesc = nil;
    NSPropertyListFormat format;
    
    NSString *plistPath = paths[0];
    plistPath = [plistPath stringByAppendingString:@"/Preferences/"];
    
    plistPath = [ plistPath stringByAppendingPathComponent:@"com.jupiter.development.tools.iBIRParser.LSSharedFileList.plist"];
    if (![[NSFileManager defaultManager] fileExistsAtPath:plistPath]) {
        plistPath = [[NSBundle mainBundle] pathForResource:@"com.jupiter.development.tools.iBIRParser.LSSharedFileList" ofType:@"plist"];
    }
    NSData *plistXML = [[NSFileManager defaultManager] contentsAtPath:plistPath];
    NSDictionary *temprecent = (NSDictionary *)[NSPropertyListSerialization
                                                propertyListFromData:plistXML
                                                mutabilityOption:NSPropertyListMutableContainersAndLeaves
                                                format:&format
                                                errorDescription:&errorDesc];
    if (!temprecent) {
        NSLog(@"Error reading plist: %@, format: %lu", errorDesc, format);
    }
    
}

//
// Make a copy of the BIR file that
// is stored in a NSString
//
- (void)makeCopyOfBIRString:(NSString *)BIRContentsString
{
    if ([BIRContentsString length] != 0) {
        BirContentsCopyString = [[NSMutableString alloc] initWithString:BIRContentsString];
        NSLog(@"length of BirContentsCopyString: %lu", [BirContentsCopyString length]);
        
    }
}

//
// Receive Test Notification and time stamp the process
// time and date
//
- (void) receiveTestNotification:(NSNotification *) notification
{
    // [notification name] should always be @"TestNotification"
    // unless you use this method for observation of other notifications
    // as well.
    
    if ([[notification name] isEqualToString:@"TestNotification"])
        NSLog (@"Successfully received the test notification!");
    [Status_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [[NSNotificationCenter defaultCenter]
     postNotificationName:@"ProgressIndicatorStop"
     object:self];
    
    //[processIndicator setHidden:YES];
    //[processIndicator stopAnimation:self];
    
    //NSDateFormatter *dateFormat = [[NSDateFormatter alloc] init];
    
    //[dateFormat setDateFormat: @"yyyy-MM-dd HH:mm:ss zzz"];
    
    //stop_time = [dateFormat stringFromDate:[NSDate date]];
    //NSLog(@"Stop Time: %@", stop_time);
    //stop = [NSDate date];
    //NSTimeInterval difference = [stop timeIntervalSinceDate:start];
    //NSDate *middle = [NSDate dateWithTimeInterval:difference / 2 sinceDate:start];
    
    //NSLog(@"time diff %@: ", middle);
    //stop_time = [NSString stringWithFormat:@"Time Diff %@", middle];
    //NSString *intervalString = [NSString stringWithFormat:@"Time of Parse: %f", difference];
    //NSLog(@"Time to convert = %@", intervalString);
    //[self saveStringToDocuments:intervalString fileName:[NSString stringWithFormat:@"Stop_Time_%@.txt",stop_time]];
    
}



- (void)receiveProgressIndicatorStart:(NSNotification *)notification
{
    id sender = self;
    [_parseProcessIndicator setHidden:NO ];
    [_parseProcessIndicator startAnimation:sender];
}

- (void)receiveProgressIndicatorStop:(NSNotification *)notification
{
    id sender = self;
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [_parseProcessIndicator setHidden:YES];
        [_parseProcessIndicator stopAnimation:sender];
    });
}
/*
- (void)receiveProgressIndicatorStop:(NSNotification *)notification
{
    id sender = self;
    [_parseProcessIndicator setHidden:YES];
    [_parseProcessIndicator stopAnimation:sender];
}
 */
//
// SAVE section data;
- (void)saveStringToDocuments:(NSString*) stringToSave fileName:(NSString *)filename {
    
    dispatch_queue_t fileq = dispatch_queue_create("com.iBIRParser.valid", NULL);
    
    NSString* documentsFolder = [NSHomeDirectory() stringByAppendingPathComponent:@"Documents/iBIRParser"];
    NSString* fileName = [NSString stringWithString:filename];
    NSString* path = [documentsFolder stringByAppendingPathComponent:fileName];
    
    dispatch_async(fileq, ^{
        [[NSFileManager defaultManager] createFileAtPath:path
                                                contents:[stringToSave dataUsingEncoding:NSUTF8StringEncoding]
                                              attributes:nil];
    });
    //dispatch_release(fileq);
}

//
// Create file Storage Directories
//
- (void)makeFileStorageDirectory
{
    NSError *error;
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = paths[0]; // Get documents folder
    NSString *subDirectory = @"iBIRParser/";
    NSString *pathFileString = [subDirectory stringByAppendingString:filenameString];
    // NSString *dataPath = [documentsDirectory stringByAppendingPathComponent:@"iBIRParser/"];
    NSString *dataPath = [documentsDirectory stringByAppendingPathComponent:pathFileString];
    NSLog(@"File Storage Path: %@", dataPath);
    filePath = dataPath;
    
    if (![[NSFileManager defaultManager] fileExistsAtPath:dataPath]){
        [[NSFileManager defaultManager] createDirectoryAtPath:dataPath withIntermediateDirectories:YES attributes:nil error:&error]; //Create folder
    }else {
        NSLog(@"Create Directory Failed!!!\n");
    }
    
}

//
//
- (NSString *)windowNibName
{
    // Override returning the nib file name of the document
    // If you need to use a subclass of NSWindowController or if your document supports multiple NSWindowControllers, you should remove this method and override -makeWindowControllers instead.
    
    
    return @"Document";
}

//
// Start parsing file
//
- (void)windowControllerDidLoadNib:(NSWindowController *)aController
{
    [super windowControllerDidLoadNib:aController];
    // Add any code here that needs to be executed once the windowController has loaded the document's window.
    [self appendString:self];
    
    NSString *tempDisplayName = [self displayName];
    NSLog(@"display name %@", tempDisplayName);
    NSRange textRange;
    textRange =[tempDisplayName rangeOfString:@"errlog.BIR"];
    
    if(textRange.location != NSNotFound)
    {
        [Status_LED setImage:[NSImage imageNamed:@"amber.png"]];
        [_parseProcessIndicator setHidden:YES];
        //
        // start process of parsing file
        //
        BOOL results = [processbirfile validateFileContents:temp : filenameString : filePath];
        if (results) {
            
            [BIRLogValid_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
        }else {
            [BIRLogValid_LED setImage:[NSImage imageNamed:@"amber.png"]];
        }
    }else{
        NSAlert *alert = [[NSAlert alloc] init];
        [alert setMessageText:@"The log file name doesn't match log file Contents.\rCheck the name of file and contents!!\r\rProper BIR Naming: errlog.BIRYYMMDDHHMMSS.txt \rRename file, reopen and parse."];
        [alert runModal];
        NSLog(@"File name:%@ doesn't match what is contained in BIR Log.", tempDisplayName);
        [_parseProcessIndicator setHidden:YES];
    }
//[_parseProcessIndicator setHidden:YES];
}

//
//
//
- (NSData *)dataOfType:(NSString *)typeName error:(NSError **)outError
{
    NSDictionary * zDict;
    
    if ([typeName compare:@"public.plain-text"] == NSOrderedSame ) {
        zDict = @{NSDocumentTypeDocumentAttribute: NSPlainTextDocumentType};
    } else {
        NSLog(@"ERROR: dataOfType pTypeName=%@",typeName);
        if (outError != NULL) {
            
            *outError = [NSError errorWithDomain:NSOSStatusErrorDomain
                                            code:unimpErr
                                        userInfo:NULL];
        }
        return NULL;
    } // end if
    
    NSMutableString *tempString = [self getString];
    NSData * zData = [tempString dataUsingEncoding:NSASCIIStringEncoding];
    return zData;
    
}

//
//
//
- (BOOL)readFromData:(NSData *)data ofType:(NSString *)typeName error:(NSError **)outError
{
    BOOL readSuccess = NO;
    
    
    /*NSDictionary *attributes = [[NSDictionary alloc] initWithObjectsAndKeys:
     [NSFont fontWithName:@"Monaco" size:26], NSFontAttributeName,
     [NSColor greenColor], NSForegroundColorAttributeName, nil];*/
    
    /*
     NSAttributedString *fileContents = [[NSAttributedString alloc]
     initWithData:data
     options:nil
     documentAttributes:&attributes
     error:outError]; 
     */
    
    
    NSString *urlString = [[self fileURL] absoluteString];
    NSLog(@"File: %@", urlString);
    filenameString = [urlString lastPathComponent];
    filenameString = [filenameString stringByReplacingOccurrencesOfString:@".txt" withString:@""];
    
    content = [[NSString alloc] initWithData:data
                                    encoding:NSUTF8StringEncoding];
    
    [self makeCopyOfBIRString:content];
    
    
    if (content) {
        readSuccess = YES;
        temp = content;
        temp = [temp stringByAppendingString:@"\n\nEND OF FILE\n\n"];
    }
    [self makeFileStorageDirectory];
    return readSuccess;
}

//
//
//
+ (BOOL)autosavesInPlace
{
    return YES;
}

+ (BOOL)applicationShouldOpenUntitledFile:(NSApplication *)sender{
    return NO;
}

//
// update text
//
- (IBAction)appendString:(id)sender
{
    
    NSAttributedString  *rr = [[NSAttributedString alloc] initWithString:temp];
    storage   = [documentTextView textStorage];
    storage.font = [NSFont fontWithName:@"Monaco" size:10.0];
    [storage beginEditing];
    [storage appendAttributedString:rr];
    [storage endEditing];
    
    documentTextView.font = [NSFont fontWithName:@"Monaco" size:10.0];
    //[[[textView textStorage] mutableString] appendString: myString];
}

//
//
//
- (void) awakeFromNib
{
}

//
// Get string from textview to append to file
//
- (NSMutableString *)getString
{
    return [[documentTextView textStorage] mutableString];
}

//
//
//
- (IBAction)checkForComplete:(id)sender
{
    
    BOOL test  = [processbirfile results];
    NSLog(@"The value of the bool is %@\n", (test ? @"YES" : @"NO"));
    NSLog(@"buffer locations: %@", [processbirfile locationOfSectionInformation]);
}

//
// RECON status
//
- (IBAction)reconSummaryShow:(id)sender
{
    
    //if (!rddsummary) {
    //  rddsummary = [[RDDSumaryWindowController alloc] init];
    //}
    rddsummary = [[ReconSummaryViewController alloc] init];
    [rddsummary showWindow:self];
    
}

//
// show the error summary
//
- (IBAction)errorSummaryShow:(id)sender
{
    
    
}

@end
