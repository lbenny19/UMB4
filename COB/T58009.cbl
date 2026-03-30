000100 IDENTIFICATION DIVISION.                                                 
000200***  CC#=0000112069   19/01/08-16.07   -DEL 00000200          *** C0112069
000300 PROGRAM-ID. T58009.                                                      
000400 AUTHOR.                                                                  
000500*CRT*************************************************************         
000600*CRV*      UMB  VERSION 5  RELEASE 0  CST 4  MLU 0              * C0114518
000700*CRT*************************************************************         
000800*CRY*     COPYRIGHT (C) 2023 COMPUTER SCIENCES CORPORATION      * C0114518
002000*CRT*     ALL RIGHTS RESERVED.                                  * C0114518
002100*CRT************************************************************* C0111723
002101*CRK* UMB5.0.4.0                                                  C0114518
002102***  CC#=0000112070   19/02/06-16.18   -DEL 002102            *** C0114518
002200 DATE-COMPILED.                                                           
002300*****************************************************************         
002400*                                                                         
002500* This program sorts dates on the holiday table into ascending    C0107421
002501* sequence. It executes as a CDMF pre-write exit;                 C0107421
002700*                                                                         
002800* Program ID = 1609   Link activity = 1929                        C0107421
002900*                       
      *Added new comment in parent UMB4
      * new change
