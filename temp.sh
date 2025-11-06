#IFS="\n"
for LINE in $(cat srcs2.txt):
do
	cat $LINE
done
#unset IFS
