Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207682;
	b=qWMYSpUnOSgaBfgvdIi13tF5wondiqqy1CjCM9hoYxa5efL0P9/5Aq3uz/YH0NSPxaXh
	 13FTbDEYJGMyHQ2uXv1fihcERiZ769X5L7FyXgA77rE2dF1+lncpRf7nrJ/I2IM2NUzQf
	 dsGcG7CDt+J6ZYtAYg/41TiQF8OAttJW3/PKp9X9qmmRJqHbh0gRHvBfeYU2ezvjHAsXf
	 XTK1CskoCCNmis5lSgqivjeVIL7VsgRU0KlcC7ts4bvcPcz4YlBtlRVR7mcDonVNVZsao
	 ZH9V22u4w3185M0B38Mm2SQ3ktrFmmvvZKqSzQ1U6NRb5ystZfG42DkKGKD/7ibqi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
	b=xAGssL6JlB0dgKnc4IF+n6tPjNhy3Y0oc5X83HYwMMk/Jv3pbCOa3he6ynt+R+OUH9V+
	 cWZ6AlRabJn7FPV6W/uNPjYCHHQ34BHF+gwXnNkX77N2C5ptjfOxVdtY2DIK0DaPOeOIK
	 9VxSvlHETSN5BLwzfiB93X+WpNWk0s50DOZ9HNU3HuRxSReeRXTD3b1Ps1l0vcysN9hVw
	 g5XYHKYHpZIBhJz1JGnJjKhZ6AYBClT2mdTYpRlPbmyge49dlApxGYhvqjoeGLWBNzIe4
	 7zSFrh448satZMPnvNCHhUZmFhqrHYiXH/dyIcy3Cy3s16y5wMMI1io5D67E4LAA9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UQSCx1RS;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F78F606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F78F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UQSCx1RS
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12297984f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
        b=UQSCx1RSnhB9iaC2u0GexvPxOzJf20lejofIoW7KoNUW/JreepE/eM46QJGiMFk/+R
         Us/PFEp3h2NzTk8IxHQg+nkeYiKfZ80zI54yd6IdwVlmvuYVi15utQaizMotnHm1Bo5k
         asoeiBLX0rGSIkryG+QP4us+9i9lo5yDc6YQrMVdyEl3cYnh3LrTNTLlu4qeaHLZ/bsR
         zi8NPRhNdeKlkMutv1PD/yB/HiuhObq3XTS4i2GOgp+AVlzVxJy29K9niF4KqYXMBT0n
         82H7reUdwAF/IGeuU1SldLeotCfb68u7aDrk7/CEZB315ZLrA0h9cdPbmIWj0WoUHqjv
         Ca3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsojjPxCmefPU3ypMMMRWiPilwS3H2Dteiw0UIxzxEE=;
        b=O8vTVEYsyAcv9ij0sqHDvwAHL+9jLq6QiL9+8yTbKGiydGUoTVzkMHsa0kd483oqau
         +LJpTqyIfJ1wJPna+HId3J1xoTLPZ7IlbXTGGXeUzLNjVL9vusBh4qVHpqjPnqspJDQ/
         ZJWgayhadb0eUnIckrfl91dLNIPXg0sTETPpvGNqub8fo1nU8QnCCq8rWM8Yov2+Niht
         ErmmD4CQjuKtQ466NQ9GoDmM5iQpsACjYgDYTlof5R/U9q/aiFYO+arqbKkxGp6ZRPwm
         jd82GbRvbA8fBp51H77XtF6tonlgWhO/fFuvh1UlhiTFoeEj91ebAPGmUYT45Odgu4kl
         FaPQ==
X-Forwarded-Encrypted: i=1; AL+hErGl1sVJXckCrqvW7UmMqFjUb7q86KcN2LIy1PM3HYXj0b/X1hV6KiCBISUAKVUQJ+yfA30QAerc1hiLP3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8o3a/z2tWOUBFGBQmNMO+Tn8a6RJWDEe4eY6Ley6U1mx+UXyz
	PrAM6KmNX6ySUHTdaXEeYCejgIhJAUJ1dw1N1w21xJn20+GsS0YZZqJuSluiM4gj2Uc=
