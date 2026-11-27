#/usr/bin/env sh
set +e
set -x

git remote add "libdparse" "https://github.com/dlang-community/libdparse.git"
git remote add "libddoc"  "https://github.com/dlang-community/libddoc.git"
git remote add "dcd"       "https://github.com/dlang-community/DCD.git"
git remote add "dfmt"      "https://github.com/dlang-community/dfmt.git"
git remote add "dscanner"  "https://github.com/dlang-community/D-Scanner.git"
git fetch --no-tags "libdparse"
git fetch --no-tags "libddoc"
git fetch --no-tags "dcd"
git fetch --no-tags "dfmt"
git fetch --no-tags "dscanner"
