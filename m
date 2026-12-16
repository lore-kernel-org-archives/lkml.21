Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413126;
	b=nr2ut/SaM1SEw+E+HQDGLMTKASQSc/uHiOGN2H6BJloAWhnPNiFHHwt0DGZgGSe+TDPH
	 Vekzq6eXmKas1VMF7iTLCGEIw+hJvYmhUn21y4YZOtSWmnPgpUYme5I5p/VJ175uJNc1M
	 f6YFyeSWi5W/f0zkiS/lLF18tAQcClu0PENeGpSI+a//I2cfb1ozSZK8E4KQXtcoOnXb8
	 IwJI/VrXBohIUfxOzNWgCRZIsXkFyVjY/QknjQEZ2Q3S1ntFMw8+0+YHbldUr0bR4iyZ/
	 IfUAxsk9A9Rt+DYchO2iFBY+V2tMG/x5c5CUy2FV4fGd5DnEa3K4LQt2SCIrR1lxH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=iWF2al7dHfG02Uq0l6kFZu1K4rTwqUCqdXEH3aed/gg=;
	b=TyTTft7U/AvQGbwAa3+udd7qDNNt7i2HLxq1HApys+0KRFwvGyen9gzf2Yv+lBFl5hzj
	 tYwc7g7h+pLa24XAAtFo2DmNuBj3mS+AvgrXgKng5utfUsTLU6zizBxD6k9/21C5S+3BT
	 vE7wzhOKYQGiPPXvMYhIQ7oCo3GKoFO53dnEMDEhBg92vmvj+K13Hjk13ARC5lnxwxUkz
	 BhGA2lMmQ65g4ZYo7vDfTa2EAco2FrpXxB9pxjPGcOk99ixjmxg/8KYiBWdEnPzzP6p+5
	 kdEdJsBDHzUgWKV1mIzJ7NDVZcY3ucCNXAI4lqu/lyBjVYa7vZ1jHW2BTcuEr6r++9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MFRDBjl6;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ACC606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65ACC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MFRDBjl6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413135; x=1828949135;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=w4KEMl5QKFqqDzk1UsgjtvzsqauaiTg1273drVJEBYw=;
  b=MFRDBjl6qeOUlyT6mvBQpw8On+tDPLdwGscVZVgu/tkbaR70D9lknOrH
   14jNhunVXRNroXm9nEy6lwuHkfTeiwfc4P90UPBkzjJYRl2xpDGV5mKeK
   DRAJe+97LKUN3Cy1DrW81/xGEENWfjlGkbflpL87x0adCjkkNgmVd5P89
   xqGn/RjaFbG+RWIdl9NEj64K+Ofge7E34xL5kjAoANr06B7mqbS+sW8sZ
   a9w8bSeBLYvXc6L+fPsId298x19CmqcNao2hNpFm3pOzqucJAtne1oZML
   2aK36JatVU0/V9B6uOTYzNznLC40gczEWU/wLqSLuz6NFaQ8tIL/oYmSo
   g==;
X-CSE-ConnectionGUID: D/M1oTwBSyCyNV33RE2Uuw==
X-CSE-MsgGUID: MqPNWgviS0iE9LqDFBePJQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="66974573"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:25:34 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 02:25:24 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:21 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 4/4] i3c: mipi-i3c-hci: set the response buffer threshold from match data
Date: Wed, 16 Dec 2026 14:54:55 +0530
Message-ID: <20261216092455.954446-5-manikandan.m@microchip.com>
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

Set the QUEUE_THLD_CTRL response buffer threshold to 0 in the match data
of the AMD AMDI5017 and Microchip SAMA7D65 controllers and program it
from __hci_pio_init(), instead of clearing it after the PIO init with
amd_set_resp_buf_thld() under HCI_QUIRK_RESP_BUF_THLD.

Both controllers count RESP_BUF_THLD as N+1 entries, so a threshold of 1
delays the response interrupt until two responses are queued.

amd_set_resp_buf_thld() clears the field only in the register and not in
the cached copy pio->reg_queue_thresh, which hci_pio_set_ibi_thresh()
writes back for an IBI segment of 8 or more payload bytes and sets the
threshold back to 1. It also uses the absolute offset 0xD0, which is
valid only when the PIO section starts at 0xC0.

