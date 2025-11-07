DOCKER ?= docker

all: gnome-config.stamp old-pkgconfig.stamp
gnome-config.stamp: Dockerfile.gnome-config
	@${DOCKER} build -f Dockerfile.gnome-config -t gnome-config .
	@touch $@

old-pkgconfig.stamp: Dockerfile.old-pkgconfig
	@${DOCKER} build -f Dockerfile.old-pkgconfig -t old-pkgconfig .
	@touch $@

.PHONY: run-gnome-config run-old-pkgconfig
run-gnome-config: gnome-config.stamp
	@${DOCKER} run --rm -it gnome-config

run-old-pkgconfig: old-pkgconfig.stamp
	@${DOCKER} run --rm -it old-pkgconfig

.PHONY: clean
clean:
	rm -rf *.stamp
