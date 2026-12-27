# NTP

This is the stable release branch of the reference NTP implementation from
http://ntp.org.

## Manual Pages

The software makes use of GNU AutoGen for manual page generation.
Unfortunately, due to some combination of AutoGen and custom templates shipped
and used in the NTP distribution, correct manual page generation has become
virtually impossible.  In order to work around this defect without regressing
the documentation, pre-rendered copies of the set of manual pages from the
previous version of NTP will be shipped in place.

## Patches

Some patches are required to make the build process, and resultant software,
behave.  These patches, present in the `Patches/` directory, are briefly
described below:

### `etcfix.patch`

The historic Solaris location for `ntp.conf` was in `/etc/inet`.  The source
requires some patches to allow us to use this path, instead of the default
`/etc/ntp.conf`.

### `OS-8260.patch`

`ntpq` prints a leading `+` on non-negative offsets since 4.2.8p15.  cmon releases
before 2021 parse `ntpq -p` output and expect no sign, so it is only
printed for negative values.
Upstream's `test-lfptostr` and `test-refidsmear` unit tests expect the `+`
and fail with this patch.

### `gcc14.patch`

Fixes for errors from newer compilers: a missing cast in the `SIOCGLIFADDR`
call, and two configure tests (`pathfind`, `pthread_detach`) that failed to
compile and so gave the wrong answer.

### `perl.patch`, `openssl.patch`

The GNU Autoconf-based build system used by NTP is, to say the least,
unfortunate.  In particular, it spectacularly hamfists the detection and use of
OpenSSL: the search behaviour is broken, and a failure does not halt the build.
We patch the M4 source file for OpenSSL detection to accept a special flag:

    ./configure --with-crypto=sunw

This forces our sane build flags to be used without any further detection or
mangling.

We also patch in a `--with-perllibdir` flag, and a `--with-perl` flag, such
that we can ship the platform-private `NTP` perl module in
`/usr/perl5/5.12/lib` instead of `/usr/share`, and ensure it uses the correct
`perl` interpreter.

The M4 source file changes are in `perl.patch` and `openssl.patch`, and we
regenerate `configure` with `autoreconf` for each build.

### `arc4random.patch`

The top-level configure never defines `HAVE_ARC4RANDOM`, so `isc_random_get()`
would fall back to `rand()` seeded from the time and pid.  The patch makes it
call the platform `arc4random()` unconditionally and removes the call to
`arc4random_addrandom()`, which illumos does not have.

Up to 4.2.8p15 this patch also rewrote the bundled libevent to use the
platform functions.  libevent 2.1.12 (bundled since 4.2.8p16) detects
`arc4random()` and `arc4random_buf()` itself and no longer needs
`arc4random_addrandom()`, so those hunks are gone.

## Updating

Replace the tarball, change `VER` in the `Makefile`, and rebase `Patches/`.
The patches are applied with GNU patch at `-p0`, in glob order, and must apply
without fuzz.  After a build, check in the `config.h` of the build directory
that `HAVE_ARC4RANDOM_BUF` and `OPENSSL` are defined, and in
`sntp/libevent/include/event2/event-config.h` that `EVENT__HAVE_ARC4RANDOM`
and `EVENT__HAVE_ARC4RANDOM_BUF` are defined.
