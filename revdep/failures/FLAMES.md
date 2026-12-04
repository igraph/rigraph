# FLAMES (2.6.0)

* GitHub mirror: <https://github.com/cran/FLAMES>

Run `revdepcheck::revdep_details(, "FLAMES")` for more info

## In both

*   checking whether package ‘FLAMES’ can be installed ... ERROR
     ```
     Installation failed.
     See ‘<lib>/FLAMES.Rcheck/00install.out’ for details.
     ```

## Installation

### Devel

```
[... 336 earlier lines omitted; the full 00install.out is in the check artifact ...]
   Compiling serde v1.0.219
   Compiling regex-syntax v0.8.5
   Compiling typenum v1.18.0
   Compiling pin-project-lite v0.2.16
   Compiling flate2 v1.1.1
   Compiling ppv-lite86 v0.2.21
   Compiling serde_derive v1.0.219
   Compiling regex-automata v0.4.9
   Compiling num-complex v0.4.6
...
   Compiling hash_hasher v2.0.3
   Compiling seqcol_rs v0.4.1
For more information about this error, try `rustc --explain E0512`.
error: could not compile `ethnum` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: failed to compile `oarfish v0.8.0`, intermediate artifacts can be found at `/tmp/Rtmp9szKW5/working_dir/cargo-install020De3`.
To reuse those artifacts with a future compilation, set the environment variable `CARGO_BUILD_BUILD_DIR` to that path.
make: *** [Makevars:75: ../inst/bin/oarfish] Error 101
ERROR: compilation failed for package ‘FLAMES’
* removing ‘/revdepx/out/FLAMES.Rcheck/FLAMES’


```
### CRAN

```
[... 333 earlier lines omitted; the full 00install.out is in the check artifact ...]
   Compiling aho-corasick v1.1.3
   Compiling crc32fast v1.4.2
   Compiling libz-rs-sys v0.5.0
   Compiling serde v1.0.219
   Compiling typenum v1.18.0
   Compiling regex-syntax v0.8.5
   Compiling pin-project-lite v0.2.16
   Compiling flate2 v1.1.1
   Compiling ppv-lite86 v0.2.21
...

   Compiling number_prefix v0.4.0
For more information about this error, try `rustc --explain E0512`.
error: could not compile `ethnum` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: failed to compile `oarfish v0.8.0`, intermediate artifacts can be found at `/tmp/Rtmp8Akrsl/working_dir/cargo-installzN9tGz`.
To reuse those artifacts with a future compilation, set the environment variable `CARGO_BUILD_BUILD_DIR` to that path.
make: *** [Makevars:75: ../inst/bin/oarfish] Error 101
ERROR: compilation failed for package ‘FLAMES’
* removing ‘/revdepx/out/FLAMES.Rcheck/FLAMES’


```
