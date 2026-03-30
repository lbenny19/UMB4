000100 IDENTIFICATION DIVISION.                                                 
000200* HOGAN OS390                                                             
000300 PROGRAM-ID. T58011.                                                      
000400 AUTHOR. LIYA                                                                 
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
002400*                                                               *         
002500* This program is invoked as the special CDMF item maintenance  *         
002600* command "NEW". It deletes any existing holiday table for the  *         
002700* company and date specified and issues a holiday table inquiry *         
002800* to cause the table to be rebuilt.                             *         
002900*                                                               *         
003000* It will also clear the ACTION-BUMP and ACTION-ALL-OTHER       *         
003100* tables in DG 2010 so that any possible reference to the old   *         
003200* table is eliminated.                                          *         
003300*                                                               *         
003400* Program-id = 1611   Link activity = 1916                      *         
003500*                                                               *         
003600*****************************************************************         
003700 ENVIRONMENT DIVISION.                                                    
003800 CONFIGURATION SECTION.                                                   
003900 SOURCE-COMPUTER. IBM-370.                                                
004000 OBJECT-COMPUTER. IBM-370.                                                
004100 DATA DIVISION.                                                           
004200     EJECT                                                                
004300 WORKING-STORAGE SECTION.                                                 
004400*                                                                         
004500 01  CC-CHANGE-ID.                                                        
004600     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB500'.           
004700*                                                                         
004800 01  C-CHARACTER-CONSTANTS.                                               
004900     05  CC-DFLT                 PIC X(5)    VALUE 'DFLT '.               
005000     05  CC-YES                  PIC X(3)    VALUE 'YES'.                 
005100     05  CC-NO                   PIC X(3)    VALUE 'NO '.                 
005200*                                                                         
005300 01  C-DISPLAY-CONSTANTS.                                                 
005400     05  CD01                    PIC 99              VALUE 01.            
005500*                                                                         
005600 01  C-BINARY-ALPHA-CONSTANTS.                                            
005700     05   FORMAT-ID-2015         PIC 9(8) BINARY   VALUE 2015.            
005800*                                                                         
005900*                 DATE ROUTINE ACTIONS                                    
006000 COPY T58007D. *> 000000000000000000000000000000000000000000000000        
006100*                                                                         
006200*                 DATE ROUTINE RESULTS                                    
006300 COPY T58008D. *> 000000000000000000000000000000000000000000000000        
006400                                                                          
006500                                                                          
006600     EJECT                                                                
006700 LOCAL-STORAGE SECTION.                                                   
006800*                                                                         
006900 01  W011-WORKAREA.                                                       
007000     05  W011-D7                 PIC 9(7).                                
007100     05  W011-GREG REDEFINES W011-D7.                                     
007200         10  W011-GREG-C         PIC 9.                                   
007300         10  W011-GREG-Y         PIC 99.                                  
007400         10  W011-GREG-M         PIC 99.                                  
007500         10  W011-GREG-D         PIC 99.                                  
007600     05  W011-SAVE-COMPANY       PIC XX.                                  
007700     05  W011-COMPANY            PIC XX.                                  
007800     05  W011-COMPANY-NUM REDEFINES W011-COMPANY                          
007900                                 PIC S9(4) COMP.                          
008000     05  W011-SAVE-BRANCH-ID     PIC  9(5) COMP-3.                        
008100     EJECT                                                                
008200 LINKAGE SECTION.                                                         
008300*                                                                         
008400*                 TRANSACTION-CONTROL-BLOCK                               
008500 COPY P49000D. *> 000000000000000000000000000000000000000000000000        
008600*                                                                         
008700*                        DATE-CONTROL-BLOCK                               
008800 COPY T58001D. *> 000000000000000000000000000000000000000000000000        
008900*                                                                         
009000*                        DCB-HOLIDAY-TABLE                                
009100 COPY T58015D. *> 000000000000000000000000000000000000000000000000        
009200*                                                                         
009300*                 CDMF-ITEM-MAINT-SCREEN-DG                               
009400 COPY U48030D. *> 000000000000000000000000000000000000000000000000        
009500*                                                                         
009600*                 REQUEST history table                                   
009700 COPY T58011D. *> 000000000000000000000000000000000000000000000000        
009800*                                                                         
009900*                 UMB-GLOBAL-DG                                           
010000 COPY U48002D. *> 000000000000000000000000000000000000000000000000        
010100                                                                          
010200                                                                          
010300     EJECT                                                                
010400 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
010500                             DATE-CONTROL-BLOCK                           
010600                             DCB-HOLIDAY-TABLE                            
010700                             CDMF-ITEM-MAINT-SCREEN-DG                    
010800                             W58011-REQUEST-TABLE                         
010900                             UMB-GLOBAL-DG.                               
011000                                                                          
011100                                                                          
011200 BB000-MAIN SECTION.                                                      
011300     MOVE W002-UMB-CHANGE-CONTROL TO CDMF-CC-NO.                          
011400     MOVE TCB-CO-ID       TO W011-SAVE-COMPANY.                           
011500     MOVE DCB-HT-BRANCH-ID                                                
011600                          TO W011-SAVE-BRANCH-ID                          
011700     MOVE U030-COID       TO TCB-CO-ID.                                   
011800     MOVE U030-EFF-DATE   TO W011-D7.                                     
011900     MOVE CD01            TO W011-GREG-M.                                 
012000     MOVE CD01            TO W011-GREG-D.                                 
012100     MOVE LOW-VALUES      TO TCB-USER-CC.                                 
012200                                                                          
012300                                                                          
012400 BB100-REINQUIRE.                                                         
012500*    ***INQUIRE ON THE HOLIDAY TABLE TO SEE IF IT IS THERE;***            
012600     SET  CDMF-ACTION-INQUIRY TO TRUE.                                    
012700     MOVE FORMAT-ID-2015  TO CDMF-FORMAT-N.                               
012800     MOVE TCB-CO-ID       TO CDMF-COID.                                   
012900     MOVE W011-D7         TO CDMF-EFF-DATE.                               
013000     MOVE W011-SAVE-BRANCH-ID                                             
013100                          TO DCB-HT-BRANCH-ID                             
013200     SET  TCB-ACT-CDMF-API TO TRUE.                                       
013300     PERFORM CA000-CALL-PEM.                                              
013400     IF CDMF-RESULT-NO-ERRORS                                             
013500         IF CDMF-EFF-DATE-FOUND EQUAL TO CDMF-EFF-DATE                    
013600*            ***IF THE HOLIDAY TABLE IS THERE DELETE IT;                  
013700             SET  CDMF-ACTION-DELETE TO TRUE                              
013800             MOVE FORMAT-ID-2015  TO CDMF-FORMAT-N                        
013900             MOVE CDMF-COID-FOUND TO CDMF-COID                            
014000             MOVE W011-SAVE-BRANCH-ID                                     
014100                                  TO DCB-HT-BRANCH-ID                     
014200             SET  TCB-ACT-CDMF-API TO TRUE                                
014300             PERFORM CA000-CALL-PEM                                       
014400             IF CDMF-RESULT-NO-ERRORS                                     
014500                 MOVE LOW-VALUES TO DCB-HT-TABLE-AREA                     
014600                 MOVE ZEROES TO DCB-HT-BRANCH-ID                          
014700                 GO TO BB100-REINQUIRE                                    
014800             ELSE                                                         
014900                 MOVE CDMF-RESULT TO TCB-USER-CC                          
015000                 GO TO ZZ000-END-OF-PROCESSING.                           
015100                                                                          
015200                                                                          
015300 bb200-renew.                                                             
015400*    ***DO A LINK TO DATE SERVICES TO REQUEST A HOLIDAY    ***            
015500*    ***RENEWAL; THIS DOES A REBUILD OF THE HOLIDAY TABLE; ***            
015600*    ***FROM THE HOLIDAY INDEX AND HOLIDAY CALC PCDS (2002,***            
015700*    ***2003);                                             ***            
015800     SET  TCB-ACT-DATE-SERVICES TO TRUE                                   
015900     MOVE DCB-AC-RENEW-HOLIDAYS                                           
016000                            TO DCB-ACTION                                 
016100     MOVE W011-D7           TO DCB-DATE-IN                                
016200     MOVE W011-SAVE-BRANCH-ID                                             
016300                            TO DCB-BRANCH-ID                              
016400     PERFORM CA000-CALL-PEM.                                              
016500     IF DCB-RESULT EQUAL TO DCB-RS-OK OR                                  
016600        DCB-RESULT EQUAL TO DCB-RS-DATE-ADJUST                            
016700* Clear residual DTS answer tables.                                       
016800         MOVE LOW-VALUES TO P200-TABLE-CONTENTS-CONV                      
016900         MOVE LOW-VALUES TO P200-TABLE-CONTENTS-BUMP                      
017000         MOVE LOW-VALUES TO P200-TABLE-CONTENTS-DIFF                      
017100         MOVE LOW-VALUES TO W58011-CONV-TABLE-INDEX                       
017200         MOVE LOW-VALUES TO W58011-BUMP-TABLE-INDEX                       
017300         MOVE LOW-VALUES TO W58011-DIFF-TABLE-INDEX                       
017400*        ***REINQUIRE TO GET TRUE EXPIRATION DATE   ***                   
017500         SET  CDMF-ACTION-INQUIRY TO TRUE                                 
017600         MOVE FORMAT-ID-2015  TO CDMF-FORMAT-N                            
017700         MOVE TCB-CO-ID       TO CDMF-COID                                
017800         MOVE W011-D7         TO CDMF-EFF-DATE                            
017900         MOVE W011-SAVE-BRANCH-ID                                         
018000                              TO DCB-HT-BRANCH-ID                         
018100         SET  TCB-ACT-CDMF-API TO TRUE                                    
018200         PERFORM CA000-CALL-PEM                                           
018300         IF CDMF-RESULT-NO-ERRORS                                         
018400             NEXT SENTENCE                                                
018500         ELSE                                                             
018600             MOVE CDMF-RESULT TO TCB-USER-CC                              
018700             GO TO BB999-EXIT                                             
018800     ELSE                                                                 
018900         MOVE DCB-RESULT TO TCB-USER-CC                                   
019000         GO TO BB999-EXIT.                                                
019100                                                                          
019200                                                                          
019300*    ***ESTABLISH THE PARAMETERS OF THE CDMF MAINT SCREEN  ***            
019400*    ***DATA GROUP; TO REDISPLAY THE HEADING OF THE SCREEN;***            
019500     MOVE CDMF-EXP-DATE         TO U030-EXP-DATE.                         
019600     IF CDMF-DEFAULT-COID-FOUND                                           
019700         MOVE CC-DFLT           TO U030-COID-FOUND                        
019800     ELSE                                                                 
019900         MOVE CDMF-COID-FOUND TO W011-COMPANY                             
020000         MOVE W011-COMPANY-NUM  TO U030-COID-FOUND-EDIT.                  
020100     MOVE CDMF-EFF-DATE-FOUND TO U030-EFF-DATE-FOUND.                     
020200     MOVE CDMF-HIGH-USE-FLAG TO U030-HIGH-USE-FLAG.                       
020300     IF U030-HIGH-USE                                                     
020400         MOVE CC-YES            TO U030-HIGH-USE-FLAG                     
020500     ELSE                                                                 
020600         IF U030-NOT-HIGH-USE                                             
020700             MOVE CC-NO         TO U030-HIGH-USE-FLAG.                    
020800     MOVE CDMF-LAST-CHANGE-DATA TO U030-LAST-CHANGE-DATA.                 
020900*                                                                         
021000     MOVE W011-SAVE-COMPANY TO TCB-CO-ID.                                 
021100 BB999-EXIT.                                                              
021200     GO TO ZZ000-END-OF-PROCESSING.                                       
021300                                                                          
021400                                                                          
021500 COPY U48000P. *> CA000-CALL-PEM SECTION                                  
021600                                                                          
021700                                                                          
021800 COPY U48001P. *> ZZ000-END-OF-PROCESSING SECTION                         
021900***************END OF MODULE T58011                                       
022000 END PROGRAM T58011.                                                      
