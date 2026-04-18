# Ubuntu 22.04 Demo Container

## Quick Start (Prebuilt Image)

Build image from repo root:
```bash
docker build -f docker/Dockerfile -t lorelei-demo .
```

Run container:
```bash
docker run --rm -it --name lorelei-try-patch lorelei-demo
```

Now you are already in the container as `user`, and these are pre-configured:
- `REPOS_DIR=/home/user/repos`
- `INSTALL_DIR=/home/user/install`
- build artifacts under `$INSTALL_DIR`

You can directly run:
```bash
# Test minizip
tar -cvf archive.tar /usr/bin

# Run native
time minizip -8 -o archive.tar.zip archive.tar

# Run full-emulation
time $INSTALL_DIR/qemu/bin/qemu-x86_64 \
    /usr/bin/minizip -8 -o archive.tar.zip archive.tar

# Run lorelei
time docker/scripts/qemu-lorelei.sh \
    /usr/bin/minizip -8 -o archive.tar.zip archive.tar
```

## Legacy Interactive Flow

If you still want the old workflow (enter a plain Ubuntu image first):
```bash
./run-ubuntu.sh
```

Then in the container:
```bash
# Setup the container
./scripts/bootstrap-ubuntu.sh

# Switch to unprivileged user
su - user
cd ~
mkdir -p repos install

# Do not forget to set these environments
# The scripts expect them to be set
export REPOS_DIR=$(pwd)/repos
export INSTALL_DIR=$(pwd)/install

# Build projects
# These scripts pull the latest code to $REPOS_DIR
# and install them to $INSTALL_DIR
docker/scripts/build-qmsetup.sh
docker/scripts/build-qemu.sh
docker/scripts/build-sdl2.sh
docker/scripts/build-vulkan-headers.sh
docker/scripts/build-lorelei.sh
```

Sample output:
```bash
# Run native
~$ time minizip -8 -o archive.tar.zip archive.tar
MiniZip 1.1, demo of zLib + MiniZip64 package, written by Gilles Vollant
more info on MiniZip at http://www.winimage.com/zLibDll/minizip.html

creating archive.tar.zip
File : archive.tar is 118312960 bytes

real    0m6.362s
user    0m6.901s
sys     0m0.040s

# Run full-emulation
~$ time $INSTALL_DIR/qemu/bin/qemu-x86_64 \
    /usr/bin/minizip -8 -o archive.tar.zip archive.tar
MiniZip 1.1, demo of zLib + MiniZip64 package, written by Gilles Vollant
more info on MiniZip at http://www.winimage.com/zLibDll/minizip.html

creating archive.tar.zip
File : archive.tar is 118312960 bytes

real    0m17.739s
user    0m16.275s
sys     0m0.101s

# Run lorelei
~$ time docker/scripts/qemu-lorelei.sh \
    /usr/bin/minizip -8 -o archive.tar.zip archive.tar
[HTL] /home/user/install/lorelei/lib/x86_64-LoreHTL/libz_HTL.so: host library is not a HLR-patched library, skip HLR runtime wiring
MiniZip 1.1, demo of zLib + MiniZip64 package, written by Gilles Vollant
more info on MiniZip at http://www.winimage.com/zLibDll/minizip.html

creating archive.tar.zip
File : archive.tar is 118312960 bytes

real    0m6.387s
user    0m6.897s
sys     0m0.066s
```
