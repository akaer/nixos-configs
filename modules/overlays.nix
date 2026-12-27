{
  nur,
}:
let
  # The wrapper renames pname to uefi-firmware-parser, but the package
  # metadata is uefi_firmware, so pythonMetadataCheckPhase fails.
  fixUefiFirmwareParser = final: prev: {
    uefi-firmware-parser = prev.python3Packages.uefi-firmware;
  };
in
{
  stable = [
    nur.overlays.default
    fixUefiFirmwareParser

    # gittyup 2.0.0 + CMake 4.5: FindPkgLibraries resolves libssh2 twice and
    # fails on the second pass. Use OpenSSH instead of libssh2 until fixed.
    (final: prev: {
      gittyup = prev.gittyup.overrideAttrs (old: {
        cmakeFlags = old.cmakeFlags ++ [ "-DUSE_SSH:STRING=exec" ];
      });
    })
  ];

  unstable = [
    fixUefiFirmwareParser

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

      # libghostty-vt's 600s Zig build timeout is exceeded on slower machines.
      opencode-desktop = prev.opencode-desktop.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace crates/terminal/build.rs \
            --replace-fail 'ZIG_BUILD_TIMEOUT: Duration = Duration::from_secs(600)' \
                           'ZIG_BUILD_TIMEOUT: Duration = Duration::from_secs(3600)'
        '';
      });
    })
  ];
}
