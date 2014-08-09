//
//  RDDSumaryWindowController.h
//  iBIRParser
//
//  Created by Stanley Benoit on 5/7/12.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import <Cocoa/Cocoa.h>

@class RDDdiag;

@interface ReconSummaryViewController : NSWindowController{
    
    RDDdiag *rdddiag;
    BOOL empty;
    
    
    __weak NSComboBox *BirSelect;
    
    
    //
    // Slot Rack #1
    __weak NSImageView *Rack1_Slot_01;
    __weak NSImageView *Rack1_Slot_02;
    __weak NSImageView *Rack1_Slot_03;
    __weak NSImageView *Rack1_Slot_04;
    __weak NSImageView *Rack1_Slot_05;
    __weak NSImageView *Rack1_Slot_06;
    __weak NSImageView *Rack1_Slot_07;
    __weak NSImageView *Rack1_Slot_08;
    __weak NSImageView *Rack1_Slot_09;
    __weak NSImageView *Rack1_Slot_10;
    __weak NSImageView *Rack1_Slot_11;
    
    // LEDS Rack #1
    __weak NSImageView *Rack1_Slot_01_LED;
    __weak NSImageView *Rack1_Slot_02_LED;
    __weak NSImageView *Rack1_Slot_03_LED;
    __weak NSImageView *Rack1_Slot_04_LED;
    __weak NSImageView *Rack1_Slot_05_LED;
    __weak NSImageView *Rack1_Slot_06_LED;
    __weak NSImageView *Rack1_Slot_07_LED;
    __weak NSImageView *Rack1_Slot_08_LED;
    __weak NSImageView *Rack1_Slot_09_LED;
    __weak NSImageView *Rack1_Slot_10_LED;
    __weak NSImageView *Rack1_Slot_11_LED;
    __weak NSImageView *Rack1_Slot_12_LED;
    __weak NSImageView *Rack1_Slot_13_LED;
    __weak NSImageView *Rack1_Slot_14_LED;
    __weak NSImageView *Rack1_Slot_15_LED;
    __weak NSImageView *Rack1_Slot_16_LED;
    __weak NSImageView *Rack1_Slot_17_LED;
    __weak NSImageView *Rack1_Slot_18_LED;
    __weak NSImageView *Rack1_Slot_19_LED;
    __weak NSImageView *Rack1_Slot_RTM_LED;
    
    
    //
    // Slot configuration
    // Rack 1
    NSInteger Rack1_Slots;
    
    
    //
    //Rack 2
    __weak NSImageView *Rack2_Slot_01_LED;
    __weak NSImageView *Rack2_Slot_02_LED;
    __weak NSImageView *Rack2_Slot_03_LED;
    __weak NSImageView *Rack2_Slot_04_LED;
    __weak NSImageView *Rack2_Slot_05_LED;
    __weak NSImageView *Rack2_Slot_06_LED;
    __weak NSImageView *Rack2_Slot_07_LED;
    __weak NSImageView *Rack2_Slot_08_LED;
    __weak NSImageView *Rack2_Slot_09_LED;
    __weak NSImageView *Rack2_Slot_10_LED;
    __weak NSImageView *Rack2_Slot_11_LED;
    __weak NSImageView *Rack2_Slot_12_LED;
    __weak NSImageView *Rack2_Slot_13_LED;
    __weak NSImageView *Rack2_Slot_14_LED;
    __weak NSImageView *Rack2_Slot_15_LED;
    __weak NSImageView *Rack2_Slot_16_LED;
    __weak NSImageView *Rack2_Slot_17_LED;
    __weak NSImageView *Rack2_Slot_18_LED;
    __weak NSImageView *Rack2_Slot_19_LED;
    __weak NSImageView *Rack2_Slot_RTM_LED;
    
    //
    // RDDU1
    __weak NSImageView *RDDU1_Drive_120_LED;
    __weak NSImageView *RDDU1_Drive_121_LED;
    __weak NSImageView *RDDU1_Drive_122_LED;
    __weak NSImageView *RDDU1_Drive_123_LED;
    __weak NSImageView *RDDU1_Drive_124_LED;
    __weak NSImageView *RDDU1_Unit_LED;
    
    //
    // RDDU2
    __weak NSImageView *RDDU2_Drive_120_LED;
    __weak NSImageView *RDDU2_Drive_121_LED;
    __weak NSImageView *RDDU2_Drive_122_LED;
    __weak NSImageView *RDDU2_Drive_123_LED;
    __weak NSImageView *RDDU2_Drive_124_LED;
    __weak NSImageView *RDDU2_Unit_LED;
    
    //
    // RDDU3
    __weak NSImageView *RDDU3_Drive_120_LED;
    __weak NSImageView *RDDU3_Drive_121_LED;
    __weak NSImageView *RDDU3_Drive_122_LED;
    __weak NSImageView *RDDU3_Drive_123_LED;
    __weak NSImageView *RDDU3_Drive_124_LED;
    __weak NSImageView *RDDU3_Unit_LED;
    
