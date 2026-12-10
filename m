Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910444;
	b=2tCH32qunF/w5JKLX86NkITUwhQLuvWFJrqZVOwOFfT3eFpbO4XL59ZHmn80fvtAPYku
	 9OFfzQvRriRyhs4gwVZVCDbmehk3sgqrYfXuBtU7DzHzVpvTCp9riZ48lokFHtyPghthc
	 QPKdGWgV+PM2lGSwCvW6TCoonjitNNlydKo7Zc8d7B+ccMwUczwjyXU+TITDSlWEQt5F4
	 7moyNNoMqaXt+QMD68xZWV40i8nVrjH1bN1IA2RlIx+f8xqbIu2EDFPdMPyN9SE/6hn0T
	 DuyXgDvZ0hD+DXmpxuiFT1Ze8fk2v6SUVGHJ6Voj8CHMIDHS5QgwHWDaEUIXSd9zKAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=86Zq1t0nZc6d+SvM6bZ1y6VpjVrKQffNVxyy8mcTcgs=;
	b=a7JzvlDb/Pb+tkLyl+4NlAKGyJkxb9FRlG6pBLHIfcHNjtZHlOrH1kdFrMGWH5xM5LiW
	 ZGT4qXBNp7h1fwEZG/c72g4xE7+oXAiBPZoWPtase1XyPjJCxRdf+xPeaMW5evkzpbS6D
	 YW15wGJUT4S6JwU9woB1z8MfIrUbrZavV6fHmz6BXyUDgAmWrQNsjvxhvkBeq0RCTDRwg
	 lGvr+vC5q9RS6VBzMp89El7v6GQ6gIHi/xCank3D0wgpli81ZnQpzKzpnJrN/sleg9jBW
	 cV6VodIZD+oU9c5wru0KnGzwn46Xc26U2q2BNVgNkY5UEEylFCh/EdIIyOanp3lljWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DvEZwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73991606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DvEZwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA491F0092B;
	Thu, 10 Dec 2026 13:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910444;
	bh=86Zq1t0nZc6d+SvM6bZ1y6VpjVrKQffNVxyy8mcTcgs=;
	h=From:To:Cc:Subject:Date;
	b=g+DvEZwLN2YYGJ/Y3Gj5sIbaRlqyk3r7inNaKM3bZVKEf9SGdH3z8qq1ib64EOTrQ
	 KsAUiouzRZu7APY99f1KiPRQHy68nIxRvn9r/SrwEEuHxfzIQ6eGlbuJuD24ERlLiw
	 B4BO44mkG1xT0HdL90D4fQhHqF8XGjob2qmy5qKebRyzsCeYAwjJc9ZulXHw8pEvvE
	 O6pVYRGQE2c4CcNsWPepNj1vxzBTdn8P1O/U1uaOAjNj4dXyxAZ6S/DGm9mwpCZMe5
	 n+u3KO68/GgcQ5pli3SqsWl2Q+UtxufFasqeOEwop3NNirchkfD5XlLeT+jmIeroOm
	 sKo9Pt27GJ40Q==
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
	Freeman Liu <freeman.liu@spreadtrum.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Joy Chakraborty <joychakr@google.com>,
	Kevin Hilman <khilman@baylibre.com>,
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
Subject: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 13:46:20 +0000
Message-ID: <20261210134717.2443039-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
nvmem core and provider drivers, rebased onto linux-next (which carries
the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
SMC size and short-transfer validation, nvmem sysfs attr read
underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
and DMA-safe command buffers, and STM32 OP-TEE session teardown.

v1 => v2:
 - Drop v1 patch 05/10 (wp_gpio release) which is already covered
   upstream, as pointed out by Bartosz Golaszewski
 - Collect Reviewed-by tags from Bartosz Golaszewski (patch 2), Baolin
   Wang (patch 3), and Patrick Delaunay (patch 9)
 - Rework patch 4 (nvmem core) to validate cell geometry and perform
   word-aligned cell->raw_len read-modify-write in both
   nvmem_cell_prepare_write_buffer() and __nvmem_cell_entry_write()
 - Tighten patch 8 (meson-efuse) to reject any return count different
   from the requested byte length and update the commit message
 - Rebase onto linux-next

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
Cc: Freeman Liu <freeman.liu@spreadtrum.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joy Chakraborty <joychakr@google.com>
Cc: Kevin Hilman <khilman@baylibre.com>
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

Lee Jones (9):
  nvmem: meson-efuse: Reject negative or zero SMC size in
    meson_efuse_probe()
  nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
  nvmem: sprd: Avoid out-of-bounds read on partial writes in
    sprd_efuse_raw_prog()
  nvmem: core: Handle multi-byte bit offsets in
    nvmem_cell_prepare_write_buffer()
  nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
  nvmem: eeprom_93xx46: Hold device lock across erase/write enable
    sequences
  nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
  nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
  nvmem: stm32: Avoid OP-TEE session leak on unaligned writes

 drivers/nvmem/core.c                | 72 ++++++++++++++++--------
 drivers/nvmem/eeprom_93xx46.c       | 85 +++++++++++++++--------------
 drivers/nvmem/meson-efuse.c         | 17 ++++--
 drivers/nvmem/sprd-efuse.c          | 13 ++++-
 drivers/nvmem/stm32-bsec-optee-ta.c |  8 +--
 5 files changed, 120 insertions(+), 75 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

