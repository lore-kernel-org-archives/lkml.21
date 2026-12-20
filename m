Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760613;
	b=US8HfMckQbY9Rr3YXy6L9p3sX+TLHIXI1XX3+apXr8uzLBOSllSS+y6wG7Ao02L0EZVo
	 bHQji8nOzml4cFbpAVxLTZajYSG8kz7dGB6s6HkV/V8tUvfVFkRPLj0Q+0YW4GHzsSTM0
	 U3wLNnWzzgT9GyVjlA0P6/qhSz5uHDjZVFkIDB8Ytx/sKP6eJuu4MlPLkJsWXqpqGX9UO
	 tSV5aAvp6a7CsUA6eUf2KsNLT+MBLIUb/6dDH2hvdcDGTYCDDQqapiNjVPtE5LSp1p+4Z
	 5uPy5DEZeuDOEA9Nyim2LxVG5Ir8KXE+MRW+y27b54kCsWR4PZvWNA+zlmeO6wPjpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
	b=cCeZIa/0UmEkb6SNl1DxS2lzeCxLgOFb9Y2IL5mwHMZfBAyc5A8CrUIXDrFTzylSIYtG
	 J9e4EHKeLA9CQSgjuAEwPLVJGZ5hHVGw6QRIMjRkn5PUAIuR5orukjh/NTk/1/7RTcDGw
	 wOu+G34HeX97iR5eZn1yfgqxuhZuCELI1D7Bfc3zJhoBsNTqfsjwV5gRNn2gweg60xB9m
	 iKV9Wf0YPAOAh9GAoSAdLw4znqM8YYTJrRHGQR7VkIxH9pWCjRYBeAhpgk3+PnndqUJm6
	 REFEqtjPk18P4se5x6KOuSyESGp0Cuwmdpa5Xf2MSqfZqZlLSWSEFOvdKlwuKiNJ+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQVs23bo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192DE606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQVs23bo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so13571525e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797760611; x=1798365411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=GQVs23boaPwSPG7ub5M/SLYoFi2Zz6zP740njXm04QfhKGGsXxTyTc1KhqB8ddxCO4
         g0C2U2ujazVhRj5rL6FRIMrFmhkEOyG3KXwY6N3yaGdiiWRyZ1Dj3Fic9rNFgFu2jCoG
         4GgM1eYOMYsWn/+U/L6QOV9PbmiLjg//hoEsQd596ma52PLwAdbyhMPwyF0Q9zCUDkSE
         xTxU7/3DRpgMUjH4EJwCTpmLAadD4XaPCft789hT1YDpN8KA767Y1b/FRLoNr0rJhyHv
         LzOiCvq9BSxABPvFsEWaIrr6DRgjQUBABvLA3UDmi3mGoGKtkZEcwuQLUnvLh6IMXNhn
         gHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760611; x=1798365411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FyzlE3Ij1znmot/IwUCiH7K5UY85m7rOwh6NdChmLGY=;
        b=sqQC4PQIlIvpzkh6OZIxG6JNobQmP9nHppHelLRZ9xakVZMzb9v0cEm6z91yfPJCIL
         AIfdw2pjtxHgoPxeaEpA24ZmPxwLKrmvhwf1MnxG6xBG3aQojhzoWoaFnUAeE1+q8Boh
         Hpq7196FZ0t4wGy08IHTaTSAV0nrEh3lMGDodO6ezFOLEVdRFjgvVWXKLdjoxvcmY34x
         oA10R7vxrdZ3FZoBQGWLakcYHOKSe3HTOhJb56N0sFfo9B+ibOC2d8miEO2tUi8jNdVg
         iJu6Fq5yawkz+LEjJh5WGMksgpu3ygLIO3tQVYdkTXK95bGES3blTCRfy2WttA20KfgL
         LvaA==
