class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://github.com/Akinus21/Iron"
  url "https://github.com/Akinus21/Iron/releases/download/v0.0.202/iron"
  version "0.0.202"
  sha256 "ae8f5ba1792f9b6d975cc5e9d523248aff538c3d76c227775baa5a532bf78e34"
  license "MIT"

  depends_on "gtk4"
  depends_on "libadwaita"
  depends_on "webkitgtk"

  def install
    bin.install "iron"
  end

  test do
    # Iron is a GTK GUI app with no headless CLI mode (running it
    # here would try to open a display and hang in brew's test
    # sandbox), so just verify the binary was installed correctly.
    assert_predicate bin/"iron", :exist?
    assert_predicate bin/"iron", :executable?
  end
end
