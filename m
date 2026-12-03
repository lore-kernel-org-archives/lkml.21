Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286379;
	b=jNGF/SpFBlamJt9mFPDGCrXGKu12UdgZMRlzm2aeCJC7QgsDy/DJ0aaRcrlj//hjWMVx
	 2tpljtqgE3j19sbnCFk6nmRXdifdv3ZgTOrlzLBoxRK3WqHTDw1nrefRPpUmqkNkJ645b
	 FWGOJw8tLZyBv97R7y2aKSVfxjSvsR8SH2Mhbj770pX2nQZvkeFPxvAu+/QcSYEjnXhv6
	 kIIUtrNnvny9UAh+8YiYNhtkNxTgoAzMpd2EaXjXTJFNPRT0awMhwJwVVfhNkqDnwqTXl
	 QdRKbDgkxQu3co5EMf3U9OEoDS8NqXbqagfQlSLEtHL2DLHbntftPEb4wf24y0WZ4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ajfBsvUDCwpm1PHM/wUIO/+1Kn2MKhTxEbvLux7udR4=;
	b=4o8hU6otL7XFcyyE06KIUJ/oS7CSNdkCj+MwCxYAez4D8yafRYDiVB5GoHKCrPTh5n/G
	 WmoKMVkx7wYKBKRBxfZYPAMQiSHV5sCuzC2ekRNiAMUbfgojTsQRyE6S/FjWFhxfgfQbT
	 pYjuju8CPP5QPDL3G4lq4NkxVRytMpsW7eEQkfKdRecFHw6QBbNekiv+Ii2J3XuZNf3c3
	 2EkDjri2RI227BRCHMc2xGCu4sZY9hKsTDUFqkx1vo52Z+98lVGA+VdibPb1JYUYpqIwX
	 pEtneQ/UxEUb0JFkEmPYMKNzFCUulwqunJWAlvbBl53sy2a3hh4Tohe2pfPdMjr9oEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb0PUF+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365CC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb0PUF+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB051F000C1;
	Thu,  3 Dec 2026 08:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286378;
	bh=ajfBsvUDCwpm1PHM/wUIO/+1Kn2MKhTxEbvLux7udR4=;
	h=From:To:Cc:Subject:Date;
	b=Tb0PUF+tof0qowxOjoJMLwMPQUrZfAJTJhAQXN36FtvPKO5S4WqgB/IhHAPmCIt7T
	 H08OsenpAOQVzIJKpbA3o/O1r82ZPW6MXzOtl7o/hiKEmuqEaGih4MlnCw3mOTbWHX
	 08WCGlPHqyiqnNNg6U7ClbWVGu4uwSRkJKzokZ7ayiTgaXTZ9yzuW2bCh9agTo3GaY
	 GNmsso2BYMXE9Dgy+K8wMx6HlKqdULa0Ethtppv4QTufegIvG2cZF6kp73WmZ85D+M
	 tvgvE/63n77gdGZi+Rpg+M3oZvhY/7BhXez1D//sjwI7SOePyQuTmh7P3ZJ4/GrlHS
	 pghwdzpawtjgw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Anatolij Gustschin <agust@denx.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Carlo Caione <carlo@endlessm.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	Freeman Liu <freeman.liu@unisoc.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Joy Chakraborty <joychakr@google.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Khouloud Touil <ktouil@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 00/10] nvmem: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 08:26:01 +0000
Message-ID: <cover.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series fixes 10 Critical and High issues across the NVMEM core and
drivers (Meson eFuse, Spreadtrum eFuse, 93xx46 EEPROM, and STM32 BSEC
OP-TEE TA), covering out-of-bounds reads, integer underflow, multi-byte
bit-offset corruption, WP GPIO and erase/write locking races, stack DMA
buffers, unchecked SMC sizes/short transfers, and an OP-TEE session leak.

These issues were reported by Sashiko.

Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Anatolij Gustschin <agust@denx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Carlo Caione <carlo@endlessm.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: Etienne Carriere <etienne.carriere@linaro.org>
Cc: Freeman Liu <freeman.liu@unisoc.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joy Chakraborty <joychakr@google.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: Khouloud Touil <ktouil@baylibre.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

Lee Jones (10):
  nvmem: meson-efuse: Reject negative or zero SMC size in
    meson_efuse_probe()
  nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
  nvmem: sprd: Avoid out-of-bounds read on partial writes in
    sprd_efuse_raw_prog()
  nvmem: core: Handle multi-byte bit offsets in
    nvmem_cell_prepare_write_buffer()
  nvmem: core: Serialise writes when toggling the write-protect GPIO
  nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
  nvmem: eeprom_93xx46: Hold device lock across erase/write enable
    sequences
  nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
  nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
  nvmem: stm32: Avoid OP-TEE session leak on unaligned writes

 drivers/nvmem/core.c                | 50 ++++++++++++-----
 drivers/nvmem/eeprom_93xx46.c       | 85 +++++++++++++++--------------
 drivers/nvmem/internals.h           |  2 +
 drivers/nvmem/meson-efuse.c         | 17 ++++--
 drivers/nvmem/sprd-efuse.c          | 13 ++++-
 drivers/nvmem/stm32-bsec-optee-ta.c |  8 +--
 6 files changed, 111 insertions(+), 64 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