X-Gm-Gg: AZFdTZfyH7Cz65xrYqql3qaQce+vKgPGDgZvgAQ1LM5Uo1rmYjAG6RsYGhznhaGlsiM
	YUydeHJIfL3JQxg1trNJhV7uTHCXEetYKDfwU7gc79LTGdY86MHDdiU1nxs5S0XC+5JvUmMkupt
	tbl5GvcALC+tv9IKBUXRFU+YXryRc9iq2GfT5MZ4xmAkk+EbzuGCBDhNEoFZzlcEWRsDJ53gKmU
	3b6Z9dCgY7MzqRC2LhziMmND9HX9c1Ntc7ta+RtdJDAQIqYbWWhnMq8LPy39d6eRoMHFDXQgkrP
	0MNHyjerbXhBJ+iPDeshfSfGkdOjbaWkOq6+O/ZUpKnkzHqyXfh2U+HIEX6daQrzw7OYwYI9aST
	wd6nYR9PZ3M4L8EtlZ1jSMjGt50h1n+N9QV5OszqmvDMffyzy58lxUhmykJ+jDBo+k6CuaU6y8M
	F4QAY1V+evB9mwMxzB4KOEPcw5IDkNcKbjIOfj9jRwjmFGbxOd5b9s6KDIowGob6P15iyhO5pn9
	FJGk7NPGa34Jds+6f2BmLxCch86//S6acSOuwTGClV9nLpHgurD1WVzOX6LsQJocPvvsC9Y7Rlr
	1WQRA+ysxiKU+xPKMpikP7Y6pcR6zUrs86WyKvut957tMqj/K2BlT14WPsJT3KRSLm3emcn78r/
	115ZBtbDCUGPU/MDgrreky9z9TlfWZKD8BtMUkdLFUsectV6mkOtipL9vrMyErrq/eYM0LsjIlG
	XvKRkGSDb8Gy4kusHgJhZmtwFZIcRxDrDQ9E6ImzaSx4pqQEaOH3RzhpqqnCe9PbVbBA==
X-Received: by 2002:a5d:59c3:0:b0:4b5:b60:4814 with SMTP id ffacd0b85a97d-4b50b60487bmr64581671f8f.54.1796207680376;
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm70936486f8f.25.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 11/12] wifi: cw1200: add XR819 SDIO support
Date: Wed,  2 Dec 2026 11:34:30 +0100
Message-ID: <20261202103431.3727508-12-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
card on probe: disabling the function leaves the host interface in
queue mode, and a second firmware download fails without the reset.

Use the board MAC address and GPIO interrupt when provided. Otherwise
use the SDIO interrupt.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/Kconfig       |  6 +-
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 97 +++++++++++++++++---
 include/linux/mmc/sdio_ids.h                 |  1 +
 3 files changed, 90 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/Kconfig b/drivers/net/wireless/st/cw1200/Kconfig
index 03575e9894bb..8c2f759d8bd8 100644
--- a/drivers/net/wireless/st/cw1200/Kconfig
+++ b/drivers/net/wireless/st/cw1200/Kconfig
@@ -3,7 +3,8 @@ config CW1200
 	tristate "CW1200 WLAN support"
 	depends on MAC80211 && CFG80211
 	help
-	  This is a driver for the ST-E CW1100 & CW1200 WLAN chipsets.
+	  This is a driver for the ST-E CW1100, CW1200 and XRadio XR819
+	  WLAN chipsets.
 	  This option just enables the driver core, see below for
 	  specific bus support.
 
@@ -13,7 +14,8 @@ config CW1200_WLAN_SDIO
 	tristate "Support SDIO platforms"
 	depends on CW1200 && MMC
 	help
-	  Enable support for the CW1200 connected via an SDIO bus.
+	  Enable support for CW1200-family devices connected via an SDIO bus,
+	  including the XRadio XR819.
 	  By default this driver only supports the Sagrad SG901-1091/1098 EVK
 	  and similar designs that utilize a hardware reset circuit. To
 	  support different CW1200 SDIO designs you will need to override
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index b992f6cd6e79..da7b0aeb50aa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -18,6 +18,9 @@
 #include <linux/mmc/card.h>
 #include <linux/mmc/sdio.h>
 #include <linux/mmc/sdio_ids.h>
+#include <linux/of.h>
+#include <linux/of_irq.h>
+#include <linux/of_net.h>
 #include <net/mac80211.h>
 
 #include "cw1200.h"
@@ -51,14 +54,27 @@ struct hwbus_priv {
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
 	struct cw1200_platform_data_sdio pdata_storage;
+	u8 macaddr[ETH_ALEN];
+	bool is_xr819;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
 	{ SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_CW1200) },
+	{ SDIO_DEVICE(SDIO_VENDOR_ID_STE, SDIO_DEVICE_ID_STE_XR819) },
 	{ /* end: all zeroes */			},
 };
 MODULE_DEVICE_TABLE(sdio, cw1200_sdio_ids);
 
+static const struct of_device_id cw1200_sdio_of_match[] = {
+	{ .compatible = "xradio,xr819" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cw1200_sdio_of_match);
+
+MODULE_FIRMWARE("xr819/boot_xr819_open.bin");
+MODULE_FIRMWARE("xr819/fw_xr819_open.bin");
+MODULE_FIRMWARE("xr819/sdd_xr819_open.bin");
+
 /* hwbus_ops implemetation */
 
 static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
@@ -143,6 +159,7 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
+	unsigned long trigger = irq_get_trigger_type(self->pdata->irq);
 	int ret;
 	int err;
 	u8 ien;
@@ -161,10 +178,10 @@ static int cw1200_request_irq(struct hwbus_priv *self)
 		goto restore_ien;
 
 	/* Request the IRQ */
-	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
-				    cw1200_gpio_irq,
-				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
-				    "cw1200_wlan_irq", self);
+	ret = request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
+				   cw1200_gpio_irq, IRQF_ONESHOT |
+				   (trigger ?: IRQF_TRIGGER_HIGH),
+				   "cw1200_wlan_irq", self);
 	if (!ret)
 		return 0;
 