003000 ENVIRONMENT DIVISION.                                                    
003100 CONFIGURATION SECTION.                                                   
003200 SOURCE-COMPUTER. IBM-370.                                                
003300 OBJECT-COMPUTER. IBM-370.                                                
003400 DATA DIVISION.                                                           
003500     EJECT                                                                
003600 WORKING-STORAGE SECTION.                                                 
003700 01  CC-CHANGE-ID.                                                        
003800     05  CC-CHANGE-ID-BASE            PIC X(9)  VALUE 'UMB504'.   C0114518
003801     05  FILLER                       PIC X(9)  VALUE 'C0107421'. C0107421
003802     05  FILLER                       PIC X(9)  VALUE 'C0112069'. C0112069
003803     05  FILLER                       PIC X(9)  VALUE 'C0114551'. C0114551
003900*                                                                         
004000 01  C-CONSTANTS.                                                         
004100     05  CH-DISP-TO-START-OF-TBL PIC S9(4)   COMP    VALUE +83.           
004200*                                                                         
004201 COPY T58007D. *> *DTS ACTION CODES                                       
004202 COPY T58008D. *> *DTS RESULT CODES                                       
004300     EJECT                                                                
004400 LOCAL-STORAGE SECTION.                                                   
004500 01  LOCAL-WORK-AREA.                                                     
004600     05  LWA-TBL-ENTRIES         PIC  9(4)   BINARY.                      
004700     EJECT                                                                
004800 LINKAGE SECTION.                                                         
004900*                                                                         
005000*                 TRANSACTION-CONTROL-BLOCK                               
005100 COPY P49000D. *> 000000000000000000000000000000000000000000000000        
005200*                                                                         
005300*                 DCB-HOLIDAY-TABLE                                       
005400 COPY T58015D. *> 000000000000000000000000000000000000000000000000        
005500*                                                                         
005600*                 SHELL SORT INTERFACE                                    
005700 COPY U48536D. *> 000000000000000000000000000000000000000000000000        
005701*                                                                 C0114551
005702*                 DATE CONTROL BLOCK                              C0114551
005703 COPY T58001D. *> 000000000000000000000000000000000000000000000000        
005800*                                                                         
005900*                                                                         
006000     EJECT                                                                
006100 PROCEDURE DIVISION  USING   TRANSACTION-CONTROL-BLOCK                    
006200                             DCB-HOLIDAY-TABLE                            
006300                             W536-SHELL-SORT-DG                   C0114551
006301                             DATE-CONTROL-BLOCK.                  C0114551
006302 BB000-MAIN SECTION.                                              C0114551
006400*                                                                         
006500     COMPUTE LWA-TBL-ENTRIES  = LENGTH OF DCB-HT-TABLE-AREA               
006600                              / LENGTH OF DCB-HT-HOLIDAY-TABLE.           
006700*                                                                         
006800***  CC#=0000114551   23/01/11-21.11   -DEL 00006800          *** C0114551
006900     PERFORM VARYING DCB-HT-INDX1 FROM 1 BY 1                             
007000             UNTIL DCB-HT-INDX1 IS GREATER THAN LWA-TBL-ENTRIES           
007100         IF DCB-HT-MO-X (DCB-HT-INDX1) IS EQUAL SPACES OR ZEROS           
007200             MOVE HIGH-VALUES TO DCB-HT-MO-X (DCB-HT-INDX1)               
007300         END-IF                                                           
007400     END-PERFORM.                                                         
007500*                                                                         
007600     MOVE 2015                    TO W536-DATA-GROUP-ID-N.                
007700     MOVE CH-DISP-TO-START-OF-TBL TO W536-DISP-TO-START-OF-TBL-N.         
007800     MOVE LWA-TBL-ENTRIES         TO W536-NO-OF-TBL-ENTRIES-N.            
007900     COMPUTE W536-TBL-ENTRY-LENGTH-N                                      
008000                                = LENGTH OF DCB-HT-HOLIDAY-TABLE.         
008001     MOVE ZERO                    TO W536-KEY-OFFSET-N.           C0107421
008002     COMPUTE W536-KEY-LENGTH-N  = LENGTH OF DCB-HT-MO-X           C0107421
008003                                + LENGTH OF DCB-HT-MO-ABBREV      C0107421
008004                                + LENGTH OF DCB-HT-DAY-X.         C0107421
008100*                                                                         
008200     MOVE 48536                   TO TCB-LONG-ACTIVITY-N.                 
008300     PERFORM CA000-CALL-PEM.                                              
008400*                                                                         
008401     MOVE '4'            TO DCB-HT-VERSION.                       C0114551
008500     IF DCB-HT-ACTIVE not equal 'N'                                       
008600        MOVE 'E' TO DCB-HT-ACTIVE.                                        
008700* Value of Y means that this table entry is in use.               C0107421
008701* Value of E means the system believes the table to be empty.     C0107421
008702* Value of N means that the user has deactivated the entry.       C0107421
009000     PERFORM VARYING DCB-HT-INDX1 FROM 1 BY 1                             
009100             UNTIL DCB-HT-INDX1 IS GREATER THAN LWA-TBL-ENTRIES           
009200         IF DCB-HT-MO-X (DCB-HT-INDX1) IS EQUAL HIGH-VALUES               
009300             MOVE ZEROES TO DCB-HT-MO-X (DCB-HT-INDX1)                    
009400             MOVE ZEROES TO DCB-HT-DAY-X (DCB-HT-INDX1)                   
009500             MOVE ZEROES TO DCB-HT-DAY-OF-WEEK-X (DCB-HT-INDX1)           
009600         END-IF                                                           
009700         IF DCB-HT-MO-X (1) IS NOT EQUAL ZEROES AND                       
009800            DCB-HT-MO-X (DCB-HT-INDX1) IS EQUAL ZEROES                    
009900             MOVE SPACES TO DCB-HT-MO-X (DCB-HT-INDX1)                    
010000             MOVE SPACES TO DCB-HT-DAY-X (DCB-HT-INDX1)                   
010100             MOVE spaces TO DCB-HT-DAY-OF-WEEK-X (DCB-HT-INDX1)           
010200             IF DCB-HT-ACTIVE not equal 'N'                               
010300                MOVE 'Y' TO DCB-HT-ACTIVE                                 
010400             END-IF                                                       
010500         END-IF                                                           
010600     END-PERFORM.                                                         
010700*                                                                         
010800     MOVE CDMF-EFF-DATE            TO DCB-DATE-IN.                C0114551
010801     MOVE DCB-AC-DSC-WEEK-DAY      TO DCB-ACTION.                 C0114551
010802     SET  TCB-ACT-DATE-SERVICES    TO TRUE.                       C0114551
010803     PERFORM CA000-CALL-PEM.                                      C0114551
010804                                                                  C0114551
010805     IF NOT DCB-RESULT-OK                                         C0114551
010806         MOVE DCB-RESULT              TO TCB-USER-CC              C0114551
010807         SET  TCB-ACT-USERCC-EXCEPT   TO TRUE                     C0114551
010808         GO TO CA000-CALL-PEM.                                    C0114551
010809                                                                  C0114551
010810     MOVE DCB-DAY-OF-WEEK          TO DCB-HT-JAN01-DOW.           C0114551
010811*                                                                 C0114551
010812     GOBACK.                                                      C0114551
010900     EJECT                                                                
011000 COPY U48000P. *> CALL-PROGRAM-INTERFACE SECTION.                         
011100 END PROGRAM T58009.                                                      
