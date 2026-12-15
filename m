Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374357;
	b=AhbnQKlpiBNrnuz8QdLSiYDWQpwF9LtHCsz/qkW25c8aBql2SidlHja+nNyNbNgZzDoc
	 Oy9QFn0CgVSSumyQu5q3pgWLbsT/E63oWpbrbX7BaAS1aildLV7wsvB1QFy22k8owNPKd
	 4fncXvaTwVGTGomNTeMrCo/GWclGMp8sNBOK7GXTGEzwI5/pPanDgXomf2YdhOBbQaDUK
	 sywmmixCuqk8jtV88LBokELYhV8FruPoxp8qejIu0bU6fwMY4sPrrBIqs99tz8Phs/E2l
	 fp0dpZ78temapaRZtZ9XT4suTOEMquqym+j73QGzEchCx3PgtBjcVa8Yq6wefHQwmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0RJKKBr3tIiROVeqiXrfv0TNHxLdktYvjz0uKhbutIM=;
	b=b25t0k1QPN0GYbam1/7mPODwraN0IqVY/+wGTJ8qCe5Q7vxrqCuh0af1+fG6Imqk9orV
	 6/tZrX/Fmo2+Y7mkusqzCQ61UK/o3GQITiIi3+x3+o5J4GJ0Dao1XjPaBc8XolibLQ/bq
	 2IMrZ++3zeTkiVWXePLdZ2+yRkDWUf/AqD6fTCn0UHxSw+bAISvRbxdTIDmJEQmQZrjKH
	 Y59VbVOMp2wbCLtZ8a8epXNpmFrSF1ggJIO5D8Q1NbDL89kD3wqGzPQjW4H2xEUZZ2SyA
	 iJnzFSBeADHyN6tRZ3dqeaCaHcocmsJjmpKgw1n1lR4FCnETL/g5RJn2lw6LnFfkqAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZfseLlt;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18962606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18962606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZfseLlt
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so1010791f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374355; x=1797979155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RJKKBr3tIiROVeqiXrfv0TNHxLdktYvjz0uKhbutIM=;
        b=HZfseLltHbk3aPoZWx9lLyWR9iW10U+wNNfUZU6LQJI1emaMGOmzZMquRwN40yf1I5
         4XcIAMgLt6GTsxFCVF+6u9M+ZvWqZTBewJeQD/dukV2rVKGoAfSNLKzMebqkn2ENYtqY
         +8IL3Va8DbPqYyKBBVdhOlTFh6OBegDgMf95H5IOn8evZBaoMQjXLwpKgW7yDnKmrye7
         Tq2eqt3cnGZaC3rHdz6i2ew+ojWJJXtK3/ydTDJ8fn0q6VTxkASFhvWYEsn1SQfSu3UY
         4Tq6Bj7bue/Jh4b3Dc17MxMNMgIjTIeIdDk+83YC7f6keFeQqbUYLyqBG2OwgZhC7eL5
         rAzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374355; x=1797979155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RJKKBr3tIiROVeqiXrfv0TNHxLdktYvjz0uKhbutIM=;
        b=LzGkoE4nXVaGSC/79r7gjPDlUl0KHRwQhN/Uyy0IfawsTJp7OwgWbEo5XD847bfdHc
         5LwhkxiaDhoESUNi5PWBJ4FdZ1sCBctQrnfOwZ03ZnKqQ3MVVmRKV7jeF5uXC8jfJhrX
         jwI0lQUIfDA5bwpx9nsUZWYwY8aSTXS9Co3ciGctx1k5W+Gu/s9nMtOnY2I+w2nQiWBB
         iHvbIGmW4L4u7JbjGRbeoEDSIOI6IK8wJ0Inl+PbNTAg0VImTpUuL3uGlC9o982cMe7l
         8hPTauyvVSiQZni/l8+dfvR8otHrXjmXy9L+V7+iPRU+9zDmignw+82bo00hqMk409jQ
         XXow==
X-Forwarded-Encrypted: i=1; AL+hErEgUklmjrl1btbKW8cfMk/Cp0NnTC7nwwmakMda+TMChgBKrlwsekjXa4fX34XtywtOUG584kGsNVmnL+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDbLnN/uHFdYBp+Drgo+mJxH6Sxt5XLodh3MtDkkKraXfAS9YK
	GZqgkVG5knum6JHFW5D9JLNeA7eJoPkpR/3ExO7Wxk0FLFSxGHdtrGdI
