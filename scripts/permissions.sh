#!/bin/bash
base="$HOME/os-lab"
testdir="$base/perm_test"

if [ -d "$testdir" ]; then
    echo "Test directory already exists: $testdir"
else
    mkdir -p "$testdir"
    echo "Test directory created: $testdir"
fi

testfile="$testdir/test.txt"
if [ ! -f "$testfile" ]; then
    echo "permission test" > "$testfile"
fi


echo " Current permissions "
ls -l "$testfile"

echo " chmod 640 (owner rw, group r, others none) "
chmod 640 "$testfile"
ls -l "$testfile"

echo " chmod 755 (owner rwx, group rx, others rx) "
chmod 755 "$testfile"
ls -l "$testfile"

echo " chmod go-rx (remove read/execute from group and others) "
chmod go-rx "$testfile"
ls -l "$testfile"

echo " Directory permissions "
ls -ld "$testdir"
chmod 000 "$testdir"
ls -ld "$testdir"
ls "$testdir"
chmod 755 "$testdir"
ls -ld "$testdir"


echo "--- User and group information ---"
echo "Current user: $(whoami)"
id
echo "Groups: $(groups)"
grep "^$USER:" /etc/passwd


echo " User/group administration (test user only) "
if getent group testgroup > /dev/null; then
    echo "Group testgroup already exists"
else
    sudo groupadd testgroup && echo "Group testgroup created"
fi

if id testuser > /dev/null 2>&1; then
    echo "User testuser already exists"
else
    sudo useradd -m testuser && echo "User testuser created"
fi

sudo usermod -aG testgroup testuser
id testuser

echo " Cleanup test user and group "
if id testuser > /dev/null 2>&1; then
    sudo userdel -r testuser && echo "User testuser deleted"
fi
if getent group testgroup > /dev/null; then
    sudo groupdel testgroup && echo "Group testgroup deleted"
fi

echo " Permission explanation "
echo "Format: [type][owner][group][others], for example -rwxr-x---"
echo "r (4) = read    : file -> view content | directory -> list names"
echo "w (2) = write   : file -> modify       | directory -> create/delete files"
echo "x (1) = execute : file -> run it       | directory -> enter it (cd)"
echo "Example: 754 = owner rwx (7), group r-x (5), others r-- (4)"
