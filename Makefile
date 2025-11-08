DOCKER ?= docker

all: gnome-config.stamp old-pkgconfig.stamp spdxtool.stamp
gnome-config.stamp: Dockerfile.gnome-config
	@${DOCKER} build -f Dockerfile.gnome-config -t gnome-config .
	@touch $@

old-pkgconfig.stamp: Dockerfile.old-pkgconfig
	@${DOCKER} build -f Dockerfile.old-pkgconfig -t old-pkgconfig .
	@touch $@

spdxtool.stamp: Dockerfile.spdxtool
	@${DOCKER} build -f Dockerfile.spdxtool -t spdxtool .
	@touch $@

.PHONY: run-gnome-config run-old-pkgconfig
run-gnome-config: gnome-config.stamp
	@${DOCKER} run --rm -it gnome-config

run-old-pkgconfig: old-pkgconfig.stamp
	@${DOCKER} run --rm -it old-pkgconfig

run-spdxtool: spdxtool.stamp
	@${DOCKER} run --rm -it spdxtool

.PHONY: clean
clean:
	rm -rf *.stamp
