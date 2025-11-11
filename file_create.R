library(haven)
library(expss)

mydir = 'C:/Users/jeanmico/projects/misc/Junenette_NHANES/'
datadir = paste0(mydir, 'data/')

myfiles = list.files(datadir, full.names = TRUE)

fulldata <- lapply(myfiles, read_xpt)  # read all these files

testdata = reduce(fulldata, inner_join)  # join into giant data frame
smalldata = testdata %>% select(SEQN, RIAGENDR, RIDAGEYR, RIDAGEMN, RIDRETH1, RIDRETH3,
                                DMQMILIZ, DMDBORN4, DMDCITZN, DMDEDUC2, DMDEDUC3,
                                DMDMARTL, DMDHHSIZ, WTINT2YR, INDHHIN2, INDFMPIR, # demo
                                URXUMA, URDUMALC, URXUMS, URXUCR, URDUCRLC, URXCRS, URDACT,  # albumin, creatinine
                                ALQ130, ALQ151,  # alq
                                LBXSCA, LBXSCH, LBXSCK, LBXSGL, LBXSIR,
                                LBXSKSI, LBXSNASI, LBXSTP, LBXSTR, LBXSUA,  # biopro
                                LBXBCR, LBDBCRLC, LBXBCO, LBDBCOLC,  # crco
                                DSDCOUNT, DSQTKCAL, DSQTPROT, DSQTCARB, DSQTSUGR,
                                DSQTSUGR, DSQTFIBE, DSQTTFAT, DSQTCHOL, DSQTVB1, DSQTVB2,
                                DSQTVB6, DSQTVB12, DSQTNIAC, DSQTFA, DSQTCHL, DSQTFDFE, 
                                DSQTVC, DSQTVK, DSQTVD, DSQTCALC, DSQTPHOS, DSQTMAGN, 
                                DSQTIRON, DSQTZINC, 
                                DSQTIRON, DSQTZINC, DSQTCOPP, DSQTSODI, DSQTPOTA, 
                                DSQTSELE, DSQTCAFF,DSQTIODI,  # dsq dietary
                                HUQ010, HUQ030, HUQ061, HUQ090,  # huq healthcare util
                                OCD150, OCQ260,  # ocq occupational
                                WTSH2YR, LBXBPB, LBDBPBLC, LBXBCD, LBDBCDLC, 
                                LBXTHG, LBDTHGLC, LBXBSE, LBDBSELC, 
                                LBXBMN, LBDBMNLC,  #pdbc  lead selenium
                                SEQN, SMQ020, SMQ040, SMD650,  # smq smoking
                                WTSA2YR, URXUAS, URDUASLC,   # uas arsenic
                                URXUHG, URDUHGLC,  #UHG  mercury
                                URXUBA, URDUBALC, URXUCD, URDUCDLC, 
                                URXUCO, URDUCOLC, URXUCS, URDUCSLC,
                                URXUMO, URDUMOLC, URXUMN, URDUMNLC,
                                URXUPB, URDUPBLC, URXUSB, URDUSBLC, 
                                URXUSN, URDUSNLC, URXUSR, URDUSRLC,
                                URXUTL, URDUTLLC, URXUTU, URDUTULC,
                                URXUUR, URDUURLC)

mydict = create_dictionary(smalldata)
mydict = mydict %>% select(-c(value, meta))
write.csv(mydict, file = paste0(mydir, 'NHANES_data_dictionary_mini.csv'), row.names = F)

write.csv(smalldata, file = paste0(mydir, 'NHANES_dataset.csv'), row.names = F)


