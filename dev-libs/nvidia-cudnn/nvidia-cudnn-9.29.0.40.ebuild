# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
DESCRIPTION="NVIDIA CUDA cuDNN Library"
SRC_URI="amd64? ( https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-9.29.0.40_cuda13-archive.tar.xz )
	 arm64? ( https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-sbsa/cudnn-linux-sbsa-9.29.0.40_cuda13-archive.tar.xz )"
RESTRICT="mirror"
LICENSE="NVIDIA-cuDNN"
KEYWORDS="amd64 arm64"
SLOT="9.29"

src_unpack() {
	default_src_unpack
	mkdir "${WORKDIR}/${PN}-${PV}"
}

src_install() {
	dodir /usr/local/cuda
	dodir /usr/local/cuda/include
	dodir /usr/local/cuda/lib64
	insinto /usr/local/cuda

	cd ${WORKDIR}/cudnn*
	cp -R include/* "${ED}/usr/local/cuda/include/"
	cp -R lib/* "${ED}/usr/local/cuda/lib64/"
}
