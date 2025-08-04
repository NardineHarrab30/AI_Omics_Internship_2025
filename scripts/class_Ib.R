#creating folders 
dir.create("raw_data", showWarnings = FALSE)
dir.create("clean_data", showWarnings = FALSE)
dir.create("scripts", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)
dir.create("plots", showWarnings = FALSE)

#loading raw data
patient_info <- read.csv("raw_data/patient_info.csv", stringsAsFactors = FALSE)

#inspecting dataset
str(patient_info)
summary(patient_info)

#converting data types
patient_info$age <- as.numeric(patient_info$age)
patient_info$gender <- as.factor(patient_info$gender)
patient_info$diagnosis <- as.factor((patient_info$diagnosis))
patient_info$bmi <- as.numeric((patient_info$bmi))
patient_info$smoker <- as.factor(patient_info$smoker)

#creating binary smoking var
patient_info$smoking_binary <- ifelse(patient_info$smoker == "Yes", 1, 0)
patient_info$smoking_binary <- as.factor(patient_info$smoking_binary)

#saving cleaned data
write.csv(patient_info, "clean_data/patient_info_clean.csv", row.names = FALSE)
