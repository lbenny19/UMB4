000100 01  DCB-HOLIDAY-TABLE.                                                   
000200*------* START OF T58015D *-----* DCB HOLIDAY TABLE *----------*          
000300*                                                              *          
000400*        DATA GROUP 2015                                       *          
000500*                                                              *          
000600*        COMPANY DEFAULT ITEM HAS A BRANCH ID OF ZEROES;       *          
000700****************************************************************          
000800     05  DCB-HT-ACTION                PIC XX.                             
000900     05  DCB-HT-RESULT                PIC XX.                             
001000     05  DCB-HT-CDMF-CONTROL-BLOCK    PIC X(76).                          
001100     05  DCB-HT-BRANCH-ID-X.                                              
001101         10  DCB-HT-BRANCH-ID         PIC  9(5) COMP-3.                   
001200     05  DCB-HT-TABLE-AREA.                                               
001300         10  DCB-HT-HOLIDAY-TABLE                                         
001400             OCCURS 96  TIMES                                             
001500             INDEXED BY DCB-HT-INDX1, DCB-HT-INDX2.                       
001600             15  DCB-HT-MO-X.                                             
001700                 20  DCB-HT-MO            PIC 9(2).               THE48870
001800             15  DCB-HT-MO-ABBREV         PIC XXX.                        
001900             15  DCB-HT-DAY-X.                                            
002000                 20  DCB-HT-DAY           PIC 9(2).               THE48871
002100             15  DCB-HT-DAY-OF-WEEK-X.                                    
002200                 20  DCB-HT-DAY-OF-WEEK   PIC 9(1).               THE48872
002300             15  DCB-HT-DAY-ABBREV        PIC XXX.                        
002400             15  DCB-HT-DESC              PIC X(24).              THE48873
002500     05  DCB-HT-VERSION                   PIC 9(1).                       
002600     05  DCB-HT-ACTIVE                    PIC X.                          
002700* Value of Y means that this table entry is in use.                       
002701* Value of E means the system believes the table to be empty.             
002702* Value of N means that the user has deactivated the entry.               
003000     05  DCB-HT-JAN01-DOW                 PIC X.                          
003001     05  FILLER                           PIC X(21).                      
003100*----* END OF T58015D *----------------------------------------*          
