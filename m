Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328325;
	b=r30+AkpNIimMkXjCDid+zmv5Ub16rSC2tUDnBvq4+kf27uZqM6TsDALlbK0SSrcVeSD5
	 za1t3jZRfAo2Cuj6KTRGfxzUpL2w5V/OaS7zKqiOysyVGGNT2ivfnZYAqk5tZ2dPOhKRz
	 N7i0K2/Fmmq3rnDalQbYtxzfpPye4nziMqQDCwHqmtnGD1k7aI6CXE3WkY+b4/79l5ecp
	 TxiqGtUWUHw2cetsSzvN93rj120D3gpORjM/JElZkwJqiofSCQhCR9VJ5lydm58P0Io1E
	 hrVtnb7ZoiJeKhAdFApYcAzleJNUknKxKzaKlEjauMGjIfCMst5Q5wgptmqCGGSXJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328325;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9MD+j14H9C0qKj0z4g4dZZ3mPuWUcDAe0yy0Bg1fpIU=;
	b=DbAjyakB2f/V3THtjfmK4RM0UZx5MIsQQDF2Qcj9riHk/4LgmCtiun19Hg5ncGm8AAzW
	 /51tTHJhmGRP+Iz1jCBtcn5di+CCxwkVBYu0/FRBp5D2L3gv05xbuOc44zR1cMEIq0ysi
	 PY2bYdkRQ2w+ol7VV2179dtLv/cuqDeJU1HFebHyTjgywOUeYpRsUTKKsRv/XS2vJ9ReE
	 bP8yOW3+CSKCb2bQ5wzuTuPH7PA6bthrluQHQw+OfYL2p+3YAbCkSecGM/olxueCNhMYb
	 qa5yxKtWgIaGq2omOSUpSZJ7TAqf4vsdNexW4/BKcGdEnV6GTMAayP6HAWseIUIlX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8HPclMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6BF606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8HPclMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524BD1F00936;
	Tue, 15 Dec 2026 09:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328325;
	bh=9MD+j14H9C0qKj0z4g4dZZ3mPuWUcDAe0yy0Bg1fpIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8HPclMl+qHQktiYXPY3O+Ikk3duGXjBxoOk/CCK1eDn6VckQMAwqWBh38aF3oIRp
	 cOT+QYTR2LNi/YSRwtxMw+DWYekfZ/P/3upi1ro6atJrMtC65/W2WpCI1UCC22PSWa
	 zhgnHqbL90x4/yaKi+mC0f8J351qUczwQwNVjLnheIrVOLM7tCCdyIonfMZd1o0KGI
	 Ux4hSloQvJiX2Rz+HnPl87V6GjVG4U+z+Em3x+vfKbVa/fIZfSNnzNL8QqIvBf5REy
	 CGBgaXeQsnRqGj7A9xb2G99r1MlPdB1zpWp4x/s4HaCIRUs+2ImcIBHBS5u/Lc8PTT
	 9h012OQ5UKzZA==
Date: Tue, 15 Dec 2026 09:51:57 +0000
From: Lee Jones <lee@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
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
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-ID: <20261215095157.GW4353@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
 <179728879220.421093.3878366255626818055.b4-ty@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179728879220.421093.3878366255626818055.b4-ty@kernel.org>

On Mon, 14 Dec 2026, Srinivas Kandagatla wrote:

> 
> On Thu, 10 Dec 2026 13:46:20 +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses nine Critical and High severity reports across
> > nvmem core and provider drivers, rebased onto linux-next (which carries
> > the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
> > SMC size and short-transfer validation, nvmem sysfs attr read
> > underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
> > and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
> > and DMA-safe command buffers, and STM32 OP-TEE session teardown.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
>       commit: 2acc090dad0e350b6c4af0f432f812939d05ad26
> [2/9] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
>       commit: 2bdbc3500fe96789eb9360b9738a71cde00dc5ab
> [3/9] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
>       commit: 708608d43ebb06311e7f72e5e52e1986b3d263c5
> [4/9] nvmem: core: Handle multi-byte bit offsets in nvmem_cell_prepare_write_buffer()
>       commit: 135bc3e339c9d82acd5ec657c60bf94eba6bdc06
> [5/9] nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
>       commit: faecf6833113be7e513b42c0283b1914bbd4c7aa
> [6/9] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
>       commit: 03b12f9cc2b5f952dba0a9cabe80674858da6e27
> [7/9] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
>       commit: 2a5fc36b55ee02795534fbbd9451abbc1cb1d4bc
> [8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
>       commit: 95b8bfa5001288da1eb52ddf689a00ea4fa05677
> [9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
>       commit: 63b268a54b726430b613a61fd1582d8b20edfe3d

Superstar.  Thanks bud.

-- 
Lee Jones
