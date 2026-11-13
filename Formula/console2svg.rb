class Console2svg < Formula
  desc "Convert terminal output to SVG images"
  homepage "https://github.com/arika0093/console2svg"
  version "0.10.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arika0093/console2svg/releases/download/v0.10.2/console2svg-osx-arm64.tar.gz"
      sha256 "b41d64907b5058d4eaf290e88a04b8affd0d7f5257d07ff4c600271b80929fc9"
    end

    on_intel do
      url "https://github.com/arika0093/console2svg/releases/download/v0.10.2/console2svg-osx-x64.tar.gz"
      sha256 "518ea6a4e5e92159d216bcca83dc61346456b45fcc5310b9ff2abe313bb9e1df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arika0093/console2svg/releases/download/v0.10.2/console2svg-linux-arm64.tar.gz"
      sha256 "c2d88f070a8e4fee4618e0ef5c9b84f3a25ae2018bcb10826bb12e019a9054d8"
    end

    on_intel do
      url "https://github.com/arika0093/console2svg/releases/download/v0.10.2/console2svg-linux-x64.tar.gz"
      sha256 "e134db8b06367b7c7c278b57f9f2354bbc52e6a505dca8c2a317914c368c151f"
    end
  end

  def install
    native_library = OS.mac? ? "libconsole2svg_resvg.dylib" : "libconsole2svg_resvg.so"
    libexec.install "console2svg", native_library

    (bin/"console2svg").write <<~SH
      #!/bin/bash
      if [[ "${1:-}" == "update" ]]; then
        for arg in "$@"; do
          if [[ "$arg" == "--check" || "$arg" == "--force" ]]; then
            exec "#{libexec}/console2svg" "$@"
          fi
        done
        echo "This installation is managed by Homebrew." >&2
        echo "Use: brew upgrade arika0093/console2svg/console2svg" >&2
        exit 1
      fi
      exec "#{libexec}/console2svg" "$@"
    SH
    chmod 0755, bin/"console2svg"
  end

  test do
    output = testpath/"output.svg"
    system bin/"console2svg", "capture", "-o", output, "--", "/usr/bin/printf", "hello"
    assert_path_exists output
    assert_match "hello", output.read
  end
end
