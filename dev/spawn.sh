echo "spawn: check for venv"
if [[ "$VIRTUAL_ENV" == "" ]];then
	echo "not in venv"
	exit 1
fi


echo "spawn: copying index.rst"
cp index/index.original.rst index/index.rst

echo "spawn: making index under posts"
python3 tools/rst_index.py blogposts/*.rst >> index/index.rst

echo "spawn: adding footer"
cat index/index.footer.rst >> index/index.rst

echo "spawn: converting index.rst to index.html"
./tools/convert.sh index/index.rst templates/index.head ../index.html

echo "spawn: converting blogposts.rst to blogposts.html"
for filename in blogposts/*; do
	extract=${filename%.rst*}
	extract=${extract#*blogposts/}
	./tools/convert.sh ${filename} templates/blogposts.head ../blogposts/${extract}.html	
done
echo "spawn: done"
