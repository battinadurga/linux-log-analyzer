

echo "Starting Linux Log Monitoring..."

./log-analyzer.sh

echo "Generating Error Report..."

grep "ERROR" logs/application.log > reports/error-report.txt

echo "Generating Warning Report..."

grep "WARNING" logs/application.log > reports/warning-report.txt

echo "Monitoring completed successfully!"
