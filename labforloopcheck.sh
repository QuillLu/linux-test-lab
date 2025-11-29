#!/user/bin/bash

#1.移動到target目錄
cd target

#2.執行answer.sh 失敗中斷script離開 
./answer.sh 

if [ $? -eq 0 ]; then
	echo 'Srcipt run successfully'
else
	echo "Can't execute answer.sh"
	return 0
fi

#3.確認是否有ABCDEF六個txt檔案

file=$(ls)

targets=("A.txt" "B.txt" "C.txt" "D.txt" "E.txt" "F.txt")

for i in  "${targets[@]}"; do
	if