Remove HCI_QUIRK_RESP_BUF_THLD and amd_set_resp_buf_thld().

Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/core.c       | 14 ++++----------
 drivers/i3c/master/mipi-i3c-hci/hci.h        |  2 --
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c | 11 -----------
 3 files changed, 4 insertions(+), 23 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index 9c8e45d220e2..0c8455a2751d 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -186,10 +186,6 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
 	if (ret)
 		return ret;
 
-	/* Set RESP_BUF_THLD to 0(n) to get 1(n+1) response */
-	if (hci->quirks & HCI_QUIRK_RESP_BUF_THLD)
-		amd_set_resp_buf_thld(hci);
-
 	scoped_guard(spinlock_irqsave, &hci->lock)
 		hci->irq_inactive = false;
 
@@ -1199,15 +1195,13 @@ static const struct i3c_hci_drvdata i3c_hci_default_drvdata = {
 };
 
 static const struct i3c_hci_drvdata mchp_sama7d65_drvdata = {
-	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
-		  HCI_QUIRK_RESP_BUF_THLD,
-	.resp_buf_thld = 1,
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING,
+	.resp_buf_thld = 0,
 };
 
 static const struct i3c_hci_drvdata amd_i3c_drvdata = {
-	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
-		  HCI_QUIRK_RESP_BUF_THLD,
-	.resp_buf_thld = 1,
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING,
+	.resp_buf_thld = 0,
 };
 
 static const struct i3c_hci_drvdata intel_lpss_drvdata = {
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 7583fa0473dd..950a7b30d471 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -181,7 +181,6 @@ struct i3c_hci_drvdata {
 #define HCI_QUIRK_RAW_CCC	BIT(1)	/* CCC framing must be explicit */
 #define HCI_QUIRK_PIO_MODE	BIT(2)  /* Set PIO mode for AMD platforms */
 #define HCI_QUIRK_OD_PP_TIMING		BIT(3)  /* Set OD and PP timings for AMD platforms */
-#define HCI_QUIRK_RESP_BUF_THLD		BIT(4)  /* Set resp buf thld to 0 for AMD platforms */
 #define HCI_QUIRK_RPM_ALLOWED		BIT(5)  /* Runtime PM allowed */
 #define HCI_QUIRK_RPM_IBI_ALLOWED	BIT(6)  /* IBI and Hot-Join allowed while runtime suspended */
 #define HCI_QUIRK_RPM_PARENT_MANAGED	BIT(7)  /* Runtime PM managed by parent device */
@@ -200,7 +199,6 @@ void mipi_i3c_hci_pio_reset(struct i3c_hci *hci);
 void mipi_i3c_hci_pio_reset_all_queues(struct i3c_hci *hci);
 void mipi_i3c_hci_dct_index_reset(struct i3c_hci *hci);
 void amd_set_od_pp_timing(struct i3c_hci *hci);
-void amd_set_resp_buf_thld(struct i3c_hci *hci);
 int mchp_cfg_od_pp_timing(struct i3c_hci *hci);
 void i3c_hci_sync_irq_inactive(struct i3c_hci *hci);
 int i3c_hci_process_xfer(struct i3c_hci *hci, struct hci_xfer *xfer, int n);
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
index 646de0d9f5c5..6f981250ff94 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
+++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
@@ -17,8 +17,6 @@
 #define AMD_SCL_I3C_OD_TIMING          0x00cf00cf
 #define AMD_SCL_I3C_PP_TIMING          0x00160016
 
-#define QUEUE_THLD_CTRL                0xD0
-
 void amd_set_od_pp_timing(struct i3c_hci *hci)
 {
 	u32 data;
@@ -30,12 +28,3 @@ void amd_set_od_pp_timing(struct i3c_hci *hci)
 	data |= W0_MASK(18, 16);
 	reg_write(HCI_SDA_HOLD_SWITCH_DLY_TIMING, data);
 }
-
-void amd_set_resp_buf_thld(struct i3c_hci *hci)
-{
-	u32 data;
-
-	data = reg_read(QUEUE_THLD_CTRL);
-	data = data & ~W0_MASK(15, 8);
-	reg_write(QUEUE_THLD_CTRL, data);
-}
-- 
2.43.0

