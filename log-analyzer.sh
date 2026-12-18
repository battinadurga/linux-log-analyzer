

LOG_FILE="logs/application.log"
REPORT_FILE="reports/analysis-report.txt"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found!"
    exit 1
fi

ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
WARNING_COUNT=$(grep -c "WARNING" "$LOG_FILE")
INFO_COUNT=$(grep -c "INFO" "$LOG_FILE")

{
    echo "Linux Log Analyzer Report"
    echo "------------------------"
    echo "Date: $(date)"
    echo "Total Errors: $ERROR_COUNT"
    echo "Total Warnings: $WARNING_COUNT"
    echo "Total Info: $INFO_COUNT"
} > "$REPORT_FILE"

echo "Analysis completed successfully!"
echo "Report saved: $REPORT_FILE"
