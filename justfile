randomize-build: 
        rm randomizer/randomizer
        gcc --optimize randomizer/randomizer.c -o randomizer/randomizer

randomize: randomize-build
        touch README.md
        ./randomizer/randomizer >> README.md

day01-build:
        odin build day01

day01-run: 
        odin run day01 -- day01/input

day01: day01-run
