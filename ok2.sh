
#!/bin/bash

while true
do
    echo "================================"
    echo "     FILE PERMISSION MANAGER"
    echo "================================"
    echo "1. Check File Permissions"
    echo "2. Change File Permissions"
    echo "3. Check File Ownership"
    echo "4. Change File Ownership"
    echo "5. Check Read Permission"
    echo "6. Check Write Permission"
    echo "7. Check Execute Permission"
    echo "8. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter file/directory name: " file
            if [ -e "$file" ]; then
                ls -l "$file"
            else
                echo "File or directory does not exist."
            fi
            ;;

        2)
            read -p "Enter file/directory name: " file
            if [ -e "$file" ]; then
                read -p "Enter permission (e.g. 755, 644): " perm
                chmod "$perm" "$file"
                echo "Permissions changed successfully."
            else
                echo "File or directory does not exist."
            fi
            ;;

        3)
            read -p "Enter file/directory name: " file
            if [ -e "$file" ]; then
                stat -c "Owner: %U | Group: %G" "$file"
            else
                echo "File or directory does not exist."
            fi
            ;;

        4)
            read -p "Enter file/directory name: " file
            read -p "Enter new owner: " owner
            if [ -e "$file" ]; then
                sudo chown "$owner" "$file"
                echo "Ownership changed successfully."
            else
                echo "File or directory does not exist."
            fi
            ;;

        5)
            read -p "Enter file/directory name: " file
            if [ -r "$file" ]; then
                echo "Read permission is available."
            else
                echo "Read permission is not available."
            fi
            ;;

        6)
            read -p "Enter file/directory name: " file
            if [ -w "$file" ]; then
                echo "Write permission is available."
            else
                echo "Write permission is not available."
            fi
            ;;

        7)
            read -p "Enter file/directory name: " file
            if [ -x "$file" ]; then
                echo "Execute permission is available."
            else
                echo "Execute permission is not available."
            fi
            ;;

        8)
            echo "Exiting program..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac

    echo ""
done
