# Predictive Maintenance Analysis
# AI4I 2020 Dataset

# Load the dataset
data <- read.csv("data/ai4i2020.csv")

# Check the dataset dimensions
dim(data)

# View the column names
names(data)

# Display the first six rows
head(data)
# Check dataset structure
str(maintenance_data)

# Statistical summary
summary(maintenance_data)
# Check missing values in each column
colSums(is.na(maintenance_data))

# Check duplicated rows
sum(duplicated(maintenance_data))

# Check dataset dimensions
dim(maintenance_data)