X-Gm-Gg: AZFdTZcDhKiOF4TeQ5h4lDPUqZz+Ykt9kdNayLXN/WJH4VhDiw9WDiEnRnjEgTcknAd
	6vnJCoy7VatStO8dkGlYvDrbFttgMl1O5wXEJyY4NlITDIcBKSqy9gsqgoU/Kuuob47CYSJlnoC
	DVGBgGoNctUOzfbjUDPEWi5rEXVby6FOUb1+Yd7w2emwf0awEoV5TEMAFb6D1ldVThTWPuGUZUQ
	aVGVxU+EEeKSEKlCU/G+isOebwbUwkP0/pRw6CU9MlnMHbHNpm408aypq8OHzJoao5PG7GZqTFN
	6OyalVm2cK4p6OHQjyWXNBTHMCmtlbaOU+kAyz17Lfye62Oou+vO3TOBWT1yEIc+W7PSz9Mviiq
	FJe6Wi1TJColVUdqXcyaWNLl1Kgh5eBsXarkERvhSIIljFbn9qtUmCafdB/ZjygIAxt+mv+8038
	ScJijcjDH+lq3MH9U67mSYKi8vUoy6Zl+vM+Vgx8qoXUnAieS0Gv/GeM0tW4ERuMS5Dxvc8W3b9
	60JQ8QHOorq23Wsgrz9T8QOmfbFDQzw3+Xy6+44wPOA05Jcp/WE1lteLaIS9BIppb49GxuFcemY
	P9m74lYHXLzpe3deSmPxbtdR+iIU
X-Received: by 2002:a05:6000:2888:b0:4e0:806d:6cc4 with SMTP id ffacd0b85a97d-4ea7e41e5efmr508206f8f.12.1797374355429;
        Tue, 15 Dec 2026 14:39:15 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1390809f8f.2.2026.12.15.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 03/10] bcma: host_soc: Add support for an embedded WLAN bus
Date: Tue, 15 Dec 2026 23:39:00 +0100
Message-ID: <20261215223908.177979-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BCM47622 has two WLAN slices, each one a bcma bus with its own
ChipCommon. These ChipCommon cores have no flash, GPIO, watchdog or
SPROM that we can use. Add an embedded_wlan flag to the bus and skip
these parts when it is set. The flag comes from the match data of the
platform driver. The compatible itself is added later, when the bus
can be scanned.

Also update the help text of BCMA_HOST_SOC, it is not only for BCM47XX.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/Kconfig             |  4 ++--
 drivers/bcma/driver_chipcommon.c |  7 ++++---
 drivers/bcma/host_soc.c          | 10 ++++++++++
 drivers/bcma/main.c              | 28 ++++++++++++++++++----------
 include/linux/bcma/bcma.h        |  5 +++++
 5 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/bcma/Kconfig b/drivers/bcma/Kconfig
index b9558ff20830..3c0334b463f5 100644
--- a/drivers/bcma/Kconfig
+++ b/drivers/bcma/Kconfig
@@ -33,8 +33,8 @@ config BCMA_HOST_SOC
 	depends on HAS_IOMEM
 	help
 	  Host interface for a Broadcom AIX bus directly mapped into
-	  the memory. This only works with the Broadcom SoCs from the
-	  BCM47XX line.
+	  the memory. This works with the Broadcom BCM47XX and BCM5301X
+	  SoCs and with the WLAN subsystem of the BCM47622.
 
 	  If unsure, say N
 
diff --git a/drivers/bcma/driver_chipcommon.c b/drivers/bcma/driver_chipcommon.c
index ca268dfcb1e4..781334982c78 100644
--- a/drivers/bcma/driver_chipcommon.c
+++ b/drivers/bcma/driver_chipcommon.c
@@ -184,7 +184,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PMU)
 		bcma_pmu_early_init(cc);
 
-	if (bus->hosttype == BCMA_HOSTTYPE_SOC)
+	if (bus->hosttype == BCMA_HOSTTYPE_SOC && !bus->embedded_wlan)
 		bcma_core_chipcommon_flash_detect(cc);
 
 	cc->early_setup_done = true;
