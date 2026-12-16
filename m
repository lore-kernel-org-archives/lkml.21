Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413118;
	b=07n1WV4sYYHNgrKenYH8VOcEmkYmbRMNftu9mVxqtE+KOfHoN6yWU8QumhaeL+/CjA5K
	 6+xMQbDrczKipJaaWAqxku9YJEIM05TqINo2WpAAzgLpwI4kGsJ2PIA+Ww54Sb97RMIGj
	 GbF6Mr/6gpo07Q4PVvSmfyc8uHcswVB7rW86l7NlXWOBQOyOaNg+s1EFohFuRqNTEUeHr
	 UxmgMgiDVFE90LVYaGGA70oltHr71gnAEHpH2rSiLVGsEFb/TE19aMtUf8BQm4U33qnv5
	 y8W/QoLz0vezFn2vk3FQ6LllUMP1cVTWhD51AR5g1Pc/QqfMWv37hPq90/f/zfBBccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413118;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=GCFZKGEKpkjF/hoZHDlDk94eg/wX+HpskHu0F3+b6Zs=;
	b=LHmx75M5ndFMG0V0awoy1TjLQOcWGB5c1v3ZyoLJGSbpeXj+sG5zXR1dZslu7dIDenIK
	 MH3gPEbBaJAJPgoPTH0+HJLmN7vAkT5XjZqkmWv3EN1G+knt0RQyFQTNLK7k4NpGOYtX5
	 jrGTIU/HTzVFUrTab7z+GlQW3fTGclBiQnCpQJMdwx4B7QjcCNp5nzq+h2tkB/8QugqQG
	 5awufdk2pw4Aj7L4Bc455gi9l7WZfkEAQlLLRjeabsW5iJXMxf5JgBdkW46hmCriptKSR
	 HVbZsG6/F8HBQnz0KhBeJ88Zhb/0Us9scJCicaOHdBjPY3+DJs2g4C4V/ySHUDxOvGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=sy8gF8nh;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5338606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5338606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=sy8gF8nh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413126; x=1828949126;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mx8CS81vS1BByxlQTOTRpVfIgoe7m03tsFDcumyd4kE=;
  b=sy8gF8nhjzL6q6J47abi23bxMpTE0A7aauuj22errLOTv2cSQxTQWhUp
   FDXpDS3/Jp1PIeVaixSmHQWWYuBjvNyEb9FkOC44ppugPEOPMGxeJ60A2
   GuiYpPn4yjZI7d35/Ng5McdSL8BhlF6pePrSPdv9sy6MfMqXqK7/G2IhL
   rWt3mlkGPIwKAV4e+VVkWlMWMt9yI3Vq7qyCwaJT1si+109lZ3OmxNjpo
   G5gUb3EQYLYrcsZmheV4iqk8jGHCIVupVUW5VJSHg9JfryDF33Bw1O6aM
   +WFhPq+Tq0BPVc7sElEqxwGPCUK8nc+EyJwnwFgt/CBL1A6e/bfWnEBTL
   A==;
X-CSE-ConnectionGUID: pafJJVhkSlC01w/1tU30Lw==
X-CSE-MsgGUID: +IAZkmsHS9eG34GLD5CtFg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="66974564"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 02:25:26 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 16 Dec 2026 02:25:16 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:12 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 2/4] i3c: mipi-i3c-hci: convert match data to a structure
Date: Wed, 16 Dec 2026 14:54:53 +0530
Message-ID: <20261216092455.954446-3-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092455.954446-1-manikandan.m@microchip.com>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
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
Content-Type: text/plain

Introduce struct i3c_hci_drvdata to carry the per platform quirks and
the QUEUE_THLD_CTRL response buffer threshold in the match data, instead
of a bare quirk mask. Use it for the OF, ACPI and platform device ID
tables, and fall back to a default with the threshold set to 1 for
entries without match data.

hci->quirks is still kept as a separate field since HCI_QUIRK_RAW_CCC is
set at runtime from the extended capabilities.

No functional change.

Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/core.c | 57 +++++++++++++++++++-------
 drivers/i3c/master/mipi-i3c-hci/hci.h  |  7 ++++
 drivers/i3c/master/mipi-i3c-hci/pio.c  |  2 +-
 3 files changed, 50 insertions(+), 16 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index 23853ca134fb..a6da3e283f6d 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -1183,9 +1183,39 @@ static int i3c_hci_init(struct i3c_hci *hci)
 	return i3c_hci_reset_and_init(hci);
 }
 
