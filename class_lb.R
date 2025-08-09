dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")


#import csv file 
data<- read.csv(file.choose())
str(data)

data$patient_id_factor <- as.factor(data$patient_id)
str(data)


#age is fine. converting gender. 

data$gender_fac <- as.factor(data$gender)
str(data)

data$gender_num <- ifelse(data$gender_fac == "Female",1 ,0)
str(data)

#next is diagnosis

data$diagnosis_fac <- as.factor(data$diagnosis)
str(data)
#bmi doesnt need to be changed
#for smoker 
data$smoker_fac <- as.factor(data$smoker)

str(data)
#now the binary format 

data$smoker_binary <- ifelse(data$smoker_fac == "Yes",1, 0)
str(data)

write.csv(data, file = "clean_data/patient_info_clean.csv", row.names = FALSE)


