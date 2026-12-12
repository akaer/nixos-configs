{
  nur,
}:
{
  stable = [
    nur.overlays.default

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
