000100 IDENTIFICATION DIVISION.                                                 
000200* HOGAN OS390                                                             
000300 PROGRAM-ID. T58012.                                                      
000400 AUTHOR.                                                                  
000500*CRT*************************************************************         
000600*CRV*      UMB  VERSION 5  RELEASE 0  CST 0  MLU 0              *         
000700*CRT*************************************************************         
000800*CRT*  This software contains trade secrets and confidential    *         
000900*CRT*  information which are proprietary to Computer Sciences   *         
001000*CRT*  Corporation.  The use, reproduction, distribution, or    *         
001100*CRT*  disclosure of the software, in whole or in part, without *         
001200*CRT*  the express written permission of Computer Sciences      *         
001300*CRT*  Corporation is prohibited.  This software is also an     *         
001400*CRT*  unpublished work protected under the copyright laws of   *         
001500*CRT*  the United States of America and other countries.  If    *         
001600*CRT*  this software becomes published, the following notice    *         
001700*CRT*  shall apply:                                             *         
001800*CRY*      Copyright (C) 2013 Computer Sciences Corporation     *         
001900*CRT*      All Rights Reserved.                                 *         
002000*CRT*************************************************************         
002100*CRK* UMB5.0.0.0                                                          
002200 DATE-COMPILED.                                                           
002300*****************************************************************         
002400*                                                                         
002500*  This program is an example of how to code a DTS holiday                
002600*  selector, to set holidays that PCD 2003 doesn't have the               
002700*  power to determine.                                                    
002800*                                                                         
002900*  DTS sends the year, month, the PCD 2003 sequence number, and           
003000*  the description fields.   This program responds by (re)setting         
003100*  the year, month and day of the holiday as well as its                  
003200*  description.                                                           
003300*                                                                         
003400*  The sample code in this program determines Easter.                     
003500*  Only the year is needed in this program.  This program                 
003600*  responds with the month and day of the Easter holiday, and an          
003700*  updated description (that contains the year).                          
003800*                                                                         
003900*****************************************************************         
004000 ENVIRONMENT DIVISION.                                                    
004100 CONFIGURATION SECTION.                                                   
004200 SOURCE-COMPUTER. IBM-370.                                                
004300 OBJECT-COMPUTER. IBM-370.                                                
004400 DATA DIVISION.                                                           
004500     EJECT                                                                
004600 WORKING-STORAGE SECTION.                                                 
004700*                                                                         
004800 01  CC-CHANGE-ID.                                                        
004900     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB500'.           
005000*                                                                         
005100 01  FULLWORD-BINARY-VALUES.                                              
005200*    CALL DTS                                                             
005300     05  ACT1900.                                                         
005400         10  FILLER                  PIC 9(8) COMP VALUE 1900.            
005500*    EASTER MONDAY                                                        
005600     05  ACT1918.                                                         
005700         10  FILLER                  PIC 9(8) COMP VALUE 1918.            
005800*    GOOD FRIDAY                                                          
005900     05  ACT1919.                                                         
006000         10  FILLER                  PIC 9(8) COMP VALUE 1919.            
006100*                                                                         
006200 COPY P49003D. *> 000000000000000000000000000000000000000000000000        
006300     EJECT                                                                
006400 LOCAL-STORAGE SECTION.                                                   
006500*                                                                         
006600 01  EASTER-WORK-AREA.                                                    
006700     05  EASTER-DATE.                                                     
006800         10  EASTER-YEAR             PIC 9(4) BINARY.                     
006900         10  EASTER-MONTH            PIC 9(2) BINARY.                     
007000         10  EASTER-DAY              PIC 9(2) BINARY.                     
007100     05  EASTER-GOLDEN-NUMBER        PIC 9(6) BINARY.                     
007200     05  EASTER-CENTURY              PIC 9(3) BINARY.                     
007300     05  EASTER-LEAP-CENTURY         PIC 9(6) BINARY.                     
007400     05  EASTER-LUNAR-CORRECTION     PIC 9(8) BINARY.                     
007500     05  EASTER-SUNDAY-CORRECTION    PIC 9(8) BINARY.                     
007600     05  EASTER-EPACT                PIC 9(8) BINARY.                     
007700     05  EASTER-FULL-MOON            PIC 9(8) BINARY.                     
007800     05  EASTER-WORK1                PIC 9(8) BINARY.                     
007900     05  EASTER-WORK2                PIC 9(8) BINARY.                     
008000*                                                                         
008100*    EASTER MONDAY WORK AREA                                              
008200     05  EASTER-MONDAY-WORK-DATE.                                         
008300         10   EMYEAR                 PIC 9999.                            
008400         10   EMMONTH                PIC 99.                              
008500         10   EMDAY                  PIC 99.                              
008600     05  EASTER-MONDAY-REDEFINED REDEFINES                                
008700         EASTER-MONDAY-WORK-DATE       PIC 99999999.                      
008800*                                                                         
008900*    GOOD FRIDAY WORK AREA                                                
009000     05  GOOD-FRIDAY-WORK-DATE.                                           
009100         10   GFYEAR                 PIC 9999.                            
009200         10   GFMONTH                PIC 99.                              
009300         10   GFDAY                  PIC 99.                              
009400     05  GOOD-FRIDAY-REDEFINED REDEFINES                                  
009500         GOOD-FRIDAY-WORK-DATE       PIC 99999999.                        
009600     EJECT                                                                
009700 LINKAGE SECTION.                                                         
009800*                                                                         
009900 COPY P49000D. *> 000000000000000000000000000000000000000000000000        
010000     EJECT                                                                
010100 COPY T58018D. *> 000000000000000000000000000000000000000000000000        
010200     EJECT                                                                
010300 COPY T58001D. *> 000000000000000000000000000000000000000000000000        
010400     EJECT                                                                
010500*                                                                         
010600 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
010700                             DTS2018-HOLIDAY-INTERFACE                    
010800                             DATE-CONTROL-BLOCK.                          
010900 BA000-MAINLINE SECTION.                                                  
011000*                                                                         
011100     MOVE DTS2018-2002-YEAR TO EASTER-YEAR.                               
011200*                                                                         
011300 BA100-EASTER-CALC.                                                       
011400* STEP 1:                                                                 
011500* Find 'Golden Number' in the 19 year Metonic Cycle.                      
011600* The Metonic Cycle in astronomy and calendar studies is                  
011700* an approximate common multiple of the orbital periods of                
011800* the earth and the moon.                                                 
011900     DIVIDE 19 INTO EASTER-YEAR GIVING EASTER-WORK1                       
012000         REMAINDER EASTER-GOLDEN-NUMBER.                                  
012100     ADD 1 TO EASTER-GOLDEN-NUMBER.                                       
012200*                                                                         
012300* STEP 2:                                                                 
012400* Find century num when year is not a multiple of 100.                    
012500     COMPUTE EASTER-CENTURY = (EASTER-YEAR / 100) + 1.                    
012600*                                                                         
012700* STEP 3:                                                                 
012800* Find number of leap years dropped due to centuries not                  
012900* divisible by 400. Correction designed to synchronize Easter             
013000* to the moon's orbit.                                                    
013100     COMPUTE EASTER-LEAP-CENTURY =                                        
013200         ((3 * EASTER-CENTURY) / 4) - 12.                                 
013300*                                                                         
013400     COMPUTE EASTER-LUNAR-CORRECTION =                                    
013500         ((8 * EASTER-CENTURY + 5) / 25) - 5.                             
013600*                                                                         
013700     COMPUTE EASTER-SUNDAY-CORRECTION =                                   
013800         ((5 * EASTER-YEAR) / 4) - EASTER-LEAP-CENTURY - 10.              
013900*                                                                         
014000* STEP 4:                                                                 
014100* Epact is the surplus days of the solar over the lunar year;             
014200* hence, more freely, the number of days in the age of the moon           
014300* on 1 January of any given year. The whole system of Epacts is           
014400* based on the Metonic Lunar Cycle (otherwise known as the                
014500* cycle of golden numbers), and serves to indicate the days               
014600* of the year on which the new moons occur.                               
014700* In this program, Epact specifies when the full moon occurs.             
014800     COMPUTE EASTER-EPACT =                                               
014900         11 * EASTER-GOLDEN-NUMBER + 20 + EASTER-LUNAR-CORRECTION         
015000                                        - EASTER-LEAP-CENTURY.            
015100     DIVIDE 30 INTO EASTER-EPACT GIVING EASTER-WORK1                      
015200         REMAINDER EASTER-EPACT.                                          
015300*                                                                         
015400     IF (EASTER-EPACT = 24)                                               
015500         OR                                                               
015600        ( (EASTER-EPACT = 25)                                             
015700           AND                                                            
015800          (EASTER-GOLDEN-NUMBER > 11) )                                   
015900         ADD 1 TO EASTER-EPACT.                                           
016000*                                                                         
016100* STEP 5:                                                                 
016200* Find the full moon. Purturbations in the moons orbit do not             
016300* make this strictly true, but we are concerned with the                  
016400* calendar moon, rather than the actual moon.                             
016500* Then advance to Sunday.                                                 
016600     COMPUTE EASTER-FULL-MOON = 44 - EASTER-EPACT.                        
016700     IF (EASTER-FULL-MOON < 21)                                           
016800         ADD 30 TO EASTER-FULL-MOON.                                      
016900*                                                                         
017000     ADD EASTER-SUNDAY-CORRECTION EASTER-FULL-MOON                        
017100         GIVING EASTER-WORK1.                                             
017200     DIVIDE 7 INTO EASTER-WORK1 GIVING EASTER-WORK2                       
017300         REMAINDER EASTER-WORK1.                                          
017400     COMPUTE EASTER-DAY = EASTER-FULL-MOON + 7 - EASTER-WORK1.            
017500* STEP 6:                                                                 
017600* Determine month and day                                                 
017700     IF (EASTER-DAY > 31)                                                 
017800         MOVE 4 TO EASTER-MONTH                                           
017900         SUBTRACT 31 FROM EASTER-DAY                                      
018000     ELSE                                                                 
018100         MOVE 3 TO EASTER-MONTH.                                          
018200*                                                                         
018300 BA200-EASTER-MONDAY-CALC.                                                
018400     IF TCB-LONG-ACTIVITY = ACT1918                                       
018500* Easter Monday calculation.                                              
018600*                                                                         
018700* Take Easter month and day as starting point,                            
018800* and bump it up by 1 calendar day.                                       
018900* Set slide code to 0 to tell DTS that the returned day is                
019000* to stay where we put it.                                                
019100* Adjust the description to reflect that it was created here.             
019200                                                                          
019300* Take Easter Date and prep it for call to DTS.                           
019400*                                                                         
019500* First, Save any pre-existing DTS ACB control info.                      
019600* This routine re-uses many fields.                                       
019700        MOVE DATE-CONTROL-BLOCK TO DTS2018-DCB-SAVE-AREA                  
019800*                                                                         
019900        MOVE DTS2018-2002-YEAR TO EMYEAR                                  
020000        MOVE EASTER-MONTH TO EMMONTH                                      
020100        MOVE EASTER-DAY TO EMDAY                                          
020200        MOVE EASTER-MONDAY-REDEFINED TO                                   
020300             DCB-LONG-DATE-IN                                             
020400* Tell DTS to bump up 1 calendar day                                      
020500        SET DCB-ACTION-BND-GREG TO TRUE                                   
020600        SET DCB-LONG-DATE-ON TO TRUE                                      
020700        SET DCB-DIFF-DAYS TO TRUE                                         
020800        MOVE +1 TO DCB-DIFF-AMT                                           
020900        MOVE ACT1900 TO TCB-LONG-ACTIVITY                                 
021000        CALL 'PEM' USING TRANSACTION-CONTROL-BLOCK                        
021100        IF NOT DCB-RESULT-OK                                              
021200           MOVE DCB-RESULT TO TCB-USER-CC                                 
021300           GO TO CB000-ABNORMAL-END END-IF                                
021400* Take answer and return it as the EASTER MONDAY date                     
021500        MOVE DCB-DATE-OUT TO                                              
021600             EASTER-MONDAY-REDEFINED                                      
021700        MOVE '0' TO DTS2018-SLIDE-CODE                                    
021800        MOVE EMMONTH TO DTS2018-2002-MONTH                                
021900        MOVE EMDAY TO DTS2018-DAY                                         
022000        MOVE 'EASTER MONDAY' TO DTS2018-DESCRIPTION                       
022100        MOVE DTS2018-2002-YEAR TO DTS2018-DESCRIPTION (15:4)              
022200*                                                                         
022300* Restore any pre-existing DTS ACB control info.                          
022400* This routine re-used many fields.                                       
022500        MOVE DTS2018-DCB-SAVE-AREA TO DATE-CONTROL-BLOCK                  
022600*                                                                         
022700        GO TO ZZ000-END-OF-PROCESSING.                                    
022800*                                                                         
022900 BA300-GOOD-FRIDAY-CALC.                                                  
023000     IF TCB-LONG-ACTIVITY = ACT1919                                       
023100* Good Friday calculation.                                                
023200* Take Easter month and day as starting point                             
023300* and bump it down by 2 calendar days.                                    
023400* Set slide code to 0 to tell DTS that the returned day is                
023500* to stay where we put it.                                                
023600* Adjust the description to reflect that it was created here.             
023700* Take Easter Date and prep it for call to DTS.                           
023800*                                                                         
023900* First, Save any pre-existing DTS ACB control info.                      
024000* This routine re-uses many fields.                                       
024100        MOVE DATE-CONTROL-BLOCK TO DTS2018-DCB-SAVE-AREA                  
024200*                                                                         
024300        MOVE DTS2018-2002-YEAR TO GFYEAR                                  
024400        MOVE EASTER-MONTH TO GFMONTH                                      
024500        MOVE EASTER-DAY TO GFDAY                                          
024600        MOVE GOOD-FRIDAY-REDEFINED TO                                     
024700             DCB-LONG-DATE-IN                                             
024800* Tell DTS to bump down 2 calendar days                                   
024900        SET DCB-ACTION-BND-GREG TO TRUE                                   
025000        SET DCB-LONG-DATE-ON TO TRUE                                      
025100        SET DCB-DIFF-DAYS TO TRUE                                         
025200        MOVE -2 TO DCB-DIFF-AMT                                           
025300        MOVE ACT1900 TO TCB-LONG-ACTIVITY                                 
025400        CALL 'PEM' USING TRANSACTION-CONTROL-BLOCK                        
025500        IF NOT DCB-RESULT-OK                                              
025600           MOVE DCB-RESULT TO TCB-USER-CC                                 
025700           GO TO CB000-ABNORMAL-END END-IF                                
025800* Take answer and return it as the Good Friday date                       
025900        MOVE DCB-DATE-OUT TO                                              
026000             GOOD-FRIDAY-REDEFINED                                        
026100        MOVE '0' TO DTS2018-SLIDE-CODE                                    
026200        MOVE GFMONTH TO DTS2018-2002-MONTH                                
026300        MOVE GFDAY TO DTS2018-DAY                                         
026400        MOVE 'GOOD FRIDAY  ' TO DTS2018-DESCRIPTION                       
026500        MOVE DTS2018-2002-YEAR TO DTS2018-DESCRIPTION (15:4)              
026600*                                                                         
026700* Restore any pre-existing DTS ACB control info.                          
026800* This routine re-used many fields.                                       
026900        MOVE DTS2018-DCB-SAVE-AREA TO DATE-CONTROL-BLOCK                  
027000*                                                                         
027100        GO TO ZZ000-END-OF-PROCESSING.                                    
027200*                                                                         
027300 BA400-DEFAULT-EASTER-CALC.                                               
027400* Default Easter Calculation.                                             
027500* Return new month and day.                                               
027600* Set slide code to 0 to tell DTS that the returned day is the            
027700* actual day that we want it to use.                                      
027800* Adjust the description to reflect that it was created here.             
027900     MOVE EASTER-MONTH TO DTS2018-2002-MONTH.                             
028000     MOVE EASTER-DAY TO DTS2018-DAY.                                      
028100     MOVE ZERO TO DTS2018-SLIDE-CODE.                                     
028200     MOVE 'EASTER SUNDAY' TO DTS2018-DESCRIPTION.                         
028300     MOVE DTS2018-2002-YEAR TO DTS2018-DESCRIPTION (15:4).                
028400     GO TO ZZ000-END-OF-PROCESSING.                                       
028500     EJECT                                                                
028600 COPY U48000P. *> 000000000000000000000000000000000000000000000000        
028700 COPY U48001P. *> 000000000000000000000000000000000000000000000000        
028800 CB000-ABNORMAL-END SECTION.                                              
028900*                                                                         
029000     MOVE CA-LONG-PEM-USERCC-EXCEP TO TCB-LONG-ACTIVITY.                  
029100     PERFORM CA000-CALL-PEM.                                              
029200*                                                                         
029300 CB999-EXIT.                                                              
029400     EXIT.                                                                
029500 END PROGRAM T58012.                                                      