+static const struct i3c_hci_drvdata i3c_hci_default_drvdata = {
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata mchp_sama7d65_drvdata = {
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
+		  HCI_QUIRK_RESP_BUF_THLD,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata amd_i3c_drvdata = {
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
+		  HCI_QUIRK_RESP_BUF_THLD,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata intel_lpss_drvdata = {
+	.quirks = HCI_QUIRK_RPM_ALLOWED | HCI_QUIRK_RPM_IBI_ALLOWED |
+		  HCI_QUIRK_RPM_PARENT_MANAGED |
+		  HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET |
+		  HCI_QUIRK_DMA_REQUIRES_HC_ABORT,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata amd_pt_drvdata = {
+	.quirks = HCI_QUIRK_RPM_ALLOWED,
+	.resp_buf_thld = 1,
+};
+
 static int i3c_hci_probe(struct platform_device *pdev)
 {
 	const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
+	const struct i3c_hci_drvdata *drvdata;
 	struct clk_bulk_data *clks;
 	struct i3c_hci *hci;
 	int irq, ret;
@@ -1218,9 +1248,14 @@ static int i3c_hci_probe(struct platform_device *pdev)
 	/* temporary for dev_printk's, to be replaced in i3c_master_register */
 	hci->master.dev.init_name = dev_name(&pdev->dev);
 
-	hci->quirks = (unsigned long)device_get_match_data(&pdev->dev);
-	if (!hci->quirks && platform_get_device_id(pdev))
-		hci->quirks = platform_get_device_id(pdev)->driver_data;
+	drvdata = device_get_match_data(&pdev->dev);
+	if (!drvdata && platform_get_device_id(pdev))
+		drvdata = (const void *)platform_get_device_id(pdev)->driver_data;
+	if (!drvdata)
+		drvdata = &i3c_hci_default_drvdata;
+
+	hci->quirks = drvdata->quirks;
+	hci->resp_buf_thld = drvdata->resp_buf_thld;
 
 	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
 	if (ret < 0)
@@ -1267,17 +1302,13 @@ static void i3c_hci_remove(struct platform_device *pdev)
 
 static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
 	{ .compatible = "mipi-i3c-hci", },
-	{ .compatible = "microchip,sama7d65-i3c-hci",
-	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
-				  HCI_QUIRK_RESP_BUF_THLD) },
+	{ .compatible = "microchip,sama7d65-i3c-hci", .data = &mchp_sama7d65_drvdata },
 	{},
 };
 MODULE_DEVICE_TABLE(of, i3c_hci_of_match);
 
 static const struct acpi_device_id i3c_hci_acpi_match[] = {
-	{ .id = "AMDI5017",
-	  .driver_data = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
-					 HCI_QUIRK_RESP_BUF_THLD },
+	{ .id = "AMDI5017", .driver_data = (kernel_ulong_t)&amd_i3c_drvdata },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, i3c_hci_acpi_match);
@@ -1285,15 +1316,11 @@ MODULE_DEVICE_TABLE(acpi, i3c_hci_acpi_match);
 static const struct platform_device_id i3c_hci_driver_ids[] = {
 	{
 		.name = "intel-lpss-i3c",
-		.driver_data = HCI_QUIRK_RPM_ALLOWED |
-			HCI_QUIRK_RPM_IBI_ALLOWED |
-			HCI_QUIRK_RPM_PARENT_MANAGED |
-			HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET |
-			HCI_QUIRK_DMA_REQUIRES_HC_ABORT,
+		.driver_data = (kernel_ulong_t)&intel_lpss_drvdata,
 	},
 	{
 		.name = "amd-pt-i3c-hci",
-		.driver_data = HCI_QUIRK_RPM_ALLOWED,
+		.driver_data = (kernel_ulong_t)&amd_pt_drvdata,
 	},
 	{ /* sentinel */ }
 };
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 6a5b1f9875e1..177918631fbf 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -77,6 +77,7 @@ struct i3c_hci {
 	u8 version_minor;
 	u8 revision;
 	u8 dyn_addr;
+	u8 resp_buf_thld;
 	u32 vendor_mipi_id;
 	u32 vendor_version_id;
 	u32 vendor_product_id;
@@ -168,6 +169,12 @@ struct i3c_hci_dev_data {
 	void *ibi_data;
 };
 
+/* Per compatible match data */
+struct i3c_hci_drvdata {
+	u32 quirks;		/* initial value of i3c_hci.quirks */
+	u8 resp_buf_thld;	/* QUEUE_THLD_CTRL.RESP_BUF_THLD set by the PIO init */
+};
+
 /* list of quirks */
 #define HCI_QUIRK_RAW_CCC	BIT(1)	/* CCC framing must be explicit */
 #define HCI_QUIRK_PIO_MODE	BIT(2)  /* Set PIO mode for AMD platforms */
diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index 439578a6eb54..c0452883acc1 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -194,7 +194,7 @@ static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
 	pio->max_ibi_thresh = clamp_val(ibi_val/2, 1, 63);
 	val = FIELD_PREP(QUEUE_IBI_STATUS_THLD, 1) |
 	      FIELD_PREP(QUEUE_IBI_DATA_THLD, pio->max_ibi_thresh) |
-	      FIELD_PREP(QUEUE_RESP_BUF_THLD, 1) |
+	      FIELD_PREP(QUEUE_RESP_BUF_THLD, hci->resp_buf_thld) |
 	      FIELD_PREP(QUEUE_CMD_EMPTY_BUF_THLD, 1);
 	pio_reg_write(QUEUE_THLD_CTRL, val);
 	pio->reg_queue_thresh = val;
-- 
2.43.0

