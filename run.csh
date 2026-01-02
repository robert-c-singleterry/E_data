#!/bin/csh
#
echo "********************  Running test for gcr00.m"
echo
fpm test  -- build/dependencies/sato_coeff_data/ Data/gcr00.m Data/male.dat Data/female.dat >& gcr00.log
foreach file ( `ls -1 Out/gcr00` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/gcr00/$file
    echo "End Differences"
    rm $file
    echo
end
#
#exit
#
echo "********************  Running test for gcr.m"
echo
fpm test  -- build/dependencies/sato_coeff_data/ Data/gcr.m   Data/male.dat Data/female.dat >& gcr.log
foreach file ( `ls -1 Out/gcr` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/gcr/$file
    echo "End Differences"
    rm $file
    echo
end
#
#exit
#
echo "********************  Running test for spe.m"
echo
fpm test  -- build/dependencies/sato_coeff_data/ Data/spe.m   Data/male.dat Data/female.dat >& spe.log
foreach file ( `ls -1 Out/spe` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/spe/$file
    echo "End Differences"
    rm $file
    echo
end
#
