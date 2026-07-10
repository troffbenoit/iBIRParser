//
//  RDDSumaryWindowController.m
//  iBIRParser
//
//  Created by Stanley Benoit on 5/7/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "ReconSummaryViewController.h"
#import "RDDdiag.h"

//GIT Test
//remote branch test


@interface ReconSummaryViewController ()

@end

@implementation ReconSummaryViewController
@synthesize IDD_Unit_LED;
@synthesize ScanPC_Unit_LED;
@synthesize GCIFD_4_Status;
@synthesize GCIFD_3_Status;
@synthesize GCIFD_2_Status;
@synthesize GCIFD_1_Status;
@synthesize RDDU1_Unit_LED;
@synthesize RDDU2_Unit_LED;
@synthesize RDDU3_Unit_LED;
@synthesize RDDU4_Unit_LED;
@synthesize RDDU4_Drive_124_LED;
@synthesize RDDU4_Drive_123_LED;
@synthesize RDDU4_Drive_122_LED;
@synthesize RDDU4_Drive_121_LED;
@synthesize RDDU4_Drive_120_LED;
@synthesize RDDU3_Drive_124_LED;
@synthesize RDDU3_Drive_123_LED;
@synthesize RDDU3_Drive_122_LED;
@synthesize RDDU3_Drive_121_LED;
@synthesize RDDU3_Drive_120_LED;
@synthesize RDDU2_Drive_124_LED;
@synthesize RDDU2_Drive_123_LED;
@synthesize RDDU2_Drive_122_LED;
@synthesize RDDU2_Drive_121_LED;
@synthesize RDDU2_Drive_120_LED;
@synthesize RDDU1_Drive_124_LED;
@synthesize RDDU1_Drive_123_LED;
@synthesize RDDU1_Drive_122_LED;
@synthesize RDDU1_Drive_121_LED;
@synthesize RDDU1_Drive_120_LED;
@synthesize Rack2_Slot_RTM_LED;
@synthesize Rack1_Slot_RTM_LED;
@synthesize Rack2_Slot_19_LED;
@synthesize Rack2_Slot_18_LED;
@synthesize Rack2_Slot_17_LED;
@synthesize Rack2_Slot_16_LED;
@synthesize Rack2_Slot_15_LED;
@synthesize Rack2_Slot_14_LED;
@synthesize Rack2_Slot_13_LED;
@synthesize Rack2_Slot_12_LED;
@synthesize Rack2_Slot_11_LED;
@synthesize Rack2_Slot_10_LED;
@synthesize Rack2_Slot_09_LED;
@synthesize Rack2_Slot__09_LED;
@synthesize Rack2_Slot_08_LED;
@synthesize Rack2_Slot_07_LED;
@synthesize Rack2_Slot_06_LED;
@synthesize Rack2_Slot_05_LED;
@synthesize Rack2_Slot_04_LED;
@synthesize Rack2_Slot_03_LED;
@synthesize Rack2_Slot_02_LED;
@synthesize Rack2_Slot_01_LED;
@synthesize GCIFD_4_LED;
@synthesize GCIFD_3_LED;
@synthesize GCIFD_2_LED;
@synthesize GCIFD_1_LED;
@synthesize Rack1_Slot_19_LED;
@synthesize Rack1_Slot_18_LED;
@synthesize Rack1_Slot_17_LED;
@synthesize Rack1_Slot_16_LED;
@synthesize Rack1_Slot_15_LED;
@synthesize Rack1_Slot_14_LED;
@synthesize Rack1_Slot_13_LED;
@synthesize Rack1_Slot_12_LED;
@synthesize Rack1_Slot_11_LED;
@synthesize Rack1_Slot_10_LED;
@synthesize Rack1_Slot_09_LED;
@synthesize Rack1_Slot_08_LED;
@synthesize Rack1_Slot_07_LED;
@synthesize Rack1_Slot_06_LED;
@synthesize Rack1_Slot_05_LED;
@synthesize Rack1_Slot_04_LED;
@synthesize Rack1_Slot_03_LED;
@synthesize Rack1_Slot_02_LED;
@synthesize Rack1_Slot_01_LED;
@synthesize Rack1_Slot_11;
@synthesize Rack1_Slot_10;
@synthesize Rack1_Slot_09;
@synthesize Rack1_Slot_08;
@synthesize Rack1_Slot_07;
@synthesize Rack1_Slot_06;
@synthesize Rack1_Slot_05;
@synthesize Rack1_Slot_04;
@synthesize Rack1_Slot_03;
@synthesize Rack1_Slot_02;
@synthesize Rack1_Slot_01;
@synthesize BirSelect;


- (id)init
{
    self = [super initWithWindowNibName:@"RDDSummaryWindow"];
    
    if (self) {
        [self setBoardsIntoSlots];
        [self clearSlots];
        
    }
    return self;
}

