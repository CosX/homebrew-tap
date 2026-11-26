class AzurePimTui < Formula
  desc "Terminal UI for managing Azure PIM role activations"
  homepage "https://github.com/CosX/azure-pim-tui"
  version "0.0.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/azure-pim-tui/releases/download/v0.0.8/azure-pim-tui-v0.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "13209778271ab58a9b32326f0f66730be4f506980580f9e99675c7024bed0cd4"
    else
      url "https://github.com/CosX/azure-pim-tui/releases/download/v0.0.8/azure-pim-tui-v0.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "0630a18876cb15ba3c5c5fa133429d79a82bf59300834fa86af0e8bbd67d06ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/azure-pim-tui/releases/download/v0.0.8/azure-pim-tui-v0.0.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "814b2b8ac46cd7e9256c7781cddffe3a6df09e7e42a0a70a09fad8f2d115f9b7"
    else
      url "https://github.com/CosX/azure-pim-tui/releases/download/v0.0.8/azure-pim-tui-v0.0.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "808c5beaaeb2fa95d8db4f85b00662d74da5866bee4298cdc1a4810af7212050"
    end
  end

  def install
    bin.install "azure-pim-tui"
  end

  test do
    system "#{bin}/azure-pim-tui", "--version"
  end
end
