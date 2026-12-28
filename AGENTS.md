# SpanShot

- Keep Windows C# files directly under `windows/src/`. The compiler glob is nonrecursive. Keep the embedded icon in `windows/assets/`.
- Run `.\build.ps1` from the root on Windows, then `.\SpanShot.exe --self-test`. Building stops running SpanShot instances. The release workflow expects both root paths.
- Keep Swift sources in `macos/Sources/`. Check `bash -n macos/build_dmg.sh` and run the macOS self-test before packaging. Do not commit generated apps or installers.
- Update both READMEs together. Keep release filenames and download links stable. Publish only on explicit request.
