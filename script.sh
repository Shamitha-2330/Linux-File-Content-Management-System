ch=0
while [ $ch -lt 24 ]
do
echo "1.Display the files based on pattern"
echo "2.Reverse the file content by word"
echo "3.Reverse the file content by character"
echo "4.Count the lines in the file"
echo "5. count the words in the file"
echo "6.count the characters in the file"
echo "7.Count the special characters in the file"
echo "8.Retrieve particular field from file"
echo "9.Retrieve particular record from file"
echo "10.Display line from file where pattern is present without case sensitivity"
echo "11.Display line from file where pattern is present with case sensitivity"
echo "12.Count the number lines in which specific word is present without case sensitivity"
echo "13.Count the number lines in which specific word is present with case sensitivity"
echo "14.Display the content of the file with partial matching"
echo "15.Display the line number where word is present without case sensitivity"
echo "16.Display the line number where word is present with case sensitivity"
echo "17.Display the lines except the line where specified word is present without case sensitivity"
echo "18.Display the lines except the line where specified word is present with case sensitivity"
echo "19.Display matching line that starts with specific word"
echo "20.Display matching line that starts with specific word"
echo "21.Display the content of a file"
echo "22.Display the first lines of files"
echo "23.Display the last lines of files"
echo "24.exit"
echo "enter your choice"
read ch
case $ch in 
1)echo "Enter the pattern to retrieve the filename"
read w
echo "The file in which $w is present:"
grep -l $w *
echo '\n'
;;
2)echo "Enter the file name you want to reverse by word"
read f
echo "Reversed content of the file by word is"
tac "$f"
echo '\n'
;;
3)echo "Enter the file name you want to reverse by character"
read f
echo "Reversed content of the file by character is"
rev "$f"
echo '\n'
;;
4)echo "Enter the filename from which number of lines should be counted"
read r
a=`wc -l < $r`
echo "Number of lines in the file $r is $a"
echo '\n'
;;
5)echo "Enter the filename from which number of words should be counted"
read r
a=`wc -w < $r` 
echo "Number of words in the file $r is $a"
echo '\n'
;;
6)echo "Enter the filename from which number of characters should be counted"
read r
e=`wc -m < $r`
echo "Number of characters in the file $r is $e"
echo '\n'
;;
7)echo "Enter filename from which number of special characters should be counted"
read f
special_char_count=$(grep -o '[^a-zA-Z0-9\" "]' "$f" | wc -l)
echo "Number of special characters in $f: $special_char_count"
echo '\n'
;;
8)echo "Enter filename from which you want to retrieve field"
read f
echo "Enter the field you want to retrieve:"
echo "1.Student id"
echo "2.Name"
echo "3.Course"
echo "4.city"
echo "5.Marks"
read r
echo "The field of $r is"
cut -f $r $f
echo '\n'
;; 
9)echo "Enter filename from which you want to retrieve record"
read f1
echo "Enter the name or id which you want to retrieve"
read r1
echo "The record of $r1 is"
grep -i -w $r1 $f1
echo '\n'
;;
10)echo "Enter filename from which pattern should be retrieved"
read f
echo "enter pattern"
read p
echo "lines with $p without case sensitivity:"
grep -i -w $p $f
echo '\n'
;;
11)echo "Enter filename"
read f
echo "Enter the pattern you want retrieve"
read p
echo "lines with $p with case sensitivity:"
grep -w $p $f
echo '\n'
;;
12)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Number of lines containing $p without case sensitivity:"
grep -i -c $p $f
echo '\n'
;;
13)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Number of lines containing $p with case sensitivity:"
grep -c $p $f
echo '\n'
;;
14)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Lines with partial matching of $p:"
grep $p $f
echo $a
echo '\n'
;;
15)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Line number where $p is present without case sensitivity:"
grep -n -i $p $f
echo '\n'
;;
16)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Line number where $p is present with case sensitivity is present:"
grep -n $p $f
echo '\n'
;;
17)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Lines without $p without case sensitivity:"
grep -i -v $p $f
echo '\n'
;;
18)echo "Enter filename"
read f
echo "Enter the pattern"
read p
echo "Lines without $p with case sensitivity:"
grep -v $p $f
echo '\n'
;;
19)echo "Enter the filename from which line that starts with specific word"
read f
echo "Enter the word from which the line should start"
read w
echo "The line starting with $w:"
grep "^$w" $f
echo '\n'
;;
20)echo "Enter the filename from which line that ends with specific word"
read f
echo "Enter the word from which the line should end"
read w
echo "The line starting with $w:"
grep "$w$" $f
echo '\n'
;;
21)echo "Enter the file whose content should be displayed"
read r
echo "content of the file:"
cat $r
echo '\n'
;;
22)echo "Enter the file whose first lines should be displayed"
read r
echo "Enter number of lines"
read l
echo "content of first $l lines:"
head -$l $r
echo '\n'
;;
23)echo "Enter the file whose last lines should be displayed"
read r
echo "Enter number of lines"
read l
echo "content of last $l lines:"
tail -$l $r
echo '\n'
;;
24)exit
;;
esac
done
