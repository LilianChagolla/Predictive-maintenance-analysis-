clean_data <- maintenance_data

names(clean_data) <- c(
  "udi",
  "product_id",
  "type",
  "air_temperature",
  "process_temperature",
  "rotational_speed",
  "torque",
  "tool_wear",
  "machine_failure",
  "twf",
  "hdf",
  "pwf",
  "osf",
  "rnf"
)
# Verify column names
names(clean_data)

# Display the first six rows
head(clean_data)

# Review the cleaned data structure
str(clean_data)

# Count machines with and without failure
table(clean_data$machine_failure)
# Calculate failure percentages
failure_percentage <- prop.table(
  table(clean_data$machine_failure)
) * 100

failure_percentage
# Calculate failure rate by product type
failure_by_type <- prop.table(
  table(clean_data$type, clean_data$machine_failure),
  margin = 1
) * 100

# Display failure percentages
failure_by_type
# Compare average tool wear by machine failure status
average_wear <- aggregate(
  tool_wear ~ machine_failure,
  data = clean_data,
  FUN = mean
)

average_wear

# Compare average torque by machine failure status
average_torque <- aggregate(
  torque ~ machine_failure,
  data = clean_data,
  FUN = mean
)

average_torque
# Compare average rotational speed by machine failure status
average_speed <- aggregate(
  rotational_speed ~ machine_failure,
  data = clean_data,
  FUN = mean
)

average_speed
# Load ggplot2
library(ggplot2)

# Calculate failure rate by product type
failure_rate <- aggregate(
  machine_failure ~ type,
  data = clean_data,
  FUN = mean
)

failure_rate$machine_failure <- failure_rate$machine_failure * 100

# Create the chart
ggplot(failure_rate, aes(x = type, y = machine_failure)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Machine Failure Rate by Product Type",
    x = "Product Type",
    y = "Failure Rate (%)"
  ) +
  theme_minimal()

