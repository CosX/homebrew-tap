class ServiceBusExplorerTui < Formula
  desc "Cross-platform TUI for managing Azure Service Bus"
  homepage "https://github.com/CosX/service-bus-explorer-tui"
  version "0.0.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.25/service-bus-explorer-tui-v0.0.25-aarch64-apple-darwin.tar.gz"
      sha256 "91a28e0026b9b38fc1a8275e962322d945cd55f7fe5fe5d2a7b570fd923b80d4"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.25/service-bus-explorer-tui-v0.0.25-x86_64-apple-darwin.tar.gz"
      sha256 "0a62645c929812699eaefe94f39df219b360b5057c0e26b060d93833d716ffcf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.25/service-bus-explorer-tui-v0.0.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1840dec349c01bc9f11338adb86bf0ca4ff8db73d731f49c814866410ba95bd"
    else
      url "https://github.com/CosX/service-bus-explorer-tui/releases/download/v0.0.25/service-bus-explorer-tui-v0.0.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26b9d8d0cda665bfd8e0aa1012f34897560c58e7dbf925339b5123438cbf134c"
    end
  end

  def install
    bin.install "service-bus-explorer-tui"
  end

  test do
    system "#{bin}/service-bus-explorer-tui", "--version"
  end
end
