#!/bin/bash

Open()  { exec {fd}<>/dev/tcp/localhost/$(<port) ; }
Close() { exec {fd}<&- ; }

Open
echo single >&$fd
while IFS= read line ; do
    echo echo $line >&$fd
    IFS= read -u $fd line
    echo $line
done
echo quit >&$fd
Close

exit
Open
echo exit >&$fd
Close
