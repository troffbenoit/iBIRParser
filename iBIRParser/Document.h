//
//  Document.h
//  iBIRParser
//
//  Created by Stanley Benoit on 1/17/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import <Cocoa/Cocoa.h>

@class OpenPlist;
@class ProcessBIRFile;
@class ReconSummaryViewController;
@class ErrorSummaryWindowController;

@interface Document : NSDocument{
    
    OpenPlist *openplist;
    ProcessBIRFile *processbirfile;
    ReconSummaryViewController *rddsummary;
    ErrorSummaryWindowController *errorsummaryWindowController;
    
    NSAttributedString *fileContents;
    
    // file string
    NSString *filenameString;
    BOOL fileValid;
    NSString *filePath;
    // 
    NSString *temp;
    
    NSString *start_time;
    NSString *stop_time;
    
    NSDate  *start;
    NSDate  *stop;
   
    NSMutableString *BirContentsCopyString;
    
    
    __weak NSImageView *BIRLogValid_LED;
    __weak NSImageView *Status_LED;
    __weak NSView *documentView;
    __weak NSScrollView *documentScrollView;
    __unsafe_unretained NSTextView *documentTextView;
    __weak NSTextStorage *storage;
   
    
    // progress indicator
    __weak NSProgressIndicator *processIndicator;

    NSProgressIndicator *_parseProcessIndicator;
    BOOL progressIndicatorRunning;
}

@property (weak) IBOutlet NSView *documentView;
@property (weak) IBOutlet NSScrollView *documentScrollView;
@property (unsafe_unretained) IBOutlet NSTextView *documentTextView;
@property (weak) IBOutlet NSTextStorage *storage;
@property (weak) IBOutlet NSImageView *Status_LED;
@property (retain) NSString *temp;
@property (retain, nonatomic) NSMutableString *BirContentsCopyString;
@property (retain) NSString *content;
@property (weak) IBOutlet NSImageView *BIRLogValid_LED;

//
//  Methods
- (NSMutableString *)getString;
- (IBAction)appendString:(id)sender;
- (void)makeFileStorageDirectory;
- (IBAction)checkForComplete:(id)sender;
- (void)saveStringToDocuments:(NSString*) stringToSave fileName:(NSString *)filename;
- (void)makeCopyOfBIRString:(NSString *)BIRContentsString;

//
// Show Recon summary
//
- (IBAction)reconSummaryShow:(id)sender;

//
// show error Summary
//
- (IBAction)errorSummaryShow:(id)sender;





@property (weak) IBOutlet NSProgressIndicator *processIndicator;
@property (strong) IBOutlet NSProgressIndicator *parseProcessIndicator;
@end
