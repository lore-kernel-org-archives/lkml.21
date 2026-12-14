Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288797;
	b=Ep3/NSGkmG/i6mdQ2atMDMZbmAZdYbZrOnR4Q9GRP2VRc6MnqDrzL3tY7rMl/eetsygF
	 YARtZKoRkxKAs8vLwJIi4uyHweUoOHKFMHGJqnCGvbpNci3n+MDa20oCvZ1m1SL+S/peo
	 HIhH69ocYEODrCBff5yaxR1ggc5BQxYccap51bGF7ZW+v22K5vK0Cnf2KqTy364xUstAk
	 WPDQtTSfodbutHGyc9aF2z8zoqP4ltm/DvZQzApWphvnaoaJt45Hy0RFO34EiyZ1htlK5
	 FH1PnBB0HO1Q1bYEn0rjcn1LDwo9tU9OAhhEeO//vM4ZiH6APfYQEhIbKcmY+0bGlNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288797;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kIjvR1X/gNViSLeMHSP9uj2IV2oCq09c7gPo6NeTzxw=;
	b=IVu2kAPXnIXyrckB9u8fXu8UoVnaAk3E03ndd1jRvHcUubbTRBvTaPLenMnocpM32jVL
	 u2M04ZZi9+Vrh5QCWkqIEUzLyyu8J9ZFhpJDVI6gmpYIyA1HKJjBfxnT8ypxK6mrSN7uk
	 GwPsTz77mAWGvWQpNr3/9mya50s+khygCT7guhMdngwKwOwSl842cPEz25TRPQkXEB0Eq
	 6Wmz+B2k8i6gR0Gfbrmp28oLtqfCcOZW7A9v8MTVPgao7vCq3N3kuNY2a722/pOMDfAKa
	 Nxwc/pAFP7PfxCL39jSOFBmIWUL89r7ZxZQj+/AaOcOAR34kesCdaNzAY+SEXQRmWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpCgzuPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52ACA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpCgzuPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636011F01566;
	Mon, 14 Dec 2026 22:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288797;
	bh=kIjvR1X/gNViSLeMHSP9uj2IV2oCq09c7gPo6NeTzxw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZpCgzuPbTTIO+dMQh4aOrigocDH5iN/APs4HmppZpKRbNvR9PNg1741QkhA0ja8EK
	 7fAIyBqbjawQSQPutdYzH7mhEioPbRqAZRyVBivpUNYmk7DRingyUovCsRXMgZGdan
	 m1SVkVUyDP0eL3GYCNcYLMurSXLMC6tYtJoELSa9odB/w95A7KJex76fiuvM/9PLnv
	 Iu8ogrfrZLqSgp2QxqTQwxIO9HhXHUBgWj5nmnXf6ZpXVW8yIpimuqxKt7KMRbcYh4
	 KwSXH3PG8Wy354e930Ep4Z/X4DLj86m4MF8JdBFt4TR6ROSfXsn3uKZeScZ4pWD8MP
	 vXsZOfCtZ5Lyw==
From: Srinivas Kandagatla <srini@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Anatolij Gustschin <agust@denx.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Carlo Caione <carlo@endlessm.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
 Dan Carpenter <error27@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Etienne Carriere <etienne.carriere@linaro.org>, 
 Freeman Liu <freeman.liu@spreadtrum.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Joy Chakraborty <joychakr@google.com>, 
 Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, 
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
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-Id: <179728879220.421093.3878366255626818055.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 22:53:12 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Thu, 10 Dec 2026 13:46:20 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> nvmem core and provider drivers, rebased onto linux-next (which carries
> the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
> SMC size and short-transfer validation, nvmem sysfs attr read
> underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
> and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
> and DMA-safe command buffers, and STM32 OP-TEE session teardown.
> 
> [...]

Applied, thanks!

[1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
      commit: 2acc090dad0e350b6c4af0f432f812939d05ad26
[2/9] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
      commit: 2bdbc3500fe96789eb9360b9738a71cde00dc5ab
[3/9] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
      commit: 708608d43ebb06311e7f72e5e52e1986b3d263c5
[4/9] nvmem: core: Handle multi-byte bit offsets in nvmem_cell_prepare_write_buffer()
      commit: 135bc3e339c9d82acd5ec657c60bf94eba6bdc06
[5/9] nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
      commit: faecf6833113be7e513b42c0283b1914bbd4c7aa
[6/9] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
      commit: 03b12f9cc2b5f952dba0a9cabe80674858da6e27
[7/9] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
      commit: 2a5fc36b55ee02795534fbbd9451abbc1cb1d4bc
[8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
      commit: 95b8bfa5001288da1eb52ddf689a00ea4fa05677
[9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
      commit: 63b268a54b726430b613a61fd1582d8b20edfe3d

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>