- (void)windowDidLoad
{
    [super windowDidLoad];
    
    //NSMutableArray *content = (NSMutableArray *)[[NSFileManager defaultManager] contentsOfDirectoryAtPath:@"/Users/sbenoit/Documents/iBIRParser"  error:nil];
    
    /*  NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
     NSString *documentsDirectory = [paths objectAtIndex:0];
     
     documentsDirectory = [documentsDirectory stringByAppendingString:@"/iBIRParser/"];
     NSMutableArray *content = (NSMutableArray *)[[NSFileManager defaultManager] contentsOfDirectoryAtPath:documentsDirectory  error:nil];
     
     NSLog(@"content: %@", [content description]);
     NSUInteger index = [content indexOfObject:@".DS_Store"];
     [content removeObject:@".DS_Store"];
     
     [BirSelect addItemsWithObjectValues:content];
     */
    [self updateComboBoxFileList];
    [self clearSlots];
    
    //
    // set all the RDD status LEDs to clear
    [self rddu1ClearLeds];
    [self rddu2ClearLeds];
    [self rddu3ClearLeds];
    [self rddu4ClearLeds];
    [self setSlotClearLED];
    [self setGCIFDClearLED];
    [self iddClearLed];
    [self scanPCClearLED];
}

//
// update combo box
//

- (void)updateComboBoxFileList {
    // Get the Documents directory path
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    if (paths.count == 0) {
        NSLog(@"❌ Error: Could not retrieve the Documents directory.");
        return;
    }

    NSString *documentsDirectory = [paths[0] stringByAppendingPathComponent:@"iBIRParser"];

    // Get the list of files in the directory
    NSError *error = nil;
    NSArray *content = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:documentsDirectory error:&error];

    if (error) {
        NSLog(@"❌ Error reading directory %@: %@", documentsDirectory, error.localizedDescription);
        return;
    }

    // Remove hidden system files like .DS_Store
    NSPredicate *filter = [NSPredicate predicateWithFormat:@"SELF != '.DS_Store'"];
    NSArray *filteredContent = [content filteredArrayUsingPredicate:filter];

    NSLog(@"📂 Available Files: %@", filteredContent);

    // Update UI on the main thread
    dispatch_async(dispatch_get_main_queue(), ^{
        [BirSelect removeAllItems]; // Clear existing items
        [BirSelect addItemsWithObjectValues:filteredContent];
    });
}
/*
- (void)updateComboBoxFileList
{
    
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = paths[0];
    
    documentsDirectory = [documentsDirectory stringByAppendingString:@"/iBIRParser/"];
    NSMutableArray *content = (NSMutableArray *)[[NSFileManager defaultManager] contentsOfDirectoryAtPath:documentsDirectory  error:nil];
    
    NSLog(@"content: %@", [content description]);
    //NSUInteger index = [content indexOfObject:@".DS_Store"];
    [content removeObject:@".DS_Store"];
    
    [BirSelect addItemsWithObjectValues:content];
}
 */
- (void)clearSlots
{
    // Clear blank slot's no fast recon
    [Rack1_Slot_01 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_02 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_03 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_04 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_05 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_06 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_07 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_08 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_09 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_10 setImage:[NSImage imageNamed:@"blank.png"]];
    [Rack1_Slot_11 setImage:[NSImage imageNamed:@"blank.png"]];
    
    //Clear LED's
    [Rack1_Slot_01_LED setHidden:YES];
    [Rack1_Slot_02_LED setHidden:YES];
    [Rack1_Slot_03_LED setHidden:YES];
    [Rack1_Slot_04_LED setHidden:YES];
    [Rack1_Slot_05_LED setHidden:YES];
    [Rack1_Slot_06_LED setHidden:YES];
    [Rack1_Slot_07_LED setHidden:YES];
    [Rack1_Slot_08_LED setHidden:YES];
    [Rack1_Slot_09_LED setHidden:YES];
    [Rack1_Slot_10_LED setHidden:YES];
    [Rack1_Slot_11_LED setHidden:YES];
}