X-Forwarded-Encrypted: i=1; AL+hErEEjToR/IYRf6mqiQtQ4aVieWyxqAL62Oqf/Mj0KwlrhjcNNH+qz/wl5gQ83ku9HJL0DDgeLSbKRwJZAxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uED/GukLvQJxyytO7GQpxpVeTsNCpqnDYqsU9qjrRN/CMEVmVHB
	cLyxoLaKWa5QlaTIngez5ntL/2YiQlbWU/3WL23fiqfOt1/fHMKfH4fx
X-Gm-Gg: AZFdTZcDnffT8vvA9g4uAjeaYBHoDuqH2+cjJTVx7bcBDKVRIYSX9MPnNfypkKWOtEC
	xCrAnsYN4h6atLFK+dnazfzHobfk0S3Mm6mI49DnK5BWOi/p8e8xlHnDEPn7J3s77SRg+Y0G0O/
	D9+1m8BA7AGJYAffzU4Wc4aSEjEQ2NOM5Gl+F8JjX0gzVgATVNHC2ldh7Apx7upwzK7e7IPbexR
	BcN03KkL/21GlKv2RB7hD5tSufIjxO9C1DujrxbTZHJfLl5kaRFzWjTk4pmDUj2mRkzhAUabfch
	uwafPP0En+m4A1EBFreSviPuxamtATiEzoYMQ+029IYyPCeybPeLbNmepZ0yvOEgHCcPO73e+g5
	3+5KQyFPYTheExll0WR/jSyM3hPWEMN2lDATzurzyEFwtWAMG4ARet/omrhtvlRbAsKCCpodaVc
	FscJlw731MkVfdT5Ry6jaEyUUoSM1VvWFZbtsJhzBIx/ZdObXvRPKDZKwrofaMBQQQQzCvhk0iG
	7rQcD5CGjYvPY+B/27RVI3U8L4JMRHUWQAfXLyPqoIXi0i9tPrFMm47fqw+oBKQ9eQ3vSPG7TSd
	Xm9uV89AOoEqjpLkrv5vLFhprvg+GGd/a9AXzzl7Puw3PnVI5hDqS90397QScAiW5LC9paEU1yV
	37y/UC6v+h+eRhOQpOUVRnYgNnVb71acJCnGkEsHh55+yaoDu6BlfZMQVua4ccyJ2p0yQaTIlX4
	ATsF+vj6tuO95OwW/9N7oOowGTRDlXgrhbyGsU9ikkOTEZRhcnai9O66EZb91M6fI0Nuc=
X-Received: by 2002:a05:600c:440f:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdbba83d48mr16520895e9.3.1797760611224;
        Sun, 20 Dec 2026 01:56:51 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm127329315e9.13.2026.12.20.01.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:56:50 -0800 (PST)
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
Subject: [PATCH v3] spi: pxa2xx: Load idma64 before the controller drivers
Date: Sun, 20 Dec 2026 10:56:47 +0100
Message-ID: <20261220095647.660606-1-christophm30@gmail.com>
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

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v3:
- Use LPSS_IDMA64_DRIVER_NAME for the name of the module (Andy)
- Drop the Suggested-by tag (Andy)

Changes in v2:
- Move the soft dependencies to the core module, so that they apply to
  the PCI driver as well (Andy)

v2: https://lore.kernel.org/r/20261217194157.10786-1-christophm30@gmail.com/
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
 drivers/spi/spi-pxa2xx.c          | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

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
index 6291d7c2e06f..3dea8ce87b08 100644
--- a/drivers/spi/spi-pxa2xx.c
+++ b/drivers/spi/spi-pxa2xx.c
@@ -10,6 +10,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/dma/idma64.h>
 #include <linux/dmaengine.h>
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
@@ -1537,3 +1538,4 @@ EXPORT_NS_GPL_DEV_PM_OPS(pxa2xx_spi_pm_ops, SPI_PXA2xx) = {
 MODULE_AUTHOR("Stephen Street");
 MODULE_DESCRIPTION("PXA2xx SSP SPI Controller core driver");
 MODULE_LICENSE("GPL");
+MODULE_SOFTDEP("pre: dw_dmac " LPSS_IDMA64_DRIVER_NAME);
-- 
2.56.1

