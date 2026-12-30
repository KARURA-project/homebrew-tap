class Opencia < Formula
  desc "Detect objects by color and shape using OpenCV"
  homepage "https://github.com/KARURA-project/OpenCIA"
  url "https://github.com/KARURA-project/OpenCIA/releases/download/v1.0.0/opencia-1.0.0.tar.gz"
  version "1.0.0"
  sha256 "7088d194e6014de353d27819285a507d0b2bd4207de59de3302235337a58c213"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "opencv"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args,
                    "-DOPENCIA_BUILD_TESTS=OFF", "-DOPENCIA_BUILD_EXAMPLES=OFF",
                    "-DBUILD_SHARED_LIBS=OFF"
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
    pkgshare.install "samples/red_markers.jpg"
  end

  test do
    assert_match "openCIA #{version}", shell_output("#{bin}/opencia_cli version")
    assert_match '"accepted":true', shell_output("#{bin}/opencia_cli detect #{pkgshare}/red_markers.jpg --json")
  end
end
