
students <- c("Rachit", "Rajat", "Sufiyan", "Sakshi", "Sneha")

# Attendance (days present out of total days)
attendance <- c(22, 18, 15, 25, 20)

# Total working days
total_days <- 25

# Calculate percentage
percentage <- (attendance / total_days) * 100

# Classification
status <- ifelse(percentage >= 75, "Regular", "Defaulter")

# Create Data Frame
attendance_data <- data.frame(
  Name = students,
  Days_Present = attendance,
  Percentage = percentage,
  Status = status
)

# Display Data
print("Student Attendance Report:")
print(attendance_data)

# Summary
cat("\n--- Summary ---\n")
cat("Average Attendance:", mean(percentage), "\n")
cat("Total Regular Students:", sum(status == "Regular"), "\n")
cat("Total Defaulters:", sum(status == "Defaulter"), "\n")

# Visualization
barplot(percentage,
        names.arg = students,
        col = "lightblue",
        main = "Student Attendance %",
        ylab = "Percentage")