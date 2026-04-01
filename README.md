# bazelbuild-29176-reproducer
This is a small reproducer repo for https://github.com/bazelbuild/bazel/issues/29176

To reproduce the bug run:

 ```
 > bazel clean --expunge  && bazel build ...  && bazel info && bazel build ... && ./stats.sh

Starting local Bazel server (9.0.1) and connecting to it...
INFO: Invocation ID: 7cdd3dc1-826e-42c8-aefd-ad53851e9c5a
INFO: Starting clean (this may take a while). Use --async if the clean takes more than several minutes.
Starting local Bazel server (9.0.1) and connecting to it...
INFO: Invocation ID: 36904315-6afc-4347-a428-3c5085e42591
WARNING: For repository 'rules_python', the root module requires module version rules_python@1.5.3, but got rules_python@1.7.0 in the resolved dependency graph. Please update the version in your MODULE.bazel or set --check_direct_dependencies=off
INFO: Analyzed target //:py_smoke_test (95 packages loaded, 3210 targets configured).
INFO: Found 1 target...
Target //:py_smoke_test up-to-date:
  bazel-bin/py_smoke_test
INFO: Elapsed time: 7.830s, Critical Path: 0.42s
INFO: 9 processes: 9 internal.
INFO: Build completed successfully, 9 total actions
INFO: Build Event Protocol files produced successfully.
INFO: Invocation ID: 505d7386-0579-4f9a-bf5a-76f8c07538db
WARNING: For repository 'rules_python', the root module requires module version rules_python@1.5.3, but got rules_python@1.7.0 in the resolved dependency graph. Please update the version in your MODULE.bazel or set --check_direct_dependencies=off
bazel-bin: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/execroot/_main/bazel-out/k8-fastbuild/bin
bazel-genfiles: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/execroot/_main/bazel-out/k8-fastbuild/bin
bazel-testlogs: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/execroot/_main/bazel-out/k8-fastbuild/testlogs
character-encoding: file.encoding = ISO-8859-1, defaultCharset = ISO-8859-1, sun.jnu.encoding = ISO-8859-1
command_log: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/command.log
committed-heap-size: 872MB
execution_root: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/execroot/_main
gc-count: 19
gc-time: 153ms
install_base: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/install/8babd19ca039ab20b90265ff81639fa5
java-home: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/install/8babd19ca039ab20b90265ff81639fa5/embedded_tools/jdk
java-runtime: OpenJDK Runtime Environment (build 25.0.2+10-LTS) by Azul Systems, Inc.
java-vm: OpenJDK 64-Bit Server VM (build 25.0.2+10-LTS, mixed mode) by Azul Systems, Inc.
local_resources: RAM=96511MB, CPU=64.0
max-heap-size: 25300MB
output_base: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff
output_path: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/execroot/_main/bazel-out
package_path: %workspace%
release: release 9.0.1
repository_cache: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/cache/repos/v1
server_log: /home/oleksiyp/.cache/bazel/_bazel_oleksiyp/e9dd50e0c7a307a9b022a24b1baffcff/java.log.oleksiyp-ud1.oleksiyp.log.java.20260331-212724.321847
server_pid: 321847
used-heap-size: 129MB
workspace: /home/oleksiyp/software_trees/minimal
INFO: Invocation ID: f9e00fb8-9ecd-4598-ba64-5a767bcff217
INFO: Analyzed target //:py_smoke_test (91 packages loaded, 3204 targets configured).
INFO: Found 1 target...
Target //:py_smoke_test up-to-date:
  bazel-bin/py_smoke_test
INFO: Elapsed time: 1.141s, Critical Path: 0.01s
INFO: 1 process: 8 action cache hit, 1 internal.
INFO: Build completed successfully, 1 total action
INFO: Build Event Protocol files produced successfully.
{
  "actionsCreated": "43",
  "actionsExecuted": "1"
}
```
 
Normal flow with warm build (Without the `bazel info`)
```
oleksiyp@oleksiyp-ud1:~/software_trees/minimal$ bazel clean --expunge  && bazel build ...  && bazel build ... && ./stats.sh
INFO: Invocation ID: 1bd8a32f-b74b-43b3-85b2-ac9548194e7f
INFO: Starting clean (this may take a while). Use --async if the clean takes more than several minutes.
Starting local Bazel server (9.0.1) and connecting to it...
INFO: Invocation ID: 54e7eea7-2962-49dd-bf39-32a9d76a17d3
WARNING: For repository 'rules_python', the root module requires module version rules_python@1.5.3, but got rules_python@1.7.0 in the resolved dependency graph. Please update the version in your MODULE.bazel or set --check_direct_dependencies=off
INFO: Analyzed target //:py_smoke_test (95 packages loaded, 3210 targets configured).
INFO: Found 1 target...
Target //:py_smoke_test up-to-date:
  bazel-bin/py_smoke_test
INFO: Elapsed time: 6.380s, Critical Path: 0.36s
INFO: 9 processes: 9 internal.
INFO: Build completed successfully, 9 total actions
INFO: Build Event Protocol files produced successfully.
INFO: Invocation ID: aa9b0ce1-3ebd-4742-be1c-a92237d536de
INFO: Analyzed target //:py_smoke_test (0 packages loaded, 0 targets configured).
INFO: Found 1 target...
Target //:py_smoke_test up-to-date:
  bazel-bin/py_smoke_test
INFO: Elapsed time: 0.544s, Critical Path: 0.01s
INFO: 1 process: 1 internal.
INFO: Build completed successfully, 1 total action
INFO: Build Event Protocol files produced successfully.
{
  "actionsCreated": null,
  "actionsExecuted": "1"
}
```