//
// Clear RDDU1 LEDS
// Set to clear led
- (void)rddu1ClearLeds
{
    [RDDU1_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU1_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU1_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU1_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU1_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}

//
// Clear RDDU2 LEDS
// Set to clear led
- (void)rddu2ClearLeds
{
    [RDDU2_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU2_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU2_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU2_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}

//
// Clear RDDU3 LEDS
// Set to clear led
- (void)rddu3ClearLeds
{
    [RDDU3_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU3_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU3_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU3_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}

//
// Clear RDDU4 LEDS
// Set to clear led
- (void)rddu4ClearLeds
{
    [RDDU4_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU4_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU4_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU4_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU4_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}

//
// Clear IDD LED
//
- (void)iddClearLed
{
    [IDD_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}

//
// Scan PC LED Clear
- (void)scanPCClearLED
{
    [ScanPC_Unit_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
}


//
// Set LED on on slots to clear
//
- (void)setSlotClearLED
{
    //
    // Rack 1
    [Rack1_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [_Rack1_Slot_19_Error setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [_Rack1_Slot_18_Error setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [_Rack1_Slot_17_Error setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [_Rack1_Slot_16_Error setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    
    //
    // Rack2
    [Rack2_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    
    
}

//
// Clear GCIF-D's
//
- (void)setGCIFDClearLED
{
    [GCIFD_1_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_2_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_3_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_4_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    
    GCIFD_1_Status.stringValue = @"Status = 0";
    GCIFD_2_Status.stringValue = @"Status = 0";
    GCIFD_3_Status.stringValue = @"Status = 0";
    GCIFD_4_Status.stringValue = @"Status = 0";
    
}
//
// Get BIR master file name from selector
//
- (IBAction)getBIRMasterFileName:(id)sender
{
    NSString *fileCreatedName = @"";
    NSString *tempString = @"";
    // NSUInteger numberOfItems = 0;
    // NSUInteger indexOfItems = 0;
    NSString *blah = nil;
    
    
    //numberOfItems = [sender numberOfItems];
    // indexOfItems = [sender indexOfSelectedItem];
    //blah = [BirSelect itemObjectValueAtIndex:indexOfItems];
    
    blah = [BirSelect objectValueOfSelectedItem];
    NSLog(@"Item Selected: %@", blah);
    
    
    //if(blah==(id) [NSNull null] || [blah length]==0 || blah == @"")
    if (blah == (id) [NSNull null] || [blah length] == 0 || [blah  isEqualToString:@""]){
        NSLog(@"item string = null");
    }else{
        //
        // Clear slots
        [self clearSlots];
        [self rddu1ClearLeds];
        [self rddu2ClearLeds];
        [self rddu3ClearLeds];
        [self rddu4ClearLeds];
        [self setGCIFDClearLED];
        
        // Section
        
        // Board rack 1
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"Board Configuration_R1_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if(![tempString length])
        {
            empty = TRUE;
        }else{
            empty = FALSE;
        }
        
        // take the tempString and parse out the contents
        NSInteger boardCount = [self getRackOneBoardConfiguration:tempString];
        NSLog(@"Board Count = %ld", boardCount);
        
        //
        // Rack 1 no log info
        if (boardCount < 8)
        {
            [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [_Rack1_Slot_19_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [_Rack1_Slot_18_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [_Rack1_Slot_17_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [_Rack1_Slot_16_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            
        }else{
            NSLog(@"Rack 1 not empty");
        }
        
        //
        // RDDU1
        // Opens tRDDU1_Info_XXX.txt file and parse values
        //
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"tRDDU1_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self statusRDDU1:tempString];
        }else {
            NSLog(@"RDDU1 Info file parse resulted in nil");
        }
        
        //
        // RDDU2
        //
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"tRDDU2_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self statusRDDU2:tempString];
        }else {
            NSLog(@"RDDU2 Info file parse resulted in nil");
        }
        
        //
        // RDDU3
        //
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"tRDDU3_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self statusRDDU3:tempString];
        }else {
            NSLog(@"RDDU3 Info file parse resulted in nil");
        }
        
        
        //
        // RDDU4
        //
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"tRDDU4_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self statusRDDU4:tempString];
        }else {
            NSLog(@"RDDU4 Info file parse resulted in nil");
        }
        
        
        //
        // SCSI_ERR
        //
        blah = [BirSelect objectValueOfSelectedItem];
        fileCreatedName = @"SCSI_ERR.c_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        [self scsiError:tempString];
        
        
        //
        // Gantry Status
        // PRETASK.c
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"PRETASK.c_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self pretask:tempString];
        }else {
            NSLog(@"Gantry Status info file parse = nil");
        }
        
        
        //Rack #1
        // Node Assetion aka slot error
        // Errors Found looking for slot error Rack 1
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"Errors Found_R1_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self slotErrorRack1:tempString];
        }else {
            NSLog(@"RECTASK.c Rack #1 info file parse = nil");
        }
        
        
        // Rack #2
        // Node Assetion aka slot error
        // Errors Found looking for slot error Rack 2
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"Errors Found_R2_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self slotErrorRack2:tempString];
        }else {
            NSLog(@"RECTASK.c Rack #2 info file parse = nil");
        }
        
        
        // Rack #1 ISPDC check
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"GIFtask.c_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self gifTaskRack1:tempString];
        }else {
            NSLog(@"GIFtask.c Rack #1 info file parse = nil");
            [Rack1_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack1_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
        
        // Check ISPHost.c
        // Rack 1 RTM
        // Rack 2 RTM
        // Scan PC
        // IDD
        blah = [BirSelect objectValueOfSelectedItem];
        NSLog(@"Item Selected: %@", blah);
        fileCreatedName = @"ISPHost.c_Info_";
        fileCreatedName = [fileCreatedName stringByAppendingString:blah];
        tempString = [self openSelectedSectionInfoTextFile:blah :fileCreatedName];
        if ([tempString length] > 0) {
            [self checkISPDevices:tempString];
        }else {
            NSLog(@"ISPHost.c info file parse = nil");
            [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [IDD_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            [ScanPC_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
}

//
// get board configuration of Rack 1
//
- (NSUInteger)getRackOneBoardConfiguration:(NSString *)fileContents
{
    NSUInteger boardCount = 0;
    NSString *tempString = @"";
    NSUInteger count = 0;
    
    //NSArray *boardConfig = [[NSArray alloc] init];
    NSArray *boardConfig = nil;
    //  NSArray *slotLabels = [[NSArray alloc] init];
    NSArray *slotLabels = nil;
    // NSArray *boardType = [[NSArray alloc] init];
    //NSArray *boardType = nil;
    // break up the file contents into MutableArray
    boardConfig = [fileContents componentsSeparatedByString:@"\n"];
    
    
    
    if ([boardConfig count] >= 6) {
        
        // get slot count
        // from array
        for (NSString *foo in boardConfig){
            if ([foo rangeOfString:@"Slot"].location == NSNotFound) {
                NSLog(@"string does not contain Slot");
                count++;
            } else {
                tempString = boardConfig[count];
                slotLabels = [tempString componentsSeparatedByString:@" "];
                break;
            }
        }
        
        // check value for numeric value
        NSNumberFormatter *numberValue = [[NSNumberFormatter alloc] init];
        
        for (NSString *foo in slotLabels){
            NSNumber *tempNum = [numberValue numberFromString:foo];
            if (tempNum) {
                NSLog(@"Slot: %@", tempNum);
                if ([tempNum isEqualToNumber:@1]) {
                    [Rack1_Slot_01 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_01_LED setHidden:NO];
                    [Rack1_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    
                }
                if ([tempNum isEqualToNumber:@2]) {
                    [Rack1_Slot_02 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_02_LED setHidden:NO];
                    [Rack1_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    
                }
                if ([tempNum isEqualToNumber:@3]) {
                    [Rack1_Slot_03 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_03_LED setHidden:NO];
                    [Rack1_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    
                }
                if ([tempNum isEqualToNumber:@4]) {
                    [Rack1_Slot_04 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_04_LED setHidden:NO];
                    [Rack1_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    
                }
                if ([tempNum isEqualToNumber:@5]) {
                    [Rack1_Slot_05 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_05_LED setHidden:NO];
                    [Rack1_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    
                }
                if ([tempNum isEqualToNumber:@6]) {
                    [Rack1_Slot_06 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_06_LED setHidden:NO];
                    [Rack1_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                if ([tempNum isEqualToNumber:@7]) {
                    [Rack1_Slot_07 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_07_LED setHidden:NO];
                    [Rack1_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                if ([tempNum isEqualToNumber:@8]) {
                    [Rack1_Slot_08 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_08_LED setHidden:NO];
                    [Rack1_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                if ([tempNum isEqualToNumber:@9]) {
                    [Rack1_Slot_09 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_09_LED setHidden:NO];
                    [Rack1_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                if ([tempNum isEqualToNumber:@10]) {
                    [Rack1_Slot_10 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_10_LED setHidden:NO];
                    [Rack1_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                if ([tempNum isEqualToNumber:@11]) {
                    [Rack1_Slot_11 setImage:[NSImage imageNamed:@"MHR-BP.png"]];
                    [Rack1_Slot_11_LED setHidden:NO];
                    [Rack1_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                }
                
            }
        }
    }
    [Rack1_Slot_12_LED setHidden:NO];
    [Rack1_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_13_LED setHidden:NO];
    [Rack1_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_14_LED setHidden:NO];
    [Rack1_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_15_LED setHidden:NO];
    [Rack1_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_16_LED setHidden:NO];
    [Rack1_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [_Rack1_Slot_16_Error setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_17_LED setHidden:NO];
    [Rack1_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [_Rack1_Slot_17_Error setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_18_LED setHidden:NO];
    [Rack1_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [_Rack1_Slot_18_Error setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack1_Slot_19_LED setHidden:NO];
    [Rack1_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [_Rack1_Slot_19_Error setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    //[Rack1_Slot_RTM_LED setHidden:NO];
    //[Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    // Rack 2
    [Rack2_Slot_01_LED setHidden:NO];
    [Rack2_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_02_LED setHidden:NO];
    [Rack2_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_03_LED setHidden:NO];
    [Rack2_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_04_LED setHidden:NO];
    [Rack2_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_05_LED setHidden:NO];
    [Rack2_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_06_LED setHidden:NO];
    [Rack2_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_07_LED setHidden:NO];
    [Rack2_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_08_LED setHidden:NO];
    [Rack2_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_09_LED setHidden:NO];
    [Rack2_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_10_LED setHidden:NO];
    [Rack2_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_11_LED setHidden:NO];
    [Rack2_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_12_LED setHidden:NO];
    [Rack2_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_13_LED setHidden:NO];
    [Rack2_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_14_LED setHidden:NO];
    [Rack2_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_15_LED setHidden:NO];
    [Rack2_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_16_LED setHidden:NO];
    [Rack2_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_17_LED setHidden:NO];
    [Rack2_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_18_LED setHidden:NO];
    [Rack2_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_19_LED setHidden:NO];
    [Rack2_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    [Rack2_Slot_RTM_LED setHidden:NO];
    [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    //
    // GCIF
    [GCIFD_1_LED setHidden:NO];
    [GCIFD_1_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_2_LED setHidden:NO];
    [GCIFD_2_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_3_LED setHidden:NO];
    [GCIFD_3_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    [GCIFD_4_LED setHidden:NO];
    [GCIFD_4_LED setImage:[NSImage imageNamed:@"LED_Clear.png"]];
    
    //
    // IDD
    
    boardCount = [boardConfig count];
    return  boardCount;
    
}

//
// Check board configuration file and
// set the proper image to the proper slot for Rack 1 and Rack 2
- (void)setBoardsIntoSlots
{
    
    Rack1_Slots = 11;
    
}

//
// Open select section parse text file
- (NSString *)openSelectedSectionInfoTextFile:(NSString *)sectionName : (NSString *)sectionFileName
{
    NSString *tempString = @"";
    // NSString *theContents = @"";
    NSString *filePath = @"";
    NSData *dataBuffer;
    NSError *error;
    
    // Get directory path info
    NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDirectory = paths[0];
    
    documentsDirectory = [documentsDirectory stringByAppendingString:@"/iBIRParser"];
    filePath = [NSString stringWithFormat:@"%@/%@/%@.txt", documentsDirectory, sectionName, sectionFileName];
    
    //
    // see if the file exists
    NSFileManager *filemgr;
    
    filemgr = [NSFileManager defaultManager];
    
    if ([filemgr fileExistsAtPath: filePath] == YES){
        NSLog (@"File exists: %@", filePath);
        dataBuffer = [filemgr contentsAtPath: filePath];
        // tempString = [NSString stringWithUTF8String:[dataBuffer bytes]];
        // tempString = [NSString stringWithContentsOfFile:filePath];
        tempString = [NSString stringWithContentsOfFile:filePath encoding:NSUTF8StringEncoding error:nil];
        if (tempString == nil) {
            NSLog(@"Error reading file at %@\n%@", filePath, [error localizedFailureReason]);
        }
        NSLog(@"File %@ open and errors = %@\n", filePath, [error localizedFailureReason]);
    }
    else
    {
        NSLog (@"File not found:%@", filePath);
        
    }
    NSLog(@"OpenSelectedSectionInfoTextFile: %@", tempString);
    return tempString;
    
}


//    Test methods to find failure points in text files
//

//
// Get status of RDDU1
//

- (void)statusRDDU1:(NSString *)fileContents
{
    NSLog(@"RDDU1: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    //NSMutableArray *led_status_info = nil;
    
    
    // Set unit to Green Condition prior to test's
    [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    //
    // Test for RAID Not Ready
    NSString *search = @"ERROR - RAID is NOT Ready";
    
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU1: NO ERROR - RAID is NOT Ready");
    }
    
    //
    // Test for Transport Error: Port Unavailble
    search = @"Transport Error: Port Unavailable";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU1: Transport Error: Port Unavailable");
    }
    
    //
    // Test for Transport Error: Timeout
    search = @"Transport Error: Timeout";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU1: Transport Error: Timeout");
    }
    
    
    //
    // Test for Maintenance Required
    search = @"MAINTENANCE REQUIRED FOR RDD1";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU1_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU1: MAINTENANCE REQUIRED FOR RDD1");
    }
    
    //
    // check each drive
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 120"].location == NSNotFound) {
            [RDDU1_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU1_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 121"].location == NSNotFound) {
            [RDDU1_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU1_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 122"].location == NSNotFound) {
            [RDDU1_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU1_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 123"].location == NSNotFound) {
            [RDDU1_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU1_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 124"].location == NSNotFound) {
            [RDDU1_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU1_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
}

//
// Get status of RDDU2
//

- (void)statusRDDU2:(NSString *)fileContents
{
    NSLog(@"RDDU2: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    
    // Set unit to Green Condition prior to test's
    [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    //
    // Test for RAID Not Ready
    NSString *search = @"ERROR - RAID is NOT Ready";
    
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: NO ERROR - RAID is NOT Ready");
    }
    
    //
    // Test for Transport Error: Port Unavailble
    search = @"Transport Error: Port Unavailable";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Transport Error: Port Unavailable");
    }
    
    //
    // Test for Transport Error: Timeout
    search = @"Transport Error: Timeout";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Transport Error: Timeout");
    }
    
    
    //
    // Test for Maintenance Required
    search = @"MAINTENANCE REQUIRED FOR RDD1";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: MAINTENANCE REQUIRED FOR RDD1");
    }
    
    //
    // check each drive
    //
    // Check for  Disk Ready
    // Check for Disk Broken
    //
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 120"].location == NSNotFound) {
            [RDDU2_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU2_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 120 being broken
    search = @"RDD2 Disk 120 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Disk 120 is BROKEN");
    }
    
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 121"].location == NSNotFound) {
            [RDDU2_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU2_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 121 being broken
    search = @"RDD2 Disk 121 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Disk 121 is BROKEN");
    }
    
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 122"].location == NSNotFound) {
            [RDDU2_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU2_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 122 being broken
    search = @"RDD2 Disk 122 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Disk 122 is BROKEN");
    }
    
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 123"].location == NSNotFound) {
            [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 123 being broken
    search = @"RDD2 Disk 123 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Disk 123 is BROKEN");
    }
    
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 124"].location == NSNotFound) {
            [RDDU2_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU2_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 124 being broken
    search = @"RDD2 Disk 124 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU2_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU2: Disk 123 is BROKEN");
    }
}

//
// Get status of RDDU3
//
- (void)statusRDDU3:(NSString *)fileContents
{
    NSLog(@"RDDU3: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    // Set unit to Green Condition prior to test's
    [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    //
    // Test for RAID Not Ready
    NSString *search = @"ERROR - RAID is NOT Ready";
    
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: NO ERROR - RAID is NOT Ready");
    }
    
    //
    // Test for Transport Error: Port Unavailble
    search = @"Transport Error: Port Unavailable";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Transport Error: Port Unavailable");
    }
    
    //
    // Test for Transport Error: Timeout
    search = @"Transport Error: Timeout";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Transport Error: Timeout");
    }
    
    //
    // Test for Maintenance Required
    search = @"MAINTENANCE REQUIRED FOR RDD1";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: MAINTENANCE REQUIRED FOR RDD1");
    }
    
    //
    // check each drive
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 120"].location == NSNotFound) {
            [RDDU3_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU3_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 120 being broken
    search = @"RDD3 Disk 120 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Disk 120 is BROKEN");
    }
    
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 121"].location == NSNotFound) {
            [RDDU3_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU3_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 121 being broken
    search = @"RDD3 Disk 121 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Disk 121 is BROKEN");
    }
    
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 122"].location == NSNotFound) {
            [RDDU3_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU3_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 122 being broken
    search = @"RDD3 Disk 122 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Disk 122 is BROKEN");
    }
    
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 123"].location == NSNotFound) {
            [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 123 being broken
    search = @"RDD3 Disk 123 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Disk 123 is BROKEN");
    }
    
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 124"].location == NSNotFound) {
            [RDDU3_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU3_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 124 being broken
    search = @"RDD3 Disk 124 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU3_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU3: Disk 124 is BROKEN");
    }
}

//
// Get status of RDDU4
//
- (void)statusRDDU4:(NSString *)fileContents
{
    NSLog(@"RDDU4: %@", fileContents);
    //NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    // Set unit to Green Condition prior to test's
    [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
    
    //
    // Test for RAID Not Ready
    NSString *search = @"ERROR - RAID is NOT Ready";
    
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: NO ERROR - RAID is NOT Ready");
    }
    
    //
    // Test for Transport Error: Port Unavailble
    search = @"Transport Error: Port Unavailable";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Transport Error: Port Unavailable");
    }
    
    //
    // Test for Transport Error: Timeout
    search = @"Transport Error: Timeout";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Transport Error: Timeout");
    }
    
    
    //
    // Test for Maintenance Required
    search = @"MAINTENANCE REQUIRED FOR RDD1";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: MAINTENANCE REQUIRED FOR RDD1");
    }
    
    //
    // check each drive
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 120"].location == NSNotFound) {
            [RDDU4_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU4_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 120 being broken
    search = @"RDD4 Disk 120 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Disk 120 is BROKEN");
    }
    
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 121"].location == NSNotFound) {
            [RDDU4_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU4_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 121 being broken
    search = @"RDD4 Disk 121 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Disk 121 is BROKEN");
    }
    
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 122"].location == NSNotFound) {
            [RDDU4_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU4_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    
    // Check for Disk 122 being broken
    search = @"RDD4 Disk 122 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Disk 122 is BROKEN");
    }
    
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 123"].location == NSNotFound) {
            [RDDU4_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU4_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    
    // Check for Disk 123 being broken
    search = @"RDD4 Disk 123 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Disk 123 is BROKEN");
    }
    
    
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Disk 124"].location == NSNotFound) {
            [RDDU4_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        } else {
            if ([foo rangeOfString:@"Ready"].location != NSNotFound) {
                [RDDU4_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }
    }
    // Check for Disk 124 being broken
    search = @"RDD4 Disk 124 is BROKEN";
    if ([fileContents rangeOfString:search].location != NSNotFound) {
        [RDDU4_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        NSLog(@"RDDU4: Disk 124 is BROKEN");
    }
}

//
// SCSI Error
// fileContents = SCSI_ERR.c file contents
//
- (void)scsiError:(NSString *)fileContents
{
    NSLog(@"SCSI_ERR.c: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // RDDU1
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU1"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 120"].location != NSNotFound) {
                [RDDU1_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU1"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 121"].location != NSNotFound) {
                [RDDU1_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU1"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 122"].location != NSNotFound) {
                [RDDU1_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU1"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 123"].location != NSNotFound) {
                [RDDU1_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU1"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 124"].location != NSNotFound) {
                [RDDU1_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    
    // RDDU2
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU2"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 120"].location != NSNotFound) {
                [RDDU2_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU2"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 121"].location != NSNotFound) {
                [RDDU2_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU2"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 122"].location != NSNotFound) {
                [RDDU2_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU2"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 123"].location != NSNotFound) {
                [RDDU2_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU2"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 124"].location != NSNotFound) {
                [RDDU2_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    
    // RDDU3
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU3"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 120"].location != NSNotFound) {
                [RDDU3_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU3"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 121"].location != NSNotFound) {
                [RDDU3_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU3"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 122"].location != NSNotFound) {
                [RDDU3_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU3"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 123"].location != NSNotFound) {
                [RDDU3_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU3"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 124"].location != NSNotFound) {
                [RDDU3_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    
    // RDDU4
    // Disk 120
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU4"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 120"].location != NSNotFound) {
                [RDDU4_Drive_120_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 121
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU4"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 121"].location != NSNotFound) {
                [RDDU4_Drive_121_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 122
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU4"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 122"].location != NSNotFound) {
                [RDDU4_Drive_122_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 123
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU4"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 123"].location != NSNotFound) {
                [RDDU4_Drive_123_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
    // Disk 124
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"tRDDU4"].location != NSNotFound) {
            if ([foo rangeOfString:@"Error on disk 124"].location != NSNotFound) {
                [RDDU4_Drive_124_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                break;
            }
        }
    }
}

//
// Rack 1 slot failure test
//
- (void)rack1SlotFailure:(NSString *)fileContents
{
    
    
}
//
// GIFtask.c
// Check to see if ISP's are up
//
- (void)gifTaskRack1:(NSString *)fileContents
{
    NSLog(@"GIFtask: %@", fileContents);
    //NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // ISPDC_0 ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GCIFAD reports ready status ISPDC_0"].location != NSNotFound) {
            [Rack1_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
            break;
        }else {
            [Rack1_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
    // ISPDC_1 ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GCIFAD reports ready status ISPDC_1"].location != NSNotFound) {
            [Rack1_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
            break;
        }else {
            [Rack1_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
    // ISPDC_2 ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GCIFAD reports ready status ISPDC_2"].location != NSNotFound) {
            [Rack1_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
            break;
        }else {
            [Rack1_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
    // ISPDC_3 ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GCIFAD reports ready status ISPDC_3"].location != NSNotFound) {
            [Rack1_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
            break;
        }else {
            [Rack1_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
}

//
// PRETASK.c
//
- (void)pretask:(NSString *)fileContents
{
    NSLog(@"PRETASK.c: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GantryStatus[0] = "].location != NSNotFound) {
            if ([foo rangeOfString:@" = 0"].location != NSNotFound) {
                [GCIFD_1_LED  setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                GCIFD_1_Status.stringValue = @"Status = 0";
                
            }else if([foo rangeOfString:@" = 1"].location !=NSNotFound){
                [GCIFD_1_LED  setImage:[NSImage imageNamed:@"LEDYellow.png"]];
                GCIFD_1_Status.stringValue = @"Status = 1";
            }else if([foo rangeOfString:@" = 2"].location !=NSNotFound){
                [GCIFD_1_LED  setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                GCIFD_1_Status.stringValue = @"Status = 2";
            }
        }
    }
    
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GantryStatus[1] = "].location != NSNotFound) {
            if ([foo rangeOfString:@" = 0"].location != NSNotFound) {
                [GCIFD_2_LED  setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                GCIFD_2_Status.stringValue = @"Status = 0";
                
            }else if([foo rangeOfString:@" = 1"].location !=NSNotFound){
                [GCIFD_2_LED  setImage:[NSImage imageNamed:@"LEDYellow.png"]];
                GCIFD_2_Status.stringValue = @"Status = 1";
            }else if([foo rangeOfString:@" = 2"].location !=NSNotFound){
                [GCIFD_2_LED  setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                GCIFD_2_Status.stringValue = @"Status = 2";
            }
        }
    }
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GantryStatus[2] = "].location != NSNotFound) {
            if ([foo rangeOfString:@" = 0"].location != NSNotFound) {
                [GCIFD_3_LED  setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                GCIFD_3_Status.stringValue = @"Status = 0";
            }else if([foo rangeOfString:@" = 1"].location !=NSNotFound){
                [GCIFD_3_LED  setImage:[NSImage imageNamed:@"LEDYellow.png"]];
                GCIFD_3_Status.stringValue = @"Status = 1";
            }else if([foo rangeOfString:@" = 2"].location !=NSNotFound){
                [GCIFD_3_LED  setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                GCIFD_3_Status.stringValue = @"Status = 2";
            }
        }
    }
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"GantryStatus[3] = "].location != NSNotFound) {
            if ([foo rangeOfString:@" = 0"].location != NSNotFound) {
                [GCIFD_4_LED  setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
                GCIFD_4_Status.stringValue = @"Status = 0";
            }else if([foo rangeOfString:@" = 1"].location !=NSNotFound){
                [GCIFD_4_LED  setImage:[NSImage imageNamed:@"LEDYellow.png"]];
                GCIFD_4_Status.stringValue = @"Status = 1";
            }else if([foo rangeOfString:@" = 2"].location !=NSNotFound){
                [GCIFD_4_LED  setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                GCIFD_4_Status.stringValue = @"Status = 2";
            }
        }
    }
}

//
// Rack #1
// Errors Found
// Slot Error rack 1
- (void)slotErrorRack1:(NSString *)fileContents
{
    NSLog(@"Errors Found_R1_: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // slot Error
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Slot"].location != NSNotFound) {
            if ([foo rangeOfString:@"Slot 1,"].location != NSNotFound) {
                [Rack1_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 2,"].location != NSNotFound){
                [Rack1_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 3,"].location != NSNotFound){
                [Rack1_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 4,"].location != NSNotFound){
                [Rack1_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 5,"].location != NSNotFound){
                [Rack1_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 6,"].location != NSNotFound){
                [Rack1_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 7,"].location != NSNotFound){
                [Rack1_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 8,"].location != NSNotFound){
                [Rack1_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 9,"].location != NSNotFound){
                [Rack1_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 10,"].location != NSNotFound){
                [Rack1_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 11,"].location != NSNotFound){
                [Rack1_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 12,"].location != NSNotFound){
                [Rack1_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 13,"].location != NSNotFound){
                [Rack1_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 14,"].location != NSNotFound){
                [Rack1_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 15,"].location != NSNotFound){
                [Rack1_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 16,"].location != NSNotFound){
                [_Rack1_Slot_16_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 17,"].location != NSNotFound){
                [_Rack1_Slot_17_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 18,"].location != NSNotFound){
                [_Rack1_Slot_18_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 19,"].location != NSNotFound){
                [_Rack1_Slot_19_Error setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 20,"].location != NSNotFound){
                [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }
        }
        
    }
}


//
// Rack #2
// Errors found
// Slot Errors Rack 2
- (void)slotErrorRack2:(NSString *)fileContents
{
    NSLog(@"Errors Found_R2_: %@", fileContents);
    // NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // slot Error
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"Slot"].location != NSNotFound) {
            if ([foo rangeOfString:@"Slot 1,"].location != NSNotFound) {
                [Rack1_Slot_01_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 2,"].location != NSNotFound){
                [Rack2_Slot_02_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 3,"].location != NSNotFound){
                [Rack2_Slot_03_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 4,"].location != NSNotFound){
                [Rack2_Slot_04_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 5,"].location != NSNotFound){
                [Rack2_Slot_05_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 6,"].location != NSNotFound){
                [Rack2_Slot_06_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 7,"].location != NSNotFound){
                [Rack2_Slot_07_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 8,"].location != NSNotFound){
                [Rack2_Slot_08_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 9,"].location != NSNotFound){
                [Rack2_Slot_09_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 10,"].location != NSNotFound){
                [Rack2_Slot_10_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 11,"].location != NSNotFound){
                [Rack2_Slot_11_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 12,"].location != NSNotFound){
                [Rack2_Slot_12_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 13,"].location != NSNotFound){
                [Rack2_Slot_13_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 14,"].location != NSNotFound){
                [Rack2_Slot_14_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 15,"].location != NSNotFound){
                [Rack2_Slot_15_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 16,"].location != NSNotFound){
                [Rack2_Slot_16_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 17,"].location != NSNotFound){
                [Rack2_Slot_17_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 18,"].location != NSNotFound){
                [Rack2_Slot_18_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 19,"].location != NSNotFound){
                [Rack2_Slot_19_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }else if([foo rangeOfString:@"Slot 20,"].location != NSNotFound){
                [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }
        }
        
    }
}

//
// Status ISPHost.c
// Check for RTM 1 RTM 2 IDD and Scan PC address
//
- (void)checkISPDevices:(NSString *)fileContents
{
    
    NSLog(@"ISPHost: %@", fileContents);
    //NSArray *fileContentByLine = [[NSArray alloc]init];
    NSArray *fileContentByLine = nil;
    
    fileContentByLine = [fileContents componentsSeparatedByString:@"\n"];
    
    // 0x40 scan pc ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"4 devices found: 0x40"].location != NSNotFound) {
            [ScanPC_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
            break;
        }else {
            [ScanPC_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
    if (!empty){
        // Rack 1 RTM ok?
        for (NSString *foo in fileContentByLine){
            if ([foo rangeOfString:@"4 devices found: "].location != NSNotFound) {
                if ([foo rangeOfString:@"0x41"].location != NSNotFound) {
                    [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                    break;
                }
            }else {
                [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
            }
        }
        
    }else{
        [Rack1_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
    }
    
    
    // Rack 2 RTM ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"4 devices found: "].location != NSNotFound) {
            if ([foo rangeOfString:@"0x42"].location != NSNotFound) {
                [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }else {
            [Rack2_Slot_RTM_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
    // IDD ok?
    for (NSString *foo in fileContentByLine){
        if ([foo rangeOfString:@"4 devices found: "].location != NSNotFound) {
            if ([foo rangeOfString:@"0x43"].location != NSNotFound) {
                [IDD_Unit_LED setImage:[NSImage imageNamed:@"LED_Green_On.png"]];
                break;
            }
        }else {
            [IDD_Unit_LED setImage:[NSImage imageNamed:@"LED_Red_On.png"]];
        }
    }
    
}

@end
