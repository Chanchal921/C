
#!/bin/bash

while true
do
    echo "================================"
    echo "       DISK SPACE MONITOR"
    echo "================================"
    echo "1. Display Total Disk Space"
    echo "2. Display Used Disk Space"
    echo "3. Display Available Disk Space"
    echo "4. Display Disk Usage Percentage"
    echo "5. Display Complete Disk Usage"
    echo "6. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in
        1)
            echo "Total Disk Space:"
            df -h --output=size,target
            ;;
        2)
            echo "Used Disk Space:"
            df -h --output=used,target
            ;;
        3)
            echo "Available Disk Space:"
            df -h --output=avail,target
            ;;
        4)
            echo "Disk Usage Percentage:"
            df -h --output=pcent,target
            ;;
        5)
            echo "Complete Disk Space Usage:"
            df -h --output=source,size,used,avail,pcent,target
            ;;
        6)
            echo "Exiting program..."
            exit 0
            ;;
        *)
            echo "Invalid choice! Please enter a number between 1 and 6."
            ;;
    esac

    echo ""
done


chmod +x disk_usage.sh
run==>./disk_usage.sh
