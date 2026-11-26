class ServiceBusExplorerTui < Formula
  desc "Cross-platform TUI for managing Azure Service Bus"
  homepage "https://github.com/CosX/service-bus-explorer-tui"
  version "0.0.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.23/service-bus-explorer-tui-v0.0.23-aarch64-apple-darwin.tar.gz"
      sha256 "3368576931b3e80661466a22b813a05e2174ca9f6dd44968a4d6c4fac587cacc"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.23/service-bus-explorer-tui-v0.0.23-x86_64-apple-darwin.tar.gz"
      sha256 "a38bf40080eab6e23f0dbaaa7676be876d32faeeb547ed2151238421b99c9f5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.23/service-bus-explorer-tui-v0.0.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ba33e4e3745018242b24ffa10ea692ad600de2ac196fefaa0f532b59821ac90"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.23/service-bus-explorer-tui-v0.0.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cddea1c5b4270744b2f6d63f96fe25bceb542c1290778380595f821a9f573340"
    end
  end

  def install
    bin.install "service-bus-explorer-tui"
  end

  test do
    system "#{bin}/service-bus-explorer-tui", "--version"
  end
end
