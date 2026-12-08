class ServiceBusExplorerTui < Formula
  desc "Cross-platform TUI for managing Azure Service Bus"
  homepage "https://github.com/CosX/service-bus-explorer-tui"
  version "0.0.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.24/service-bus-explorer-tui-v0.0.24-aarch64-apple-darwin.tar.gz"
      sha256 "3730c0afab55242ce5d4b914f72ba99b785ef1509985afaa6d198bd4f0df9e94"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.24/service-bus-explorer-tui-v0.0.24-x86_64-apple-darwin.tar.gz"
      sha256 "aac876b6070e083a3937ec31e652188568bab6fc65bb59ec1f8752c221cb01f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.24/service-bus-explorer-tui-v0.0.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d2e2e64584dafc7d27df530b628484832b7ae957856f1629a33fc968fabc7f6"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.24/service-bus-explorer-tui-v0.0.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ccc7c8bfed68b121aa84ff81c47549324ee0df7c784586371520bb4e6d7b5c23"
    end
  end

  def install
    bin.install "service-bus-explorer-tui"
  end

  test do
    system "#{bin}/service-bus-explorer-tui", "--version"
  end
end
