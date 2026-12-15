.PHONY: all freebsd clean

all: freebsd

freebsd:
	./scripts/build.sh

clean:
	rm -f freebsd/*.png