@@ -304,11 +321,28 @@ static const struct hwbus_ops cw1200_sdio_hwbus_ops = {
 	.power_mgmt		= cw1200_sdio_pm,
 };
 
+static int cw1200_sdio_core_probe(struct hwbus_priv *self,
+				  struct sdio_func *func)
+{
+	if (self->is_xr819)
+		return cw1200_core_probe_xr819(&cw1200_sdio_hwbus_ops, self,
+						&func->dev, &self->core,
+						self->pdata->ref_clk,
+						self->pdata->macaddr,
+						self->pdata->sdd_file);
+
+	return cw1200_core_probe(&cw1200_sdio_hwbus_ops, self, &func->dev,
+				 &self->core, self->pdata->ref_clk,
+				 self->pdata->macaddr, self->pdata->sdd_file,
+				 self->pdata->have_5ghz);
+}
+
 /* Probe Function to be called by SDIO stack when device is discovered */
 static int cw1200_sdio_probe(struct sdio_func *func,
 			     const struct sdio_device_id *id)
 {
 	struct hwbus_priv *self;
+	int irq;
 	int status;
 
 	pr_info("cw1200_wlan_sdio: Probe called\n");
@@ -327,7 +361,41 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	self->pdata_storage = *global_plat_data;
 	self->pdata = &self->pdata_storage;
+	self->is_xr819 = id->device == SDIO_DEVICE_ID_STE_XR819;
+	if (self->is_xr819) {
+		func->card->quirks |= MMC_QUIRK_BROKEN_BYTE_MODE_512;
+		self->pdata_storage.ref_clk = 24000;
+		self->pdata_storage.have_5ghz = false;
+		self->pdata_storage.sdd_file = "xr819/sdd_xr819_open.bin";
+
+		if (of_property_present(func->dev.of_node, "interrupts") ||
+		    of_property_present(func->dev.of_node, "interrupts-extended")) {
+			irq = of_irq_get(func->dev.of_node, 0);
+			if (irq <= 0) {
+				status = dev_err_probe(&func->dev, irq ?: -EINVAL,
+						       "cannot map GPIO interrupt\n");
+				goto free_self;
+			}
+			self->pdata_storage.irq = irq;
+		}
+
+		status = of_get_mac_address(func->dev.of_node, self->macaddr);
+		if (status == -EPROBE_DEFER)
+			goto free_self;
+		if (!status)
+			self->pdata_storage.macaddr = self->macaddr;
+	}
 	self->func = func;
+	if (self->is_xr819) {
+		/* Disabling the function leaves the HIF in queue mode. Reset
+		 * the single-function XR819 before starting another download.
+		 */
+		sdio_claim_host(func);
+		status = mmc_hw_reset(func->card);
+		sdio_release_host(func);
+		if (status)
+			goto free_self;
+	}
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
 	status = sdio_enable_func(func);
@@ -335,16 +403,19 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	if (status)
 		goto clear_drvdata;
 
+	if (self->is_xr819) {
+		sdio_claim_host(func);
+		status = sdio_set_block_size(func, SDIO_BLOCK_SIZE);
+		sdio_release_host(func);
+		if (status)
+			goto disable_func;
+	}
+
 	status = cw1200_sdio_irq_subscribe(self);
 	if (status)
 		goto disable_func;
 
-	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
-				   self, &func->dev, &self->core,
-				   self->pdata->ref_clk,
-				   self->pdata->macaddr,
-				   self->pdata->sdd_file,
-				   self->pdata->have_5ghz);
+	status = cw1200_sdio_core_probe(self, func);
 	if (!status)
 		return 0;
 
@@ -355,6 +426,7 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	sdio_release_host(func);
 clear_drvdata:
 	sdio_set_drvdata(func, NULL);
+free_self:
 	kfree(self);
 	return status;
 }
@@ -416,11 +488,12 @@ static struct sdio_driver sdio_driver = {
 	.id_table	= cw1200_sdio_ids,
 	.probe		= cw1200_sdio_probe,
 	.remove		= cw1200_sdio_disconnect,
-#ifdef CONFIG_PM
 	.drv = {
+#ifdef CONFIG_PM
 		.pm = &cw1200_pm_ops,
-	}
 #endif
+		.of_match_table = cw1200_sdio_of_match,
+	},
 };
 
 /* Init Module function -> Called by insmod */
diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8002..35789be747a5 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -27,6 +27,7 @@
 
 #define SDIO_VENDOR_ID_STE			0x0020
 #define SDIO_DEVICE_ID_STE_CW1200		0x2280
+#define SDIO_DEVICE_ID_STE_XR819		0x2281
 
 #define SDIO_VENDOR_ID_INTEL			0x0089
 #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX	0x1402
-- 
2.56.1

