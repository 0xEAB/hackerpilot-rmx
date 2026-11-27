#/usr/bin/env sh
set -ex

git pull -s subtree "libdparse" "master"
git pull -s subtree "dcd" "master"
git pull -s subtree "dfmt" "master"
git pull -s subtree "dscanner" "master"

mkdir ".tmp-v"
git clone "https://github.com/dlang-community/DCD.git"       ".tmp-v/dcd"
git clone "https://github.com/dlang-community/dfmt.git"      ".tmp-v/dfmt"
git clone "https://github.com/dlang-community/D-Scanner.git" ".tmp-v/dscanner"
git -C ".tmp-v/dcd"       describe --tags > "src/dcd/version.txt"
git -C ".tmp-v/dfmt"      describe --tags > "src/dfmt/version.txt"
git -C ".tmp-v/dscanner"  describe --tags > "src/dscanner/version.txt"
rm -rf ".tmp-v"
