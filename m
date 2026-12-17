Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536524;
	b=PV4Wy4ahDWhyU4UFe7Ys/POCCIfGqG+OhyOHG1c9iG7f5nnHPEEpESh5jEL7wMhTnrQ/
	 wt2J5qTGOLREHKSS/l57c3yJOgfM07qc24CUjepEdTzCUhQ+JvNRggj43HzD6qdnK7M2A
	 Dh2TVTzKhy48H1P5nC4GlLisU++6KhEb7Oow8p1uLqXJcqwrgUMo/KK99HaAV9wuT+aWo
	 wemUKuKbTAUQ4y+1Xd9QZrjq6dSt/pajGpzBY8HKbcS/lYYOby+qSpkeKACtIi8g4bLbC
	 00YLjG160rpbFCfSrwWiMLjjM50cddycDc029/wEj2gloKECKhF3d/Hs5xjEN/bwgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
	b=1imIIMymKWLTcKoH0ovE5zEuhAQFfa56yp1C4QpOErGZRnF6qWqCPpeZJcBINmjuz30N
	 0BD64RFvR6iloMAFw63soKZVW9RhbEp8m+KP1OQ2NmiKhb3I8xsnqZr/sjyxTbeLYIUin
	 tcx7tap/YDvl6dk0DeykeAWHnKulr/X5GXrjZc0YDLohn9BSUz1FuOQupaEy0NmQGZ3yx
	 clWZV506xlfmqvPaDoU0OUXt0AEUix4g4mOCGfDr+uaTSuuPnqgNp1ACC9g5VxEzqE+MF
	 1NRTras/pRmVJTI3w+waACZjH4ZZoBEWh/alq2Jq5b/r9ilYX99bK9FBD4xxxmdzskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lq3G5S8U;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18F6606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lq3G5S8U
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so668415f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536522; x=1798141322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=Lq3G5S8U9W4kAU71XjZGOG9VGDw6oXk5X61TC8wrxIa7TDX8R82TJcw3G/TG8kMhN0
         KTTwPQcnq7lnDh6LAMTYSx81zJVk450p5R0w15zUTRle6zfAquoSaZQP5lihVDHoYUbA
         iMQKInhcbCgGlBZBsiCpNDjxqJvjEM6zupRXkg3xbArTrxwwD//lv62ANFLBa+UqVoiy
         CGZuXR6qAb/xKo2imlHpAyxMWOAyGlSmMfnxd92CPlzdDMa8P4XgGqI28qKENjPite+S
         HGt98+26Xqbd7AMYf8AddzwWkA74ZxJt3fbUOGMxP1aE8guP0xZTxpeKKeddtc5Hp5P3
         F5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536522; x=1798141322;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Q3v8xREq3yggiheiciIgDcEVkFUHDOfFO4NxVozoJA=;
        b=iP88Y4BRVTw/cw9JiY4Vn+Xa6a2Txw2L7/uFgfbVoUXFR5Lg7ErOafdKrgGDoGITxh
         2qp1bfW92wfxf2BiZwBg+i+rgJCzfBQWXBBFvt/xIFqZSnHmhtCh5UVmiE4Z/M8My17o
         12zQ+7PdBUObydonqXKDdGklp21gTGW20nor6ih6WrWCKIYvfAe6boZUUgUiOZk6l+XR
         /HVQTvOi79yKsjWlK5pkC3z83fWVjFOzFVHSfp3SMlAtJn+1gQx03fjwz7JoMF8PyDiT
         +AeVb8nSu83fy5DbwohYoUrit6q18lIPf5mRa617MpeyKrGNBa8rusK7FVqRvmE02wQo
         wcSw==