    //
    // RDDU4
    __weak NSImageView *RDDU4_Drive_120_LED;
    __weak NSImageView *RDDU4_Drive_121_LED;
    __weak NSImageView *RDDU4_Drive_122_LED;
    __weak NSImageView *RDDU4_Drive_123_LED;
    __weak NSImageView *RDDU4_Drive_124_LED;
    __weak NSImageView *RDDU4_Unit_LED;
    
    //
    // GCIFD LEDS
    __weak NSImageView *GCIFD_1_LED;
    __weak NSImageView *GCIFD_2_LED;
    __weak NSImageView *GCIFD_3_LED;
    __weak NSImageView *GCIFD_4_LED;
    __weak NSTextField *GCIFD_1_Status;
    __weak NSTextField *GCIFD_2_Status;
    __weak NSTextField *GCIFD_3_Status;
    __weak NSTextField *GCIFD_4_Status;
    
    //
    // IDD LEDS
    __weak NSImageView *IDD_Unit_LED;
    
    //
    // Scan PC LED
    __weak NSImageView *ScanPC_Unit_LED;
    
    
}
@property (weak) IBOutlet NSComboBox *BirSelect;
@property (weak) IBOutlet NSImageView *Rack1_Slot_01;
@property (weak) IBOutlet NSImageView *Rack1_Slot_02;
@property (weak) IBOutlet NSImageView *Rack1_Slot_03;
@property (weak) IBOutlet NSImageView *Rack1_Slot_04;
@property (weak) IBOutlet NSImageView *Rack1_Slot_05;
@property (weak) IBOutlet NSImageView *Rack1_Slot_06;
@property (weak) IBOutlet NSImageView *Rack1_Slot_07;
@property (weak) IBOutlet NSImageView *Rack1_Slot_08;
@property (weak) IBOutlet NSImageView *Rack1_Slot_09;
@property (weak) IBOutlet NSImageView *Rack1_Slot_10;
@property (weak) IBOutlet NSImageView *Rack1_Slot_11;
@property (weak) IBOutlet NSImageView *Rack1_Slot_19_Error;
@property (weak) IBOutlet NSImageView *Rack1_Slot_18_Error;
@property (weak) IBOutlet NSImageView *Rack1_Slot_17_Error;
@property (weak) IBOutlet NSImageView *Rack1_Slot_16_Error;


//
// Methods

// 
// Get item selected from pull down
- (IBAction)getBIRMasterFileName:(id)sender;

//
// Update display with proper board config
- (NSUInteger)getRackOneBoardConfiguration:(NSString *)fileContents;

//
// Open select section parse text file
- (NSString *)openSelectedSectionInfoTextFile:(NSString *)sectionName : (NSString *)sectionFileName;

//
// RDDU1
- (void)statusRDDU1:(NSString *)fileContents;

//
// RDDU2
- (void)statusRDDU2:(NSString *)fileContents;

//
// RDDU3

- (void)statusRDDU3:(NSString *)fileContents;


@property (weak) IBOutlet NSImageView *Rack1_Slot_01_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_02_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_03_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_04_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_05_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_06_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_07_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_08_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_09_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_10_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_11_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_12_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_13_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_14_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_15_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_16_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_17_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_18_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_19_LED;
@property (weak) IBOutlet NSImageView *GCIFD_1_LED;
@property (weak) IBOutlet NSImageView *GCIFD_2_LED;
@property (weak) IBOutlet NSImageView *GCIFD_3_LED;
@property (weak) IBOutlet NSImageView *GCIFD_4_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_01_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_02_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_03_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_04_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_05_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_06_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_07_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_08_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot__09_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_09_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_10_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_11_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_12_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_13_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_14_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_15_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_16_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_17_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_18_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_19_LED;
@property (weak) IBOutlet NSImageView *Rack1_Slot_RTM_LED;
@property (weak) IBOutlet NSImageView *Rack2_Slot_RTM_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Drive_120_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Drive_121_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Drive_122_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Drive_123_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Drive_124_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Drive_120_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Drive_121_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Drive_122_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Drive_123_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Drive_124_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Drive_120_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Drive_121_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Drive_122_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Drive_123_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Drive_124_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Drive_120_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Drive_121_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Drive_122_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Drive_123_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Drive_124_LED;
@property (weak) IBOutlet NSImageView *RDDU4_Unit_LED;
@property (weak) IBOutlet NSImageView *RDDU3_Unit_LED;
@property (weak) IBOutlet NSImageView *RDDU2_Unit_LED;
@property (weak) IBOutlet NSImageView *RDDU1_Unit_LED;
@property (weak) IBOutlet NSTextField *GCIFD_1_Status;
@property (weak) IBOutlet NSTextField *GCIFD_2_Status;
@property (weak) IBOutlet NSTextField *GCIFD_3_Status;
@property (weak) IBOutlet NSTextField *GCIFD_4_Status;
@property (weak) IBOutlet NSImageView *IDD_Unit_LED;
@property (weak) IBOutlet NSImageView *ScanPC_Unit_LED;

@end
