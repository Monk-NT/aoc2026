randomize-build: 
        rm randomizer/randomizer
        gcc --optimize randomizer/randomizer.c -o randomizer/randomizer

randomize: randomize-build
        touch README.md
        ./randomizer/randomizer >> README.md