X-Forwarded-Encrypted: i=1; AL+hErGttvwgjOr/+IJgzbdn2t8cEl95m728IKxckKbCW8bRY//U4+jdD1ucaQ12wOS6mitY+p1U+SHNcEdsTfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuDxAzK/td7WvbNJnPvylmT9wTr4l/6Xe2Eugx5Sn9SKwi+llU
	gOu1mHaCkJvFpVIdhItDGVJPeIpaUf/Fm6iKUKTmpmfNFJk0ZrNovHGp
X-Gm-Gg: AZFdTZfYRy33242ShsjWAlu9vwMmCoAf27rdA9vRWW8JAAqir5yPB4pH/vqZaoW+eXk
	xNJmaxhLzIarR8QuHuZRp9/RSEHH2ZMFnItXKRveEDW3OkslnzYLXbTj2zykNKLVQ5DMbWz57J1
	4fBc38rQXl+IeL/3o0/8z5RbkO0Rg0CJxPR88I1iGWmgNCBmm8n0npQcjKEcLvzG+pRWqmqvs2p
	n7aK4jCLxjO81nlqu8Ake3XKSrEmhLPZ0lsN6sMxyjerzU8rwLttG++4+mNv/cK9/Z/20027Mtk
	y/pdM0E8ZRfxcES+hcZa+SOGY8ItvMVpY3AKOnMxAwX/Ay9NCe0DP3xQ8DQ4xwNCSdOUaFlJ4qj
	kz+cR/O84ZZpwRppf7PotKWACEMzYdqNcGqU7a+LhkLsuwbVwlIYdRvW14bGxdgewkSNkaA3MND
	kcBt7ZgtjbxkMpgMF3a2MgYX4fWlic6St7L8EFdFVlwJovya1Bfuiw+ICEOUWMBYdFIbt9y8mA8
	V1VjZ7NT+SqO7B+9YI0vDyEuv1rRgs+I9NGQx6ZQyYj8uiEt/JNGdREhzfWgUf7lQIyk59G2ke7
	12wHeOwYldFLsqZqVqU/RaKnAXRNq0bsNpcuo3gppGqjIn+0eN9KEcpPrRFvVrodN+hLewIXjem
	WY99Gt9Hl/VGOEEsN0IbTTXYTitPDHMwrWjusuVrL5UDnf5JR6pLDGuf6/olWsvnnouqekfKTqq
	m6DO0ycupYIPdSISro5efxWZ59K65GIlTjumhO2AJZqo5VFw==
X-Received: by 2002:a05:6000:4201:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ec1f679f74mr4763969f8f.55.1797536521930;
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm16226305f8f.19.2026.12.17.11.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:01 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2] spi: pxa2xx: Load idma64 before the controller drivers
Date: Thu, 17 Dec 2026 20:41:57 +0100
Message-ID: <20261217194157.10786-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On Intel LPSS, the DMA channels of the SPI controller come from idma64.
If both drivers are modules, spi-pxa2xx-platform may probe the controller
before idma64 is loaded. As it requests the DMA channels only when it
probes, the controller then stays in PIO mode:

  pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO

This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
idma64 about three seconds later from the root file system.

In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.

The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
mode: it drops the end of a reply that is read with pauses or at less
than about 4 MHz.

intel-lpss has a soft dependency on idma64, but this has no effect if
intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
with an LPSS SPI controller are probably affected, too.

Add idma64 to the soft dependencies, so that it is loaded first and gets
added to the initramfs, too. Move them from spi-pxa2xx-platform to the
core module, so that they also apply to the PCI driver.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

v1: https://lore.kernel.org/r/20261215232227.2415847-1-christophm30@gmail.com/

Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: idma64 is in
the initramfs now, the controller probes with DMA, there is no PIO message
any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 1 -
 drivers/spi/spi-pxa2xx.c          | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..b8aef1cd50ab 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,3 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
diff --git a/drivers/spi/spi-pxa2xx.c b/drivers/spi/spi-pxa2xx.c
index 6291d7c2e06f..568cb0cb5275 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -1537,3 +1537,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac idma64");
-- 
2.56.1

