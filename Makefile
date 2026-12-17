CC      = gcc
CFLAGS  = -shared -fPIC -O2 -Wall -Wextra -Werror -Ifirmware/hal -Ifirmware/app
SRC     = $(wildcard firmware/app/*.c) firmware/hal_sim/hal_sim.c

.PHONY: sil test clean

sil: build/libregul.so

build/libregul.so: $(SRC)
	mkdir -p build
	$(CC) $(CFLAGS) $(SRC) -o $@

test: sil
	pytest --junitxml=build/results.xml

clean:
	rm -rf build
