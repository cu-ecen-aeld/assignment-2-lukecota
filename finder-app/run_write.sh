#! /bin/bash

TEST_DIR="test_dir"

if [ -d "$TEST_DIR" ]
then
    rm -rf "$TEST_DIR"
fi

make writer
./writer "$TEST_DIR/dir_test/file_name.txt" asdfasdfa
