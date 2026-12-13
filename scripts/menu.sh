
#!/bin/bash
base="$HOME/os-lab"
scripts_dir="$HOME/os-project/scripts"


run_script() {
    local script="$scripts_dir/$1"
    if [ ! -f "$script" ]; then
        echo "Error: script not found: $script"
        return 1
    fi
    bash "$script"
    if [ $? -eq 0 ]; then
        echo "[OK] $1 finished successfully"
    else
        echo "[FAILED] $1 returned an error"
        return 1
    fi
}

delete_test_file() {
    read -r -p "File name to delete (inside $base/docs): " name
    if [ -z "$name" ] || [[ "$name" == */* ]]; then
        echo "Invalid name: must not be empty or contain /"
        return 1
    fi
    local target="${base:?}/docs/$name"
    if [ ! -f "$target" ]; then
        echo "File not found: $target"
        return 1
    fi
    read -r -p "Type yes to delete $target: " answer
    if [ "$answer" = "yes" ]; then
        rm "$target" && echo "Deleted: $target"
    else
        echo "Cancelled, nothing deleted"
    fi
}


if [ $# -gt 0 ]; then
    case "$1" in
        files)       run_script "files.sh" ;;
        search)      run_script "search.sh" ;;
        permissions) run_script "permissions.sh" ;;
        sysinfo)     run_script "sysinfo.sh" ;;
        backup)      run_script "backup.sh" ;;
        *) echo "Usage: $0 {files|search|permissions|sysinfo|backup}"; exit 1 ;;
    esac
    exit $?
fi

while true; do
    echo ""
    echo "===== OS Project Menu ====="
    echo "1) File management    (files.sh)"
    echo "2) Search and text    (search.sh)"
    echo "3) Permissions        (permissions.sh)"
    echo "4) System information (sysinfo.sh)"
    echo "5) Backup             (backup.sh)"
    echo "6) Delete a test file"
    echo "0) Exit"
    read -r -p "Choose an option: " choice

    case "$choice" in
        1) run_script "files.sh" ;;
        2) run_script "search.sh" ;;
        3) run_script "permissions.sh" ;;
        4) run_script "sysinfo.sh" ;;
        5) run_script "backup.sh" ;;
        6) delete_test_file ;;
        0) echo "Goodbye"; exit 0 ;;
        *) echo "Invalid choice: '$choice'. Please enter a number from 0 to 5." ;;
    esac
done