@@ -192,6 +192,7 @@ void bcma_core_chipcommon_early_init(struct bcma_drv_cc *cc)
 
 void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 {
+	struct bcma_bus *bus = cc->core->bus;
 	u32 leddc_on = 10;
 	u32 leddc_off = 90;
 
@@ -200,7 +201,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 
 	bcma_core_chipcommon_early_init(cc);
 
-	if (cc->core->id.rev >= 20) {
+	if (cc->core->id.rev >= 20 && !bus->embedded_wlan) {
 		u32 pullup = 0, pulldown = 0;
 
 		if (cc->core->bus->chipinfo.id == BCMA_CHIP_ID_BCM43142) {
@@ -217,7 +218,7 @@ void bcma_core_chipcommon_init(struct bcma_drv_cc *cc)
 	if (cc->capabilities & BCMA_CC_CAP_PCTL)
 		bcma_err(cc->core->bus, "Power control not implemented!\n");
 
-	if (cc->core->id.rev >= 16) {
+	if (cc->core->id.rev >= 16 && !bus->embedded_wlan) {
 		if (cc->core->bus->sprom.leddc_on_time &&
 		    cc->core->bus->sprom.leddc_off_time) {
 			leddc_on = cc->core->bus->sprom.leddc_on_time;
diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index 50816d7bda2a..c2562f177331 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -9,6 +9,7 @@
 #include "scan.h"
 #include <linux/slab.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/bcma/bcma.h>
 #include <linux/bcma/bcma_soc.h>
@@ -165,6 +166,10 @@ static const struct bcma_host_ops bcma_host_soc_ops = {
 	.awrite32	= bcma_host_soc_awrite32,
 };
 
+struct bcma_host_soc_data {
+	bool embedded_wlan;
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -205,6 +210,7 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct bcma_bus *bus;
+	const struct bcma_host_soc_data *data;
 	int err;
 
 	/* Alloc */
@@ -223,6 +229,10 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	bus->hosttype = BCMA_HOSTTYPE_SOC;
 	bus->ops = &bcma_host_soc_ops;
 
+	data = of_device_get_match_data(dev);
+	if (data)
+		bus->embedded_wlan = data->embedded_wlan;
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 72f045e6ed51..4b35604260b7 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -348,6 +348,10 @@ static int bcma_register_devices(struct bcma_bus *bus)
 			bcma_err(bus, "Error registering NAND flash\n");
 	}
 #endif
+
+	if (bus->embedded_wlan)
+		return 0;
+
 	err = bcma_gpio_init(&bus->drv_cc);
 	if (err == -ENOTSUPP)
 		bcma_debug(bus, "GPIO driver not activated\n");
@@ -421,11 +425,13 @@ int bcma_bus_register(struct bcma_bus *bus)
 	}
 
 	/* Try to get SPROM */
-	err = bcma_sprom_get(bus);
-	if (err == -ENOENT) {
-		bcma_err(bus, "No SPROM available\n");
-	} else if (err)
-		bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_sprom_get(bus);
+		if (err == -ENOENT)
+			bcma_err(bus, "No SPROM available\n");
+		else if (err)
+			bcma_err(bus, "Failed to get SPROM: %d\n", err);
+	}
 
 	/* Init CC core */
 	core = bcma_find_core(bus, bcma_cc_core_id(bus));
@@ -488,11 +494,13 @@ void bcma_bus_unregister(struct bcma_bus *bus)
 {
 	int err;
 
-	err = bcma_gpio_unregister(&bus->drv_cc);
-	if (err == -EBUSY)
-		bcma_err(bus, "Some GPIOs are still in use.\n");
-	else if (err)
-		bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	if (!bus->embedded_wlan) {
+		err = bcma_gpio_unregister(&bus->drv_cc);
+		if (err == -EBUSY)
+			bcma_err(bus, "Some GPIOs are still in use.\n");
+		else if (err)
+			bcma_err(bus, "Can not unregister GPIO driver: %i\n", err);
+	}
 
 	bcma_core_chipcommon_b_free(&bus->drv_cc_b);
 
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 17fc50190014..f71e96b53121 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -343,6 +343,11 @@ struct bcma_bus {
 	bool host_is_pcie2; /* Used for BCMA_HOSTTYPE_PCI only */
 	struct pci_dev *host_pci; /* PCI bus pointer (BCMA_HOSTTYPE_PCI only) */
 
+	/* BCMA_HOSTTYPE_SOC only: WLAN subsystem inside a bigger SoC. Its
+	 * ChipCommon has no flash, GPIO, watchdog or SPROM for us.
+	 */
+	bool embedded_wlan;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

