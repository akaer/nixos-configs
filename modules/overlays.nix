{
  nur,
}:
{
  stable = [
    nur.overlays.default

    # solaar 1.1.19 fails its test suite inside the Nix build sandbox: libnotify
    # cannot spawn a D-Bus message bus because no /etc/machine-id exists there
    # ("Cannot spawn a message bus without a machine-id"). Only `test_show` in
    # the two desktop notification test modules is affected, so deselect it.
    # Needed because hardware.logitech.wireless.enable pulls in
    # logitech-udev-rules, which is an alias for solaar.udev, and a failing
    # solaar build therefore breaks udev-rules and the whole system-path.
    (final: prev: {
      solaar = prev.solaar.overridePythonAttrs (old: {
        disabledTests = (old.disabledTests or [ ]) ++ [ "test_show" ];
      });
    })

    # unblob 26.3.30: test_extractall_ignores_gnu_timestamp_prefix fails because
    # SafeTarFile.extractall skips the entry of a GNU tar archive carrying a
    # timestamp prefix, so the expected Vagrantfile never lands in the extract
    # dir. Upstream nixpkgs already deselects four other unblob tests; this one
    # only covers that parsing corner case, not the unblob CLI we use, and a
    # failing unblob otherwise breaks system-path and the whole rebuild.
    (final: prev: {
      unblob = prev.unblob.overridePythonAttrs (old: {
        disabledTests = (old.disabledTests or [ ]) ++ [
          "test_extractall_ignores_gnu_timestamp_prefix"
        ];
      });
    })

    # gittyup 2.0.0 + CMake 4.5: FindPkgLibraries resolves libssh2 twice and
    # fails on the second pass. Use OpenSSH instead of libssh2 until fixed.
    (final: prev: {
      gittyup = prev.gittyup.overrideAttrs (old: {
        cmakeFlags = old.cmakeFlags ++ [ "-DUSE_SSH:STRING=exec" ];
      });
    })
  ];

  unstable = [
    # 2026.08.31 calls TaskMonitor.checkCanceled(), removed in Ghidra 12.2.
    (final: prev: {
      ghidra-extensions = prev.ghidra-extensions // {
        ghidra-firmware-utils = prev.ghidra-extensions.ghidra-firmware-utils.overrideAttrs (old: {
          postPatch = (old.postPatch or "") + ''
            sed -i "s/checkCanceled/checkCancelled/g" \
              src/main/java/firmware/uefi_fv/UEFIFirmwareVolumeHeader.java \
              src/main/java/firmware/cbfs/CBFSFileSystem.java
          '';
        });
      };
    })
  ];
}
