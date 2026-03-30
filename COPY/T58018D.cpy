000100******************************************************************        
000200****                  T58018D - Data Group 2018                  *        
000300****-------------------------------------------------------------*        
000400**** This DG allows a non DTS program to calculate a holiday     *        
000500**** date and return it to P49020B when DTS PCDs 2002 and 2003   *        
000600**** are not powerful enough to do the calculation during holiday*        
000700**** table build.  The month, the PCD 2003 sequence number and   *        
000800**** description fields are passed as data.                      *        
000900****                                                             *        
001000**** You must return the 2 digit month, and 2 digit day of your  *        
001100**** holiday.  The year will default to the year in              *        
001200**** TCB-EFFECTIVE you may also return a new description value   *        
001300**** which will be stored on PCD 2015.                           *        
001400**** An optional slide code of 0 to 3 may also be returned.      *        
001500**** Codes 4 through 7 are invalid.                              *        
001600****                                                             *        
001700**** Set result to low values to activate your holiday.          *        
001800**** Set result to non low values to bypass the holiday.         *        
001900****                                                             *        
002000******************************************************************        
002100 01  DTS2018-HOLIDAY-INTERFACE.                                           
002200     05  DTS2018-ACTION               PIC XX.                             
002300     05  DTS2018-RESULT               PIC XX.                             
002400     05  DTS2018-2002-YEAR            PIC 9(4).                   D201801 
002500     05  DTS2018-2002-MONTH           PIC 9(2).                   D201802 
002600     05  DTS2018-2003-SEQUENCE        PIC 9(2).                   D201803 
002700     05  DTS2018-DAY                  PIC 9(2).                   D201804 
002800     05  DTS2018-DESCRIPTION          PIC X(24).                  D201805 
002900     05  DTS2018-SLIDE-CODE           PIC 9.                              
003000     05  DTS2018-DCB-SAVE-AREA.                                           
003100         10  FILLER                   PIC X(645).                         
003200     05  FILLER                       PIC X(20).                          
