Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161671;
	b=E7rwJPNlcIqU69At5XvpQBa+zOzh9CaleTOyhz1ykRmrPWtT+KKbC7aTFAWFcL+uDarN
	 eKlSfH1rIyz6pfRnBivxQLUHAUFqXO9cMAGwcWpyWp8766wAKun2DybMD+Bj9l23hnnmZ
	 IY8fcFUKNuv5XjtEsjk9UIBHUduy9AMDhDkjkYmIIYVkjwEwVswBRbx/oFdsbCSdwhQMM
	 J6jo8RNmTvf/OUGL4ntwdEhilcUmvZ9n3df2hqOgizGhKaOMrHwC7R3b6fZlwmAPBX6MH
	 uslOUn4MDzP0a68zOeVKt7aZfPoakjIgXPVRZa/Qbu/4vis4ncTiSWMvCWr0+gzLx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
	b=fpoaJl9kT1njtRhjXA+3GJEMCWJ9+SUjJZ9/V9sa9+6EbblwkahbL4IO+lDPsO9hul2U
	 midOQY/WEMxb+KSfd7+xGz/gCNgRb+gMpenFf2F3Q37oRnNBVSN/H230MWMmtx/DZSu6K
	 cEA/LQmHL9QpYuCjRk+T18RixRSaEKN07UEnYG/JNH0Jeh1/RZdg5MMMxw1kHWn3br+JY
	 CExi0VafABod1Kt7/lWGgpmn/WxYPuy6oO0xqNLpC0TkipK7Xz4QAhtrbRUZ7MIayMVvn
	 KRVnWBtBplNIxmZHq5rbB0jM2qyXlQL1Sf4wuX+TeJ2Fy/uYuEACikDZw2IfoQOqDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuFT9Eqh;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1572606A6BA
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1572606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuFT9Eqh
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so444427266b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161669; x=1797766469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=iuFT9EqhJSnqvwpb0DmuvBELuUgMpNSjbOcbvonCNUJVsO8Gvo7HwWSHPfsKI5LbYH
         cB0IhuH5Dsyy+uQr9FIAJYqrOrF058OLQbkDDPE6dnVsPkNdU+bZVFrGJR2846e0jwtt
         ESIFO64mIPNvjxzN9sh8P5aa97AzwQDBSpUPFyuXmKfrv5vdSZTzMzZdMxsO2maRLgl9
         +EiiMlxjlw4Vau16yeYjCfNobJQQwP8870d7vHDhWVpIHjJXPnBVrK3u0B+kyIJ3LKVR
         5XcNsYJaMtvMN6zppBrQyLlmtuaBKGyY7ZbmVVB064P/3RTDPvctEOQLF76Rb/8Fon8j
         DX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161669; x=1797766469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7iVIN+t5tLKPlkyjrgOEwo/I6WCMuhOdNWd5r8lgUh0=;
        b=NFhaR7feTWmeeOgr1wp3+khkilCJv3sfghpNjU0WfnL1qiL34v/ZsEq3Ultdr7EOy4
         KZmgx9vsr9yRYekGs8cR/5kaiZ5C8Jhcfxwd9oocsTCa12pFFk4GyluGt8gzwP2DrYvR
         920j/q3b5MxvDyaRv1DSQtpmWKF1SF2Eb7nOBbLWuVwAOzHx4X3xfXox++B4Z0Zk4rrz
         cNsU+LP4EMX0IYsNJpm0SyprdcwCUGjjIqX4lwhwypYqUeyyit83OkDoGThY6Sm5DtO6
         iETrwriqfV0ueHUW9iHz1hbXAlOImWGMBSCjMIfKKs8hDM4zV+L3oubhUlN67kFIbEHy
         bfCA==
X-Forwarded-Encrypted: i=1; AL+hErH7X1A6/87C+SWc3fSXswsyGS79XCHtr9xMUaXH+kFXtj/uiWs3noZvUYIQwpK0EvYKEYbG6w6UcajrMg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwWMI261D/0j4eciQFRXediArggbOIaFDDgZQTnv4MyxXPSlvZ
	+SEc/oVB3OvfZNfhFx9d1O1I1AexJ9I2wcZ5JKPsHVZ6My/d+H0UjejS
X-Gm-Gg: AZFdTZcIwIVdpmk2140LO4yl3mf8Dp6gfHAg+gnqyKzexNHvXXYG/5rZUW+6urVE59m
	1nmvqbeou6VfqH7tEVmoJydd45bDFwWeMjj7vg8OMd0nj834kobfcROTJDJKJlSsNDZkRIM78+o
	npNXMYuhJdQt4b9ryWJWw8fUwAnYB/o/fuQ+gZVkHfm2CZNFFpu6K/4/fXdjrIqTDUT7I+i6p61
	5TavNeWQu8Zuka9JHRMTt88FTYDV0QvSuyuKqBz8/MYFU7KHPaGXzy1RTTx84VGy12jW11n6RWQ
	IUiQrxJpltcTNj8/9YP5Ly6ynPDmeTdqhssF09r0lTqFG0KG4U5VLCqVv8uHqDicbjw0rk/yEDP
	vYUf8JJEIir0PjX8NuzSOSA/9ursX3bZN0m8yB/H8zv1p3SfjSzYJUkXNNLEzd6RMeIOGBERR1U
	Y4RoHByLGLgmQKzNwb77nVz+a4xs0u6Mq/wEahXUZYFsbnrJaVu+mhN26co6O2zmxRC4rPoYl1i
	vKdS579c1XLTJBJ/S1Q5XQa+1y20bWawAtUSbS4blP+NKfNodW8+czW8Hcbb5hkeQkMFThJlbRh
	51/NpVokdrc+Hykx29uMBBE1KYI=
X-Received: by 2002:a17:907:9d11:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c55f397dba9mr197017066b.18.1797161668857;
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm56332166b.81.2026.12.13.03.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:28 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 06/25] bcma: host_soc: Add support for an embedded WLAN bus
Date: Sun, 13 Dec 2026 12:33:41 +0100
Message-ID: <20261213113411.2139181-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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
index fd91a39f02c7..e481a1138ff3 100644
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
index 20b1816c570b..b40618a4fb43 100644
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

