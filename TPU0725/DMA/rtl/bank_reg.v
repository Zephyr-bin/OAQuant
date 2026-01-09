`timescale 1ns / 1ps


module bank_reg(
    clk,
    rst_n,
              
    dma_data_mem_bwren00_i, //write enable signal     
    dma_data_mem_bwren01_i,                           
    dma_data_mem_bwren02_i,                           
    dma_data_mem_bwren03_i,                           
    dma_data_mem_bwren04_i,                           
    dma_data_mem_bwren05_i,                           
    dma_data_mem_bwren06_i,                           
    dma_data_mem_bwren07_i,                           
    dma_data_mem_bwren08_i,                           
    dma_data_mem_bwren09_i,                           
    dma_data_mem_bwren10_i,                           
    dma_data_mem_bwren11_i,                           
    dma_data_mem_bwren12_i,                           
    dma_data_mem_bwren13_i,                           
    dma_data_mem_bwren14_i,                           
    dma_data_mem_bwren15_i,                           
    dma_data_mem_bwren16_i,                           
    dma_data_mem_bwren17_i,                           
    dma_data_mem_bwren18_i,                           
    dma_data_mem_bwren19_i,                           
    dma_data_mem_bwren20_i,                           
    dma_data_mem_bwren21_i,                           
    dma_data_mem_bwren22_i,                           
    dma_data_mem_bwren23_i,                           
    dma_data_mem_bwren24_i,                           
    dma_data_mem_bwren25_i,                           
    dma_data_mem_bwren26_i,                           
    dma_data_mem_bwren27_i,                           
    dma_data_mem_bwren28_i,                           
    dma_data_mem_bwren29_i,                           
    dma_data_mem_bwren30_i,                           
    dma_data_mem_bwren31_i,                           
    dma_data_mem_bwren32_i,                           
    dma_data_mem_bwren33_i,                           
    dma_data_mem_bwren34_i,                           
    dma_data_mem_bwren35_i,                           
    dma_data_mem_bwren36_i,                           
    dma_data_mem_bwren37_i,                           
    dma_data_mem_bwren38_i,                           
    dma_data_mem_bwren39_i,                           
    dma_data_mem_bwren40_i,                           
    dma_data_mem_bwren41_i,                           
    dma_data_mem_bwren42_i,                           
    dma_data_mem_bwren43_i,                           
    dma_data_mem_bwren44_i,                           
    dma_data_mem_bwren45_i,                           
    dma_data_mem_bwren46_i,                           
    dma_data_mem_bwren47_i,                           
    dma_data_mem_bwren48_i,                           
    dma_data_mem_bwren49_i,                           
    dma_data_mem_bwren50_i,                           
    dma_data_mem_bwren51_i,                           
    dma_data_mem_bwren52_i,                           
    dma_data_mem_bwren53_i,                           
    dma_data_mem_bwren54_i,                           
    dma_data_mem_bwren55_i,                           
    dma_data_mem_bwren56_i,                           
    dma_data_mem_bwren57_i,                           
    dma_data_mem_bwren58_i,                           
    dma_data_mem_bwren59_i,                           
    dma_data_mem_bwren60_i,                           
    dma_data_mem_bwren61_i,                           
    dma_data_mem_bwren62_i,                           
    dma_data_mem_bwren63_i,       
    dma_data_mem_bwren80_i,                           
    dma_data_mem_bwren81_i,                           
    dma_data_mem_bwren82_i,                           
    dma_data_mem_bwren83_i,                           
    dma_data_mem_bwren84_i,                           
    dma_data_mem_bwren85_i,                           
    dma_data_mem_bwren86_i,                           
    dma_data_mem_bwren87_i,                           
    dma_data_mem_bwren88_i,                           
    dma_data_mem_bwren89_i,                           
    dma_data_mem_bwren90_i,                           
    dma_data_mem_bwren91_i,                           
    dma_data_mem_bwren92_i,                           
    dma_data_mem_bwren93_i,                           
    dma_data_mem_bwren94_i,                           
    dma_data_mem_bwren95_i,     
    dma_data_mem_bwren96_i,                           
    dma_data_mem_bwren97_i,                           
    dma_data_mem_bwren98_i,                           
    dma_data_mem_bwren99_i,                           
    dma_data_mem_bwren100_i,                           
    dma_data_mem_bwren101_i,                           
    dma_data_mem_bwren102_i,                           
    dma_data_mem_bwren103_i,                           
    dma_data_mem_bwren104_i,                           
    dma_data_mem_bwren105_i,                           
    dma_data_mem_bwren106_i,                           
    dma_data_mem_bwren107_i,                           
    dma_data_mem_bwren108_i,                           
    dma_data_mem_bwren109_i,                           
    dma_data_mem_bwren110_i,                           
    dma_data_mem_bwren111_i,                         
                                                      
                                                      
                                                      
    dma_data_mem_bwmod00_i, //write mode              
    dma_data_mem_bwmod01_i,                           
    dma_data_mem_bwmod02_i,                           
    dma_data_mem_bwmod03_i,                           
    dma_data_mem_bwmod04_i,                           
    dma_data_mem_bwmod05_i,                           
    dma_data_mem_bwmod06_i,                           
    dma_data_mem_bwmod07_i,                           
    dma_data_mem_bwmod08_i,                           
    dma_data_mem_bwmod09_i,                           
    dma_data_mem_bwmod10_i,                           
    dma_data_mem_bwmod11_i,                           
    dma_data_mem_bwmod12_i,                           
    dma_data_mem_bwmod13_i,                           
    dma_data_mem_bwmod14_i,                           
    dma_data_mem_bwmod15_i,                           
    dma_data_mem_bwmod16_i,                           
    dma_data_mem_bwmod17_i,                           
    dma_data_mem_bwmod18_i,                           
    dma_data_mem_bwmod19_i,                           
    dma_data_mem_bwmod20_i,                           
    dma_data_mem_bwmod21_i,                           
    dma_data_mem_bwmod22_i,                           
    dma_data_mem_bwmod23_i,                           
    dma_data_mem_bwmod24_i,                           
    dma_data_mem_bwmod25_i,                           
    dma_data_mem_bwmod26_i,                           
    dma_data_mem_bwmod27_i,                           
    dma_data_mem_bwmod28_i,                           
    dma_data_mem_bwmod29_i,                           
    dma_data_mem_bwmod30_i,                           
    dma_data_mem_bwmod31_i,                           
    dma_data_mem_bwmod32_i,                           
    dma_data_mem_bwmod33_i,                           
    dma_data_mem_bwmod34_i,                           
    dma_data_mem_bwmod35_i,                           
    dma_data_mem_bwmod36_i,                           
    dma_data_mem_bwmod37_i,                           
    dma_data_mem_bwmod38_i,                           
    dma_data_mem_bwmod39_i,
                        
                                                      
                                                                      
    dma_data_mem_bce00_i, //bank enable signal        
    dma_data_mem_bce01_i,                             
    dma_data_mem_bce02_i,                             
    dma_data_mem_bce03_i,                             
    dma_data_mem_bce04_i,                             
    dma_data_mem_bce05_i,                             
    dma_data_mem_bce06_i,                             
    dma_data_mem_bce07_i,                             
    dma_data_mem_bce08_i,                             
    dma_data_mem_bce09_i,                             
    dma_data_mem_bce10_i,                             
    dma_data_mem_bce11_i,                             
    dma_data_mem_bce12_i,                             
    dma_data_mem_bce13_i,                             
    dma_data_mem_bce14_i,                             
    dma_data_mem_bce15_i,                             
    dma_data_mem_bce16_i,                             
    dma_data_mem_bce17_i,                             
    dma_data_mem_bce18_i,                             
    dma_data_mem_bce19_i,                             
    dma_data_mem_bce20_i,                             
    dma_data_mem_bce21_i,                             
    dma_data_mem_bce22_i,                             
    dma_data_mem_bce23_i,                             
    dma_data_mem_bce24_i,                             
    dma_data_mem_bce25_i,                             
    dma_data_mem_bce26_i,                             
    dma_data_mem_bce27_i,                             
    dma_data_mem_bce28_i,                             
    dma_data_mem_bce29_i,                             
    dma_data_mem_bce30_i,                             
    dma_data_mem_bce31_i,                             
    dma_data_mem_bce32_i,                             
    dma_data_mem_bce33_i,                             
    dma_data_mem_bce34_i,                             
    dma_data_mem_bce35_i,                             
    dma_data_mem_bce36_i,                             
    dma_data_mem_bce37_i,                             
    dma_data_mem_bce38_i,                             
    dma_data_mem_bce39_i,                             
    dma_data_mem_bce40_i,                             
    dma_data_mem_bce41_i,                             
    dma_data_mem_bce42_i,                             
    dma_data_mem_bce43_i,                             
    dma_data_mem_bce44_i,                             
    dma_data_mem_bce45_i,                             
    dma_data_mem_bce46_i,                             
    dma_data_mem_bce47_i,                             
    dma_data_mem_bce48_i,                             
    dma_data_mem_bce49_i,                             
    dma_data_mem_bce50_i,                             
    dma_data_mem_bce51_i,                             
    dma_data_mem_bce52_i,                             
    dma_data_mem_bce53_i,                             
    dma_data_mem_bce54_i,                             
    dma_data_mem_bce55_i,                             
    dma_data_mem_bce56_i,                             
    dma_data_mem_bce57_i,                             
    dma_data_mem_bce58_i,                             
    dma_data_mem_bce59_i,                             
    dma_data_mem_bce60_i,                             
    dma_data_mem_bce61_i,                             
    dma_data_mem_bce62_i,                             
    dma_data_mem_bce63_i,   
    dma_data_mem_bce80_i,                           
    dma_data_mem_bce81_i,                           
    dma_data_mem_bce82_i,                           
    dma_data_mem_bce83_i,                           
    dma_data_mem_bce84_i,                           
    dma_data_mem_bce85_i,                           
    dma_data_mem_bce86_i,                           
    dma_data_mem_bce87_i,                           
    dma_data_mem_bce88_i,                           
    dma_data_mem_bce89_i,                           
    dma_data_mem_bce90_i,                           
    dma_data_mem_bce91_i,                           
    dma_data_mem_bce92_i,                           
    dma_data_mem_bce93_i,                           
    dma_data_mem_bce94_i,                           
    dma_data_mem_bce95_i,
    dma_data_mem_bce96_i,                           
    dma_data_mem_bce97_i,                           
    dma_data_mem_bce98_i,                           
    dma_data_mem_bce99_i,                           
    dma_data_mem_bce100_i,                           
    dma_data_mem_bce101_i,                           
    dma_data_mem_bce102_i,                           
    dma_data_mem_bce103_i,                           
    dma_data_mem_bce104_i,                           
    dma_data_mem_bce105_i,                           
    dma_data_mem_bce106_i,                           
    dma_data_mem_bce107_i,                           
    dma_data_mem_bce108_i,                           
    dma_data_mem_bce109_i,                           
    dma_data_mem_bce110_i,                           
    dma_data_mem_bce111_i,

    // dma_data_mem_brvalid80,
    // dma_data_mem_brvalid88,
    // dma_data_mem_brvalid96,
    // dma_data_mem_brvalid104,                             
                                                      
                                                      
    dma_data_mem_bwaddr00_i, //write address          
    dma_data_mem_bwaddr01_i,                          
    dma_data_mem_bwaddr02_i,                          
    dma_data_mem_bwaddr03_i,                          
    dma_data_mem_bwaddr04_i,                          
    dma_data_mem_bwaddr05_i,                          
    dma_data_mem_bwaddr06_i,                          
    dma_data_mem_bwaddr07_i,                          
    dma_data_mem_bwaddr08_i,                          
    dma_data_mem_bwaddr09_i,                          
    dma_data_mem_bwaddr10_i,                          
    dma_data_mem_bwaddr11_i,                          
    dma_data_mem_bwaddr12_i,                          
    dma_data_mem_bwaddr13_i,                          
    dma_data_mem_bwaddr14_i,                          
    dma_data_mem_bwaddr15_i,                          
    dma_data_mem_bwaddr16_i,                          
    dma_data_mem_bwaddr17_i,                          
    dma_data_mem_bwaddr18_i,                          
    dma_data_mem_bwaddr19_i,                          
    dma_data_mem_bwaddr20_i,                          
    dma_data_mem_bwaddr21_i,                          
    dma_data_mem_bwaddr22_i,                          
    dma_data_mem_bwaddr23_i,                          
    dma_data_mem_bwaddr24_i,                          
    dma_data_mem_bwaddr25_i,                          
    dma_data_mem_bwaddr26_i,                          
    dma_data_mem_bwaddr27_i,                          
    dma_data_mem_bwaddr28_i,                          
    dma_data_mem_bwaddr29_i,                          
    dma_data_mem_bwaddr30_i,                          
    dma_data_mem_bwaddr31_i,                          
    dma_data_mem_bwaddr32_i,                          
    dma_data_mem_bwaddr33_i,                          
    dma_data_mem_bwaddr34_i,                          
    dma_data_mem_bwaddr35_i,                          
    dma_data_mem_bwaddr36_i,                          
    dma_data_mem_bwaddr37_i,                          
    dma_data_mem_bwaddr38_i,                          
    dma_data_mem_bwaddr39_i,                          
    dma_data_mem_bwaddr40_i,                          
    dma_data_mem_bwaddr41_i,                          
    dma_data_mem_bwaddr42_i,                          
    dma_data_mem_bwaddr43_i,                          
    dma_data_mem_bwaddr44_i,                          
    dma_data_mem_bwaddr45_i,                          
    dma_data_mem_bwaddr46_i,                          
    dma_data_mem_bwaddr47_i,                          
    dma_data_mem_bwaddr48_i,                          
    dma_data_mem_bwaddr49_i,                          
    dma_data_mem_bwaddr50_i,                          
    dma_data_mem_bwaddr51_i,                          
    dma_data_mem_bwaddr52_i,                          
    dma_data_mem_bwaddr53_i,                          
    dma_data_mem_bwaddr54_i,                          
    dma_data_mem_bwaddr55_i,                          
    dma_data_mem_bwaddr56_i,                          
    dma_data_mem_bwaddr57_i,                          
    dma_data_mem_bwaddr58_i,                          
    dma_data_mem_bwaddr59_i,                          
    dma_data_mem_bwaddr60_i,                          
    dma_data_mem_bwaddr61_i,                          
    dma_data_mem_bwaddr62_i,                          
    dma_data_mem_bwaddr63_i, 
    dma_data_mem_bwaddr96_i,
    dma_data_mem_bwaddr97_i,
    dma_data_mem_bwaddr98_i,
    dma_data_mem_bwaddr99_i,
    dma_data_mem_bwaddr100_i,
    dma_data_mem_bwaddr101_i,
    dma_data_mem_bwaddr102_i,
    dma_data_mem_bwaddr103_i,
    dma_data_mem_bwaddr104_i,
    dma_data_mem_bwaddr105_i,
    dma_data_mem_bwaddr106_i,
    dma_data_mem_bwaddr107_i,
    dma_data_mem_bwaddr108_i,
    dma_data_mem_bwaddr109_i,
    dma_data_mem_bwaddr110_i,
    dma_data_mem_bwaddr111_i,

    dma_data_mem_braddr80_i,                           
    dma_data_mem_braddr81_i,                           
    dma_data_mem_braddr82_i,                           
    dma_data_mem_braddr83_i,                           
    dma_data_mem_braddr84_i,                           
    dma_data_mem_braddr85_i,                           
    dma_data_mem_braddr86_i,                           
    dma_data_mem_braddr87_i,                           
    dma_data_mem_braddr88_i,                           
    dma_data_mem_braddr89_i,                           
    dma_data_mem_braddr90_i,                           
    dma_data_mem_braddr91_i,                           
    dma_data_mem_braddr92_i,                           
    dma_data_mem_braddr93_i,                           
    dma_data_mem_braddr94_i,                           
    dma_data_mem_braddr95_i, 
    dma_data_mem_braddr96_i,                           
    dma_data_mem_braddr97_i,                           
    dma_data_mem_braddr98_i,                           
    dma_data_mem_braddr99_i,                           
    dma_data_mem_braddr100_i,                           
    dma_data_mem_braddr101_i,                           
    dma_data_mem_braddr102_i,                           
    dma_data_mem_braddr103_i,                           
    dma_data_mem_braddr104_i,                           
    dma_data_mem_braddr105_i,                           
    dma_data_mem_braddr106_i,                           
    dma_data_mem_braddr107_i,                           
    dma_data_mem_braddr108_i,                           
    dma_data_mem_braddr109_i,                           
    dma_data_mem_braddr110_i,                           
    dma_data_mem_braddr111_i,                          
                       
                                                      
    dma_data_mem_bwdata00_i, //write data             
    dma_data_mem_bwdata01_i,                          
    dma_data_mem_bwdata02_i,                          
    dma_data_mem_bwdata03_i,                          
    dma_data_mem_bwdata04_i,                          
    dma_data_mem_bwdata05_i,                          
    dma_data_mem_bwdata06_i,                          
    dma_data_mem_bwdata07_i,                          
    dma_data_mem_bwdata08_i,                          
    dma_data_mem_bwdata09_i,                          
    dma_data_mem_bwdata10_i,                          
    dma_data_mem_bwdata11_i,                          
    dma_data_mem_bwdata12_i,                          
    dma_data_mem_bwdata13_i,                          
    dma_data_mem_bwdata14_i,                          
    dma_data_mem_bwdata15_i,                          
    dma_data_mem_bwdata16_i,                          
    dma_data_mem_bwdata17_i,                          
    dma_data_mem_bwdata18_i,                          
    dma_data_mem_bwdata19_i,                          
    dma_data_mem_bwdata20_i,                          
    dma_data_mem_bwdata21_i,                          
    dma_data_mem_bwdata22_i,                          
    dma_data_mem_bwdata23_i,                          
    dma_data_mem_bwdata24_i,                          
    dma_data_mem_bwdata25_i,                          
    dma_data_mem_bwdata26_i,                          
    dma_data_mem_bwdata27_i,                          
    dma_data_mem_bwdata28_i,                          
    dma_data_mem_bwdata29_i,                          
    dma_data_mem_bwdata30_i,                          
    dma_data_mem_bwdata31_i,                          
    dma_data_mem_bwdata32_i,                          
    dma_data_mem_bwdata33_i,                          
    dma_data_mem_bwdata34_i,                          
    dma_data_mem_bwdata35_i,                          
    dma_data_mem_bwdata36_i,                          
    dma_data_mem_bwdata37_i,                          
    dma_data_mem_bwdata38_i,                          
    dma_data_mem_bwdata39_i,                          
    dma_data_mem_bwdata40_i,                          
    dma_data_mem_bwdata41_i,                          
    dma_data_mem_bwdata42_i,                          
    dma_data_mem_bwdata43_i,                          
    dma_data_mem_bwdata44_i,                          
    dma_data_mem_bwdata45_i,                          
    dma_data_mem_bwdata46_i,                          
    dma_data_mem_bwdata47_i,                          
    dma_data_mem_bwdata48_i,                          
    dma_data_mem_bwdata49_i,                          
    dma_data_mem_bwdata50_i,                          
    dma_data_mem_bwdata51_i,                          
    dma_data_mem_bwdata52_i,                          
    dma_data_mem_bwdata53_i,                          
    dma_data_mem_bwdata54_i,                          
    dma_data_mem_bwdata55_i,                          
    dma_data_mem_bwdata56_i,                          
    dma_data_mem_bwdata57_i,                          
    dma_data_mem_bwdata58_i,                          
    dma_data_mem_bwdata59_i,                          
    dma_data_mem_bwdata60_i,                          
    dma_data_mem_bwdata61_i,                          
    dma_data_mem_bwdata62_i,                          
    dma_data_mem_bwdata63_i,
    dma_data_mem_bwdata96_i,
    dma_data_mem_bwdata97_i,
    dma_data_mem_bwdata98_i,
    dma_data_mem_bwdata99_i,
    dma_data_mem_bwdata100_i,
    dma_data_mem_bwdata101_i,
    dma_data_mem_bwdata102_i,
    dma_data_mem_bwdata103_i,
    dma_data_mem_bwdata104_i,
    dma_data_mem_bwdata105_i,
    dma_data_mem_bwdata106_i,
    dma_data_mem_bwdata107_i,
    dma_data_mem_bwdata108_i,
    dma_data_mem_bwdata109_i,
    dma_data_mem_bwdata110_i,
    dma_data_mem_bwdata111_i,  

    // dma_data_mem_brdata80,                           
    // dma_data_mem_brdata81,                           
    // dma_data_mem_brdata82,                           
    // dma_data_mem_brdata83,                           
    // dma_data_mem_brdata84,                           
    // dma_data_mem_brdata85,                           
    // dma_data_mem_brdata86,                           
    // dma_data_mem_brdata87,                           
    // dma_data_mem_brdata88,                           
    // dma_data_mem_brdata89,                           
    // dma_data_mem_brdata90,                           
    // dma_data_mem_brdata91,                           
    // dma_data_mem_brdata92,                           
    // dma_data_mem_brdata93,                           
    // dma_data_mem_brdata94,                           
    // dma_data_mem_brdata95, 
    // dma_data_mem_brdata96,                           
    // dma_data_mem_brdata97,                           
    // dma_data_mem_brdata98,                           
    // dma_data_mem_brdata99,                           
    // dma_data_mem_brdata100,                           
    // dma_data_mem_brdata101,                           
    // dma_data_mem_brdata102,                           
    // dma_data_mem_brdata103,                           
    // dma_data_mem_brdata104,                           
    // dma_data_mem_brdata105,                           
    // dma_data_mem_brdata106,                           
    // dma_data_mem_brdata107,                           
    // dma_data_mem_brdata108,                           
    // dma_data_mem_brdata109,                           
    // dma_data_mem_brdata110,                           
    // dma_data_mem_brdata111,  
                   
    dma_data_mem_bwren00_o, //write enable signal        
    dma_data_mem_bwren01_o,                             
    dma_data_mem_bwren02_o,                             
    dma_data_mem_bwren03_o,                             
    dma_data_mem_bwren04_o,                             
    dma_data_mem_bwren05_o,                             
    dma_data_mem_bwren06_o,                             
    dma_data_mem_bwren07_o,                             
    dma_data_mem_bwren08_o,                             
    dma_data_mem_bwren09_o,                             
    dma_data_mem_bwren10_o,                             
    dma_data_mem_bwren11_o,                             
    dma_data_mem_bwren12_o,                             
    dma_data_mem_bwren13_o,                             
    dma_data_mem_bwren14_o,                             
    dma_data_mem_bwren15_o,                             
    dma_data_mem_bwren16_o,                             
    dma_data_mem_bwren17_o,                             
    dma_data_mem_bwren18_o,                             
    dma_data_mem_bwren19_o,                             
    dma_data_mem_bwren20_o,                             
    dma_data_mem_bwren21_o,                             
    dma_data_mem_bwren22_o,                             
    dma_data_mem_bwren23_o,                             
    dma_data_mem_bwren24_o,                             
    dma_data_mem_bwren25_o,                             
    dma_data_mem_bwren26_o,                             
    dma_data_mem_bwren27_o,                             
    dma_data_mem_bwren28_o,                             
    dma_data_mem_bwren29_o,                             
    dma_data_mem_bwren30_o,                             
    dma_data_mem_bwren31_o,                             
    dma_data_mem_bwren32_o,                             
    dma_data_mem_bwren33_o,                             
    dma_data_mem_bwren34_o,                             
    dma_data_mem_bwren35_o,                             
    dma_data_mem_bwren36_o,                             
    dma_data_mem_bwren37_o,                             
    dma_data_mem_bwren38_o,                             
    dma_data_mem_bwren39_o,                             
    dma_data_mem_bwren40_o,                             
    dma_data_mem_bwren41_o,                             
    dma_data_mem_bwren42_o,                             
    dma_data_mem_bwren43_o,                             
    dma_data_mem_bwren44_o,                             
    dma_data_mem_bwren45_o,                             
    dma_data_mem_bwren46_o,                             
    dma_data_mem_bwren47_o,                             
    dma_data_mem_bwren48_o,                             
    dma_data_mem_bwren49_o,                             
    dma_data_mem_bwren50_o,                             
    dma_data_mem_bwren51_o,                             
    dma_data_mem_bwren52_o,                             
    dma_data_mem_bwren53_o,                             
    dma_data_mem_bwren54_o,                             
    dma_data_mem_bwren55_o,                             
    dma_data_mem_bwren56_o,                             
    dma_data_mem_bwren57_o,                             
    dma_data_mem_bwren58_o,                             
    dma_data_mem_bwren59_o,                             
    dma_data_mem_bwren60_o,                             
    dma_data_mem_bwren61_o,                             
    dma_data_mem_bwren62_o,                             
    dma_data_mem_bwren63_o,  
    dma_data_mem_bwren80_o,                           
    dma_data_mem_bwren81_o,                           
    dma_data_mem_bwren82_o,                           
    dma_data_mem_bwren83_o,                           
    dma_data_mem_bwren84_o,                           
    dma_data_mem_bwren85_o,                           
    dma_data_mem_bwren86_o,                           
    dma_data_mem_bwren87_o,                           
    dma_data_mem_bwren88_o,                           
    dma_data_mem_bwren89_o,                           
    dma_data_mem_bwren90_o,                           
    dma_data_mem_bwren91_o,                           
    dma_data_mem_bwren92_o,                           
    dma_data_mem_bwren93_o,                           
    dma_data_mem_bwren94_o,                           
    dma_data_mem_bwren95_o, 
    dma_data_mem_bwren96_o,                           
    dma_data_mem_bwren97_o,                           
    dma_data_mem_bwren98_o,                           
    dma_data_mem_bwren99_o,                           
    dma_data_mem_bwren100_o,                           
    dma_data_mem_bwren101_o,                           
    dma_data_mem_bwren102_o,                           
    dma_data_mem_bwren103_o,                           
    dma_data_mem_bwren104_o,                           
    dma_data_mem_bwren105_o,                           
    dma_data_mem_bwren106_o,                           
    dma_data_mem_bwren107_o,                           
    dma_data_mem_bwren108_o,                           
    dma_data_mem_bwren109_o,                           
    dma_data_mem_bwren110_o,                           
    dma_data_mem_bwren111_o,                                  

    dma_data_mem_bce00_o, //bank enable signal        
    dma_data_mem_bce01_o,                             
    dma_data_mem_bce02_o,                             
    dma_data_mem_bce03_o,                             
    dma_data_mem_bce04_o,                             
    dma_data_mem_bce05_o,                             
    dma_data_mem_bce06_o,                             
    dma_data_mem_bce07_o,                             
    dma_data_mem_bce08_o,                             
    dma_data_mem_bce09_o,                             
    dma_data_mem_bce10_o,                             
    dma_data_mem_bce11_o,                             
    dma_data_mem_bce12_o,                             
    dma_data_mem_bce13_o,                             
    dma_data_mem_bce14_o,                             
    dma_data_mem_bce15_o,                             
    dma_data_mem_bce16_o,                             
    dma_data_mem_bce17_o,                             
    dma_data_mem_bce18_o,                             
    dma_data_mem_bce19_o,                             
    dma_data_mem_bce20_o,                             
    dma_data_mem_bce21_o,                             
    dma_data_mem_bce22_o,                             
    dma_data_mem_bce23_o,                             
    dma_data_mem_bce24_o,                             
    dma_data_mem_bce25_o,                             
    dma_data_mem_bce26_o,                             
    dma_data_mem_bce27_o,                             
    dma_data_mem_bce28_o,                             
    dma_data_mem_bce29_o,                             
    dma_data_mem_bce30_o,                             
    dma_data_mem_bce31_o,                             
    dma_data_mem_bce32_o,                             
    dma_data_mem_bce33_o,                             
    dma_data_mem_bce34_o,                             
    dma_data_mem_bce35_o,                             
    dma_data_mem_bce36_o,                             
    dma_data_mem_bce37_o,                             
    dma_data_mem_bce38_o,                             
    dma_data_mem_bce39_o,                             
    dma_data_mem_bce40_o,                             
    dma_data_mem_bce41_o,                             
    dma_data_mem_bce42_o,                             
    dma_data_mem_bce43_o,                             
    dma_data_mem_bce44_o,                             
    dma_data_mem_bce45_o,                             
    dma_data_mem_bce46_o,                             
    dma_data_mem_bce47_o,                             
    dma_data_mem_bce48_o,                             
    dma_data_mem_bce49_o,                             
    dma_data_mem_bce50_o,                             
    dma_data_mem_bce51_o,                             
    dma_data_mem_bce52_o,                             
    dma_data_mem_bce53_o,                             
    dma_data_mem_bce54_o,                             
    dma_data_mem_bce55_o,                             
    dma_data_mem_bce56_o,                             
    dma_data_mem_bce57_o,                             
    dma_data_mem_bce58_o,                             
    dma_data_mem_bce59_o,                             
    dma_data_mem_bce60_o,                             
    dma_data_mem_bce61_o,                             
    dma_data_mem_bce62_o,                             
    dma_data_mem_bce63_o, 
    dma_data_mem_bce80_o,                           
    dma_data_mem_bce81_o,                           
    dma_data_mem_bce82_o,                           
    dma_data_mem_bce83_o,                           
    dma_data_mem_bce84_o,                           
    dma_data_mem_bce85_o,                           
    dma_data_mem_bce86_o,                           
    dma_data_mem_bce87_o,                           
    dma_data_mem_bce88_o,                           
    dma_data_mem_bce89_o,                           
    dma_data_mem_bce90_o,                           
    dma_data_mem_bce91_o,                           
    dma_data_mem_bce92_o,                           
    dma_data_mem_bce93_o,                           
    dma_data_mem_bce94_o,                           
    dma_data_mem_bce95_o, 
    dma_data_mem_bce96_o,                           
    dma_data_mem_bce97_o,                           
    dma_data_mem_bce98_o,                           
    dma_data_mem_bce99_o,                           
    dma_data_mem_bce100_o,                           
    dma_data_mem_bce101_o,                           
    dma_data_mem_bce102_o,                           
    dma_data_mem_bce103_o,                           
    dma_data_mem_bce104_o,                           
    dma_data_mem_bce105_o,                           
    dma_data_mem_bce106_o,                           
    dma_data_mem_bce107_o,                           
    dma_data_mem_bce108_o,                           
    dma_data_mem_bce109_o,                           
    dma_data_mem_bce110_o,                           
    dma_data_mem_bce111_o,   

    // dma_data_mem_brvalid80_i,
    // dma_data_mem_brvalid88_i,
    // dma_data_mem_brvalid96_i,
    // dma_data_mem_brvalid104_i,                           

    dma_data_mem_bwmod00_o, //write mode        
    dma_data_mem_bwmod01_o,                             
    dma_data_mem_bwmod02_o,                             
    dma_data_mem_bwmod03_o,                             
    dma_data_mem_bwmod04_o,                             
    dma_data_mem_bwmod05_o,                             
    dma_data_mem_bwmod06_o,                             
    dma_data_mem_bwmod07_o,                             
    dma_data_mem_bwmod08_o,                             
    dma_data_mem_bwmod09_o,                             
    dma_data_mem_bwmod10_o,                             
    dma_data_mem_bwmod11_o,                             
    dma_data_mem_bwmod12_o,                             
    dma_data_mem_bwmod13_o,                             
    dma_data_mem_bwmod14_o,                             
    dma_data_mem_bwmod15_o,                             
    dma_data_mem_bwmod16_o,                             
    dma_data_mem_bwmod17_o,                             
    dma_data_mem_bwmod18_o,                             
    dma_data_mem_bwmod19_o,                             
    dma_data_mem_bwmod20_o,                             
    dma_data_mem_bwmod21_o,                             
    dma_data_mem_bwmod22_o,                             
    dma_data_mem_bwmod23_o,                             
    dma_data_mem_bwmod24_o,                             
    dma_data_mem_bwmod25_o,                             
    dma_data_mem_bwmod26_o,                             
    dma_data_mem_bwmod27_o,                             
    dma_data_mem_bwmod28_o,                             
    dma_data_mem_bwmod29_o,                             
    dma_data_mem_bwmod30_o,                             
    dma_data_mem_bwmod31_o, 
    dma_data_mem_bwmod32_o,                           
    dma_data_mem_bwmod33_o,                           
    dma_data_mem_bwmod34_o,                           
    dma_data_mem_bwmod35_o,                           
    dma_data_mem_bwmod36_o,                           
    dma_data_mem_bwmod37_o,                           
    dma_data_mem_bwmod38_o,                           
    dma_data_mem_bwmod39_o,                                                                           
                                                      
    dma_data_mem_bwaddr00_o, //write address          
    dma_data_mem_bwaddr01_o,                          
    dma_data_mem_bwaddr02_o,                          
    dma_data_mem_bwaddr03_o,                          
    dma_data_mem_bwaddr04_o,                          
    dma_data_mem_bwaddr05_o,                          
    dma_data_mem_bwaddr06_o,                          
    dma_data_mem_bwaddr07_o,                          
    dma_data_mem_bwaddr08_o,                          
    dma_data_mem_bwaddr09_o,                          
    dma_data_mem_bwaddr10_o,                          
    dma_data_mem_bwaddr11_o,                          
    dma_data_mem_bwaddr12_o,                          
    dma_data_mem_bwaddr13_o,                          
    dma_data_mem_bwaddr14_o,                          
    dma_data_mem_bwaddr15_o,                          
    dma_data_mem_bwaddr16_o,                          
    dma_data_mem_bwaddr17_o,                          
    dma_data_mem_bwaddr18_o,                          
    dma_data_mem_bwaddr19_o,                          
    dma_data_mem_bwaddr20_o,                          
    dma_data_mem_bwaddr21_o,                          
    dma_data_mem_bwaddr22_o,                          
    dma_data_mem_bwaddr23_o,                          
    dma_data_mem_bwaddr24_o,                          
    dma_data_mem_bwaddr25_o,                          
    dma_data_mem_bwaddr26_o,                          
    dma_data_mem_bwaddr27_o,                          
    dma_data_mem_bwaddr28_o,                          
    dma_data_mem_bwaddr29_o,                          
    dma_data_mem_bwaddr30_o,                          
    dma_data_mem_bwaddr31_o,                          
    dma_data_mem_bwaddr32_o,                          
    dma_data_mem_bwaddr33_o,                          
    dma_data_mem_bwaddr34_o,                          
    dma_data_mem_bwaddr35_o,                          
    dma_data_mem_bwaddr36_o,                          
    dma_data_mem_bwaddr37_o,                          
    dma_data_mem_bwaddr38_o,                          
    dma_data_mem_bwaddr39_o,                          
    dma_data_mem_bwaddr40_o,                          
    dma_data_mem_bwaddr41_o,                          
    dma_data_mem_bwaddr42_o,                          
    dma_data_mem_bwaddr43_o,                          
    dma_data_mem_bwaddr44_o,                          
    dma_data_mem_bwaddr45_o,                          
    dma_data_mem_bwaddr46_o,                          
    dma_data_mem_bwaddr47_o,                          
    dma_data_mem_bwaddr48_o,                          
    dma_data_mem_bwaddr49_o,                          
    dma_data_mem_bwaddr50_o,                          
    dma_data_mem_bwaddr51_o,                          
    dma_data_mem_bwaddr52_o,                          
    dma_data_mem_bwaddr53_o,                          
    dma_data_mem_bwaddr54_o,                          
    dma_data_mem_bwaddr55_o,                          
    dma_data_mem_bwaddr56_o,                          
    dma_data_mem_bwaddr57_o,                          
    dma_data_mem_bwaddr58_o,                          
    dma_data_mem_bwaddr59_o,                          
    dma_data_mem_bwaddr60_o,                          
    dma_data_mem_bwaddr61_o,                          
    dma_data_mem_bwaddr62_o,                          
    dma_data_mem_bwaddr63_o,   
    dma_data_mem_bwaddr96_o, 
    dma_data_mem_bwaddr97_o, 
    dma_data_mem_bwaddr98_o, 
    dma_data_mem_bwaddr99_o, 
    dma_data_mem_bwaddr100_o, 
    dma_data_mem_bwaddr101_o, 
    dma_data_mem_bwaddr102_o, 
    dma_data_mem_bwaddr103_o, 
    dma_data_mem_bwaddr104_o, 
    dma_data_mem_bwaddr105_o, 
    dma_data_mem_bwaddr106_o, 
    dma_data_mem_bwaddr107_o, 
    dma_data_mem_bwaddr108_o, 
    dma_data_mem_bwaddr109_o, 
    dma_data_mem_bwaddr110_o, 
    dma_data_mem_bwaddr111_o,      

    dma_data_mem_braddr80_o,                           
    dma_data_mem_braddr81_o,                           
    dma_data_mem_braddr82_o,                           
    dma_data_mem_braddr83_o,                           
    dma_data_mem_braddr84_o,                           
    dma_data_mem_braddr85_o,                           
    dma_data_mem_braddr86_o,                           
    dma_data_mem_braddr87_o,                           
    dma_data_mem_braddr88_o,                           
    dma_data_mem_braddr89_o,                           
    dma_data_mem_braddr90_o,                           
    dma_data_mem_braddr91_o,                           
    dma_data_mem_braddr92_o,                           
    dma_data_mem_braddr93_o,                           
    dma_data_mem_braddr94_o,                           
    dma_data_mem_braddr95_o,  
    dma_data_mem_braddr96_o,                           
    dma_data_mem_braddr97_o,                           
    dma_data_mem_braddr98_o,                           
    dma_data_mem_braddr99_o,                           
    dma_data_mem_braddr100_o,                           
    dma_data_mem_braddr101_o,                           
    dma_data_mem_braddr102_o,                           
    dma_data_mem_braddr103_o,                           
    dma_data_mem_braddr104_o,                           
    dma_data_mem_braddr105_o,                           
    dma_data_mem_braddr106_o,                           
    dma_data_mem_braddr107_o,                           
    dma_data_mem_braddr108_o,                           
    dma_data_mem_braddr109_o,                           
    dma_data_mem_braddr110_o,                           
    dma_data_mem_braddr111_o,                  
                            
                                                      
    dma_data_mem_bwdata00_o, //write data             
    dma_data_mem_bwdata01_o,                          
    dma_data_mem_bwdata02_o,                          
    dma_data_mem_bwdata03_o,                          
    dma_data_mem_bwdata04_o,                          
    dma_data_mem_bwdata05_o,                          
    dma_data_mem_bwdata06_o,                          
    dma_data_mem_bwdata07_o,                          
    dma_data_mem_bwdata08_o,                          
    dma_data_mem_bwdata09_o,                          
    dma_data_mem_bwdata10_o,                          
    dma_data_mem_bwdata11_o,                          
    dma_data_mem_bwdata12_o,                          
    dma_data_mem_bwdata13_o,                          
    dma_data_mem_bwdata14_o,                          
    dma_data_mem_bwdata15_o,                          
    dma_data_mem_bwdata16_o,                          
    dma_data_mem_bwdata17_o,                          
    dma_data_mem_bwdata18_o,                          
    dma_data_mem_bwdata19_o,                          
    dma_data_mem_bwdata20_o,                          
    dma_data_mem_bwdata21_o,                          
    dma_data_mem_bwdata22_o,                          
    dma_data_mem_bwdata23_o,                          
    dma_data_mem_bwdata24_o,                          
    dma_data_mem_bwdata25_o,                          
    dma_data_mem_bwdata26_o,                          
    dma_data_mem_bwdata27_o,                          
    dma_data_mem_bwdata28_o,                          
    dma_data_mem_bwdata29_o,                          
    dma_data_mem_bwdata30_o,                          
    dma_data_mem_bwdata31_o,                          
    dma_data_mem_bwdata32_o,                          
    dma_data_mem_bwdata33_o,                          
    dma_data_mem_bwdata34_o,                          
    dma_data_mem_bwdata35_o,                          
    dma_data_mem_bwdata36_o,                          
    dma_data_mem_bwdata37_o,                          
    dma_data_mem_bwdata38_o,                          
    dma_data_mem_bwdata39_o,                          
    dma_data_mem_bwdata40_o,                          
    dma_data_mem_bwdata41_o,                          
    dma_data_mem_bwdata42_o,                          
    dma_data_mem_bwdata43_o,                          
    dma_data_mem_bwdata44_o,                          
    dma_data_mem_bwdata45_o,                          
    dma_data_mem_bwdata46_o,                          
    dma_data_mem_bwdata47_o,                          
    dma_data_mem_bwdata48_o,                          
    dma_data_mem_bwdata49_o,                          
    dma_data_mem_bwdata50_o,                          
    dma_data_mem_bwdata51_o,                          
    dma_data_mem_bwdata52_o,                          
    dma_data_mem_bwdata53_o,                          
    dma_data_mem_bwdata54_o,                          
    dma_data_mem_bwdata55_o,                          
    dma_data_mem_bwdata56_o,                          
    dma_data_mem_bwdata57_o,                          
    dma_data_mem_bwdata58_o,                          
    dma_data_mem_bwdata59_o,                          
    dma_data_mem_bwdata60_o,                          
    dma_data_mem_bwdata61_o,                          
    dma_data_mem_bwdata62_o,                          
    dma_data_mem_bwdata63_o,
    dma_data_mem_bwdata96_o, 
    dma_data_mem_bwdata97_o, 
    dma_data_mem_bwdata98_o, 
    dma_data_mem_bwdata99_o, 
    dma_data_mem_bwdata100_o, 
    dma_data_mem_bwdata101_o, 
    dma_data_mem_bwdata102_o, 
    dma_data_mem_bwdata103_o, 
    dma_data_mem_bwdata104_o, 
    dma_data_mem_bwdata105_o, 
    dma_data_mem_bwdata106_o, 
    dma_data_mem_bwdata107_o, 
    dma_data_mem_bwdata108_o, 
    dma_data_mem_bwdata109_o, 
    dma_data_mem_bwdata110_o, 
    dma_data_mem_bwdata111_o  


    // dma_data_mem_brdata80_i,                           
    // dma_data_mem_brdata81_i,                           
    // dma_data_mem_brdata82_i,                           
    // dma_data_mem_brdata83_i,                           
    // dma_data_mem_brdata84_i,                           
    // dma_data_mem_brdata85_i,                           
    // dma_data_mem_brdata86_i,                           
    // dma_data_mem_brdata87_i,                           
    // dma_data_mem_brdata88_i,                           
    // dma_data_mem_brdata89_i,                           
    // dma_data_mem_brdata90_i,                           
    // dma_data_mem_brdata91_i,                           
    // dma_data_mem_brdata92_i,                           
    // dma_data_mem_brdata93_i,                           
    // dma_data_mem_brdata94_i,                           
    // dma_data_mem_brdata95_i,
    // dma_data_mem_brdata96_i,                           
    // dma_data_mem_brdata97_i,                           
    // dma_data_mem_brdata98_i,                           
    // dma_data_mem_brdata99_i,                           
    // dma_data_mem_brdata100_i,                           
    // dma_data_mem_brdata101_i,                           
    // dma_data_mem_brdata102_i,                           
    // dma_data_mem_brdata103_i,                           
    // dma_data_mem_brdata104_i,                           
    // dma_data_mem_brdata105_i,                           
    // dma_data_mem_brdata106_i,                           
    // dma_data_mem_brdata107_i,                           
    // dma_data_mem_brdata108_i,                           
    // dma_data_mem_brdata109_i,                           
    // dma_data_mem_brdata110_i,                           
    // dma_data_mem_brdata111_i      
    );

//DEFINE INPUT
input wire         clk;
input wire         rst_n;


//from sram
//bwren
input wire         dma_data_mem_bwren00_i; //write enable signal
input wire         dma_data_mem_bwren01_i;
input wire         dma_data_mem_bwren02_i;
input wire         dma_data_mem_bwren03_i;
input wire         dma_data_mem_bwren04_i;
input wire         dma_data_mem_bwren05_i;
input wire         dma_data_mem_bwren06_i;
input wire         dma_data_mem_bwren07_i;
input wire         dma_data_mem_bwren08_i;
input wire         dma_data_mem_bwren09_i;
input wire         dma_data_mem_bwren10_i;
input wire         dma_data_mem_bwren11_i;
input wire         dma_data_mem_bwren12_i;
input wire         dma_data_mem_bwren13_i;
input wire         dma_data_mem_bwren14_i;
input wire         dma_data_mem_bwren15_i;
input wire         dma_data_mem_bwren16_i;
input wire         dma_data_mem_bwren17_i;
input wire         dma_data_mem_bwren18_i;
input wire         dma_data_mem_bwren19_i;
input wire         dma_data_mem_bwren20_i;
input wire         dma_data_mem_bwren21_i;
input wire         dma_data_mem_bwren22_i;
input wire         dma_data_mem_bwren23_i;
input wire         dma_data_mem_bwren24_i;
input wire         dma_data_mem_bwren25_i;
input wire         dma_data_mem_bwren26_i;
input wire         dma_data_mem_bwren27_i;
input wire         dma_data_mem_bwren28_i;
input wire         dma_data_mem_bwren29_i;
input wire         dma_data_mem_bwren30_i;
input wire         dma_data_mem_bwren31_i;
input wire         dma_data_mem_bwren32_i;
input wire         dma_data_mem_bwren33_i;
input wire         dma_data_mem_bwren34_i;
input wire         dma_data_mem_bwren35_i;
input wire         dma_data_mem_bwren36_i;
input wire         dma_data_mem_bwren37_i;
input wire         dma_data_mem_bwren38_i;
input wire         dma_data_mem_bwren39_i;
input wire         dma_data_mem_bwren40_i;
input wire         dma_data_mem_bwren41_i;
input wire         dma_data_mem_bwren42_i;
input wire         dma_data_mem_bwren43_i;
input wire         dma_data_mem_bwren44_i;
input wire         dma_data_mem_bwren45_i;
input wire         dma_data_mem_bwren46_i;
input wire         dma_data_mem_bwren47_i;
input wire         dma_data_mem_bwren48_i;
input wire         dma_data_mem_bwren49_i;
input wire         dma_data_mem_bwren50_i;
input wire         dma_data_mem_bwren51_i;
input wire         dma_data_mem_bwren52_i;
input wire         dma_data_mem_bwren53_i;
input wire         dma_data_mem_bwren54_i;
input wire         dma_data_mem_bwren55_i;
input wire         dma_data_mem_bwren56_i;
input wire         dma_data_mem_bwren57_i;
input wire         dma_data_mem_bwren58_i;
input wire         dma_data_mem_bwren59_i;
input wire         dma_data_mem_bwren60_i;
input wire         dma_data_mem_bwren61_i;
input wire         dma_data_mem_bwren62_i;
input wire         dma_data_mem_bwren63_i;
input wire         dma_data_mem_bwren80_i;
input wire         dma_data_mem_bwren81_i;
input wire         dma_data_mem_bwren82_i;
input wire         dma_data_mem_bwren83_i;
input wire         dma_data_mem_bwren84_i;
input wire         dma_data_mem_bwren85_i;
input wire         dma_data_mem_bwren86_i;
input wire         dma_data_mem_bwren87_i;
input wire         dma_data_mem_bwren88_i;
input wire         dma_data_mem_bwren89_i;
input wire         dma_data_mem_bwren90_i;
input wire         dma_data_mem_bwren91_i;
input wire         dma_data_mem_bwren92_i;
input wire         dma_data_mem_bwren93_i;
input wire         dma_data_mem_bwren94_i;
input wire         dma_data_mem_bwren95_i;
input wire         dma_data_mem_bwren96_i;
input wire         dma_data_mem_bwren97_i;
input wire         dma_data_mem_bwren98_i;
input wire         dma_data_mem_bwren99_i;
input wire         dma_data_mem_bwren100_i;
input wire         dma_data_mem_bwren101_i;
input wire         dma_data_mem_bwren102_i;
input wire         dma_data_mem_bwren103_i;
input wire         dma_data_mem_bwren104_i;
input wire         dma_data_mem_bwren105_i;
input wire         dma_data_mem_bwren106_i;
input wire         dma_data_mem_bwren107_i;
input wire         dma_data_mem_bwren108_i;
input wire         dma_data_mem_bwren109_i;
input wire         dma_data_mem_bwren110_i;
input wire         dma_data_mem_bwren111_i;


//bwmod
input wire [1:0]   dma_data_mem_bwmod00_i; //write mode
input wire [1:0]   dma_data_mem_bwmod01_i;
input wire [1:0]   dma_data_mem_bwmod02_i;
input wire [1:0]   dma_data_mem_bwmod03_i;
input wire [1:0]   dma_data_mem_bwmod04_i;
input wire [1:0]   dma_data_mem_bwmod05_i;
input wire [1:0]   dma_data_mem_bwmod06_i;
input wire [1:0]   dma_data_mem_bwmod07_i;
input wire [1:0]   dma_data_mem_bwmod08_i;
input wire [1:0]   dma_data_mem_bwmod09_i;
input wire [1:0]   dma_data_mem_bwmod10_i;
input wire [1:0]   dma_data_mem_bwmod11_i;
input wire [1:0]   dma_data_mem_bwmod12_i;
input wire [1:0]   dma_data_mem_bwmod13_i;
input wire [1:0]   dma_data_mem_bwmod14_i;
input wire [1:0]   dma_data_mem_bwmod15_i;
input wire [1:0]   dma_data_mem_bwmod16_i;
input wire [1:0]   dma_data_mem_bwmod17_i;
input wire [1:0]   dma_data_mem_bwmod18_i;
input wire [1:0]   dma_data_mem_bwmod19_i;
input wire [1:0]   dma_data_mem_bwmod20_i;
input wire [1:0]   dma_data_mem_bwmod21_i;
input wire [1:0]   dma_data_mem_bwmod22_i;
input wire [1:0]   dma_data_mem_bwmod23_i;
input wire [1:0]   dma_data_mem_bwmod24_i;
input wire [1:0]   dma_data_mem_bwmod25_i;
input wire [1:0]   dma_data_mem_bwmod26_i;
input wire [1:0]   dma_data_mem_bwmod27_i;
input wire [1:0]   dma_data_mem_bwmod28_i;
input wire [1:0]   dma_data_mem_bwmod29_i;
input wire [1:0]   dma_data_mem_bwmod30_i;
input wire [1:0]   dma_data_mem_bwmod31_i;
input wire [1:0]   dma_data_mem_bwmod32_i;
input wire [1:0]   dma_data_mem_bwmod33_i;
input wire [1:0]   dma_data_mem_bwmod34_i;
input wire [1:0]   dma_data_mem_bwmod35_i;
input wire [1:0]   dma_data_mem_bwmod36_i;
input wire [1:0]   dma_data_mem_bwmod37_i;
input wire [1:0]   dma_data_mem_bwmod38_i;
input wire [1:0]   dma_data_mem_bwmod39_i;


//brmod


//bce
input wire         dma_data_mem_bce00_i; //bank enable signal
input wire         dma_data_mem_bce01_i;
input wire         dma_data_mem_bce02_i;
input wire         dma_data_mem_bce03_i;
input wire         dma_data_mem_bce04_i;
input wire         dma_data_mem_bce05_i;
input wire         dma_data_mem_bce06_i;
input wire         dma_data_mem_bce07_i;
input wire         dma_data_mem_bce08_i;
input wire         dma_data_mem_bce09_i;
input wire         dma_data_mem_bce10_i;
input wire         dma_data_mem_bce11_i;
input wire         dma_data_mem_bce12_i;
input wire         dma_data_mem_bce13_i;
input wire         dma_data_mem_bce14_i;
input wire         dma_data_mem_bce15_i;
input wire         dma_data_mem_bce16_i;
input wire         dma_data_mem_bce17_i;
input wire         dma_data_mem_bce18_i;
input wire         dma_data_mem_bce19_i;
input wire         dma_data_mem_bce20_i;
input wire         dma_data_mem_bce21_i;
input wire         dma_data_mem_bce22_i;
input wire         dma_data_mem_bce23_i;
input wire         dma_data_mem_bce24_i;
input wire         dma_data_mem_bce25_i;
input wire         dma_data_mem_bce26_i;
input wire         dma_data_mem_bce27_i;
input wire         dma_data_mem_bce28_i;
input wire         dma_data_mem_bce29_i;
input wire         dma_data_mem_bce30_i;
input wire         dma_data_mem_bce31_i;
input wire         dma_data_mem_bce32_i;
input wire         dma_data_mem_bce33_i;
input wire         dma_data_mem_bce34_i;
input wire         dma_data_mem_bce35_i;
input wire         dma_data_mem_bce36_i;
input wire         dma_data_mem_bce37_i;
input wire         dma_data_mem_bce38_i;
input wire         dma_data_mem_bce39_i;
input wire         dma_data_mem_bce40_i;
input wire         dma_data_mem_bce41_i;
input wire         dma_data_mem_bce42_i;
input wire         dma_data_mem_bce43_i;
input wire         dma_data_mem_bce44_i;
input wire         dma_data_mem_bce45_i;
input wire         dma_data_mem_bce46_i;
input wire         dma_data_mem_bce47_i;
input wire         dma_data_mem_bce48_i;
input wire         dma_data_mem_bce49_i;
input wire         dma_data_mem_bce50_i;
input wire         dma_data_mem_bce51_i;
input wire         dma_data_mem_bce52_i;
input wire         dma_data_mem_bce53_i;
input wire         dma_data_mem_bce54_i;
input wire         dma_data_mem_bce55_i;
input wire         dma_data_mem_bce56_i;
input wire         dma_data_mem_bce57_i;
input wire         dma_data_mem_bce58_i;
input wire         dma_data_mem_bce59_i;
input wire         dma_data_mem_bce60_i;
input wire         dma_data_mem_bce61_i;
input wire         dma_data_mem_bce62_i;
input wire         dma_data_mem_bce63_i;
input wire         dma_data_mem_bce80_i;
input wire         dma_data_mem_bce81_i;
input wire         dma_data_mem_bce82_i;
input wire         dma_data_mem_bce83_i;
input wire         dma_data_mem_bce84_i;
input wire         dma_data_mem_bce85_i;
input wire         dma_data_mem_bce86_i;
input wire         dma_data_mem_bce87_i;
input wire         dma_data_mem_bce88_i;
input wire         dma_data_mem_bce89_i;
input wire         dma_data_mem_bce90_i;
input wire         dma_data_mem_bce91_i;
input wire         dma_data_mem_bce92_i;
input wire         dma_data_mem_bce93_i;
input wire         dma_data_mem_bce94_i;
input wire         dma_data_mem_bce95_i;
input wire         dma_data_mem_bce96_i;
input wire         dma_data_mem_bce97_i;
input wire         dma_data_mem_bce98_i;
input wire         dma_data_mem_bce99_i;
input wire         dma_data_mem_bce100_i;
input wire         dma_data_mem_bce101_i;
input wire         dma_data_mem_bce102_i;
input wire         dma_data_mem_bce103_i;
input wire         dma_data_mem_bce104_i;
input wire         dma_data_mem_bce105_i;
input wire         dma_data_mem_bce106_i;
input wire         dma_data_mem_bce107_i;
input wire         dma_data_mem_bce108_i;
input wire         dma_data_mem_bce109_i;
input wire         dma_data_mem_bce110_i;
input wire         dma_data_mem_bce111_i;

//brvalid
// input wire        dma_data_mem_brvalid80_i;
// input wire        dma_data_mem_brvalid88_i;
// input wire        dma_data_mem_brvalid96_i;
// input wire        dma_data_mem_brvalid104_i;

//bwaddr
input wire [3:0]  dma_data_mem_bwaddr00_i; //write address
input wire [3:0]  dma_data_mem_bwaddr01_i;
input wire [3:0]  dma_data_mem_bwaddr02_i;
input wire [3:0]  dma_data_mem_bwaddr03_i;
input wire [3:0]  dma_data_mem_bwaddr04_i;
input wire [3:0]  dma_data_mem_bwaddr05_i;
input wire [3:0]  dma_data_mem_bwaddr06_i;
input wire [3:0]  dma_data_mem_bwaddr07_i;
input wire [3:0]  dma_data_mem_bwaddr08_i;
input wire [3:0]  dma_data_mem_bwaddr09_i;
input wire [3:0]  dma_data_mem_bwaddr10_i;
input wire [3:0]  dma_data_mem_bwaddr11_i;
input wire [3:0]  dma_data_mem_bwaddr12_i;
input wire [3:0]  dma_data_mem_bwaddr13_i;
input wire [3:0]  dma_data_mem_bwaddr14_i;
input wire [3:0]  dma_data_mem_bwaddr15_i;
input wire [3:0]  dma_data_mem_bwaddr16_i;
input wire [3:0]  dma_data_mem_bwaddr17_i;
input wire [3:0]  dma_data_mem_bwaddr18_i;
input wire [3:0]  dma_data_mem_bwaddr19_i;
input wire [3:0]  dma_data_mem_bwaddr20_i;
input wire [3:0]  dma_data_mem_bwaddr21_i;
input wire [3:0]  dma_data_mem_bwaddr22_i;
input wire [3:0]  dma_data_mem_bwaddr23_i;
input wire [3:0]  dma_data_mem_bwaddr24_i;
input wire [3:0]  dma_data_mem_bwaddr25_i;
input wire [3:0]  dma_data_mem_bwaddr26_i;
input wire [3:0]  dma_data_mem_bwaddr27_i;
input wire [3:0]  dma_data_mem_bwaddr28_i;
input wire [3:0]  dma_data_mem_bwaddr29_i;
input wire [3:0]  dma_data_mem_bwaddr30_i;
input wire [3:0]  dma_data_mem_bwaddr31_i;
input wire [3:0]  dma_data_mem_bwaddr32_i;
input wire [3:0]  dma_data_mem_bwaddr33_i;
input wire [3:0]  dma_data_mem_bwaddr34_i;
input wire [3:0]  dma_data_mem_bwaddr35_i;
input wire [3:0]  dma_data_mem_bwaddr36_i;
input wire [3:0]  dma_data_mem_bwaddr37_i;
input wire [3:0]  dma_data_mem_bwaddr38_i;
input wire [3:0]  dma_data_mem_bwaddr39_i;
input wire [3:0]  dma_data_mem_bwaddr40_i;
input wire [3:0]  dma_data_mem_bwaddr41_i;
input wire [3:0]  dma_data_mem_bwaddr42_i;
input wire [3:0]  dma_data_mem_bwaddr43_i;
input wire [3:0]  dma_data_mem_bwaddr44_i;
input wire [3:0]  dma_data_mem_bwaddr45_i;
input wire [3:0]  dma_data_mem_bwaddr46_i;
input wire [3:0]  dma_data_mem_bwaddr47_i;
input wire [3:0]  dma_data_mem_bwaddr48_i;
input wire [3:0]  dma_data_mem_bwaddr49_i;
input wire [3:0]  dma_data_mem_bwaddr50_i;
input wire [3:0]  dma_data_mem_bwaddr51_i;
input wire [3:0]  dma_data_mem_bwaddr52_i;
input wire [3:0]  dma_data_mem_bwaddr53_i;
input wire [3:0]  dma_data_mem_bwaddr54_i;
input wire [3:0]  dma_data_mem_bwaddr55_i;
input wire [3:0]  dma_data_mem_bwaddr56_i;
input wire [3:0]  dma_data_mem_bwaddr57_i;
input wire [3:0]  dma_data_mem_bwaddr58_i;
input wire [3:0]  dma_data_mem_bwaddr59_i;
input wire [3:0]  dma_data_mem_bwaddr60_i;
input wire [3:0]  dma_data_mem_bwaddr61_i;
input wire [3:0]  dma_data_mem_bwaddr62_i;
input wire [3:0]  dma_data_mem_bwaddr63_i;
input wire [3:0]  dma_data_mem_bwaddr96_i;
input wire [3:0]  dma_data_mem_bwaddr97_i;
input wire [3:0]  dma_data_mem_bwaddr98_i;
input wire [3:0]  dma_data_mem_bwaddr99_i;
input wire [3:0]  dma_data_mem_bwaddr100_i;
input wire [3:0]  dma_data_mem_bwaddr101_i;
input wire [3:0]  dma_data_mem_bwaddr102_i;
input wire [3:0]  dma_data_mem_bwaddr103_i;
input wire [3:0]  dma_data_mem_bwaddr104_i;
input wire [3:0]  dma_data_mem_bwaddr105_i;
input wire [3:0]  dma_data_mem_bwaddr106_i;
input wire [3:0]  dma_data_mem_bwaddr107_i;
input wire [3:0]  dma_data_mem_bwaddr108_i;
input wire [3:0]  dma_data_mem_bwaddr109_i;
input wire [3:0]  dma_data_mem_bwaddr110_i;
input wire [3:0]  dma_data_mem_bwaddr111_i;

//braddr
input wire [3:0]  dma_data_mem_braddr80_i;
input wire [3:0]  dma_data_mem_braddr81_i;
input wire [3:0]  dma_data_mem_braddr82_i;
input wire [3:0]  dma_data_mem_braddr83_i;
input wire [3:0]  dma_data_mem_braddr84_i;
input wire [3:0]  dma_data_mem_braddr85_i;
input wire [3:0]  dma_data_mem_braddr86_i;
input wire [3:0]  dma_data_mem_braddr87_i;
input wire [3:0]  dma_data_mem_braddr88_i;
input wire [3:0]  dma_data_mem_braddr89_i;
input wire [3:0]  dma_data_mem_braddr90_i;
input wire [3:0]  dma_data_mem_braddr91_i;
input wire [3:0]  dma_data_mem_braddr92_i;
input wire [3:0]  dma_data_mem_braddr93_i;
input wire [3:0]  dma_data_mem_braddr94_i;
input wire [3:0]  dma_data_mem_braddr95_i;
input wire [3:0]  dma_data_mem_braddr96_i;
input wire [3:0]  dma_data_mem_braddr97_i;
input wire [3:0]  dma_data_mem_braddr98_i;
input wire [3:0]  dma_data_mem_braddr99_i;
input wire [3:0]  dma_data_mem_braddr100_i;
input wire [3:0]  dma_data_mem_braddr101_i;
input wire [3:0]  dma_data_mem_braddr102_i;
input wire [3:0]  dma_data_mem_braddr103_i;
input wire [3:0]  dma_data_mem_braddr104_i;
input wire [3:0]  dma_data_mem_braddr105_i;
input wire [3:0]  dma_data_mem_braddr106_i;
input wire [3:0]  dma_data_mem_braddr107_i;
input wire [3:0]  dma_data_mem_braddr108_i;
input wire [3:0]  dma_data_mem_braddr109_i;
input wire [3:0]  dma_data_mem_braddr110_i;
input wire [3:0]  dma_data_mem_braddr111_i;

//bwdata
input wire [31:0]  dma_data_mem_bwdata00_i; //write data
input wire [31:0]  dma_data_mem_bwdata01_i;
input wire [31:0]  dma_data_mem_bwdata02_i;
input wire [31:0]  dma_data_mem_bwdata03_i;
input wire [31:0]  dma_data_mem_bwdata04_i;
input wire [31:0]  dma_data_mem_bwdata05_i;
input wire [31:0]  dma_data_mem_bwdata06_i;
input wire [31:0]  dma_data_mem_bwdata07_i;
input wire [31:0]  dma_data_mem_bwdata08_i;
input wire [31:0]  dma_data_mem_bwdata09_i;
input wire [31:0]  dma_data_mem_bwdata10_i;
input wire [31:0]  dma_data_mem_bwdata11_i;
input wire [31:0]  dma_data_mem_bwdata12_i;
input wire [31:0]  dma_data_mem_bwdata13_i;
input wire [31:0]  dma_data_mem_bwdata14_i;
input wire [31:0]  dma_data_mem_bwdata15_i;
input wire [31:0]  dma_data_mem_bwdata16_i;
input wire [31:0]  dma_data_mem_bwdata17_i;
input wire [31:0]  dma_data_mem_bwdata18_i;
input wire [31:0]  dma_data_mem_bwdata19_i;
input wire [31:0]  dma_data_mem_bwdata20_i;
input wire [31:0]  dma_data_mem_bwdata21_i;
input wire [31:0]  dma_data_mem_bwdata22_i;
input wire [31:0]  dma_data_mem_bwdata23_i;
input wire [31:0]  dma_data_mem_bwdata24_i;
input wire [31:0]  dma_data_mem_bwdata25_i;
input wire [31:0]  dma_data_mem_bwdata26_i;
input wire [31:0]  dma_data_mem_bwdata27_i;
input wire [31:0]  dma_data_mem_bwdata28_i;
input wire [31:0]  dma_data_mem_bwdata29_i;
input wire [31:0]  dma_data_mem_bwdata30_i;
input wire [31:0]  dma_data_mem_bwdata31_i;   
input wire [63:0]  dma_data_mem_bwdata32_i;
input wire [63:0]  dma_data_mem_bwdata33_i;
input wire [63:0]  dma_data_mem_bwdata34_i;
input wire [63:0]  dma_data_mem_bwdata35_i;
input wire [63:0]  dma_data_mem_bwdata36_i;
input wire [63:0]  dma_data_mem_bwdata37_i;
input wire [63:0]  dma_data_mem_bwdata38_i;
input wire [63:0]  dma_data_mem_bwdata39_i;
input wire [31:0]  dma_data_mem_bwdata40_i;
input wire [31:0]  dma_data_mem_bwdata41_i;
input wire [31:0]  dma_data_mem_bwdata42_i;
input wire [31:0]  dma_data_mem_bwdata43_i;
input wire [31:0]  dma_data_mem_bwdata44_i;
input wire [31:0]  dma_data_mem_bwdata45_i;
input wire [31:0]  dma_data_mem_bwdata46_i;
input wire [31:0]  dma_data_mem_bwdata47_i;
input wire [31:0]  dma_data_mem_bwdata48_i;
input wire [31:0]  dma_data_mem_bwdata49_i;
input wire [31:0]  dma_data_mem_bwdata50_i;
input wire [31:0]  dma_data_mem_bwdata51_i;
input wire [31:0]  dma_data_mem_bwdata52_i;
input wire [31:0]  dma_data_mem_bwdata53_i;
input wire [31:0]  dma_data_mem_bwdata54_i;
input wire [31:0]  dma_data_mem_bwdata55_i;
input wire [31:0]  dma_data_mem_bwdata56_i;
input wire [31:0]  dma_data_mem_bwdata57_i;
input wire [31:0]  dma_data_mem_bwdata58_i;
input wire [31:0]  dma_data_mem_bwdata59_i;
input wire [31:0]  dma_data_mem_bwdata60_i;
input wire [31:0]  dma_data_mem_bwdata61_i;
input wire [31:0]  dma_data_mem_bwdata62_i;
input wire [31:0]  dma_data_mem_bwdata63_i;
input wire [31:0]  dma_data_mem_bwdata96_i;
input wire [31:0]  dma_data_mem_bwdata97_i;
input wire [31:0]  dma_data_mem_bwdata98_i;
input wire [31:0]  dma_data_mem_bwdata99_i;
input wire [31:0]  dma_data_mem_bwdata100_i;
input wire [31:0]  dma_data_mem_bwdata101_i;
input wire [31:0]  dma_data_mem_bwdata102_i;
input wire [31:0]  dma_data_mem_bwdata103_i;
input wire [31:0]  dma_data_mem_bwdata104_i;
input wire [31:0]  dma_data_mem_bwdata105_i;
input wire [31:0]  dma_data_mem_bwdata106_i;
input wire [31:0]  dma_data_mem_bwdata107_i;
input wire [31:0]  dma_data_mem_bwdata108_i;
input wire [31:0]  dma_data_mem_bwdata109_i;
input wire [31:0]  dma_data_mem_bwdata110_i;
input wire [31:0]  dma_data_mem_bwdata111_i;

//brdata
// input wire [31:0]  dma_data_mem_brdata80_i;
// input wire [31:0]  dma_data_mem_brdata81_i;
// input wire [31:0]  dma_data_mem_brdata82_i;
// input wire [31:0]  dma_data_mem_brdata83_i;
// input wire [31:0]  dma_data_mem_brdata84_i;
// input wire [31:0]  dma_data_mem_brdata85_i;
// input wire [31:0]  dma_data_mem_brdata86_i;
// input wire [31:0]  dma_data_mem_brdata87_i;
// input wire [31:0]  dma_data_mem_brdata88_i;
// input wire [31:0]  dma_data_mem_brdata89_i;
// input wire [31:0]  dma_data_mem_brdata90_i;
// input wire [31:0]  dma_data_mem_brdata91_i;
// input wire [31:0]  dma_data_mem_brdata92_i;
// input wire [31:0]  dma_data_mem_brdata93_i;
// input wire [31:0]  dma_data_mem_brdata94_i;
// input wire [31:0]  dma_data_mem_brdata95_i;
// input wire [31:0]  dma_data_mem_brdata96_i;
// input wire [31:0]  dma_data_mem_brdata97_i;
// input wire [31:0]  dma_data_mem_brdata98_i;
// input wire [31:0]  dma_data_mem_brdata99_i;
// input wire [31:0]  dma_data_mem_brdata100_i;
// input wire [31:0]  dma_data_mem_brdata101_i;
// input wire [31:0]  dma_data_mem_brdata102_i;
// input wire [31:0]  dma_data_mem_brdata103_i;
// input wire [31:0]  dma_data_mem_brdata104_i;
// input wire [31:0]  dma_data_mem_brdata105_i;
// input wire [31:0]  dma_data_mem_brdata106_i;
// input wire [31:0]  dma_data_mem_brdata107_i;
// input wire [31:0]  dma_data_mem_brdata108_i;
// input wire [31:0]  dma_data_mem_brdata109_i;
// input wire [31:0]  dma_data_mem_brdata110_i;
// input wire [31:0]  dma_data_mem_brdata111_i;


//DEFINE OUTPUT
//from sram
//bwren
output reg          dma_data_mem_bwren00_o; //write enable signal
output reg          dma_data_mem_bwren01_o;
output reg          dma_data_mem_bwren02_o;
output reg          dma_data_mem_bwren03_o;
output reg          dma_data_mem_bwren04_o;
output reg          dma_data_mem_bwren05_o;
output reg          dma_data_mem_bwren06_o;
output reg          dma_data_mem_bwren07_o;
output reg          dma_data_mem_bwren08_o;
output reg          dma_data_mem_bwren09_o;
output reg          dma_data_mem_bwren10_o;
output reg          dma_data_mem_bwren11_o;
output reg          dma_data_mem_bwren12_o;
output reg          dma_data_mem_bwren13_o;
output reg          dma_data_mem_bwren14_o;
output reg          dma_data_mem_bwren15_o;
output reg          dma_data_mem_bwren16_o;
output reg          dma_data_mem_bwren17_o;
output reg          dma_data_mem_bwren18_o;
output reg          dma_data_mem_bwren19_o;
output reg          dma_data_mem_bwren20_o;
output reg          dma_data_mem_bwren21_o;
output reg          dma_data_mem_bwren22_o;
output reg          dma_data_mem_bwren23_o;
output reg          dma_data_mem_bwren24_o;
output reg          dma_data_mem_bwren25_o;
output reg          dma_data_mem_bwren26_o;
output reg          dma_data_mem_bwren27_o;
output reg          dma_data_mem_bwren28_o;
output reg          dma_data_mem_bwren29_o;
output reg          dma_data_mem_bwren30_o;
output reg          dma_data_mem_bwren31_o;
output reg          dma_data_mem_bwren32_o;
output reg          dma_data_mem_bwren33_o;
output reg          dma_data_mem_bwren34_o;
output reg          dma_data_mem_bwren35_o;
output reg          dma_data_mem_bwren36_o;
output reg          dma_data_mem_bwren37_o;
output reg          dma_data_mem_bwren38_o;
output reg          dma_data_mem_bwren39_o;
output reg          dma_data_mem_bwren40_o;
output reg          dma_data_mem_bwren41_o;
output reg          dma_data_mem_bwren42_o;
output reg          dma_data_mem_bwren43_o;
output reg          dma_data_mem_bwren44_o;
output reg          dma_data_mem_bwren45_o;
output reg          dma_data_mem_bwren46_o;
output reg          dma_data_mem_bwren47_o;
output reg          dma_data_mem_bwren48_o;
output reg          dma_data_mem_bwren49_o;
output reg          dma_data_mem_bwren50_o;
output reg          dma_data_mem_bwren51_o;
output reg          dma_data_mem_bwren52_o;
output reg          dma_data_mem_bwren53_o;
output reg          dma_data_mem_bwren54_o;
output reg          dma_data_mem_bwren55_o;
output reg          dma_data_mem_bwren56_o;
output reg          dma_data_mem_bwren57_o;
output reg          dma_data_mem_bwren58_o;
output reg          dma_data_mem_bwren59_o;
output reg          dma_data_mem_bwren60_o;
output reg          dma_data_mem_bwren61_o;
output reg          dma_data_mem_bwren62_o;
output reg          dma_data_mem_bwren63_o;
output reg          dma_data_mem_bwren80_o;
output reg          dma_data_mem_bwren81_o;
output reg          dma_data_mem_bwren82_o;
output reg          dma_data_mem_bwren83_o;
output reg          dma_data_mem_bwren84_o;
output reg          dma_data_mem_bwren85_o;
output reg          dma_data_mem_bwren86_o;
output reg          dma_data_mem_bwren87_o;
output reg          dma_data_mem_bwren88_o;
output reg          dma_data_mem_bwren89_o;
output reg          dma_data_mem_bwren90_o;
output reg          dma_data_mem_bwren91_o;
output reg          dma_data_mem_bwren92_o;
output reg          dma_data_mem_bwren93_o;
output reg          dma_data_mem_bwren94_o;
output reg          dma_data_mem_bwren95_o;
output reg          dma_data_mem_bwren96_o;
output reg          dma_data_mem_bwren97_o;
output reg          dma_data_mem_bwren98_o;
output reg          dma_data_mem_bwren99_o;
output reg          dma_data_mem_bwren100_o;
output reg          dma_data_mem_bwren101_o;
output reg          dma_data_mem_bwren102_o;
output reg          dma_data_mem_bwren103_o;
output reg          dma_data_mem_bwren104_o;
output reg          dma_data_mem_bwren105_o;
output reg          dma_data_mem_bwren106_o;
output reg          dma_data_mem_bwren107_o;
output reg          dma_data_mem_bwren108_o;
output reg          dma_data_mem_bwren109_o;
output reg          dma_data_mem_bwren110_o;
output reg          dma_data_mem_bwren111_o;


//bwmod
output reg  [1:0]   dma_data_mem_bwmod00_o; //write mode
output reg  [1:0]   dma_data_mem_bwmod01_o;
output reg  [1:0]   dma_data_mem_bwmod02_o;
output reg  [1:0]   dma_data_mem_bwmod03_o;
output reg  [1:0]   dma_data_mem_bwmod04_o;
output reg  [1:0]   dma_data_mem_bwmod05_o;
output reg  [1:0]   dma_data_mem_bwmod06_o;
output reg  [1:0]   dma_data_mem_bwmod07_o;
output reg  [1:0]   dma_data_mem_bwmod08_o;
output reg  [1:0]   dma_data_mem_bwmod09_o;
output reg  [1:0]   dma_data_mem_bwmod10_o;
output reg  [1:0]   dma_data_mem_bwmod11_o;
output reg  [1:0]   dma_data_mem_bwmod12_o;
output reg  [1:0]   dma_data_mem_bwmod13_o;
output reg  [1:0]   dma_data_mem_bwmod14_o;
output reg  [1:0]   dma_data_mem_bwmod15_o;
output reg  [1:0]   dma_data_mem_bwmod16_o;
output reg  [1:0]   dma_data_mem_bwmod17_o;
output reg  [1:0]   dma_data_mem_bwmod18_o;
output reg  [1:0]   dma_data_mem_bwmod19_o;
output reg  [1:0]   dma_data_mem_bwmod20_o;
output reg  [1:0]   dma_data_mem_bwmod21_o;
output reg  [1:0]   dma_data_mem_bwmod22_o;
output reg  [1:0]   dma_data_mem_bwmod23_o;
output reg  [1:0]   dma_data_mem_bwmod24_o;
output reg  [1:0]   dma_data_mem_bwmod25_o;
output reg  [1:0]   dma_data_mem_bwmod26_o;
output reg  [1:0]   dma_data_mem_bwmod27_o;
output reg  [1:0]   dma_data_mem_bwmod28_o;
output reg  [1:0]   dma_data_mem_bwmod29_o;
output reg  [1:0]   dma_data_mem_bwmod30_o;
output reg  [1:0]   dma_data_mem_bwmod31_o;
output reg  [1:0]   dma_data_mem_bwmod32_o;                           
output reg  [1:0]   dma_data_mem_bwmod33_o;                           
output reg  [1:0]   dma_data_mem_bwmod34_o;                           
output reg  [1:0]   dma_data_mem_bwmod35_o;                           
output reg  [1:0]   dma_data_mem_bwmod36_o;                           
output reg  [1:0]   dma_data_mem_bwmod37_o;                           
output reg  [1:0]   dma_data_mem_bwmod38_o;                           
output reg  [1:0]   dma_data_mem_bwmod39_o;

//bce
output reg          dma_data_mem_bce00_o; //bank enable signal
output reg          dma_data_mem_bce01_o;
output reg          dma_data_mem_bce02_o;
output reg          dma_data_mem_bce03_o;
output reg          dma_data_mem_bce04_o;
output reg          dma_data_mem_bce05_o;
output reg          dma_data_mem_bce06_o;
output reg          dma_data_mem_bce07_o;
output reg          dma_data_mem_bce08_o;
output reg          dma_data_mem_bce09_o;
output reg          dma_data_mem_bce10_o;
output reg          dma_data_mem_bce11_o;
output reg          dma_data_mem_bce12_o;
output reg          dma_data_mem_bce13_o;
output reg          dma_data_mem_bce14_o;
output reg          dma_data_mem_bce15_o;
output reg          dma_data_mem_bce16_o;
output reg          dma_data_mem_bce17_o;
output reg          dma_data_mem_bce18_o;
output reg          dma_data_mem_bce19_o;
output reg          dma_data_mem_bce20_o;
output reg          dma_data_mem_bce21_o;
output reg          dma_data_mem_bce22_o;
output reg          dma_data_mem_bce23_o;
output reg          dma_data_mem_bce24_o;
output reg          dma_data_mem_bce25_o;
output reg          dma_data_mem_bce26_o;
output reg          dma_data_mem_bce27_o;
output reg          dma_data_mem_bce28_o;
output reg          dma_data_mem_bce29_o;
output reg          dma_data_mem_bce30_o;
output reg          dma_data_mem_bce31_o;
output reg          dma_data_mem_bce32_o;
output reg          dma_data_mem_bce33_o;
output reg          dma_data_mem_bce34_o;
output reg          dma_data_mem_bce35_o;
output reg          dma_data_mem_bce36_o;
output reg          dma_data_mem_bce37_o;
output reg          dma_data_mem_bce38_o;
output reg          dma_data_mem_bce39_o;
output reg          dma_data_mem_bce40_o;
output reg          dma_data_mem_bce41_o;
output reg          dma_data_mem_bce42_o;
output reg          dma_data_mem_bce43_o;
output reg          dma_data_mem_bce44_o;
output reg          dma_data_mem_bce45_o;
output reg          dma_data_mem_bce46_o;
output reg          dma_data_mem_bce47_o;
output reg          dma_data_mem_bce48_o;
output reg          dma_data_mem_bce49_o;
output reg          dma_data_mem_bce50_o;
output reg          dma_data_mem_bce51_o;
output reg          dma_data_mem_bce52_o;
output reg          dma_data_mem_bce53_o;
output reg          dma_data_mem_bce54_o;
output reg          dma_data_mem_bce55_o;
output reg          dma_data_mem_bce56_o;
output reg          dma_data_mem_bce57_o;
output reg          dma_data_mem_bce58_o;
output reg          dma_data_mem_bce59_o;
output reg          dma_data_mem_bce60_o;
output reg          dma_data_mem_bce61_o;
output reg          dma_data_mem_bce62_o;
output reg          dma_data_mem_bce63_o;
output reg          dma_data_mem_bce80_o;
output reg          dma_data_mem_bce81_o;
output reg          dma_data_mem_bce82_o;
output reg          dma_data_mem_bce83_o;
output reg          dma_data_mem_bce84_o;
output reg          dma_data_mem_bce85_o;
output reg          dma_data_mem_bce86_o;
output reg          dma_data_mem_bce87_o;
output reg          dma_data_mem_bce88_o;
output reg          dma_data_mem_bce89_o;
output reg          dma_data_mem_bce90_o;
output reg          dma_data_mem_bce91_o;
output reg          dma_data_mem_bce92_o;
output reg          dma_data_mem_bce93_o;
output reg          dma_data_mem_bce94_o;
output reg          dma_data_mem_bce95_o;
output reg          dma_data_mem_bce96_o;
output reg          dma_data_mem_bce97_o;
output reg          dma_data_mem_bce98_o;
output reg          dma_data_mem_bce99_o;
output reg          dma_data_mem_bce100_o;
output reg          dma_data_mem_bce101_o;
output reg          dma_data_mem_bce102_o;
output reg          dma_data_mem_bce103_o;
output reg          dma_data_mem_bce104_o;
output reg          dma_data_mem_bce105_o;
output reg          dma_data_mem_bce106_o;
output reg          dma_data_mem_bce107_o;
output reg          dma_data_mem_bce108_o;
output reg          dma_data_mem_bce109_o;
output reg          dma_data_mem_bce110_o;
output reg          dma_data_mem_bce111_o;

//brvalid
// output reg          dma_data_mem_brvalid80;
// output reg          dma_data_mem_brvalid88;
// output reg          dma_data_mem_brvalid96;
// output reg          dma_data_mem_brvalid104;

//bwaddr
output reg  [3:0]   dma_data_mem_bwaddr00_o; //write address
output reg  [3:0]   dma_data_mem_bwaddr01_o;
output reg  [3:0]   dma_data_mem_bwaddr02_o;
output reg  [3:0]   dma_data_mem_bwaddr03_o;
output reg  [3:0]   dma_data_mem_bwaddr04_o;
output reg  [3:0]   dma_data_mem_bwaddr05_o;
output reg  [3:0]   dma_data_mem_bwaddr06_o;
output reg  [3:0]   dma_data_mem_bwaddr07_o;
output reg  [3:0]   dma_data_mem_bwaddr08_o;
output reg  [3:0]   dma_data_mem_bwaddr09_o;
output reg  [3:0]   dma_data_mem_bwaddr10_o;
output reg  [3:0]   dma_data_mem_bwaddr11_o;
output reg  [3:0]   dma_data_mem_bwaddr12_o;
output reg  [3:0]   dma_data_mem_bwaddr13_o;
output reg  [3:0]   dma_data_mem_bwaddr14_o;
output reg  [3:0]   dma_data_mem_bwaddr15_o;
output reg  [3:0]   dma_data_mem_bwaddr16_o;
output reg  [3:0]   dma_data_mem_bwaddr17_o;
output reg  [3:0]   dma_data_mem_bwaddr18_o;
output reg  [3:0]   dma_data_mem_bwaddr19_o;
output reg  [3:0]   dma_data_mem_bwaddr20_o;
output reg  [3:0]   dma_data_mem_bwaddr21_o;
output reg  [3:0]   dma_data_mem_bwaddr22_o;
output reg  [3:0]   dma_data_mem_bwaddr23_o;
output reg  [3:0]   dma_data_mem_bwaddr24_o;
output reg  [3:0]   dma_data_mem_bwaddr25_o;
output reg  [3:0]   dma_data_mem_bwaddr26_o;
output reg  [3:0]   dma_data_mem_bwaddr27_o;
output reg  [3:0]   dma_data_mem_bwaddr28_o;
output reg  [3:0]   dma_data_mem_bwaddr29_o;
output reg  [3:0]   dma_data_mem_bwaddr30_o;
output reg  [3:0]   dma_data_mem_bwaddr31_o;
output reg  [3:0]   dma_data_mem_bwaddr32_o;
output reg  [3:0]   dma_data_mem_bwaddr33_o;
output reg  [3:0]   dma_data_mem_bwaddr34_o;
output reg  [3:0]   dma_data_mem_bwaddr35_o;
output reg  [3:0]   dma_data_mem_bwaddr36_o;
output reg  [3:0]   dma_data_mem_bwaddr37_o;
output reg  [3:0]   dma_data_mem_bwaddr38_o;
output reg  [3:0]   dma_data_mem_bwaddr39_o;
output reg  [3:0]   dma_data_mem_bwaddr40_o;
output reg  [3:0]   dma_data_mem_bwaddr41_o;
output reg  [3:0]   dma_data_mem_bwaddr42_o;
output reg  [3:0]   dma_data_mem_bwaddr43_o;
output reg  [3:0]   dma_data_mem_bwaddr44_o;
output reg  [3:0]   dma_data_mem_bwaddr45_o;
output reg  [3:0]   dma_data_mem_bwaddr46_o;
output reg  [3:0]   dma_data_mem_bwaddr47_o;
output reg  [3:0]   dma_data_mem_bwaddr48_o;
output reg  [3:0]   dma_data_mem_bwaddr49_o;
output reg  [3:0]   dma_data_mem_bwaddr50_o;
output reg  [3:0]   dma_data_mem_bwaddr51_o;
output reg  [3:0]   dma_data_mem_bwaddr52_o;
output reg  [3:0]   dma_data_mem_bwaddr53_o;
output reg  [3:0]   dma_data_mem_bwaddr54_o;
output reg  [3:0]   dma_data_mem_bwaddr55_o;
output reg  [3:0]   dma_data_mem_bwaddr56_o;
output reg  [3:0]   dma_data_mem_bwaddr57_o;
output reg  [3:0]   dma_data_mem_bwaddr58_o;
output reg  [3:0]   dma_data_mem_bwaddr59_o;
output reg  [3:0]   dma_data_mem_bwaddr60_o;
output reg  [3:0]   dma_data_mem_bwaddr61_o;
output reg  [3:0]   dma_data_mem_bwaddr62_o;
output reg  [3:0]   dma_data_mem_bwaddr63_o;
output reg  [3:0]   dma_data_mem_bwaddr96_o;
output reg  [3:0]   dma_data_mem_bwaddr97_o;
output reg  [3:0]   dma_data_mem_bwaddr98_o;
output reg  [3:0]   dma_data_mem_bwaddr99_o;
output reg  [3:0]   dma_data_mem_bwaddr100_o;
output reg  [3:0]   dma_data_mem_bwaddr101_o;
output reg  [3:0]   dma_data_mem_bwaddr102_o;
output reg  [3:0]   dma_data_mem_bwaddr103_o;
output reg  [3:0]   dma_data_mem_bwaddr104_o;
output reg  [3:0]   dma_data_mem_bwaddr105_o;
output reg  [3:0]   dma_data_mem_bwaddr106_o;
output reg  [3:0]   dma_data_mem_bwaddr107_o;
output reg  [3:0]   dma_data_mem_bwaddr108_o;
output reg  [3:0]   dma_data_mem_bwaddr109_o;
output reg  [3:0]   dma_data_mem_bwaddr110_o;
output reg  [3:0]   dma_data_mem_bwaddr111_o;

//braddr
output reg  [3:0]   dma_data_mem_braddr80_o;
output reg  [3:0]   dma_data_mem_braddr81_o;
output reg  [3:0]   dma_data_mem_braddr82_o;
output reg  [3:0]   dma_data_mem_braddr83_o;
output reg  [3:0]   dma_data_mem_braddr84_o;
output reg  [3:0]   dma_data_mem_braddr85_o;
output reg  [3:0]   dma_data_mem_braddr86_o;
output reg  [3:0]   dma_data_mem_braddr87_o;
output reg  [3:0]   dma_data_mem_braddr88_o;
output reg  [3:0]   dma_data_mem_braddr89_o;
output reg  [3:0]   dma_data_mem_braddr90_o;
output reg  [3:0]   dma_data_mem_braddr91_o;
output reg  [3:0]   dma_data_mem_braddr92_o;
output reg  [3:0]   dma_data_mem_braddr93_o;
output reg  [3:0]   dma_data_mem_braddr94_o;
output reg  [3:0]   dma_data_mem_braddr95_o;
output reg  [3:0]   dma_data_mem_braddr96_o;
output reg  [3:0]   dma_data_mem_braddr97_o;
output reg  [3:0]   dma_data_mem_braddr98_o;
output reg  [3:0]   dma_data_mem_braddr99_o;
output reg  [3:0]   dma_data_mem_braddr100_o;
output reg  [3:0]   dma_data_mem_braddr101_o;
output reg  [3:0]   dma_data_mem_braddr102_o;
output reg  [3:0]   dma_data_mem_braddr103_o;
output reg  [3:0]   dma_data_mem_braddr104_o;
output reg  [3:0]   dma_data_mem_braddr105_o;
output reg  [3:0]   dma_data_mem_braddr106_o;
output reg  [3:0]   dma_data_mem_braddr107_o;
output reg  [3:0]   dma_data_mem_braddr108_o;
output reg  [3:0]   dma_data_mem_braddr109_o;
output reg  [3:0]   dma_data_mem_braddr110_o;
output reg  [3:0]   dma_data_mem_braddr111_o;

//bwdata
output reg  [31:0]  dma_data_mem_bwdata00_o; //write data
output reg  [31:0]  dma_data_mem_bwdata01_o;
output reg  [31:0]  dma_data_mem_bwdata02_o;
output reg  [31:0]  dma_data_mem_bwdata03_o;
output reg  [31:0]  dma_data_mem_bwdata04_o;
output reg  [31:0]  dma_data_mem_bwdata05_o;
output reg  [31:0]  dma_data_mem_bwdata06_o;
output reg  [31:0]  dma_data_mem_bwdata07_o;
output reg  [31:0]  dma_data_mem_bwdata08_o;
output reg  [31:0]  dma_data_mem_bwdata09_o;
output reg  [31:0]  dma_data_mem_bwdata10_o;
output reg  [31:0]  dma_data_mem_bwdata11_o;
output reg  [31:0]  dma_data_mem_bwdata12_o;
output reg  [31:0]  dma_data_mem_bwdata13_o;
output reg  [31:0]  dma_data_mem_bwdata14_o;
output reg  [31:0]  dma_data_mem_bwdata15_o;
output reg  [31:0]  dma_data_mem_bwdata16_o;
output reg  [31:0]  dma_data_mem_bwdata17_o;
output reg  [31:0]  dma_data_mem_bwdata18_o;
output reg  [31:0]  dma_data_mem_bwdata19_o;
output reg  [31:0]  dma_data_mem_bwdata20_o;
output reg  [31:0]  dma_data_mem_bwdata21_o;
output reg  [31:0]  dma_data_mem_bwdata22_o;
output reg  [31:0]  dma_data_mem_bwdata23_o;
output reg  [31:0]  dma_data_mem_bwdata24_o;
output reg  [31:0]  dma_data_mem_bwdata25_o;
output reg  [31:0]  dma_data_mem_bwdata26_o;
output reg  [31:0]  dma_data_mem_bwdata27_o;
output reg  [31:0]  dma_data_mem_bwdata28_o;
output reg  [31:0]  dma_data_mem_bwdata29_o;
output reg  [31:0]  dma_data_mem_bwdata30_o;
output reg  [31:0]  dma_data_mem_bwdata31_o;   
output reg  [63:0]  dma_data_mem_bwdata32_o;
output reg  [63:0]  dma_data_mem_bwdata33_o;
output reg  [63:0]  dma_data_mem_bwdata34_o;
output reg  [63:0]  dma_data_mem_bwdata35_o;
output reg  [63:0]  dma_data_mem_bwdata36_o;
output reg  [63:0]  dma_data_mem_bwdata37_o;
output reg  [63:0]  dma_data_mem_bwdata38_o;
output reg  [63:0]  dma_data_mem_bwdata39_o;
output reg  [31:0]  dma_data_mem_bwdata40_o;
output reg  [31:0]  dma_data_mem_bwdata41_o;
output reg  [31:0]  dma_data_mem_bwdata42_o;
output reg  [31:0]  dma_data_mem_bwdata43_o;
output reg  [31:0]  dma_data_mem_bwdata44_o;
output reg  [31:0]  dma_data_mem_bwdata45_o;
output reg  [31:0]  dma_data_mem_bwdata46_o;
output reg  [31:0]  dma_data_mem_bwdata47_o;
output reg  [31:0]  dma_data_mem_bwdata48_o;
output reg  [31:0]  dma_data_mem_bwdata49_o;
output reg  [31:0]  dma_data_mem_bwdata50_o;
output reg  [31:0]  dma_data_mem_bwdata51_o;
output reg  [31:0]  dma_data_mem_bwdata52_o;
output reg  [31:0]  dma_data_mem_bwdata53_o;
output reg  [31:0]  dma_data_mem_bwdata54_o;
output reg  [31:0]  dma_data_mem_bwdata55_o;
output reg  [31:0]  dma_data_mem_bwdata56_o;
output reg  [31:0]  dma_data_mem_bwdata57_o;
output reg  [31:0]  dma_data_mem_bwdata58_o;
output reg  [31:0]  dma_data_mem_bwdata59_o;
output reg  [31:0]  dma_data_mem_bwdata60_o;
output reg  [31:0]  dma_data_mem_bwdata61_o;
output reg  [31:0]  dma_data_mem_bwdata62_o;
output reg  [31:0]  dma_data_mem_bwdata63_o;
output reg  [31:0]  dma_data_mem_bwdata96_o;
output reg  [31:0]  dma_data_mem_bwdata97_o;
output reg  [31:0]  dma_data_mem_bwdata98_o;
output reg  [31:0]  dma_data_mem_bwdata99_o;
output reg  [31:0]  dma_data_mem_bwdata100_o;
output reg  [31:0]  dma_data_mem_bwdata101_o;
output reg  [31:0]  dma_data_mem_bwdata102_o;
output reg  [31:0]  dma_data_mem_bwdata103_o;
output reg  [31:0]  dma_data_mem_bwdata104_o;
output reg  [31:0]  dma_data_mem_bwdata105_o;
output reg  [31:0]  dma_data_mem_bwdata106_o;
output reg  [31:0]  dma_data_mem_bwdata107_o;
output reg  [31:0]  dma_data_mem_bwdata108_o;
output reg  [31:0]  dma_data_mem_bwdata109_o;
output reg  [31:0]  dma_data_mem_bwdata110_o;
output reg  [31:0]  dma_data_mem_bwdata111_o;

//brdata
// output reg  [31:0]  dma_data_mem_brdata80;
// output reg  [31:0]  dma_data_mem_brdata81;
// output reg  [31:0]  dma_data_mem_brdata82;
// output reg  [31:0]  dma_data_mem_brdata83;
// output reg  [31:0]  dma_data_mem_brdata84;
// output reg  [31:0]  dma_data_mem_brdata85;
// output reg  [31:0]  dma_data_mem_brdata86;
// output reg  [31:0]  dma_data_mem_brdata87;
// output reg  [31:0]  dma_data_mem_brdata88;
// output reg  [31:0]  dma_data_mem_brdata89;
// output reg  [31:0]  dma_data_mem_brdata90;
// output reg  [31:0]  dma_data_mem_brdata91;
// output reg  [31:0]  dma_data_mem_brdata92;
// output reg  [31:0]  dma_data_mem_brdata93;
// output reg  [31:0]  dma_data_mem_brdata94;
// output reg  [31:0]  dma_data_mem_brdata95;
// output reg  [31:0]  dma_data_mem_brdata96;
// output reg  [31:0]  dma_data_mem_brdata97;
// output reg  [31:0]  dma_data_mem_brdata98;
// output reg  [31:0]  dma_data_mem_brdata99;
// output reg  [31:0]  dma_data_mem_brdata100;
// output reg  [31:0]  dma_data_mem_brdata101;
// output reg  [31:0]  dma_data_mem_brdata102;
// output reg  [31:0]  dma_data_mem_brdata103;
// output reg  [31:0]  dma_data_mem_brdata104;
// output reg  [31:0]  dma_data_mem_brdata105;
// output reg  [31:0]  dma_data_mem_brdata106;
// output reg  [31:0]  dma_data_mem_brdata107;
// output reg  [31:0]  dma_data_mem_brdata108;
// output reg  [31:0]  dma_data_mem_brdata109;
// output reg  [31:0]  dma_data_mem_brdata110;
// output reg  [31:0]  dma_data_mem_brdata111;

//REG
reg        bank_en;
reg        bank_en_r;

//MAIN CODE //
// **************************************************************  
//***********************************  SEQUENTIAL LOGIC    BEGIN **************************************************//
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bank_en  <= 1'b0;
    end 
    else begin
        bank_en  <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bank_en_r  <= 1'b0;
    end 
    else begin
        bank_en_r  <= bank_en;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin                                                
        dma_data_mem_bwren00_o   <= 1'b0;
        dma_data_mem_bwren01_o   <= 1'b0;                    
        dma_data_mem_bwren02_o   <= 1'b0;                    
        dma_data_mem_bwren03_o   <= 1'b0;                    
        dma_data_mem_bwren04_o   <= 1'b0;                    
        dma_data_mem_bwren05_o   <= 1'b0;                    
        dma_data_mem_bwren06_o   <= 1'b0;                    
        dma_data_mem_bwren07_o   <= 1'b0;                    
        dma_data_mem_bwren08_o   <= 1'b0;                    
        dma_data_mem_bwren09_o   <= 1'b0;                    
        dma_data_mem_bwren10_o   <= 1'b0;                    
        dma_data_mem_bwren11_o   <= 1'b0;                    
        dma_data_mem_bwren12_o   <= 1'b0;                    
        dma_data_mem_bwren13_o   <= 1'b0;                    
        dma_data_mem_bwren14_o   <= 1'b0;                    
        dma_data_mem_bwren15_o   <= 1'b0;                    
        dma_data_mem_bwren16_o   <= 1'b0;                    
        dma_data_mem_bwren17_o   <= 1'b0;                    
        dma_data_mem_bwren18_o   <= 1'b0;                    
        dma_data_mem_bwren19_o   <= 1'b0;                    
        dma_data_mem_bwren20_o   <= 1'b0;                    
        dma_data_mem_bwren21_o   <= 1'b0;                    
        dma_data_mem_bwren22_o   <= 1'b0;                    
        dma_data_mem_bwren23_o   <= 1'b0;                    
        dma_data_mem_bwren24_o   <= 1'b0;                    
        dma_data_mem_bwren25_o   <= 1'b0;                    
        dma_data_mem_bwren26_o   <= 1'b0;                    
        dma_data_mem_bwren27_o   <= 1'b0;                    
        dma_data_mem_bwren28_o   <= 1'b0;                    
        dma_data_mem_bwren29_o   <= 1'b0;                    
        dma_data_mem_bwren30_o   <= 1'b0;                    
        dma_data_mem_bwren31_o   <= 1'b0;                    
        dma_data_mem_bwren32_o   <= 1'b0;                    
        dma_data_mem_bwren33_o   <= 1'b0;                    
        dma_data_mem_bwren34_o   <= 1'b0;                    
        dma_data_mem_bwren35_o   <= 1'b0;                    
        dma_data_mem_bwren36_o   <= 1'b0;                    
        dma_data_mem_bwren37_o   <= 1'b0;                    
        dma_data_mem_bwren38_o   <= 1'b0;                    
        dma_data_mem_bwren39_o   <= 1'b0;                    
        dma_data_mem_bwren40_o   <= 1'b0;                    
        dma_data_mem_bwren41_o   <= 1'b0;                    
        dma_data_mem_bwren42_o   <= 1'b0;                    
        dma_data_mem_bwren43_o   <= 1'b0;                    
        dma_data_mem_bwren44_o   <= 1'b0;                    
        dma_data_mem_bwren45_o   <= 1'b0;                    
        dma_data_mem_bwren46_o   <= 1'b0;                    
        dma_data_mem_bwren47_o   <= 1'b0;                    
        dma_data_mem_bwren48_o   <= 1'b0;                    
        dma_data_mem_bwren49_o   <= 1'b0;                    
        dma_data_mem_bwren50_o   <= 1'b0;                    
        dma_data_mem_bwren51_o   <= 1'b0;                    
        dma_data_mem_bwren52_o   <= 1'b0;                    
        dma_data_mem_bwren53_o   <= 1'b0;                    
        dma_data_mem_bwren54_o   <= 1'b0;                    
        dma_data_mem_bwren55_o   <= 1'b0;                    
        dma_data_mem_bwren56_o   <= 1'b0;                    
        dma_data_mem_bwren57_o   <= 1'b0;                    
        dma_data_mem_bwren58_o   <= 1'b0;                    
        dma_data_mem_bwren59_o   <= 1'b0;                    
        dma_data_mem_bwren60_o   <= 1'b0;                    
        dma_data_mem_bwren61_o   <= 1'b0;                    
        dma_data_mem_bwren62_o   <= 1'b0;                    
        dma_data_mem_bwren63_o   <= 1'b0;         
        dma_data_mem_bwren80_o   <= 1'b0;                    
        dma_data_mem_bwren81_o   <= 1'b0;                    
        dma_data_mem_bwren82_o   <= 1'b0;                    
        dma_data_mem_bwren83_o   <= 1'b0;                    
        dma_data_mem_bwren84_o   <= 1'b0;                    
        dma_data_mem_bwren85_o   <= 1'b0;                    
        dma_data_mem_bwren86_o   <= 1'b0;                    
        dma_data_mem_bwren87_o   <= 1'b0;                    
        dma_data_mem_bwren88_o   <= 1'b0;                    
        dma_data_mem_bwren89_o   <= 1'b0;                    
        dma_data_mem_bwren90_o   <= 1'b0;                    
        dma_data_mem_bwren91_o   <= 1'b0;                    
        dma_data_mem_bwren92_o   <= 1'b0;                    
        dma_data_mem_bwren93_o   <= 1'b0;                    
        dma_data_mem_bwren94_o   <= 1'b0;                    
        dma_data_mem_bwren95_o   <= 1'b0;                    
        dma_data_mem_bwren96_o   <= 1'b0;                    
        dma_data_mem_bwren97_o   <= 1'b0;                    
        dma_data_mem_bwren98_o   <= 1'b0;                    
        dma_data_mem_bwren99_o   <= 1'b0;                    
        dma_data_mem_bwren100_o  <= 1'b0;                    
        dma_data_mem_bwren101_o  <= 1'b0;                    
        dma_data_mem_bwren102_o  <= 1'b0;                    
        dma_data_mem_bwren103_o  <= 1'b0;                    
        dma_data_mem_bwren104_o  <= 1'b0;                    
        dma_data_mem_bwren105_o  <= 1'b0;                    
        dma_data_mem_bwren106_o  <= 1'b0;                    
        dma_data_mem_bwren107_o  <= 1'b0;                    
        dma_data_mem_bwren108_o  <= 1'b0;                    
        dma_data_mem_bwren109_o  <= 1'b0;                    
        dma_data_mem_bwren110_o  <= 1'b0;                    
        dma_data_mem_bwren111_o  <= 1'b0;                
                   
        dma_data_mem_bwmod00_o   <= 2'b0;
        dma_data_mem_bwmod01_o   <= 2'b0;                    
        dma_data_mem_bwmod02_o   <= 2'b0;                    
        dma_data_mem_bwmod03_o   <= 2'b0;                    
        dma_data_mem_bwmod04_o   <= 2'b0;                    
        dma_data_mem_bwmod05_o   <= 2'b0;                    
        dma_data_mem_bwmod06_o   <= 2'b0;                    
        dma_data_mem_bwmod07_o   <= 2'b0;                    
        dma_data_mem_bwmod08_o   <= 2'b0;                    
        dma_data_mem_bwmod09_o   <= 2'b0;                    
        dma_data_mem_bwmod10_o   <= 2'b0;                    
        dma_data_mem_bwmod11_o   <= 2'b0;                    
        dma_data_mem_bwmod12_o   <= 2'b0;                    
        dma_data_mem_bwmod13_o   <= 2'b0;                    
        dma_data_mem_bwmod14_o   <= 2'b0;                    
        dma_data_mem_bwmod15_o   <= 2'b0;                    
        dma_data_mem_bwmod16_o   <= 2'b0;                    
        dma_data_mem_bwmod17_o   <= 2'b0;                    
        dma_data_mem_bwmod18_o   <= 2'b0;                    
        dma_data_mem_bwmod19_o   <= 2'b0;                    
        dma_data_mem_bwmod20_o   <= 2'b0;                    
        dma_data_mem_bwmod21_o   <= 2'b0;                    
        dma_data_mem_bwmod22_o   <= 2'b0;                    
        dma_data_mem_bwmod23_o   <= 2'b0;                    
        dma_data_mem_bwmod24_o   <= 2'b0;                    
        dma_data_mem_bwmod25_o   <= 2'b0;                    
        dma_data_mem_bwmod26_o   <= 2'b0;                    
        dma_data_mem_bwmod27_o   <= 2'b0;                    
        dma_data_mem_bwmod28_o   <= 2'b0;                    
        dma_data_mem_bwmod29_o   <= 2'b0;                    
        dma_data_mem_bwmod30_o   <= 2'b0;                    
        dma_data_mem_bwmod31_o   <= 2'b0; 
        dma_data_mem_bwmod32_o   <= 2'b0;                           
        dma_data_mem_bwmod33_o   <= 2'b0;                           
        dma_data_mem_bwmod34_o   <= 2'b0;                           
        dma_data_mem_bwmod35_o   <= 2'b0;                           
        dma_data_mem_bwmod36_o   <= 2'b0;                           
        dma_data_mem_bwmod37_o   <= 2'b0;                           
        dma_data_mem_bwmod38_o   <= 2'b0;                           
        dma_data_mem_bwmod39_o   <= 2'b0;                   
          
 
        dma_data_mem_bce00_o     <= 1'b0;
        dma_data_mem_bce01_o     <= 1'b0;                    
        dma_data_mem_bce02_o     <= 1'b0;                    
        dma_data_mem_bce03_o     <= 1'b0;                    
        dma_data_mem_bce04_o     <= 1'b0;                    
        dma_data_mem_bce05_o     <= 1'b0;                    
        dma_data_mem_bce06_o     <= 1'b0;                    
        dma_data_mem_bce07_o     <= 1'b0;                    
        dma_data_mem_bce08_o     <= 1'b0;                    
        dma_data_mem_bce09_o     <= 1'b0;                    
        dma_data_mem_bce10_o     <= 1'b0;                    
        dma_data_mem_bce11_o     <= 1'b0;                    
        dma_data_mem_bce12_o     <= 1'b0;                    
        dma_data_mem_bce13_o     <= 1'b0;                    
        dma_data_mem_bce14_o     <= 1'b0;                    
        dma_data_mem_bce15_o     <= 1'b0;                    
        dma_data_mem_bce16_o     <= 1'b0;                    
        dma_data_mem_bce17_o     <= 1'b0;                    
        dma_data_mem_bce18_o     <= 1'b0;                    
        dma_data_mem_bce19_o     <= 1'b0;                    
        dma_data_mem_bce20_o     <= 1'b0;                    
        dma_data_mem_bce21_o     <= 1'b0;                    
        dma_data_mem_bce22_o     <= 1'b0;                    
        dma_data_mem_bce23_o     <= 1'b0;                    
        dma_data_mem_bce24_o     <= 1'b0;                    
        dma_data_mem_bce25_o     <= 1'b0;                    
        dma_data_mem_bce26_o     <= 1'b0;                    
        dma_data_mem_bce27_o     <= 1'b0;                    
        dma_data_mem_bce28_o     <= 1'b0;                    
        dma_data_mem_bce29_o     <= 1'b0;                    
        dma_data_mem_bce30_o     <= 1'b0;                    
        dma_data_mem_bce31_o     <= 1'b0;                    
        dma_data_mem_bce32_o     <= 1'b0;                    
        dma_data_mem_bce33_o     <= 1'b0;                    
        dma_data_mem_bce34_o     <= 1'b0;                    
        dma_data_mem_bce35_o     <= 1'b0;                    
        dma_data_mem_bce36_o     <= 1'b0;                    
        dma_data_mem_bce37_o     <= 1'b0;                    
        dma_data_mem_bce38_o     <= 1'b0;                    
        dma_data_mem_bce39_o     <= 1'b0;                    
        dma_data_mem_bce40_o     <= 1'b0;                    
        dma_data_mem_bce41_o     <= 1'b0;                    
        dma_data_mem_bce42_o     <= 1'b0;                    
        dma_data_mem_bce43_o     <= 1'b0;                    
        dma_data_mem_bce44_o     <= 1'b0;                    
        dma_data_mem_bce45_o     <= 1'b0;                    
        dma_data_mem_bce46_o     <= 1'b0;                    
        dma_data_mem_bce47_o     <= 1'b0;                    
        dma_data_mem_bce48_o     <= 1'b0;                    
        dma_data_mem_bce49_o     <= 1'b0;                    
        dma_data_mem_bce50_o     <= 1'b0;                    
        dma_data_mem_bce51_o     <= 1'b0;                    
        dma_data_mem_bce52_o     <= 1'b0;                    
        dma_data_mem_bce53_o     <= 1'b0;                    
        dma_data_mem_bce54_o     <= 1'b0;                    
        dma_data_mem_bce55_o     <= 1'b0;                    
        dma_data_mem_bce56_o     <= 1'b0;                    
        dma_data_mem_bce57_o     <= 1'b0;                    
        dma_data_mem_bce58_o     <= 1'b0;                    
        dma_data_mem_bce59_o     <= 1'b0;                    
        dma_data_mem_bce60_o     <= 1'b0;                    
        dma_data_mem_bce61_o     <= 1'b0;                    
        dma_data_mem_bce62_o     <= 1'b0;                    
        dma_data_mem_bce63_o     <= 1'b0; 
        dma_data_mem_bce80_o     <= 1'b0;                    
        dma_data_mem_bce81_o     <= 1'b0;                    
        dma_data_mem_bce82_o     <= 1'b0;                    
        dma_data_mem_bce83_o     <= 1'b0;                    
        dma_data_mem_bce84_o     <= 1'b0;                    
        dma_data_mem_bce85_o     <= 1'b0;                    
        dma_data_mem_bce86_o     <= 1'b0;                    
        dma_data_mem_bce87_o     <= 1'b0;                    
        dma_data_mem_bce88_o     <= 1'b0;                    
        dma_data_mem_bce89_o     <= 1'b0;                    
        dma_data_mem_bce90_o     <= 1'b0;                    
        dma_data_mem_bce91_o     <= 1'b0;                    
        dma_data_mem_bce92_o     <= 1'b0;                    
        dma_data_mem_bce93_o     <= 1'b0;                    
        dma_data_mem_bce94_o     <= 1'b0;                    
        dma_data_mem_bce95_o     <= 1'b0;                    
        dma_data_mem_bce96_o     <= 1'b0;                    
        dma_data_mem_bce97_o     <= 1'b0;                    
        dma_data_mem_bce98_o     <= 1'b0;                    
        dma_data_mem_bce99_o     <= 1'b0;                    
        dma_data_mem_bce100_o    <= 1'b0;                    
        dma_data_mem_bce101_o    <= 1'b0;                    
        dma_data_mem_bce102_o    <= 1'b0;                    
        dma_data_mem_bce103_o    <= 1'b0;                    
        dma_data_mem_bce104_o    <= 1'b0;                    
        dma_data_mem_bce105_o    <= 1'b0;                    
        dma_data_mem_bce106_o    <= 1'b0;                    
        dma_data_mem_bce107_o    <= 1'b0;                    
        dma_data_mem_bce108_o    <= 1'b0;                    
        dma_data_mem_bce109_o    <= 1'b0;                    
        dma_data_mem_bce110_o    <= 1'b0;                    
        dma_data_mem_bce111_o    <= 1'b0; 

        // dma_data_mem_brvalid80   <= 1'b0;
        // dma_data_mem_brvalid88   <= 1'b0;   
        // dma_data_mem_brvalid96   <= 1'b0; 
        // dma_data_mem_brvalid104  <= 1'b0;                
                   
        dma_data_mem_bwaddr00_o  <= 4'b0;
        dma_data_mem_bwaddr01_o  <= 4'b0;                    
        dma_data_mem_bwaddr02_o  <= 4'b0;                    
        dma_data_mem_bwaddr03_o  <= 4'b0;                    
        dma_data_mem_bwaddr04_o  <= 4'b0;                    
        dma_data_mem_bwaddr05_o  <= 4'b0;                    
        dma_data_mem_bwaddr06_o  <= 4'b0;                    
        dma_data_mem_bwaddr07_o  <= 4'b0;                    
        dma_data_mem_bwaddr08_o  <= 4'b0;                    
        dma_data_mem_bwaddr09_o  <= 4'b0;                    
        dma_data_mem_bwaddr10_o  <= 4'b0;                    
        dma_data_mem_bwaddr11_o  <= 4'b0;                    
        dma_data_mem_bwaddr12_o  <= 4'b0;                    
        dma_data_mem_bwaddr13_o  <= 4'b0;                    
        dma_data_mem_bwaddr14_o  <= 4'b0;                    
        dma_data_mem_bwaddr15_o  <= 4'b0;                    
        dma_data_mem_bwaddr16_o  <= 4'b0;                    
        dma_data_mem_bwaddr17_o  <= 4'b0;                    
        dma_data_mem_bwaddr18_o  <= 4'b0;                    
        dma_data_mem_bwaddr19_o  <= 4'b0;                    
        dma_data_mem_bwaddr20_o  <= 4'b0;                    
        dma_data_mem_bwaddr21_o  <= 4'b0;                    
        dma_data_mem_bwaddr22_o  <= 4'b0;                    
        dma_data_mem_bwaddr23_o  <= 4'b0;                    
        dma_data_mem_bwaddr24_o  <= 4'b0;                    
        dma_data_mem_bwaddr25_o  <= 4'b0;                    
        dma_data_mem_bwaddr26_o  <= 4'b0;                    
        dma_data_mem_bwaddr27_o  <= 4'b0;                    
        dma_data_mem_bwaddr28_o  <= 4'b0;                    
        dma_data_mem_bwaddr29_o  <= 4'b0;                    
        dma_data_mem_bwaddr30_o  <= 4'b0;                    
        dma_data_mem_bwaddr31_o  <= 4'b0;                    
        dma_data_mem_bwaddr32_o  <= 4'b0;                    
        dma_data_mem_bwaddr33_o  <= 4'b0;                    
        dma_data_mem_bwaddr34_o  <= 4'b0;                    
        dma_data_mem_bwaddr35_o  <= 4'b0;                    
        dma_data_mem_bwaddr36_o  <= 4'b0;                    
        dma_data_mem_bwaddr37_o  <= 4'b0;                    
        dma_data_mem_bwaddr38_o  <= 4'b0;                    
        dma_data_mem_bwaddr39_o  <= 4'b0;                    
        dma_data_mem_bwaddr40_o  <= 4'b0;                    
        dma_data_mem_bwaddr41_o  <= 4'b0;                    
        dma_data_mem_bwaddr42_o  <= 4'b0;                    
        dma_data_mem_bwaddr43_o  <= 4'b0;                    
        dma_data_mem_bwaddr44_o  <= 4'b0;                    
        dma_data_mem_bwaddr45_o  <= 4'b0;                    
        dma_data_mem_bwaddr46_o  <= 4'b0;                    
        dma_data_mem_bwaddr47_o  <= 4'b0;                    
        dma_data_mem_bwaddr48_o  <= 4'b0;                    
        dma_data_mem_bwaddr49_o  <= 4'b0;                    
        dma_data_mem_bwaddr50_o  <= 4'b0;                    
        dma_data_mem_bwaddr51_o  <= 4'b0;                    
        dma_data_mem_bwaddr52_o  <= 4'b0;                    
        dma_data_mem_bwaddr53_o  <= 4'b0;                    
        dma_data_mem_bwaddr54_o  <= 4'b0;                    
        dma_data_mem_bwaddr55_o  <= 4'b0;                    
        dma_data_mem_bwaddr56_o  <= 4'b0;                    
        dma_data_mem_bwaddr57_o  <= 4'b0;                    
        dma_data_mem_bwaddr58_o  <= 4'b0;                    
        dma_data_mem_bwaddr59_o  <= 4'b0;                    
        dma_data_mem_bwaddr60_o  <= 4'b0;                    
        dma_data_mem_bwaddr61_o  <= 4'b0;                    
        dma_data_mem_bwaddr62_o  <= 4'b0;                    
        dma_data_mem_bwaddr63_o  <= 4'b0; 
        dma_data_mem_bwaddr96_o  <= 4'b0;
        dma_data_mem_bwaddr97_o  <= 4'b0;
        dma_data_mem_bwaddr98_o  <= 4'b0;
        dma_data_mem_bwaddr99_o  <= 4'b0;
        dma_data_mem_bwaddr100_o <= 4'b0;
        dma_data_mem_bwaddr101_o <= 4'b0;
        dma_data_mem_bwaddr102_o <= 4'b0;
        dma_data_mem_bwaddr103_o <= 4'b0;
        dma_data_mem_bwaddr104_o <= 4'b0;
        dma_data_mem_bwaddr105_o <= 4'b0;
        dma_data_mem_bwaddr106_o <= 4'b0;
        dma_data_mem_bwaddr107_o <= 4'b0;
        dma_data_mem_bwaddr108_o <= 4'b0;
        dma_data_mem_bwaddr109_o <= 4'b0;
        dma_data_mem_bwaddr110_o <= 4'b0;
        dma_data_mem_bwaddr111_o <= 4'b0;

        dma_data_mem_braddr80_o  <= 4'b0;                    
        dma_data_mem_braddr81_o  <= 4'b0;                    
        dma_data_mem_braddr82_o  <= 4'b0;                    
        dma_data_mem_braddr83_o  <= 4'b0;                    
        dma_data_mem_braddr84_o  <= 4'b0;                    
        dma_data_mem_braddr85_o  <= 4'b0;                    
        dma_data_mem_braddr86_o  <= 4'b0;                    
        dma_data_mem_braddr87_o  <= 4'b0;                    
        dma_data_mem_braddr88_o  <= 4'b0;                    
        dma_data_mem_braddr89_o  <= 4'b0;                    
        dma_data_mem_braddr90_o  <= 4'b0;                    
        dma_data_mem_braddr91_o  <= 4'b0;                    
        dma_data_mem_braddr92_o  <= 4'b0;                    
        dma_data_mem_braddr93_o  <= 4'b0;                    
        dma_data_mem_braddr94_o  <= 4'b0;                    
        dma_data_mem_braddr95_o  <= 4'b0;                    
        dma_data_mem_braddr96_o  <= 4'b0;                    
        dma_data_mem_braddr97_o  <= 4'b0;                    
        dma_data_mem_braddr98_o  <= 4'b0;                    
        dma_data_mem_braddr99_o  <= 4'b0;                    
        dma_data_mem_braddr100_o <= 4'b0;                    
        dma_data_mem_braddr101_o <= 4'b0;                    
        dma_data_mem_braddr102_o <= 4'b0;                    
        dma_data_mem_braddr103_o <= 4'b0;                    
        dma_data_mem_braddr104_o <= 4'b0;                    
        dma_data_mem_braddr105_o <= 4'b0;                    
        dma_data_mem_braddr106_o <= 4'b0;                    
        dma_data_mem_braddr107_o <= 4'b0;                    
        dma_data_mem_braddr108_o <= 4'b0;                    
        dma_data_mem_braddr109_o <= 4'b0;                    
        dma_data_mem_braddr110_o <= 4'b0;                    
        dma_data_mem_braddr111_o <= 4'b0;                              
                 
        dma_data_mem_bwdata00_o  <= 32'b0;   
        dma_data_mem_bwdata01_o  <= 32'b0;                    
        dma_data_mem_bwdata02_o  <= 32'b0;                    
        dma_data_mem_bwdata03_o  <= 32'b0;                    
        dma_data_mem_bwdata04_o  <= 32'b0;                    
        dma_data_mem_bwdata05_o  <= 32'b0;                    
        dma_data_mem_bwdata06_o  <= 32'b0;                    
        dma_data_mem_bwdata07_o  <= 32'b0;                    
        dma_data_mem_bwdata08_o  <= 32'b0;                    
        dma_data_mem_bwdata09_o  <= 32'b0;                    
        dma_data_mem_bwdata10_o  <= 32'b0;                    
        dma_data_mem_bwdata11_o  <= 32'b0;                    
        dma_data_mem_bwdata12_o  <= 32'b0;                    
        dma_data_mem_bwdata13_o  <= 32'b0;                    
        dma_data_mem_bwdata14_o  <= 32'b0;                    
        dma_data_mem_bwdata15_o  <= 32'b0;                    
        dma_data_mem_bwdata16_o  <= 32'b0;                    
        dma_data_mem_bwdata17_o  <= 32'b0;                    
        dma_data_mem_bwdata18_o  <= 32'b0;                    
        dma_data_mem_bwdata19_o  <= 32'b0;                    
        dma_data_mem_bwdata20_o  <= 32'b0;                    
        dma_data_mem_bwdata21_o  <= 32'b0;                    
        dma_data_mem_bwdata22_o  <= 32'b0;                    
        dma_data_mem_bwdata23_o  <= 32'b0;                    
        dma_data_mem_bwdata24_o  <= 32'b0;                    
        dma_data_mem_bwdata25_o  <= 32'b0;                    
        dma_data_mem_bwdata26_o  <= 32'b0;                    
        dma_data_mem_bwdata27_o  <= 32'b0;                    
        dma_data_mem_bwdata28_o  <= 32'b0;                    
        dma_data_mem_bwdata29_o  <= 32'b0;                    
        dma_data_mem_bwdata30_o  <= 32'b0;                    
        dma_data_mem_bwdata31_o  <= 32'b0;                    
        dma_data_mem_bwdata32_o  <= 64'b0;                    
        dma_data_mem_bwdata33_o  <= 64'b0;                    
        dma_data_mem_bwdata34_o  <= 64'b0;                    
        dma_data_mem_bwdata35_o  <= 64'b0;                    
        dma_data_mem_bwdata36_o  <= 64'b0;                    
        dma_data_mem_bwdata37_o  <= 64'b0;                    
        dma_data_mem_bwdata38_o  <= 64'b0;                    
        dma_data_mem_bwdata39_o  <= 64'b0;                    
        dma_data_mem_bwdata40_o  <= 32'b0;                    
        dma_data_mem_bwdata41_o  <= 32'b0;                    
        dma_data_mem_bwdata42_o  <= 32'b0;                    
        dma_data_mem_bwdata43_o  <= 32'b0;                    
        dma_data_mem_bwdata44_o  <= 32'b0;                    
        dma_data_mem_bwdata45_o  <= 32'b0;                    
        dma_data_mem_bwdata46_o  <= 32'b0;                    
        dma_data_mem_bwdata47_o  <= 32'b0;                    
        dma_data_mem_bwdata48_o  <= 32'b0;                    
        dma_data_mem_bwdata49_o  <= 32'b0;                    
        dma_data_mem_bwdata50_o  <= 32'b0;                    
        dma_data_mem_bwdata51_o  <= 32'b0;                    
        dma_data_mem_bwdata52_o  <= 32'b0;                    
        dma_data_mem_bwdata53_o  <= 32'b0;                    
        dma_data_mem_bwdata54_o  <= 32'b0;                    
        dma_data_mem_bwdata55_o  <= 32'b0;                    
        dma_data_mem_bwdata56_o  <= 32'b0;                    
        dma_data_mem_bwdata57_o  <= 32'b0;                    
        dma_data_mem_bwdata58_o  <= 32'b0;                    
        dma_data_mem_bwdata59_o  <= 32'b0;                    
        dma_data_mem_bwdata60_o  <= 32'b0;                    
        dma_data_mem_bwdata61_o  <= 32'b0;                    
        dma_data_mem_bwdata62_o  <= 32'b0;                    
        dma_data_mem_bwdata63_o  <= 32'b0; 


        // dma_data_mem_brdata80  <= 32'b0;                    
        // dma_data_mem_brdata81  <= 32'b0;                    
        // dma_data_mem_brdata82  <= 32'b0;                    
        // dma_data_mem_brdata83  <= 32'b0;                    
        // dma_data_mem_brdata84  <= 32'b0;                    
        // dma_data_mem_brdata85  <= 32'b0;                    
        // dma_data_mem_brdata86  <= 32'b0;                    
        // dma_data_mem_brdata87  <= 32'b0;                    
        // dma_data_mem_brdata88  <= 32'b0;                    
        // dma_data_mem_brdata89  <= 32'b0;                    
        // dma_data_mem_brdata90  <= 32'b0;                    
        // dma_data_mem_brdata91  <= 32'b0;                    
        // dma_data_mem_brdata92  <= 32'b0;                    
        // dma_data_mem_brdata93  <= 32'b0;                    
        // dma_data_mem_brdata94  <= 32'b0;                    
        // dma_data_mem_brdata95  <= 32'b0;                    
        dma_data_mem_bwdata96_o  <= 32'b0;                    
        dma_data_mem_bwdata97_o  <= 32'b0;                    
        dma_data_mem_bwdata98_o  <= 32'b0;                    
        dma_data_mem_bwdata99_o  <= 32'b0;                    
        dma_data_mem_bwdata100_o <= 32'b0;                    
        dma_data_mem_bwdata101_o <= 32'b0;                    
        dma_data_mem_bwdata102_o <= 32'b0;                    
        dma_data_mem_bwdata103_o <= 32'b0;                    
        dma_data_mem_bwdata104_o <= 32'b0;                    
        dma_data_mem_bwdata105_o <= 32'b0;                    
        dma_data_mem_bwdata106_o <= 32'b0;                    
        dma_data_mem_bwdata107_o <= 32'b0;                    
        dma_data_mem_bwdata108_o <= 32'b0;                    
        dma_data_mem_bwdata109_o <= 32'b0;                    
        dma_data_mem_bwdata110_o <= 32'b0;                    
        dma_data_mem_bwdata111_o <= 32'b0;   
    end 
    else if(~bank_en_r) begin                     
        dma_data_mem_bwren00_o   <= 1'b0;
        dma_data_mem_bwren01_o   <= 1'b0;                    
        dma_data_mem_bwren02_o   <= 1'b0;                    
        dma_data_mem_bwren03_o   <= 1'b0;                    
        dma_data_mem_bwren04_o   <= 1'b0;                    
        dma_data_mem_bwren05_o   <= 1'b0;                    
        dma_data_mem_bwren06_o   <= 1'b0;                    
        dma_data_mem_bwren07_o   <= 1'b0;                    
        dma_data_mem_bwren08_o   <= 1'b0;                    
        dma_data_mem_bwren09_o   <= 1'b0;                    
        dma_data_mem_bwren10_o   <= 1'b0;                    
        dma_data_mem_bwren11_o   <= 1'b0;                    
        dma_data_mem_bwren12_o   <= 1'b0;                    
        dma_data_mem_bwren13_o   <= 1'b0;                    
        dma_data_mem_bwren14_o   <= 1'b0;                    
        dma_data_mem_bwren15_o   <= 1'b0;                    
        dma_data_mem_bwren16_o   <= 1'b0;                    
        dma_data_mem_bwren17_o   <= 1'b0;                    
        dma_data_mem_bwren18_o   <= 1'b0;                    
        dma_data_mem_bwren19_o   <= 1'b0;                    
        dma_data_mem_bwren20_o   <= 1'b0;                    
        dma_data_mem_bwren21_o   <= 1'b0;                    
        dma_data_mem_bwren22_o   <= 1'b0;                    
        dma_data_mem_bwren23_o   <= 1'b0;                    
        dma_data_mem_bwren24_o   <= 1'b0;                    
        dma_data_mem_bwren25_o   <= 1'b0;                    
        dma_data_mem_bwren26_o   <= 1'b0;                    
        dma_data_mem_bwren27_o   <= 1'b0;                    
        dma_data_mem_bwren28_o   <= 1'b0;                    
        dma_data_mem_bwren29_o   <= 1'b0;                    
        dma_data_mem_bwren30_o   <= 1'b0;                    
        dma_data_mem_bwren31_o   <= 1'b0;                    
        dma_data_mem_bwren32_o   <= 1'b0;                    
        dma_data_mem_bwren33_o   <= 1'b0;                    
        dma_data_mem_bwren34_o   <= 1'b0;                    
        dma_data_mem_bwren35_o   <= 1'b0;                    
        dma_data_mem_bwren36_o   <= 1'b0;                    
        dma_data_mem_bwren37_o   <= 1'b0;                    
        dma_data_mem_bwren38_o   <= 1'b0;                    
        dma_data_mem_bwren39_o   <= 1'b0;                    
        dma_data_mem_bwren40_o   <= 1'b0;                    
        dma_data_mem_bwren41_o   <= 1'b0;                    
        dma_data_mem_bwren42_o   <= 1'b0;                    
        dma_data_mem_bwren43_o   <= 1'b0;                    
        dma_data_mem_bwren44_o   <= 1'b0;                    
        dma_data_mem_bwren45_o   <= 1'b0;                    
        dma_data_mem_bwren46_o   <= 1'b0;                    
        dma_data_mem_bwren47_o   <= 1'b0;                    
        dma_data_mem_bwren48_o   <= 1'b0;                    
        dma_data_mem_bwren49_o   <= 1'b0;                    
        dma_data_mem_bwren50_o   <= 1'b0;                    
        dma_data_mem_bwren51_o   <= 1'b0;                    
        dma_data_mem_bwren52_o   <= 1'b0;                    
        dma_data_mem_bwren53_o   <= 1'b0;                    
        dma_data_mem_bwren54_o   <= 1'b0;                    
        dma_data_mem_bwren55_o   <= 1'b0;                    
        dma_data_mem_bwren56_o   <= 1'b0;                    
        dma_data_mem_bwren57_o   <= 1'b0;                    
        dma_data_mem_bwren58_o   <= 1'b0;                    
        dma_data_mem_bwren59_o   <= 1'b0;                    
        dma_data_mem_bwren60_o   <= 1'b0;                    
        dma_data_mem_bwren61_o   <= 1'b0;                    
        dma_data_mem_bwren62_o   <= 1'b0;                    
        dma_data_mem_bwren63_o   <= 1'b0;         
        dma_data_mem_bwren80_o   <= 1'b0;                    
        dma_data_mem_bwren81_o   <= 1'b0;                    
        dma_data_mem_bwren82_o   <= 1'b0;                    
        dma_data_mem_bwren83_o   <= 1'b0;                    
        dma_data_mem_bwren84_o   <= 1'b0;                    
        dma_data_mem_bwren85_o   <= 1'b0;                    
        dma_data_mem_bwren86_o   <= 1'b0;                    
        dma_data_mem_bwren87_o   <= 1'b0;                    
        dma_data_mem_bwren88_o   <= 1'b0;                    
        dma_data_mem_bwren89_o   <= 1'b0;                    
        dma_data_mem_bwren90_o   <= 1'b0;                    
        dma_data_mem_bwren91_o   <= 1'b0;                    
        dma_data_mem_bwren92_o   <= 1'b0;                    
        dma_data_mem_bwren93_o   <= 1'b0;                    
        dma_data_mem_bwren94_o   <= 1'b0;                    
        dma_data_mem_bwren95_o   <= 1'b0;                    
        dma_data_mem_bwren96_o   <= 1'b0;                    
        dma_data_mem_bwren97_o   <= 1'b0;                    
        dma_data_mem_bwren98_o   <= 1'b0;                    
        dma_data_mem_bwren99_o   <= 1'b0;                    
        dma_data_mem_bwren100_o  <= 1'b0;                    
        dma_data_mem_bwren101_o  <= 1'b0;                    
        dma_data_mem_bwren102_o  <= 1'b0;                    
        dma_data_mem_bwren103_o  <= 1'b0;                    
        dma_data_mem_bwren104_o  <= 1'b0;                    
        dma_data_mem_bwren105_o  <= 1'b0;                    
        dma_data_mem_bwren106_o  <= 1'b0;                    
        dma_data_mem_bwren107_o  <= 1'b0;                    
        dma_data_mem_bwren108_o  <= 1'b0;                    
        dma_data_mem_bwren109_o  <= 1'b0;                    
        dma_data_mem_bwren110_o  <= 1'b0;                    
        dma_data_mem_bwren111_o  <= 1'b0;                
                   
        dma_data_mem_bwmod00_o   <= 2'b0;
        dma_data_mem_bwmod01_o   <= 2'b0;                    
        dma_data_mem_bwmod02_o   <= 2'b0;                    
        dma_data_mem_bwmod03_o   <= 2'b0;                    
        dma_data_mem_bwmod04_o   <= 2'b0;                    
        dma_data_mem_bwmod05_o   <= 2'b0;                    
        dma_data_mem_bwmod06_o   <= 2'b0;                    
        dma_data_mem_bwmod07_o   <= 2'b0;                    
        dma_data_mem_bwmod08_o   <= 2'b0;                    
        dma_data_mem_bwmod09_o   <= 2'b0;                    
        dma_data_mem_bwmod10_o   <= 2'b0;                    
        dma_data_mem_bwmod11_o   <= 2'b0;                    
        dma_data_mem_bwmod12_o   <= 2'b0;                    
        dma_data_mem_bwmod13_o   <= 2'b0;                    
        dma_data_mem_bwmod14_o   <= 2'b0;                    
        dma_data_mem_bwmod15_o   <= 2'b0;                    
        dma_data_mem_bwmod16_o   <= 2'b0;                    
        dma_data_mem_bwmod17_o   <= 2'b0;                    
        dma_data_mem_bwmod18_o   <= 2'b0;                    
        dma_data_mem_bwmod19_o   <= 2'b0;                    
        dma_data_mem_bwmod20_o   <= 2'b0;                    
        dma_data_mem_bwmod21_o   <= 2'b0;                    
        dma_data_mem_bwmod22_o   <= 2'b0;                    
        dma_data_mem_bwmod23_o   <= 2'b0;                    
        dma_data_mem_bwmod24_o   <= 2'b0;                    
        dma_data_mem_bwmod25_o   <= 2'b0;                    
        dma_data_mem_bwmod26_o   <= 2'b0;                    
        dma_data_mem_bwmod27_o   <= 2'b0;                    
        dma_data_mem_bwmod28_o   <= 2'b0;                    
        dma_data_mem_bwmod29_o   <= 2'b0;                    
        dma_data_mem_bwmod30_o   <= 2'b0;                    
        dma_data_mem_bwmod31_o   <= 2'b0;  
        dma_data_mem_bwmod32_o   <= 2'b0;                           
        dma_data_mem_bwmod33_o   <= 2'b0;                           
        dma_data_mem_bwmod34_o   <= 2'b0;                           
        dma_data_mem_bwmod35_o   <= 2'b0;                           
        dma_data_mem_bwmod36_o   <= 2'b0;                           
        dma_data_mem_bwmod37_o   <= 2'b0;                           
        dma_data_mem_bwmod38_o   <= 2'b0;                           
        dma_data_mem_bwmod39_o   <= 2'b0;                   
        
 
        dma_data_mem_bce00_o     <= 1'b0;
        dma_data_mem_bce01_o     <= 1'b0;                    
        dma_data_mem_bce02_o     <= 1'b0;                    
        dma_data_mem_bce03_o     <= 1'b0;                    
        dma_data_mem_bce04_o     <= 1'b0;                    
        dma_data_mem_bce05_o     <= 1'b0;                    
        dma_data_mem_bce06_o     <= 1'b0;                    
        dma_data_mem_bce07_o     <= 1'b0;                    
        dma_data_mem_bce08_o     <= 1'b0;                    
        dma_data_mem_bce09_o     <= 1'b0;                    
        dma_data_mem_bce10_o     <= 1'b0;                    
        dma_data_mem_bce11_o     <= 1'b0;                    
        dma_data_mem_bce12_o     <= 1'b0;                    
        dma_data_mem_bce13_o     <= 1'b0;                    
        dma_data_mem_bce14_o     <= 1'b0;                    
        dma_data_mem_bce15_o     <= 1'b0;                    
        dma_data_mem_bce16_o     <= 1'b0;                    
        dma_data_mem_bce17_o     <= 1'b0;                    
        dma_data_mem_bce18_o     <= 1'b0;                    
        dma_data_mem_bce19_o     <= 1'b0;                    
        dma_data_mem_bce20_o     <= 1'b0;                    
        dma_data_mem_bce21_o     <= 1'b0;                    
        dma_data_mem_bce22_o     <= 1'b0;                    
        dma_data_mem_bce23_o     <= 1'b0;                    
        dma_data_mem_bce24_o     <= 1'b0;                    
        dma_data_mem_bce25_o     <= 1'b0;                    
        dma_data_mem_bce26_o     <= 1'b0;                    
        dma_data_mem_bce27_o     <= 1'b0;                    
        dma_data_mem_bce28_o     <= 1'b0;                    
        dma_data_mem_bce29_o     <= 1'b0;                    
        dma_data_mem_bce30_o     <= 1'b0;                    
        dma_data_mem_bce31_o     <= 1'b0;                    
        dma_data_mem_bce32_o     <= 1'b0;                    
        dma_data_mem_bce33_o     <= 1'b0;                    
        dma_data_mem_bce34_o     <= 1'b0;                    
        dma_data_mem_bce35_o     <= 1'b0;                    
        dma_data_mem_bce36_o     <= 1'b0;                    
        dma_data_mem_bce37_o     <= 1'b0;                    
        dma_data_mem_bce38_o     <= 1'b0;                    
        dma_data_mem_bce39_o     <= 1'b0;                    
        dma_data_mem_bce40_o     <= 1'b0;                    
        dma_data_mem_bce41_o     <= 1'b0;                    
        dma_data_mem_bce42_o     <= 1'b0;                    
        dma_data_mem_bce43_o     <= 1'b0;                    
        dma_data_mem_bce44_o     <= 1'b0;                    
        dma_data_mem_bce45_o     <= 1'b0;                    
        dma_data_mem_bce46_o     <= 1'b0;                    
        dma_data_mem_bce47_o     <= 1'b0;                    
        dma_data_mem_bce48_o     <= 1'b0;                    
        dma_data_mem_bce49_o     <= 1'b0;                    
        dma_data_mem_bce50_o     <= 1'b0;                    
        dma_data_mem_bce51_o     <= 1'b0;                    
        dma_data_mem_bce52_o     <= 1'b0;                    
        dma_data_mem_bce53_o     <= 1'b0;                    
        dma_data_mem_bce54_o     <= 1'b0;                    
        dma_data_mem_bce55_o     <= 1'b0;                    
        dma_data_mem_bce56_o     <= 1'b0;                    
        dma_data_mem_bce57_o     <= 1'b0;                    
        dma_data_mem_bce58_o     <= 1'b0;                    
        dma_data_mem_bce59_o     <= 1'b0;                    
        dma_data_mem_bce60_o     <= 1'b0;                    
        dma_data_mem_bce61_o     <= 1'b0;                    
        dma_data_mem_bce62_o     <= 1'b0;                    
        dma_data_mem_bce63_o     <= 1'b0; 
        dma_data_mem_bce80_o     <= 1'b0;                    
        dma_data_mem_bce81_o     <= 1'b0;                    
        dma_data_mem_bce82_o     <= 1'b0;                    
        dma_data_mem_bce83_o     <= 1'b0;                    
        dma_data_mem_bce84_o     <= 1'b0;                    
        dma_data_mem_bce85_o     <= 1'b0;                    
        dma_data_mem_bce86_o     <= 1'b0;                    
        dma_data_mem_bce87_o     <= 1'b0;                    
        dma_data_mem_bce88_o     <= 1'b0;                    
        dma_data_mem_bce89_o     <= 1'b0;                    
        dma_data_mem_bce90_o     <= 1'b0;                    
        dma_data_mem_bce91_o     <= 1'b0;                    
        dma_data_mem_bce92_o     <= 1'b0;                    
        dma_data_mem_bce93_o     <= 1'b0;                    
        dma_data_mem_bce94_o     <= 1'b0;                    
        dma_data_mem_bce95_o     <= 1'b0;                    
        dma_data_mem_bce96_o     <= 1'b0;                    
        dma_data_mem_bce97_o     <= 1'b0;                    
        dma_data_mem_bce98_o     <= 1'b0;                    
        dma_data_mem_bce99_o     <= 1'b0;                    
        dma_data_mem_bce100_o    <= 1'b0;                    
        dma_data_mem_bce101_o    <= 1'b0;                    
        dma_data_mem_bce102_o    <= 1'b0;                    
        dma_data_mem_bce103_o    <= 1'b0;                    
        dma_data_mem_bce104_o    <= 1'b0;                    
        dma_data_mem_bce105_o    <= 1'b0;                    
        dma_data_mem_bce106_o    <= 1'b0;                    
        dma_data_mem_bce107_o    <= 1'b0;                    
        dma_data_mem_bce108_o    <= 1'b0;                    
        dma_data_mem_bce109_o    <= 1'b0;                    
        dma_data_mem_bce110_o    <= 1'b0;                    
        dma_data_mem_bce111_o    <= 1'b0; 

        // dma_data_mem_brvalid80   <= 1'b0;
        // dma_data_mem_brvalid88   <= 1'b0;   
        // dma_data_mem_brvalid96   <= 1'b0; 
        // dma_data_mem_brvalid104  <= 1'b0;                      
                   
        dma_data_mem_bwaddr00_o  <= 4'b0;
        dma_data_mem_bwaddr01_o  <= 4'b0;                    
        dma_data_mem_bwaddr02_o  <= 4'b0;                    
        dma_data_mem_bwaddr03_o  <= 4'b0;                    
        dma_data_mem_bwaddr04_o  <= 4'b0;                    
        dma_data_mem_bwaddr05_o  <= 4'b0;                    
        dma_data_mem_bwaddr06_o  <= 4'b0;                    
        dma_data_mem_bwaddr07_o  <= 4'b0;                    
        dma_data_mem_bwaddr08_o  <= 4'b0;                    
        dma_data_mem_bwaddr09_o  <= 4'b0;                    
        dma_data_mem_bwaddr10_o  <= 4'b0;                    
        dma_data_mem_bwaddr11_o  <= 4'b0;                    
        dma_data_mem_bwaddr12_o  <= 4'b0;                    
        dma_data_mem_bwaddr13_o  <= 4'b0;                    
        dma_data_mem_bwaddr14_o  <= 4'b0;                    
        dma_data_mem_bwaddr15_o  <= 4'b0;                    
        dma_data_mem_bwaddr16_o  <= 4'b0;                    
        dma_data_mem_bwaddr17_o  <= 4'b0;                    
        dma_data_mem_bwaddr18_o  <= 4'b0;                    
        dma_data_mem_bwaddr19_o  <= 4'b0;                    
        dma_data_mem_bwaddr20_o  <= 4'b0;                    
        dma_data_mem_bwaddr21_o  <= 4'b0;                    
        dma_data_mem_bwaddr22_o  <= 4'b0;                    
        dma_data_mem_bwaddr23_o  <= 4'b0;                    
        dma_data_mem_bwaddr24_o  <= 4'b0;                    
        dma_data_mem_bwaddr25_o  <= 4'b0;                    
        dma_data_mem_bwaddr26_o  <= 4'b0;                    
        dma_data_mem_bwaddr27_o  <= 4'b0;                    
        dma_data_mem_bwaddr28_o  <= 4'b0;                    
        dma_data_mem_bwaddr29_o  <= 4'b0;                    
        dma_data_mem_bwaddr30_o  <= 4'b0;                    
        dma_data_mem_bwaddr31_o  <= 4'b0;                    
        dma_data_mem_bwaddr32_o  <= 4'b0;                    
        dma_data_mem_bwaddr33_o  <= 4'b0;                    
        dma_data_mem_bwaddr34_o  <= 4'b0;                    
        dma_data_mem_bwaddr35_o  <= 4'b0;                    
        dma_data_mem_bwaddr36_o  <= 4'b0;                    
        dma_data_mem_bwaddr37_o  <= 4'b0;                    
        dma_data_mem_bwaddr38_o  <= 4'b0;                    
        dma_data_mem_bwaddr39_o  <= 4'b0;                    
        dma_data_mem_bwaddr40_o  <= 4'b0;                    
        dma_data_mem_bwaddr41_o  <= 4'b0;                    
        dma_data_mem_bwaddr42_o  <= 4'b0;                    
        dma_data_mem_bwaddr43_o  <= 4'b0;                    
        dma_data_mem_bwaddr44_o  <= 4'b0;                    
        dma_data_mem_bwaddr45_o  <= 4'b0;                    
        dma_data_mem_bwaddr46_o  <= 4'b0;                    
        dma_data_mem_bwaddr47_o  <= 4'b0;                    
        dma_data_mem_bwaddr48_o  <= 4'b0;                    
        dma_data_mem_bwaddr49_o  <= 4'b0;                    
        dma_data_mem_bwaddr50_o  <= 4'b0;                    
        dma_data_mem_bwaddr51_o  <= 4'b0;                    
        dma_data_mem_bwaddr52_o  <= 4'b0;                    
        dma_data_mem_bwaddr53_o  <= 4'b0;                    
        dma_data_mem_bwaddr54_o  <= 4'b0;                    
        dma_data_mem_bwaddr55_o  <= 4'b0;                    
        dma_data_mem_bwaddr56_o  <= 4'b0;                    
        dma_data_mem_bwaddr57_o  <= 4'b0;                    
        dma_data_mem_bwaddr58_o  <= 4'b0;                    
        dma_data_mem_bwaddr59_o  <= 4'b0;                    
        dma_data_mem_bwaddr60_o  <= 4'b0;                    
        dma_data_mem_bwaddr61_o  <= 4'b0;                    
        dma_data_mem_bwaddr62_o  <= 4'b0;                    
        dma_data_mem_bwaddr63_o  <= 4'b0;  
        dma_data_mem_bwaddr96_o  <= 4'b0;
        dma_data_mem_bwaddr97_o  <= 4'b0;
        dma_data_mem_bwaddr98_o  <= 4'b0;
        dma_data_mem_bwaddr99_o  <= 4'b0;
        dma_data_mem_bwaddr100_o <= 4'b0;
        dma_data_mem_bwaddr101_o <= 4'b0;
        dma_data_mem_bwaddr102_o <= 4'b0;
        dma_data_mem_bwaddr103_o <= 4'b0;
        dma_data_mem_bwaddr104_o <= 4'b0;
        dma_data_mem_bwaddr105_o <= 4'b0;
        dma_data_mem_bwaddr106_o <= 4'b0;
        dma_data_mem_bwaddr107_o <= 4'b0;
        dma_data_mem_bwaddr108_o <= 4'b0;
        dma_data_mem_bwaddr109_o <= 4'b0;
        dma_data_mem_bwaddr110_o <= 4'b0;
        dma_data_mem_bwaddr111_o <= 4'b0;

        dma_data_mem_braddr80_o  <= 4'b0;                    
        dma_data_mem_braddr81_o  <= 4'b0;                    
        dma_data_mem_braddr82_o  <= 4'b0;                    
        dma_data_mem_braddr83_o  <= 4'b0;                    
        dma_data_mem_braddr84_o  <= 4'b0;                    
        dma_data_mem_braddr85_o  <= 4'b0;                    
        dma_data_mem_braddr86_o  <= 4'b0;                    
        dma_data_mem_braddr87_o  <= 4'b0;                    
        dma_data_mem_braddr88_o  <= 4'b0;                    
        dma_data_mem_braddr89_o  <= 4'b0;                    
        dma_data_mem_braddr90_o  <= 4'b0;                    
        dma_data_mem_braddr91_o  <= 4'b0;                    
        dma_data_mem_braddr92_o  <= 4'b0;                    
        dma_data_mem_braddr93_o  <= 4'b0;                    
        dma_data_mem_braddr94_o  <= 4'b0;                    
        dma_data_mem_braddr95_o  <= 4'b0;                    
        dma_data_mem_braddr96_o  <= 4'b0;                    
        dma_data_mem_braddr97_o  <= 4'b0;                    
        dma_data_mem_braddr98_o  <= 4'b0;                    
        dma_data_mem_braddr99_o  <= 4'b0;                    
        dma_data_mem_braddr100_o <= 4'b0;                    
        dma_data_mem_braddr101_o <= 4'b0;                    
        dma_data_mem_braddr102_o <= 4'b0;                    
        dma_data_mem_braddr103_o <= 4'b0;                    
        dma_data_mem_braddr104_o <= 4'b0;                    
        dma_data_mem_braddr105_o <= 4'b0;                    
        dma_data_mem_braddr106_o <= 4'b0;                    
        dma_data_mem_braddr107_o <= 4'b0;                    
        dma_data_mem_braddr108_o <= 4'b0;                    
        dma_data_mem_braddr109_o <= 4'b0;                    
        dma_data_mem_braddr110_o <= 4'b0;                    
        dma_data_mem_braddr111_o <= 4'b0;                              
                 
        dma_data_mem_bwdata00_o  <= 32'b0;   
        dma_data_mem_bwdata01_o  <= 32'b0;                    
        dma_data_mem_bwdata02_o  <= 32'b0;                    
        dma_data_mem_bwdata03_o  <= 32'b0;                    
        dma_data_mem_bwdata04_o  <= 32'b0;                    
        dma_data_mem_bwdata05_o  <= 32'b0;                    
        dma_data_mem_bwdata06_o  <= 32'b0;                    
        dma_data_mem_bwdata07_o  <= 32'b0;                    
        dma_data_mem_bwdata08_o  <= 32'b0;                    
        dma_data_mem_bwdata09_o  <= 32'b0;                    
        dma_data_mem_bwdata10_o  <= 32'b0;                    
        dma_data_mem_bwdata11_o  <= 32'b0;                    
        dma_data_mem_bwdata12_o  <= 32'b0;                    
        dma_data_mem_bwdata13_o  <= 32'b0;                    
        dma_data_mem_bwdata14_o  <= 32'b0;                    
        dma_data_mem_bwdata15_o  <= 32'b0;                    
        dma_data_mem_bwdata16_o  <= 32'b0;                    
        dma_data_mem_bwdata17_o  <= 32'b0;                    
        dma_data_mem_bwdata18_o  <= 32'b0;                    
        dma_data_mem_bwdata19_o  <= 32'b0;                    
        dma_data_mem_bwdata20_o  <= 32'b0;                    
        dma_data_mem_bwdata21_o  <= 32'b0;                    
        dma_data_mem_bwdata22_o  <= 32'b0;                    
        dma_data_mem_bwdata23_o  <= 32'b0;                    
        dma_data_mem_bwdata24_o  <= 32'b0;                    
        dma_data_mem_bwdata25_o  <= 32'b0;                    
        dma_data_mem_bwdata26_o  <= 32'b0;                    
        dma_data_mem_bwdata27_o  <= 32'b0;                    
        dma_data_mem_bwdata28_o  <= 32'b0;                    
        dma_data_mem_bwdata29_o  <= 32'b0;                    
        dma_data_mem_bwdata30_o  <= 32'b0;                    
        dma_data_mem_bwdata31_o  <= 32'b0;                    
        dma_data_mem_bwdata32_o  <= 64'b0;                    
        dma_data_mem_bwdata33_o  <= 64'b0;                    
        dma_data_mem_bwdata34_o  <= 64'b0;                    
        dma_data_mem_bwdata35_o  <= 64'b0;                    
        dma_data_mem_bwdata36_o  <= 64'b0;                    
        dma_data_mem_bwdata37_o  <= 64'b0;                    
        dma_data_mem_bwdata38_o  <= 64'b0;                    
        dma_data_mem_bwdata39_o  <= 64'b0;                    
        dma_data_mem_bwdata40_o  <= 32'b0;                    
        dma_data_mem_bwdata41_o  <= 32'b0;                    
        dma_data_mem_bwdata42_o  <= 32'b0;                    
        dma_data_mem_bwdata43_o  <= 32'b0;                    
        dma_data_mem_bwdata44_o  <= 32'b0;                    
        dma_data_mem_bwdata45_o  <= 32'b0;                    
        dma_data_mem_bwdata46_o  <= 32'b0;                    
        dma_data_mem_bwdata47_o  <= 32'b0;                    
        dma_data_mem_bwdata48_o  <= 32'b0;                    
        dma_data_mem_bwdata49_o  <= 32'b0;                    
        dma_data_mem_bwdata50_o  <= 32'b0;                    
        dma_data_mem_bwdata51_o  <= 32'b0;                    
        dma_data_mem_bwdata52_o  <= 32'b0;                    
        dma_data_mem_bwdata53_o  <= 32'b0;                    
        dma_data_mem_bwdata54_o  <= 32'b0;                    
        dma_data_mem_bwdata55_o  <= 32'b0;                    
        dma_data_mem_bwdata56_o  <= 32'b0;                    
        dma_data_mem_bwdata57_o  <= 32'b0;                    
        dma_data_mem_bwdata58_o  <= 32'b0;                    
        dma_data_mem_bwdata59_o  <= 32'b0;                    
        dma_data_mem_bwdata60_o  <= 32'b0;                    
        dma_data_mem_bwdata61_o  <= 32'b0;                    
        dma_data_mem_bwdata62_o  <= 32'b0;                    
        dma_data_mem_bwdata63_o  <= 32'b0;   

        // dma_data_mem_brdata80  <= 32'b0;                    
        // dma_data_mem_brdata81  <= 32'b0;                    
        // dma_data_mem_brdata82  <= 32'b0;                    
        // dma_data_mem_brdata83  <= 32'b0;                    
        // dma_data_mem_brdata84  <= 32'b0;                    
        // dma_data_mem_brdata85  <= 32'b0;                    
        // dma_data_mem_brdata86  <= 32'b0;                    
        // dma_data_mem_brdata87  <= 32'b0;                    
        // dma_data_mem_brdata88  <= 32'b0;                    
        // dma_data_mem_brdata89  <= 32'b0;                    
        // dma_data_mem_brdata90  <= 32'b0;                    
        // dma_data_mem_brdata91  <= 32'b0;                    
        // dma_data_mem_brdata92  <= 32'b0;                    
        // dma_data_mem_brdata93  <= 32'b0;                    
        // dma_data_mem_brdata94  <= 32'b0;                    
        // dma_data_mem_brdata95  <= 32'b0;                    
        dma_data_mem_bwdata96_o  <= 32'b0;                    
        dma_data_mem_bwdata97_o  <= 32'b0;                    
        dma_data_mem_bwdata98_o  <= 32'b0;                    
        dma_data_mem_bwdata99_o  <= 32'b0;                    
        dma_data_mem_bwdata100_o <= 32'b0;                    
        dma_data_mem_bwdata101_o <= 32'b0;                    
        dma_data_mem_bwdata102_o <= 32'b0;                    
        dma_data_mem_bwdata103_o <= 32'b0;                    
        dma_data_mem_bwdata104_o <= 32'b0;                    
        dma_data_mem_bwdata105_o <= 32'b0;                    
        dma_data_mem_bwdata106_o <= 32'b0;                    
        dma_data_mem_bwdata107_o <= 32'b0;                    
        dma_data_mem_bwdata108_o <= 32'b0;                    
        dma_data_mem_bwdata109_o <= 32'b0;                    
        dma_data_mem_bwdata110_o <= 32'b0;                    
        dma_data_mem_bwdata111_o <= 32'b0;   
    end 
    else if(bank_en) begin
        dma_data_mem_bwren00_o   <= dma_data_mem_bwren00_i   ;
        dma_data_mem_bwren01_o   <= dma_data_mem_bwren01_i   ;            
        dma_data_mem_bwren02_o   <= dma_data_mem_bwren02_i   ;            
        dma_data_mem_bwren03_o   <= dma_data_mem_bwren03_i   ;            
        dma_data_mem_bwren04_o   <= dma_data_mem_bwren04_i   ;            
        dma_data_mem_bwren05_o   <= dma_data_mem_bwren05_i   ;            
        dma_data_mem_bwren06_o   <= dma_data_mem_bwren06_i   ;            
        dma_data_mem_bwren07_o   <= dma_data_mem_bwren07_i   ;            
        dma_data_mem_bwren08_o   <= dma_data_mem_bwren08_i   ;            
        dma_data_mem_bwren09_o   <= dma_data_mem_bwren09_i   ;            
        dma_data_mem_bwren10_o   <= dma_data_mem_bwren10_i   ;            
        dma_data_mem_bwren11_o   <= dma_data_mem_bwren11_i   ;            
        dma_data_mem_bwren12_o   <= dma_data_mem_bwren12_i   ;            
        dma_data_mem_bwren13_o   <= dma_data_mem_bwren13_i   ;            
        dma_data_mem_bwren14_o   <= dma_data_mem_bwren14_i   ;            
        dma_data_mem_bwren15_o   <= dma_data_mem_bwren15_i   ;            
        dma_data_mem_bwren16_o   <= dma_data_mem_bwren16_i   ;            
        dma_data_mem_bwren17_o   <= dma_data_mem_bwren17_i   ;            
        dma_data_mem_bwren18_o   <= dma_data_mem_bwren18_i   ;            
        dma_data_mem_bwren19_o   <= dma_data_mem_bwren19_i   ;            
        dma_data_mem_bwren20_o   <= dma_data_mem_bwren20_i   ;            
        dma_data_mem_bwren21_o   <= dma_data_mem_bwren21_i   ;            
        dma_data_mem_bwren22_o   <= dma_data_mem_bwren22_i   ;            
        dma_data_mem_bwren23_o   <= dma_data_mem_bwren23_i   ;            
        dma_data_mem_bwren24_o   <= dma_data_mem_bwren24_i   ;            
        dma_data_mem_bwren25_o   <= dma_data_mem_bwren25_i   ;            
        dma_data_mem_bwren26_o   <= dma_data_mem_bwren26_i   ;            
        dma_data_mem_bwren27_o   <= dma_data_mem_bwren27_i   ;            
        dma_data_mem_bwren28_o   <= dma_data_mem_bwren28_i   ;            
        dma_data_mem_bwren29_o   <= dma_data_mem_bwren29_i   ;            
        dma_data_mem_bwren30_o   <= dma_data_mem_bwren30_i   ;            
        dma_data_mem_bwren31_o   <= dma_data_mem_bwren31_i   ;            
        dma_data_mem_bwren32_o   <= dma_data_mem_bwren32_i   ;            
        dma_data_mem_bwren33_o   <= dma_data_mem_bwren33_i   ;            
        dma_data_mem_bwren34_o   <= dma_data_mem_bwren34_i   ;            
        dma_data_mem_bwren35_o   <= dma_data_mem_bwren35_i   ;            
        dma_data_mem_bwren36_o   <= dma_data_mem_bwren36_i   ;            
        dma_data_mem_bwren37_o   <= dma_data_mem_bwren37_i   ;            
        dma_data_mem_bwren38_o   <= dma_data_mem_bwren38_i   ;            
        dma_data_mem_bwren39_o   <= dma_data_mem_bwren39_i   ;            
        dma_data_mem_bwren40_o   <= dma_data_mem_bwren40_i   ;            
        dma_data_mem_bwren41_o   <= dma_data_mem_bwren41_i   ;            
        dma_data_mem_bwren42_o   <= dma_data_mem_bwren42_i   ;            
        dma_data_mem_bwren43_o   <= dma_data_mem_bwren43_i   ;            
        dma_data_mem_bwren44_o   <= dma_data_mem_bwren44_i   ;            
        dma_data_mem_bwren45_o   <= dma_data_mem_bwren45_i   ;            
        dma_data_mem_bwren46_o   <= dma_data_mem_bwren46_i   ;            
        dma_data_mem_bwren47_o   <= dma_data_mem_bwren47_i   ;            
        dma_data_mem_bwren48_o   <= dma_data_mem_bwren48_i   ;            
        dma_data_mem_bwren49_o   <= dma_data_mem_bwren49_i   ;            
        dma_data_mem_bwren50_o   <= dma_data_mem_bwren50_i   ;            
        dma_data_mem_bwren51_o   <= dma_data_mem_bwren51_i   ;            
        dma_data_mem_bwren52_o   <= dma_data_mem_bwren52_i   ;            
        dma_data_mem_bwren53_o   <= dma_data_mem_bwren53_i   ;            
        dma_data_mem_bwren54_o   <= dma_data_mem_bwren54_i   ;            
        dma_data_mem_bwren55_o   <= dma_data_mem_bwren55_i   ;            
        dma_data_mem_bwren56_o   <= dma_data_mem_bwren56_i   ;            
        dma_data_mem_bwren57_o   <= dma_data_mem_bwren57_i   ;            
        dma_data_mem_bwren58_o   <= dma_data_mem_bwren58_i   ;            
        dma_data_mem_bwren59_o   <= dma_data_mem_bwren59_i   ;            
        dma_data_mem_bwren60_o   <= dma_data_mem_bwren60_i   ;            
        dma_data_mem_bwren61_o   <= dma_data_mem_bwren61_i   ;            
        dma_data_mem_bwren62_o   <= dma_data_mem_bwren62_i   ;            
        dma_data_mem_bwren63_o   <= dma_data_mem_bwren63_i   ;      
        dma_data_mem_bwren80_o   <= dma_data_mem_bwren80_i   ;            
        dma_data_mem_bwren81_o   <= dma_data_mem_bwren81_i   ;            
        dma_data_mem_bwren82_o   <= dma_data_mem_bwren82_i   ;            
        dma_data_mem_bwren83_o   <= dma_data_mem_bwren83_i   ;            
        dma_data_mem_bwren84_o   <= dma_data_mem_bwren84_i   ;            
        dma_data_mem_bwren85_o   <= dma_data_mem_bwren85_i   ;            
        dma_data_mem_bwren86_o   <= dma_data_mem_bwren86_i   ;            
        dma_data_mem_bwren87_o   <= dma_data_mem_bwren87_i   ;            
        dma_data_mem_bwren88_o   <= dma_data_mem_bwren88_i   ;            
        dma_data_mem_bwren89_o   <= dma_data_mem_bwren89_i   ;            
        dma_data_mem_bwren90_o   <= dma_data_mem_bwren90_i   ;            
        dma_data_mem_bwren91_o   <= dma_data_mem_bwren91_i   ;            
        dma_data_mem_bwren92_o   <= dma_data_mem_bwren92_i   ;            
        dma_data_mem_bwren93_o   <= dma_data_mem_bwren93_i   ;            
        dma_data_mem_bwren94_o   <= dma_data_mem_bwren94_i   ;            
        dma_data_mem_bwren95_o   <= dma_data_mem_bwren95_i   ;            
        dma_data_mem_bwren96_o   <= dma_data_mem_bwren96_i   ;            
        dma_data_mem_bwren97_o   <= dma_data_mem_bwren97_i   ;            
        dma_data_mem_bwren98_o   <= dma_data_mem_bwren98_i   ;            
        dma_data_mem_bwren99_o   <= dma_data_mem_bwren99_i   ;            
        dma_data_mem_bwren100_o  <= dma_data_mem_bwren100_i  ;            
        dma_data_mem_bwren101_o  <= dma_data_mem_bwren101_i  ;            
        dma_data_mem_bwren102_o  <= dma_data_mem_bwren102_i  ;            
        dma_data_mem_bwren103_o  <= dma_data_mem_bwren103_i  ;            
        dma_data_mem_bwren104_o  <= dma_data_mem_bwren104_i  ;            
        dma_data_mem_bwren105_o  <= dma_data_mem_bwren105_i  ;            
        dma_data_mem_bwren106_o  <= dma_data_mem_bwren106_i  ;            
        dma_data_mem_bwren107_o  <= dma_data_mem_bwren107_i  ;            
        dma_data_mem_bwren108_o  <= dma_data_mem_bwren108_i  ;            
        dma_data_mem_bwren109_o  <= dma_data_mem_bwren109_i  ;            
        dma_data_mem_bwren110_o  <= dma_data_mem_bwren110_i  ;            
        dma_data_mem_bwren111_o  <= dma_data_mem_bwren111_i  ;         
                                                           
        dma_data_mem_bwmod00_o   <= dma_data_mem_bwmod00_i   ;
        dma_data_mem_bwmod01_o   <= dma_data_mem_bwmod01_i   ;            
        dma_data_mem_bwmod02_o   <= dma_data_mem_bwmod02_i   ;            
        dma_data_mem_bwmod03_o   <= dma_data_mem_bwmod03_i   ;            
        dma_data_mem_bwmod04_o   <= dma_data_mem_bwmod04_i   ;            
        dma_data_mem_bwmod05_o   <= dma_data_mem_bwmod05_i   ;            
        dma_data_mem_bwmod06_o   <= dma_data_mem_bwmod06_i   ;            
        dma_data_mem_bwmod07_o   <= dma_data_mem_bwmod07_i   ;            
        dma_data_mem_bwmod08_o   <= dma_data_mem_bwmod08_i   ;            
        dma_data_mem_bwmod09_o   <= dma_data_mem_bwmod09_i   ;            
        dma_data_mem_bwmod10_o   <= dma_data_mem_bwmod10_i   ;            
        dma_data_mem_bwmod11_o   <= dma_data_mem_bwmod11_i   ;            
        dma_data_mem_bwmod12_o   <= dma_data_mem_bwmod12_i   ;            
        dma_data_mem_bwmod13_o   <= dma_data_mem_bwmod13_i   ;            
        dma_data_mem_bwmod14_o   <= dma_data_mem_bwmod14_i   ;            
        dma_data_mem_bwmod15_o   <= dma_data_mem_bwmod15_i   ;            
        dma_data_mem_bwmod16_o   <= dma_data_mem_bwmod16_i   ;            
        dma_data_mem_bwmod17_o   <= dma_data_mem_bwmod17_i   ;            
        dma_data_mem_bwmod18_o   <= dma_data_mem_bwmod18_i   ;            
        dma_data_mem_bwmod19_o   <= dma_data_mem_bwmod19_i   ;            
        dma_data_mem_bwmod20_o   <= dma_data_mem_bwmod20_i   ;            
        dma_data_mem_bwmod21_o   <= dma_data_mem_bwmod21_i   ;            
        dma_data_mem_bwmod22_o   <= dma_data_mem_bwmod22_i   ;            
        dma_data_mem_bwmod23_o   <= dma_data_mem_bwmod23_i   ;            
        dma_data_mem_bwmod24_o   <= dma_data_mem_bwmod24_i   ;            
        dma_data_mem_bwmod25_o   <= dma_data_mem_bwmod25_i   ;            
        dma_data_mem_bwmod26_o   <= dma_data_mem_bwmod26_i   ;            
        dma_data_mem_bwmod27_o   <= dma_data_mem_bwmod27_i   ;            
        dma_data_mem_bwmod28_o   <= dma_data_mem_bwmod28_i   ;            
        dma_data_mem_bwmod29_o   <= dma_data_mem_bwmod29_i   ;            
        dma_data_mem_bwmod30_o   <= dma_data_mem_bwmod30_i   ;            
        dma_data_mem_bwmod31_o   <= dma_data_mem_bwmod31_i   ; 
        dma_data_mem_bwmod32_o   <= dma_data_mem_bwmod32_i;                           
        dma_data_mem_bwmod33_o   <= dma_data_mem_bwmod33_i;                           
        dma_data_mem_bwmod34_o   <= dma_data_mem_bwmod34_i;                           
        dma_data_mem_bwmod35_o   <= dma_data_mem_bwmod35_i;                           
        dma_data_mem_bwmod36_o   <= dma_data_mem_bwmod36_i;                           
        dma_data_mem_bwmod37_o   <= dma_data_mem_bwmod37_i;                           
        dma_data_mem_bwmod38_o   <= dma_data_mem_bwmod38_i;                           
        dma_data_mem_bwmod39_o   <= dma_data_mem_bwmod39_i;            
        

        dma_data_mem_bce00_o     <= dma_data_mem_bce00_i     ;
        dma_data_mem_bce01_o     <= dma_data_mem_bce01_i     ;            
        dma_data_mem_bce02_o     <= dma_data_mem_bce02_i     ;            
        dma_data_mem_bce03_o     <= dma_data_mem_bce03_i     ;            
        dma_data_mem_bce04_o     <= dma_data_mem_bce04_i     ;            
        dma_data_mem_bce05_o     <= dma_data_mem_bce05_i     ;            
        dma_data_mem_bce06_o     <= dma_data_mem_bce06_i     ;            
        dma_data_mem_bce07_o     <= dma_data_mem_bce07_i     ;            
        dma_data_mem_bce08_o     <= dma_data_mem_bce08_i     ;            
        dma_data_mem_bce09_o     <= dma_data_mem_bce09_i     ;            
        dma_data_mem_bce10_o     <= dma_data_mem_bce10_i     ;            
        dma_data_mem_bce11_o     <= dma_data_mem_bce11_i     ;            
        dma_data_mem_bce12_o     <= dma_data_mem_bce12_i     ;            
        dma_data_mem_bce13_o     <= dma_data_mem_bce13_i     ;            
        dma_data_mem_bce14_o     <= dma_data_mem_bce14_i     ;            
        dma_data_mem_bce15_o     <= dma_data_mem_bce15_i     ;            
        dma_data_mem_bce16_o     <= dma_data_mem_bce16_i     ;            
        dma_data_mem_bce17_o     <= dma_data_mem_bce17_i     ;            
        dma_data_mem_bce18_o     <= dma_data_mem_bce18_i     ;            
        dma_data_mem_bce19_o     <= dma_data_mem_bce19_i     ;            
        dma_data_mem_bce20_o     <= dma_data_mem_bce20_i     ;            
        dma_data_mem_bce21_o     <= dma_data_mem_bce21_i     ;            
        dma_data_mem_bce22_o     <= dma_data_mem_bce22_i     ;            
        dma_data_mem_bce23_o     <= dma_data_mem_bce23_i     ;            
        dma_data_mem_bce24_o     <= dma_data_mem_bce24_i     ;            
        dma_data_mem_bce25_o     <= dma_data_mem_bce25_i     ;            
        dma_data_mem_bce26_o     <= dma_data_mem_bce26_i     ;            
        dma_data_mem_bce27_o     <= dma_data_mem_bce27_i     ;            
        dma_data_mem_bce28_o     <= dma_data_mem_bce28_i     ;            
        dma_data_mem_bce29_o     <= dma_data_mem_bce29_i     ;            
        dma_data_mem_bce30_o     <= dma_data_mem_bce30_i     ;            
        dma_data_mem_bce31_o     <= dma_data_mem_bce31_i     ;            
        dma_data_mem_bce32_o     <= dma_data_mem_bce32_i     ;            
        dma_data_mem_bce33_o     <= dma_data_mem_bce33_i     ;            
        dma_data_mem_bce34_o     <= dma_data_mem_bce34_i     ;            
        dma_data_mem_bce35_o     <= dma_data_mem_bce35_i     ;            
        dma_data_mem_bce36_o     <= dma_data_mem_bce36_i     ;            
        dma_data_mem_bce37_o     <= dma_data_mem_bce37_i     ;            
        dma_data_mem_bce38_o     <= dma_data_mem_bce38_i     ;            
        dma_data_mem_bce39_o     <= dma_data_mem_bce39_i     ;            
        dma_data_mem_bce40_o     <= dma_data_mem_bce40_i     ;            
        dma_data_mem_bce41_o     <= dma_data_mem_bce41_i     ;            
        dma_data_mem_bce42_o     <= dma_data_mem_bce42_i     ;            
        dma_data_mem_bce43_o     <= dma_data_mem_bce43_i     ;            
        dma_data_mem_bce44_o     <= dma_data_mem_bce44_i     ;            
        dma_data_mem_bce45_o     <= dma_data_mem_bce45_i     ;            
        dma_data_mem_bce46_o     <= dma_data_mem_bce46_i     ;            
        dma_data_mem_bce47_o     <= dma_data_mem_bce47_i     ;            
        dma_data_mem_bce48_o     <= dma_data_mem_bce48_i     ;            
        dma_data_mem_bce49_o     <= dma_data_mem_bce49_i     ;            
        dma_data_mem_bce50_o     <= dma_data_mem_bce50_i     ;            
        dma_data_mem_bce51_o     <= dma_data_mem_bce51_i     ;            
        dma_data_mem_bce52_o     <= dma_data_mem_bce52_i     ;            
        dma_data_mem_bce53_o     <= dma_data_mem_bce53_i     ;            
        dma_data_mem_bce54_o     <= dma_data_mem_bce54_i     ;            
        dma_data_mem_bce55_o     <= dma_data_mem_bce55_i     ;            
        dma_data_mem_bce56_o     <= dma_data_mem_bce56_i     ;            
        dma_data_mem_bce57_o     <= dma_data_mem_bce57_i     ;            
        dma_data_mem_bce58_o     <= dma_data_mem_bce58_i     ;            
        dma_data_mem_bce59_o     <= dma_data_mem_bce59_i     ;            
        dma_data_mem_bce60_o     <= dma_data_mem_bce60_i     ;            
        dma_data_mem_bce61_o     <= dma_data_mem_bce61_i     ;            
        dma_data_mem_bce62_o     <= dma_data_mem_bce62_i     ;            
        dma_data_mem_bce63_o     <= dma_data_mem_bce63_i     ;   
        dma_data_mem_bce80_o     <= dma_data_mem_bce80_i   ;            
        dma_data_mem_bce81_o     <= dma_data_mem_bce81_i   ;            
        dma_data_mem_bce82_o     <= dma_data_mem_bce82_i   ;            
        dma_data_mem_bce83_o     <= dma_data_mem_bce83_i   ;            
        dma_data_mem_bce84_o     <= dma_data_mem_bce84_i   ;            
        dma_data_mem_bce85_o     <= dma_data_mem_bce85_i   ;            
        dma_data_mem_bce86_o     <= dma_data_mem_bce86_i   ;            
        dma_data_mem_bce87_o     <= dma_data_mem_bce87_i   ;            
        dma_data_mem_bce88_o     <= dma_data_mem_bce88_i   ;            
        dma_data_mem_bce89_o     <= dma_data_mem_bce89_i   ;            
        dma_data_mem_bce90_o     <= dma_data_mem_bce90_i   ;            
        dma_data_mem_bce91_o     <= dma_data_mem_bce91_i   ;            
        dma_data_mem_bce92_o     <= dma_data_mem_bce92_i   ;            
        dma_data_mem_bce93_o     <= dma_data_mem_bce93_i   ;            
        dma_data_mem_bce94_o     <= dma_data_mem_bce94_i   ;            
        dma_data_mem_bce95_o     <= dma_data_mem_bce95_i   ;            
        dma_data_mem_bce96_o     <= dma_data_mem_bce96_i   ;            
        dma_data_mem_bce97_o     <= dma_data_mem_bce97_i   ;            
        dma_data_mem_bce98_o     <= dma_data_mem_bce98_i   ;            
        dma_data_mem_bce99_o     <= dma_data_mem_bce99_i   ;            
        dma_data_mem_bce100_o    <= dma_data_mem_bce100_i  ;            
        dma_data_mem_bce101_o    <= dma_data_mem_bce101_i  ;            
        dma_data_mem_bce102_o    <= dma_data_mem_bce102_i  ;            
        dma_data_mem_bce103_o    <= dma_data_mem_bce103_i  ;            
        dma_data_mem_bce104_o    <= dma_data_mem_bce104_i  ;            
        dma_data_mem_bce105_o    <= dma_data_mem_bce105_i  ;            
        dma_data_mem_bce106_o    <= dma_data_mem_bce106_i  ;            
        dma_data_mem_bce107_o    <= dma_data_mem_bce107_i  ;            
        dma_data_mem_bce108_o    <= dma_data_mem_bce108_i  ;            
        dma_data_mem_bce109_o    <= dma_data_mem_bce109_i  ;            
        dma_data_mem_bce110_o    <= dma_data_mem_bce110_i  ;            
        dma_data_mem_bce111_o    <= dma_data_mem_bce111_i  ;  

        // dma_data_mem_brvalid80   <= dma_data_mem_brvalid80_i ;
        // dma_data_mem_brvalid88   <= dma_data_mem_brvalid88_i ;
        // dma_data_mem_brvalid96   <= dma_data_mem_brvalid96_i ;
        // dma_data_mem_brvalid104  <= dma_data_mem_brvalid104_i;        
                                                
        dma_data_mem_bwaddr00_o  <= dma_data_mem_bwaddr00_i  ;
        dma_data_mem_bwaddr01_o  <= dma_data_mem_bwaddr01_i  ;             
        dma_data_mem_bwaddr02_o  <= dma_data_mem_bwaddr02_i  ;             
        dma_data_mem_bwaddr03_o  <= dma_data_mem_bwaddr03_i  ;             
        dma_data_mem_bwaddr04_o  <= dma_data_mem_bwaddr04_i  ;             
        dma_data_mem_bwaddr05_o  <= dma_data_mem_bwaddr05_i  ;             
        dma_data_mem_bwaddr06_o  <= dma_data_mem_bwaddr06_i  ;             
        dma_data_mem_bwaddr07_o  <= dma_data_mem_bwaddr07_i  ;             
        dma_data_mem_bwaddr08_o  <= dma_data_mem_bwaddr08_i  ;             
        dma_data_mem_bwaddr09_o  <= dma_data_mem_bwaddr09_i  ;             
        dma_data_mem_bwaddr10_o  <= dma_data_mem_bwaddr10_i  ;             
        dma_data_mem_bwaddr11_o  <= dma_data_mem_bwaddr11_i  ;             
        dma_data_mem_bwaddr12_o  <= dma_data_mem_bwaddr12_i  ;             
        dma_data_mem_bwaddr13_o  <= dma_data_mem_bwaddr13_i  ;             
        dma_data_mem_bwaddr14_o  <= dma_data_mem_bwaddr14_i  ;             
        dma_data_mem_bwaddr15_o  <= dma_data_mem_bwaddr15_i  ;             
        dma_data_mem_bwaddr16_o  <= dma_data_mem_bwaddr16_i  ;             
        dma_data_mem_bwaddr17_o  <= dma_data_mem_bwaddr17_i  ;             
        dma_data_mem_bwaddr18_o  <= dma_data_mem_bwaddr18_i  ;             
        dma_data_mem_bwaddr19_o  <= dma_data_mem_bwaddr19_i  ;             
        dma_data_mem_bwaddr20_o  <= dma_data_mem_bwaddr20_i  ;             
        dma_data_mem_bwaddr21_o  <= dma_data_mem_bwaddr21_i  ;             
        dma_data_mem_bwaddr22_o  <= dma_data_mem_bwaddr22_i  ;             
        dma_data_mem_bwaddr23_o  <= dma_data_mem_bwaddr23_i  ;             
        dma_data_mem_bwaddr24_o  <= dma_data_mem_bwaddr24_i  ;             
        dma_data_mem_bwaddr25_o  <= dma_data_mem_bwaddr25_i  ;             
        dma_data_mem_bwaddr26_o  <= dma_data_mem_bwaddr26_i  ;             
        dma_data_mem_bwaddr27_o  <= dma_data_mem_bwaddr27_i  ;             
        dma_data_mem_bwaddr28_o  <= dma_data_mem_bwaddr28_i  ;             
        dma_data_mem_bwaddr29_o  <= dma_data_mem_bwaddr29_i  ;             
        dma_data_mem_bwaddr30_o  <= dma_data_mem_bwaddr30_i  ;             
        dma_data_mem_bwaddr31_o  <= dma_data_mem_bwaddr31_i  ;             
        dma_data_mem_bwaddr32_o  <= dma_data_mem_bwaddr32_i  ;             
        dma_data_mem_bwaddr33_o  <= dma_data_mem_bwaddr33_i  ;             
        dma_data_mem_bwaddr34_o  <= dma_data_mem_bwaddr34_i  ;             
        dma_data_mem_bwaddr35_o  <= dma_data_mem_bwaddr35_i  ;             
        dma_data_mem_bwaddr36_o  <= dma_data_mem_bwaddr36_i  ;             
        dma_data_mem_bwaddr37_o  <= dma_data_mem_bwaddr37_i  ;             
        dma_data_mem_bwaddr38_o  <= dma_data_mem_bwaddr38_i  ;             
        dma_data_mem_bwaddr39_o  <= dma_data_mem_bwaddr39_i  ;             
        dma_data_mem_bwaddr40_o  <= dma_data_mem_bwaddr40_i  ;             
        dma_data_mem_bwaddr41_o  <= dma_data_mem_bwaddr41_i  ;             
        dma_data_mem_bwaddr42_o  <= dma_data_mem_bwaddr42_i  ;             
        dma_data_mem_bwaddr43_o  <= dma_data_mem_bwaddr43_i  ;             
        dma_data_mem_bwaddr44_o  <= dma_data_mem_bwaddr44_i  ;             
        dma_data_mem_bwaddr45_o  <= dma_data_mem_bwaddr45_i  ;             
        dma_data_mem_bwaddr46_o  <= dma_data_mem_bwaddr46_i  ;             
        dma_data_mem_bwaddr47_o  <= dma_data_mem_bwaddr47_i  ;             
        dma_data_mem_bwaddr48_o  <= dma_data_mem_bwaddr48_i  ;             
        dma_data_mem_bwaddr49_o  <= dma_data_mem_bwaddr49_i  ;             
        dma_data_mem_bwaddr50_o  <= dma_data_mem_bwaddr50_i  ;             
        dma_data_mem_bwaddr51_o  <= dma_data_mem_bwaddr51_i  ;             
        dma_data_mem_bwaddr52_o  <= dma_data_mem_bwaddr52_i  ;             
        dma_data_mem_bwaddr53_o  <= dma_data_mem_bwaddr53_i  ;             
        dma_data_mem_bwaddr54_o  <= dma_data_mem_bwaddr54_i  ;             
        dma_data_mem_bwaddr55_o  <= dma_data_mem_bwaddr55_i  ;             
        dma_data_mem_bwaddr56_o  <= dma_data_mem_bwaddr56_i  ;             
        dma_data_mem_bwaddr57_o  <= dma_data_mem_bwaddr57_i  ;             
        dma_data_mem_bwaddr58_o  <= dma_data_mem_bwaddr58_i  ;             
        dma_data_mem_bwaddr59_o  <= dma_data_mem_bwaddr59_i  ;             
        dma_data_mem_bwaddr60_o  <= dma_data_mem_bwaddr60_i  ;             
        dma_data_mem_bwaddr61_o  <= dma_data_mem_bwaddr61_i  ;             
        dma_data_mem_bwaddr62_o  <= dma_data_mem_bwaddr62_i  ;             
        dma_data_mem_bwaddr63_o  <= dma_data_mem_bwaddr63_i  ;     
        dma_data_mem_bwaddr96_o  <=  dma_data_mem_bwaddr96_i ;
        dma_data_mem_bwaddr97_o  <=  dma_data_mem_bwaddr97_i ;
        dma_data_mem_bwaddr98_o  <=  dma_data_mem_bwaddr98_i ;
        dma_data_mem_bwaddr99_o  <=  dma_data_mem_bwaddr99_i ;
        dma_data_mem_bwaddr100_o <=  dma_data_mem_bwaddr100_i;
        dma_data_mem_bwaddr101_o <=  dma_data_mem_bwaddr101_i;
        dma_data_mem_bwaddr102_o <=  dma_data_mem_bwaddr102_i;
        dma_data_mem_bwaddr103_o <=  dma_data_mem_bwaddr103_i;
        dma_data_mem_bwaddr104_o <=  dma_data_mem_bwaddr104_i;
        dma_data_mem_bwaddr105_o <=  dma_data_mem_bwaddr105_i;
        dma_data_mem_bwaddr106_o <=  dma_data_mem_bwaddr106_i;
        dma_data_mem_bwaddr107_o <=  dma_data_mem_bwaddr107_i;
        dma_data_mem_bwaddr108_o <=  dma_data_mem_bwaddr108_i;
        dma_data_mem_bwaddr109_o <=  dma_data_mem_bwaddr109_i;
        dma_data_mem_bwaddr110_o <=  dma_data_mem_bwaddr110_i;
        dma_data_mem_bwaddr111_o <=  dma_data_mem_bwaddr111_i;

        dma_data_mem_braddr80_o  <= dma_data_mem_braddr80_i   ;            
        dma_data_mem_braddr81_o  <= dma_data_mem_braddr81_i   ;            
        dma_data_mem_braddr82_o  <= dma_data_mem_braddr82_i   ;            
        dma_data_mem_braddr83_o  <= dma_data_mem_braddr83_i   ;            
        dma_data_mem_braddr84_o  <= dma_data_mem_braddr84_i   ;            
        dma_data_mem_braddr85_o  <= dma_data_mem_braddr85_i   ;            
        dma_data_mem_braddr86_o  <= dma_data_mem_braddr86_i   ;            
        dma_data_mem_braddr87_o  <= dma_data_mem_braddr87_i   ;            
        dma_data_mem_braddr88_o  <= dma_data_mem_braddr88_i   ;            
        dma_data_mem_braddr89_o  <= dma_data_mem_braddr89_i   ;            
        dma_data_mem_braddr90_o  <= dma_data_mem_braddr90_i   ;            
        dma_data_mem_braddr91_o  <= dma_data_mem_braddr91_i   ;            
        dma_data_mem_braddr92_o  <= dma_data_mem_braddr92_i   ;            
        dma_data_mem_braddr93_o  <= dma_data_mem_braddr93_i   ;            
        dma_data_mem_braddr94_o  <= dma_data_mem_braddr94_i   ;            
        dma_data_mem_braddr95_o  <= dma_data_mem_braddr95_i   ;            
        dma_data_mem_braddr96_o  <= dma_data_mem_braddr96_i   ;            
        dma_data_mem_braddr97_o  <= dma_data_mem_braddr97_i   ;            
        dma_data_mem_braddr98_o  <= dma_data_mem_braddr98_i   ;            
        dma_data_mem_braddr99_o  <= dma_data_mem_braddr99_i   ;            
        dma_data_mem_braddr100_o <= dma_data_mem_braddr100_i  ;            
        dma_data_mem_braddr101_o <= dma_data_mem_braddr101_i  ;            
        dma_data_mem_braddr102_o <= dma_data_mem_braddr102_i  ;            
        dma_data_mem_braddr103_o <= dma_data_mem_braddr103_i  ;            
        dma_data_mem_braddr104_o <= dma_data_mem_braddr104_i  ;            
        dma_data_mem_braddr105_o <= dma_data_mem_braddr105_i  ;            
        dma_data_mem_braddr106_o <= dma_data_mem_braddr106_i  ;            
        dma_data_mem_braddr107_o <= dma_data_mem_braddr107_i  ;            
        dma_data_mem_braddr108_o <= dma_data_mem_braddr108_i  ;            
        dma_data_mem_braddr109_o <= dma_data_mem_braddr109_i  ;            
        dma_data_mem_braddr110_o <= dma_data_mem_braddr110_i  ;            
        dma_data_mem_braddr111_o <= dma_data_mem_braddr111_i  ;         
 
        dma_data_mem_bwdata00_o  <= dma_data_mem_bwdata00_i  ;
        dma_data_mem_bwdata01_o  <= dma_data_mem_bwdata01_i  ;              
        dma_data_mem_bwdata02_o  <= dma_data_mem_bwdata02_i  ;              
        dma_data_mem_bwdata03_o  <= dma_data_mem_bwdata03_i  ;              
        dma_data_mem_bwdata04_o  <= dma_data_mem_bwdata04_i  ;              
        dma_data_mem_bwdata05_o  <= dma_data_mem_bwdata05_i  ;              
        dma_data_mem_bwdata06_o  <= dma_data_mem_bwdata06_i  ;              
        dma_data_mem_bwdata07_o  <= dma_data_mem_bwdata07_i  ;              
        dma_data_mem_bwdata08_o  <= dma_data_mem_bwdata08_i  ;              
        dma_data_mem_bwdata09_o  <= dma_data_mem_bwdata09_i  ;              
        dma_data_mem_bwdata10_o  <= dma_data_mem_bwdata10_i  ;              
        dma_data_mem_bwdata11_o  <= dma_data_mem_bwdata11_i  ;              
        dma_data_mem_bwdata12_o  <= dma_data_mem_bwdata12_i  ;              
        dma_data_mem_bwdata13_o  <= dma_data_mem_bwdata13_i  ;              
        dma_data_mem_bwdata14_o  <= dma_data_mem_bwdata14_i  ;              
        dma_data_mem_bwdata15_o  <= dma_data_mem_bwdata15_i  ;              
        dma_data_mem_bwdata16_o  <= dma_data_mem_bwdata16_i  ;              
        dma_data_mem_bwdata17_o  <= dma_data_mem_bwdata17_i  ;              
        dma_data_mem_bwdata18_o  <= dma_data_mem_bwdata18_i  ;              
        dma_data_mem_bwdata19_o  <= dma_data_mem_bwdata19_i  ;              
        dma_data_mem_bwdata20_o  <= dma_data_mem_bwdata20_i  ;              
        dma_data_mem_bwdata21_o  <= dma_data_mem_bwdata21_i  ;              
        dma_data_mem_bwdata22_o  <= dma_data_mem_bwdata22_i  ;              
        dma_data_mem_bwdata23_o  <= dma_data_mem_bwdata23_i  ;              
        dma_data_mem_bwdata24_o  <= dma_data_mem_bwdata24_i  ;              
        dma_data_mem_bwdata25_o  <= dma_data_mem_bwdata25_i  ;              
        dma_data_mem_bwdata26_o  <= dma_data_mem_bwdata26_i  ;              
        dma_data_mem_bwdata27_o  <= dma_data_mem_bwdata27_i  ;              
        dma_data_mem_bwdata28_o  <= dma_data_mem_bwdata28_i  ;              
        dma_data_mem_bwdata29_o  <= dma_data_mem_bwdata29_i  ;              
        dma_data_mem_bwdata30_o  <= dma_data_mem_bwdata30_i  ;              
        dma_data_mem_bwdata31_o  <= dma_data_mem_bwdata31_i  ;              
        dma_data_mem_bwdata32_o  <= dma_data_mem_bwdata32_i  ;              
        dma_data_mem_bwdata33_o  <= dma_data_mem_bwdata33_i  ;              
        dma_data_mem_bwdata34_o  <= dma_data_mem_bwdata34_i  ;              
        dma_data_mem_bwdata35_o  <= dma_data_mem_bwdata35_i  ;              
        dma_data_mem_bwdata36_o  <= dma_data_mem_bwdata36_i  ;              
        dma_data_mem_bwdata37_o  <= dma_data_mem_bwdata37_i  ;              
        dma_data_mem_bwdata38_o  <= dma_data_mem_bwdata38_i  ;              
        dma_data_mem_bwdata39_o  <= dma_data_mem_bwdata39_i  ;              
        dma_data_mem_bwdata40_o  <= dma_data_mem_bwdata40_i  ;              
        dma_data_mem_bwdata41_o  <= dma_data_mem_bwdata41_i  ;              
        dma_data_mem_bwdata42_o  <= dma_data_mem_bwdata42_i  ;              
        dma_data_mem_bwdata43_o  <= dma_data_mem_bwdata43_i  ;              
        dma_data_mem_bwdata44_o  <= dma_data_mem_bwdata44_i  ;              
        dma_data_mem_bwdata45_o  <= dma_data_mem_bwdata45_i  ;              
        dma_data_mem_bwdata46_o  <= dma_data_mem_bwdata46_i  ;              
        dma_data_mem_bwdata47_o  <= dma_data_mem_bwdata47_i  ;              
        dma_data_mem_bwdata48_o  <= dma_data_mem_bwdata48_i  ;              
        dma_data_mem_bwdata49_o  <= dma_data_mem_bwdata49_i  ;              
        dma_data_mem_bwdata50_o  <= dma_data_mem_bwdata50_i  ;              
        dma_data_mem_bwdata51_o  <= dma_data_mem_bwdata51_i  ;              
        dma_data_mem_bwdata52_o  <= dma_data_mem_bwdata52_i  ;              
        dma_data_mem_bwdata53_o  <= dma_data_mem_bwdata53_i  ;              
        dma_data_mem_bwdata54_o  <= dma_data_mem_bwdata54_i  ;              
        dma_data_mem_bwdata55_o  <= dma_data_mem_bwdata55_i  ;              
        dma_data_mem_bwdata56_o  <= dma_data_mem_bwdata56_i  ;              
        dma_data_mem_bwdata57_o  <= dma_data_mem_bwdata57_i  ;              
        dma_data_mem_bwdata58_o  <= dma_data_mem_bwdata58_i  ;              
        dma_data_mem_bwdata59_o  <= dma_data_mem_bwdata59_i  ;              
        dma_data_mem_bwdata60_o  <= dma_data_mem_bwdata60_i  ;              
        dma_data_mem_bwdata61_o  <= dma_data_mem_bwdata61_i  ;              
        dma_data_mem_bwdata62_o  <= dma_data_mem_bwdata62_i  ;              
        dma_data_mem_bwdata63_o  <= dma_data_mem_bwdata63_i  ;

        // dma_data_mem_brdata80  <= dma_data_mem_brdata80_i  ;            
        // dma_data_mem_brdata81  <= dma_data_mem_brdata81_i  ;            
        // dma_data_mem_brdata82  <= dma_data_mem_brdata82_i  ;            
        // dma_data_mem_brdata83  <= dma_data_mem_brdata83_i  ;            
        // dma_data_mem_brdata84  <= dma_data_mem_brdata84_i  ;            
        // dma_data_mem_brdata85  <= dma_data_mem_brdata85_i  ;            
        // dma_data_mem_brdata86  <= dma_data_mem_brdata86_i  ;            
        // dma_data_mem_brdata87  <= dma_data_mem_brdata87_i  ;            
        // dma_data_mem_brdata88  <= dma_data_mem_brdata88_i  ;            
        // dma_data_mem_brdata89  <= dma_data_mem_brdata89_i  ;            
        // dma_data_mem_brdata90  <= dma_data_mem_brdata90_i  ;            
        // dma_data_mem_brdata91  <= dma_data_mem_brdata91_i  ;            
        // dma_data_mem_brdata92  <= dma_data_mem_brdata92_i  ;            
        // dma_data_mem_brdata93  <= dma_data_mem_brdata93_i  ;            
        // dma_data_mem_brdata94  <= dma_data_mem_brdata94_i  ;            
        // dma_data_mem_brdata95  <= dma_data_mem_brdata95_i  ;            
        dma_data_mem_bwdata96_o  <= dma_data_mem_bwdata96_i  ;            
        dma_data_mem_bwdata97_o  <= dma_data_mem_bwdata97_i  ;            
        dma_data_mem_bwdata98_o  <= dma_data_mem_bwdata98_i  ;            
        dma_data_mem_bwdata99_o  <= dma_data_mem_bwdata99_i  ;            
        dma_data_mem_bwdata100_o <= dma_data_mem_bwdata100_i ;            
        dma_data_mem_bwdata101_o <= dma_data_mem_bwdata101_i ;            
        dma_data_mem_bwdata102_o <= dma_data_mem_bwdata102_i ;            
        dma_data_mem_bwdata103_o <= dma_data_mem_bwdata103_i ;            
        dma_data_mem_bwdata104_o <= dma_data_mem_bwdata104_i ;            
        dma_data_mem_bwdata105_o <= dma_data_mem_bwdata105_i ;            
        dma_data_mem_bwdata106_o <= dma_data_mem_bwdata106_i ;            
        dma_data_mem_bwdata107_o <= dma_data_mem_bwdata107_i ;            
        dma_data_mem_bwdata108_o <= dma_data_mem_bwdata108_i ;            
        dma_data_mem_bwdata109_o <= dma_data_mem_bwdata109_i ;            
        dma_data_mem_bwdata110_o <= dma_data_mem_bwdata110_i ;            
        dma_data_mem_bwdata111_o <= dma_data_mem_bwdata111_i ; 
    end
end


//***********************************  SEQUENTIAL LOGIC    END **************************************************//

// ************************************************************** //

endmodule
