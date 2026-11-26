
#!/bin/bash

while true
do
    echo "================================"
    echo "   FILE AND DIRECTORY COMMANDS"
    echo "================================"
    echo "1. Create a File"
    echo "2. Display File Content"
    echo "3. Copy a File"
    echo "4. Move a File"
    echo "5. Rename a File"
    echo "6. Delete a File"
    echo "7. Create a Directory"
    echo "8. List Files and Directories"
    echo "9. Remove a Directory"
    echo "10. Display Current Directory"
    echo "11. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter filename: " file
            touch "$file"
            echo "File created successfully."
            ;;

        2)
            read -p "Enter filename: " file
            if [ -f "$file" ]; then
                cat "$file"
            else
                echo "File does not exist."
            fi
            ;;

        3)
            read -p "Enter source file: " source
            read -p "Enter destination: " dest
            cp "$source" "$dest"
            echo "File copied successfully."
            ;;

        4)
            read -p "Enter source file: " source
            read -p "Enter destination: " dest
            mv "$source" "$dest"
            echo "File moved successfully."
            ;;

        5)
            read -p "Enter old filename: " old
            read -p "Enter new filename: " new
            mv "$old" "$new"
            echo "File renamed successfully."
            ;;

        6)
            read -p "Enter filename to delete: " file
            rm "$file"
            echo "File deleted successfully."
            ;;

        7)
            read -p "Enter directory name: " dir
            mkdir -p "$dir"
            echo "Directory created successfully."
            ;;

        8)
            echo "Files and Directories:"
            ls -la
            ;;

        9)
            read -p "Enter directory name: " dir
            rmdir "$dir"
            echo "Directory removed successfully (if empty)."
            ;;

        10)
            echo "Current Directory:"
            pwd
            ;;

        11)
            echo "Exiting program..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac

    echo ""
done
