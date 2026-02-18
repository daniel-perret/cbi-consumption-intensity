## exploring initial FireSev data to see if we can back out scorch height and duff/substrate consumption

firesev <- read.csv("data/RDS-2013-0017_Data/Data/FIRESEV_Dataset_All_variables.csv",
                    stringsAsFactors = F, header = T, skip=1)

names(firesev)
View(firesev)

## exploring data from Saberi et al. 2022 to see what they got in there

sab.dat <- read.csv("data/Saberi_et_al_2022_IJWF-v.1.1/Harvey-Lab-UW-Saberi_et_al_2022_IJWF-71ace69/fieldmeasures_IPNW.csv",
                    stringsAsFactors = F, header = T)

sab.dat %>% 
  na.omit() %>% 
  filter(prop_meancharht>0) %>% 
  mutate(meancharht = prop_meancharht*treeheight_mean,
         #fireID = gsub("\\d", "", PlotID),
         fireID = substr(PlotID,1,4)) %>% 
  ggplot(.,
         aes(x = round(meancharht,0),
             y = prop_surfcharmean)) + 
  geom_point(#aes(col = fireID),
             pch = 19,
             alpha = 0.8,
             size = 2) +
  #geom_smooth(method = "lm", formula = y~splines::ns(x,3))+
  labs(x = "Mean char height (m)",
       y = "Mean surface char (prop)") +
  lims(y = c(0,1))+
  #facet_wrap(facets = ~fireID, scales = "free_x") +
  theme(axis.text.x = element_text(angle = 45, hjust=1))
