#!/bin/bash

echo "Directories in the collection:"
find case -type d
echo ""
echo "Size of the collection:"
find case -type f | wc -l
ls case/logs
echo ""
echo "Log Files"
du -sh case
echo "Done."
