000100 IDENTIFICATION DIVISION.                                                 
000200* HOGAN OS390                                                             
000300 PROGRAM-ID. T58005.                                                      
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
      *cc111
002200 DATE-COMPILED.                                                           
002300*****************************************************************         
002400*                                                                         
002500* This is a batch only program                                            
002600* It chases the date services holiday calc PCD tables                     
002700* chains to determine integrity.                                          
002800*                                                                         
002900* It also print the holiday build chains using PCD 2002 and 2003.         
003000*                                                                         
003100 ENVIRONMENT DIVISION.                                                    
003200 CONFIGURATION SECTION.                                                   
003300 SOURCE-COMPUTER. IBM-370.                                                
003400 OBJECT-COMPUTER. IBM-370.                                                
003500 DATA DIVISION.                                                           
003600     EJECT                                                                
003700 WORKING-STORAGE SECTION.                                                 
003800*                                                                         
003900 01  CC-CHANGE-ID.                                                        
004000     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB500'.           
004100*                                                                         
004200 01  C-BINARY-CONSTANTS    BINARY SYNC.                                   
004300     05  HOLIDAY-INDEX-FMT      PIC 9(9)        VALUE 2002.               
004400     05  HOLIDAY-CALC-FMT       PIC 9(9)        VALUE 2003.               
004500     05  HOLIDAY-TRANSLATE-1911 PIC 9(9)        VALUE 1911.               
004600     05  SDB-PRINT-1200         PIC 9(9)        VALUE 1200.               
004700 01  H-BINARY-CONSTANTS    BINARY.                                        
004800     05  FILLER                 PIC 9(9)        VALUE 58009.              
004900     05  FILLER                 PIC 9(9)        VALUE 58010.              
005000 01  H-BINARY-CONSTANTS-R REDEFINES H-BINARY-CONSTANTS.                   
005100     05  FILLER                 PIC XX.                                   
005200     05  CCP-58009              PIC XX.                                   
005300     05  FILLER                 PIC XX.                                   
005400     05  CCP-58010              PIC XX.                                   
005500*                                                                         
005600 01  C-CHARACTER-CONSTANTS.                                               
005700     05  CC-INDEX-KEY        PIC X(11)   VALUE 'DCB INDEX  '.             
005800     05  CC-CALC-KEY         PIC X(11)   VALUE 'DCB CALC   '.             
005900*                                                                         
006000 01  C-DISPLAY-CONSTANTS.                                                 
006100     05  CD01                PIC 99              VALUE 01.                
006200     05  CD12                PIC 99              VALUE 12.                
006300     05  CD31                PIC 99              VALUE 31.                
006400     EJECT                                                                
006500 LOCAL-STORAGE SECTION.                                                   
006600*                                                                         
006700 01  W000-WORKAREA.                                                       
006800     05  W005-I              PIC S9(3) COMP-3.                            
006900*                                                                         
007000 01  PCD2003-KEY-USAGE-TABLE.                                             
007100     05 KEY-ENTRY OCCURS 99 TIMES.                                        
007200        10  KEY-ENTRY-KEY       PIC 99.                                   
007300        10  KEY-ENTRY-USED-2002 PIC X VALUE 'N'.                          
007400        10  KEY-ENTRY-USED-2003 PIC X VALUE 'N'.                          
007500*                                                                         
007600     EJECT                                                                
007700 LINKAGE SECTION.                                                         
007800*                                                                         
007900*                    TRANSACTION-CONTROL-BLOCK                            
008000 COPY P49000D. *> 000000000000000000000000000000000000000000000000        
008100*                                                                         
008200*                    DCB-HOLIDAY-INDEX                                    
008300 COPY T58003D. *> 000000000000000000000000000000000000000000000000        
008400*                                                                         
008500*                    DCB-HOLIDAY-CALC                                     
008600 COPY T58004D. *> 000000000000000000000000000000000000000000000000        
008700*                                                                         
008800*                    SPS-PRINT LINE                                       
008900 COPY I54076D. *> 000000000000000000000000000000000000000000000000        
009000                                                                          
009100 COPY U48030D. *> 000000000000000000000000000000000000000000000000        
009200                                                                          
009300                                                                          
009400     EJECT                                                                
009500 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
009600                             DCB-HOLIDAY-INDEX                            
009700                             DCB-HOLIDAY-CALC                             
009800                             SPS-DSR-DETAIL-BLOCK                         
009900                             CDMF-ITEM-MAINT-SCREEN-DG.                   
010000     EJECT                                                                
010100 AA000-HOUSEKEEPING SECTION.                                              
010200     INITIALIZE PCD2003-KEY-USAGE-TABLE.                                  
010300*                                                                         
010400     MOVE "--------- PCD 2002 / 2003 CONNECTION TRACE ---------"          
010500          TO SPS-DSRDB-PRINT-LINE(2:).                                    
010600     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
010700     PERFORM CA000-CALL-PEM.                                              
010800     MOVE "-------- EFFDATE-CYYMMDD ---- BRANCH-NNNNN ---------"          
010900          TO SPS-DSRDB-PRINT-LINE(2:).                                    
011000     MOVE TCB-EFFECTIVE-DATE TO SPS-DSRDB-PRINT-LINE(19:7).               
011100     MOVE DCB-HI-BRANCH-ID TO SPS-DSRDB-PRINT-LINE(39:5).                 
011200     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
011300     PERFORM CA000-CALL-PEM.                                              
011400     EJECT                                                                
011500 BA000-MAINLINE SECTION.                                                  
011600*                                                                         
011700     PERFORM CC000-BUILD-TABLE THRU CC990-EXIT                            
011800         VARYING W005-I FROM 1 BY 1                                       
011900         UNTIL W005-I IS > 12.                                            
012000*                                                                         
012100* LIST ALL PCD 2003 ITEMS THAT HAVE NOT BEEN USED.                        
012200     MOVE 1 TO W005-I.                                                    
012300     MOVE "------------- PCD 2003 UNUSED ITEM LIST -------------"         
012400          TO SPS-DSRDB-PRINT-LINE(2:).                                    
012500     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
012600     PERFORM CA000-CALL-PEM.                                              
012700 DISPLAY-UNUSED-KEYS.                                                     
012800     IF W005-I > 99 GO TO DISPLAY-COMPLETE.                               
012900        MOVE W005-I TO KEY-ENTRY-KEY (W005-I)                             
013000        IF  KEY-ENTRY-USED-2002 (W005-I) = 'Y' OR                         
013100            KEY-ENTRY-USED-2003 (W005-I) = 'Y'                            
013200            ADD 1 TO W005-I                                               
013300            GO TO DISPLAY-UNUSED-KEYS                                     
013400        END-IF                                                            
013500        SET  TCB-ACT-CDMF-API TO TRUE                                     
013600        SET  CDMF-ACTION-INQUIRY TO TRUE                                  
013700        MOVE HOLIDAY-CALC-FMT TO CDMF-FORMAT-N                            
013800        MOVE HOLIDAY-CALC-FMT TO U030-FORMAT-ID-N                         
013900        MOVE W005-I        TO DCB-HC-SEQ                                  
014000        PERFORM CA000-CALL-PEM                                            
014100        IF CDMF-RESULT-NO-ERRORS                                          
014200            SET TCB-RSLT-FAIL TO TRUE                                     
014300            SET TCB-ACT-SET-STEP-COND-CODE TO TRUE                        
014400            PERFORM CA000-CALL-PEM                                        
014500            MOVE 'SEQ#  :' TO SPS-DSRDB-PRINT-LINE (2:)                   
014600            MOVE DCB-HC-SEQ TO SPS-DSRDB-PRINT-LINE (6:2)                 
014700            MOVE 'WARNING: HOLIDAY ITEM FOUND, BUT NOT USED.'             
014800                  TO SPS-DSRDB-PRINT-LINE (15:)                           
014900            MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                    
015000            PERFORM CA000-CALL-PEM                                        
015100            MOVE HOLIDAY-TRANSLATE-1911 TO TCB-LONG-ACTIVITY-N            
015200            PERFORM CA000-CALL-PEM                                        
015300            MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                    
015400            PERFORM CA000-CALL-PEM                                        
015500        END-IF                                                            
015600        ADD 1 TO W005-I.                                                  
015700        GO TO DISPLAY-UNUSED-KEYS.                                        
015800 DISPLAY-COMPLETE.                                                        
015900                                                                          
016000     GO TO ZZ000-END-OF-PROCESSING.                                       
016100     EJECT                                                                
016200 COPY U48000P. *> CA000-CALL-PEM SECTION.                                 
016300     EJECT                                                                
016400 CC000-BUILD-TABLE SECTION.                                               
016500 SB000-READ-INDEX.                                                        
016600     MOVE ALL '-' TO SPS-DSRDB-PRINT-LINE(2:130).                         
016700     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
016800     PERFORM CA000-CALL-PEM.                                              
016900     SET  TCB-ACT-CDMF-API TO TRUE.                                       
017000     SET  CDMF-ACTION-KEYGE   TO TRUE.                                    
017100     MOVE HOLIDAY-INDEX-FMT TO CDMF-FORMAT-N.                             
017200     MOVE HOLIDAY-INDEX-FMT TO U030-FORMAT-ID-N.                          
017300     MOVE CC-INDEX-KEY  TO DCB-HI-KEY.                                    
017400     MOVE W005-I        TO DCB-HI-MO.                                     
017500     PERFORM CA000-CALL-PEM.                                              
017600     IF NOT CDMF-RESULT-NO-ERRORS                                         
017700           SET TCB-RSLT-FAIL TO TRUE                                      
017800           SET TCB-ACT-SET-STEP-COND-CODE TO TRUE                         
017900           PERFORM CA000-CALL-PEM                                         
018000        MOVE ' WARNING: NO HOLIDAYS FOUND FOR THIS DATE/BRANCH.'          
018100        TO SPS-DSRDB-PRINT-LINE(46:)                                      
018200        MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                        
018300        PERFORM CA000-CALL-PEM                                            
018400        GO TO ZZ000-END-OF-PROCESSING.                                    
018500*                                                                         
018600     MOVE HOLIDAY-TRANSLATE-1911 TO TCB-LONG-ACTIVITY-N.                  
018700     PERFORM CA000-CALL-PEM.                                              
018800     MOVE '-FIRST 2003 SEQ# ' TO SPS-DSRDB-PRINT-LINE (20:).              
018900     MOVE DCB-HI-FIRST TO SPS-DSRDB-PRINT-LINE(37:).                      
019000*                                                                         
019100     IF DCB-HI-FIRST = ZEROES                                             
019200        MOVE 'THIS MONTH HAS NO HOLIDAYS.'                                
019300        TO SPS-DSRDB-PRINT-LINE(40:).                                     
019400     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
019500     PERFORM CA000-CALL-PEM.                                              
019600     IF DCB-HI-FIRST = ZEROES                                             
019700        GO TO CC990-EXIT.                                                 
019800*                                                                         
019900     IF KEY-ENTRY-USED-2002 (DCB-HI-MO) = 'Y'                             
020000        PERFORM CB000-ABNORMAL-END                                        
020100     ELSE                                                                 
020200        MOVE 'Y' TO KEY-ENTRY-USED-2002 (DCB-HI-MO).                      
020300                                                                          
020400     MOVE DCB-HI-BRANCH-ID TO DCB-HC-BRANCH-ID.                           
020500     MOVE DCB-HI-FIRST     TO DCB-HC-SEQ.                                 
020600*                                                                         
020700 CC010-HOLIDAY-LOOP.                                                      
020800     PERFORM SC000-READ-CALC.                                             
020900     MOVE DCB-HI-MO TO KEY-ENTRY-KEY (DCB-HI-MO).                         
021000     IF DCB-HC-NEXT = ZEROES                                              
021100        IF DCB-HI-LAST NOT = DCB-HC-SEQ                                   
021200           SET TCB-RSLT-FAIL TO TRUE                                      
021300           SET TCB-ACT-SET-STEP-COND-CODE TO TRUE                         
021400           PERFORM CA000-CALL-PEM                                         
021500           MOVE 'WARNING- 2002 LAST SEQ # NOT '                           
021600                TO SPS-DSRDB-PRINT-LINE(2:)                               
021700           MOVE DCB-HC-SEQ TO SPS-DSRDB-PRINT-LINE(31:)                   
021800           MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                     
021900           PERFORM CA000-CALL-PEM                                         
022000        END-IF                                                            
022100        GO TO CC990-EXIT.                                                 
022200*                                                                         
022300     IF DCB-HC-NEXT = DCB-HC-SEQ                                          
022400        MOVE 'DTS PCD 2003 CURRENT/NEXT LOOP DETECTED.'                   
022500        TO SPS-DSRDB-PRINT-LINE(2:)                                       
022600        MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                        
022700        PERFORM CA000-CALL-PEM                                            
022800        MOVE CCP-58010 TO TCB-USER-CC                                     
022900        PERFORM CB000-ABNORMAL-END.                                       
023000     MOVE DCB-HC-NEXT      TO DCB-HC-SEQ.                                 
023100     GO TO CC010-HOLIDAY-LOOP.                                            
023200*                                                                         
023300 CC990-EXIT.                                                              
023400     EXIT.                                                                
023500     EJECT                                                                
023600 SC000-READ-CALC SECTION.                                                 
023700     SET  TCB-ACT-CDMF-API TO TRUE.                                       
023800     SET  CDMF-ACTION-INQUIRY TO TRUE.                                    
023900     MOVE HOLIDAY-CALC-FMT TO CDMF-FORMAT-N.                              
024000     MOVE HOLIDAY-CALC-FMT TO U030-FORMAT-ID-N.                           
024100     MOVE CC-CALC-KEY   TO DCB-HC-KEY.                                    
024200     PERFORM CA000-CALL-PEM.                                              
024300     IF NOT CDMF-RESULT-NO-ERRORS                                         
024400        MOVE 'DTS PCD 2003 READ ERROR- SEQ# '                             
024500        TO SPS-DSRDB-PRINT-LINE(2:)                                       
024600        MOVE DCB-HC-SEQ TO SPS-DSRDB-PRINT-LINE(32:)                      
024700        MOVE '.  SEE DUMP HEADER FOR RESULT CODE.'                        
024800        TO SPS-DSRDB-PRINT-LINE(34:)                                      
024900        MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                        
025000        PERFORM CA000-CALL-PEM                                            
025100        MOVE CDMF-RESULT TO TCB-USER-CC                                   
025200        PERFORM CB000-ABNORMAL-END.                                       
025300     MOVE 'SEQ#  :' TO SPS-DSRDB-PRINT-LINE (2:)                          
025400     MOVE DCB-HC-SEQ TO SPS-DSRDB-PRINT-LINE (6:2).                       
025500     IF DCB-HC-ACTIVE = 'N'                                               
025600         SET TCB-RSLT-FAIL TO TRUE                                        
025700         SET TCB-ACT-SET-STEP-COND-CODE TO TRUE                           
025800         PERFORM CA000-CALL-PEM                                           
025900     MOVE "WARNING: THIS HOLIDAY IS INACTIVE. IT WILL BE IGNORED"         
026000              TO SPS-DSRDB-PRINT-LINE (15:)                               
026100     END-IF.                                                              
026200     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
026300     PERFORM CA000-CALL-PEM.                                              
026400     MOVE HOLIDAY-TRANSLATE-1911 TO TCB-LONG-ACTIVITY-N.                  
026500     PERFORM CA000-CALL-PEM.                                              
026600     MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N.                          
026700     PERFORM CA000-CALL-PEM.                                              
026800     IF KEY-ENTRY-USED-2003 (DCB-HC-SEQ) = 'Y'                            
026900        MOVE 'DTS PCD 2003 RECURSIVE LOOP DETECTED.'                      
027000        TO SPS-DSRDB-PRINT-LINE(2:)                                       
027100        MOVE SDB-PRINT-1200 TO TCB-LONG-ACTIVITY-N                        
027200        PERFORM CA000-CALL-PEM                                            
027300        MOVE CCP-58009 TO TCB-USER-CC                                     
027400        PERFORM CB000-ABNORMAL-END                                        
027500     ELSE                                                                 
027600        MOVE 'Y' TO KEY-ENTRY-USED-2003 (DCB-HC-SEQ).                     
027700                                                                          
027800*                                                                         
027900 SC010-EXIT.                                                              
028000     EXIT.                                                                
028100     EJECT                                                                
028200 COPY U48001P. *> ZZ000-END-OF-PROCESSING SECTION.                        
028300     EJECT                                                                
028400 CB000-ABNORMAL-END SECTION.                                              
028500     SET TCB-ACT-USERCC-EXCEPT TO TRUE.                                   
028600     PERFORM CA000-CALL-PEM.                                              
028700 END PROGRAM T58005.                                                      
