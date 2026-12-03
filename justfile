randomize-build: 
        gcc --optimize randomizer/randomizer.c -o randomizer/randomizer

randomize: randomize-build
        touch README.md
        ./randomizer/randomizer >> README.md

randomize-clean:
        rm -f randomizer/randomizer

day01-clean:
        rm -f day01.bin

day01-build:
        odin build day01

day01-run: 
        odin run day01 -- day01/input

day01: day01-run

day02-build:
        (cd day02 && cabal build day02)

day02-clean:
        (cd day02 && cabal clean)

day02-run:
        (cd day02 && cabal run day02 -- input)

day02: day02-run


clean: randomize-clean day01-clean day02-clean

build-all: randomize-build day01-build day02-build
