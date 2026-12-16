Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413122;
	b=M4XFc9RLoBGP4eR/p09/alTINycJ4ermYMyuilvVJtOHXXcDMeEEWCf6fToAsBaCYgw5
	 BEr1MCWQ3iud40Ow+eUwvAeaYIiMIXwXmkWW2qhpMCl1kL+4HCmnhelO3g2uVEf0fPln7
	 7GyKEqBQHwWn0wBNOouFucW7eKLocb2mCPhb6d9GArG/qZOHCmUP8UflCgulz8LBGaTCJ
	 plqfSrkUXwbU0ie1lHkOAmJydOLxkgY4se2PI0RB8SlgX2N5+DjN/RGW/pq7gVPWFrN8O
	 WzzIlSgpBob08JqgJd4yOw3G5pHV7750VAGz89Zm/1nirFd09UKu5ac5GaKwHvDHGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=cKgxhZOnaxCOTB5Nd8aSNKIxsQsWz6Ks9187/ZqeuE0=;
	b=UpsAXWxdjIeV8fgXUl+16vBR22pF1h1jZ6vj589T8ps169p7JIRYqEb/Q1ptrKtrJcj1
	 e/F0Ksu4vQGO3B+9BSHpJKVo3O4b+ylodojTLG/IyvUa022xhHkPCYgkTjsgIg6o79h1I
	 QFCvtFHr1+YqsBylVoo4jJkTKRl+VQJJgxnyMCJ7Ci1q2go5VpbVuA7LlmddSVnSPBbUg
	 SRIaKBw7uPSterorJGgF10/1zI+CDosI6BkT1S8DkDe5T8sDSjQxzEgUPbD1yvE5OOKyx
	 zMg20PxgvEzyLZ4YQH44QBv1pkXYWmEwyz3ZXlgfEZeEZW0KYroaC8xSsBEZcRrgqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eA2pvcmU;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FEE606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FEE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eA2pvcmU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413132; x=1828949132;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SEP0z3T2CaIVPncNigtZqe2Mmz0iLTCPzWfodQuo9fU=;
  b=eA2pvcmUrGUGw2Wx1wf2+645Km8wx65vK01b83NPCv68q6/12P4C9dX8
   YYY+FDPz3giK5a7At1FT7GaT3OdIHP4VtD7TTJwnSreW932ioFbMxWlZZ
   SU9mAUstxK6EyivgpOrUDvqEiY/JneqE5jDvufBjnxnXwK9/FIoavv8kh
   OBPa9ExJqyA/0MlTidlVIAEnRE85Pov1v18J6TSpWAWufHnd/AeHdOQX/
   uOzXf6Oe9j/oMCS9ivf3osg3Yd4Itf8VMS3CTbZ1lH1J1CjGFbh3Pm9+M
   9OBJZi3l4Wf6/t8jWlja0Czv3t13yauKyIb0UfKtc1Di+62yCADRRg7/r
   g==;
X-CSE-ConnectionGUID: aVr0ztS0RpKjMY4dQE1D4Q==
X-CSE-MsgGUID: I+WiafrtRPmJU1ixCswsrA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="68189652"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:25:31 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 02:25:20 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:17 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 3/4] i3c: mipi-i3c-hci: add Microchip quirk to derive SCL timings from gclk
Date: Wed, 16 Dec 2026 14:54:54 +0530
Message-ID: <20261216092455.954446-4-manikandan.m@microchip.com>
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

The SAMA7D65 I3C controller currently reuses the AMD OD/PP timing quirk,
which programs fixed register values tuned for the AMD core clock.

Introduce hci_quirks_mchp.c with mchp_cfg_od_pp_timing(), which derives
the push-pull, open-drain, SDR1..SDR4 extended low count and bus free
timings from the gclk rate and the bus I3C/I2C SCL rates, and gate it
with a new HCI_QUIRK_MCHP_OD_PP_TIMING quirk.

The bus free time is the open-drain low period on a pure bus, and the
I2C bus free time (tBUF) of the configured I2C mode on a mixed bus. The
timing of transfers to legacy I2C devices is not configured yet, so the
SCL timings target a pure I3C bus.

The timings are programmed from bus_init(), once the SCL rates are
known and before the PIO init, and from i3c_hci_reset_and_init() so
that they are restored whenever the controller is reset.

Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
 drivers/i3c/master/mipi-i3c-hci/core.c        |  21 ++-
 drivers/i3c/master/mipi-i3c-hci/hci.h         |   4 +
 .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 153 ++++++++++++++++++
 4 files changed, 176 insertions(+), 4 deletions(-)
 create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c

diff --git a/drivers/i3c/master/mipi-i3c-hci/Makefile b/drivers/i3c/master/mipi-i3c-hci/Makefile
index e3d3ef757035..8139d3a049c0 100644
--- a/drivers/i3c/master/mipi-i3c-hci/Makefile
+++ b/drivers/i3c/master/mipi-i3c-hci/Makefile
@@ -4,5 +4,5 @@ obj-$(CONFIG_MIPI_I3C_HCI)		+= mipi-i3c-hci.o
 mipi-i3c-hci-y				:= core.o ext_caps.o pio.o dma.o \
 					   cmd_v1.o cmd_v2.o \
 					   dat_v1.o dct_v1.o \
-					   hci_quirks.o
+					   hci_quirks.o hci_quirks_mchp.o
 obj-$(CONFIG_MIPI_I3C_HCI_PCI)		+= mipi-i3c-hci-pci.o
diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index a6da3e283f6d..9c8e45d220e2 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -175,6 +175,13 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
 	if (!hci->ibi_devs)
 		return -ENOMEM;
 
+	/* Configure OD and PP timings from the gclk rate for Microchip platforms */
+	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) {
+		ret = mchp_cfg_od_pp_timing(hci);
+		if (ret)
+			return ret;
+	}
+
 	ret = hci->io->init(hci);
 	if (ret)
 		return ret;
@@ -961,6 +968,10 @@ static int i3c_hci_reset_and_init(struct i3c_hci *hci)
 	if (hci->quirks & HCI_QUIRK_OD_PP_TIMING)
 		amd_set_od_pp_timing(hci);
 
+	/* Configure OD and PP timings from the gclk rate for Microchip platforms */
+	if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING)
+		return mchp_cfg_od_pp_timing(hci);
+
 	return 0;
 }
 
@@ -1188,7 +1199,7 @@ static const struct i3c_hci_drvdata i3c_hci_default_drvdata = {
 };
 
 static const struct i3c_hci_drvdata mchp_sama7d65_drvdata = {
-	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
 		  HCI_QUIRK_RESP_BUF_THLD,
 	.resp_buf_thld = 1,
 };
@@ -1216,7 +1227,6 @@ static int i3c_hci_probe(struct platform_device *pdev)
 {
 	const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
 	const struct i3c_hci_drvdata *drvdata;
-	struct clk_bulk_data *clks;
 	struct i3c_hci *hci;
 	int irq, ret;
 
@@ -1257,10 +1267,15 @@ static int i3c_hci_probe(struct platform_device *pdev)
 	hci->quirks = drvdata->quirks;
 	hci->resp_buf_thld = drvdata->resp_buf_thld;
 
-	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
+	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &hci->clks);
 	if (ret < 0)
 		return dev_err_probe(&pdev->dev, ret,
 				     "Failed to get clocks\n");
+	hci->num_clks = ret;
+
+	/* Microchip SCL timings are derived from the second (gclk) clock */
+	if ((hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) && hci->num_clks < 2)
+		return dev_err_probe(&pdev->dev, -EINVAL, "Missing gclk\n");
 
 	ret = i3c_hci_init(hci);
 	if (ret)
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 177918631fbf..7583fa0473dd 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -53,6 +53,8 @@ struct i3c_hci {
 	void __iomem *EXTCAPS_regs;
 	void __iomem *AUTOCMD_regs;
 	void __iomem *DEBUG_regs;
+	struct clk_bulk_data *clks;
+	int num_clks;
 	const struct hci_io_ops *io;
 	void *io_data;
 	const struct hci_cmd_ops *cmd;
@@ -185,6 +187,7 @@ struct i3c_hci_drvdata {
 #define HCI_QUIRK_RPM_PARENT_MANAGED	BIT(7)  /* Runtime PM managed by parent device */
 #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
 #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
+#define HCI_QUIRK_MCHP_OD_PP_TIMING	BIT(10) /* Set OD and PP timings from gclk for Microchip */
 
 /* Vendor-specific SCL timing registers shared by the quirk files */
 #define HCI_SCL_I3C_OD_TIMING		0x214
@@ -198,6 +201,7 @@ void mipi_i3c_hci_pio_reset_all_queues(struct i3c_hci *hci);
 void mipi_i3c_hci_dct_index_reset(struct i3c_hci *hci);
 void amd_set_od_pp_timing(struct i3c_hci *hci);
 void amd_set_resp_buf_thld(struct i3c_hci *hci);
+int mchp_cfg_od_pp_timing(struct i3c_hci *hci);
 void i3c_hci_sync_irq_inactive(struct i3c_hci *hci);
 int i3c_hci_process_xfer(struct i3c_hci *hci, struct hci_xfer *xfer, int n);
 
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
new file mode 100644
index 000000000000..860e15e887e2
--- /dev/null
+++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * I3C HCI Microchip Quirks
+ *
+ * Copyright (C) 2026 Microchip Technology Inc. and its subsidiaries
+ *
+ * Author: Manikandan Muralidharan <manikandan.m@microchip.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/i3c/master.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
+#include <linux/time64.h>
+#include "hci.h"
+
+/* Clock order fixed by the binding: pclk, gclk */
+#define MCHP_GCLK_IDX			1
+
+#define SCL_I3C_TIMING_HCNT		W0_MASK(23, 16)
+#define SCL_I3C_TIMING_LCNT		W0_MASK(7, 0)
+
+/*
+ * Microchip I3CC extended low-count timing (not part of the HCI standard).
+ * Each SDRx mode reuses the push-pull SCL-high count and stretches only the
+ * SCL-low period through its own field.
+ */
+#define MCHP_SCL_EXT_LCNT_TIMING	0x228
+#define MCHP_EXT_LCNT_SDR4		W0_MASK(31, 24)
+#define MCHP_EXT_LCNT_SDR3		W0_MASK(23, 16)
+#define MCHP_EXT_LCNT_SDR2		W0_MASK(15, 8)
+#define MCHP_EXT_LCNT_SDR1		W0_MASK(7, 0)
+
+#define MCHP_BUS_FREE_TIMING		0x234
+#define MCHP_BUS_I3C_MST_FREE		W0_MASK(15, 0)
+
+/* I2C Standard-mode rate, and minimum bus free time (tBUF) per I2C mode */
+#define MCHP_I2C_SM_SCL_MAX_RATE	100000
+#define MCHP_I2C_SM_TBUF_MIN_NS		4700
+#define MCHP_I2C_FMP_TBUF_MIN_NS	500
+
+/* SDR1..SDR4 target SCL rates (Hz) */
+#define MCHP_I3C_SDR1_SCL_RATE		8000000
+#define MCHP_I3C_SDR2_SCL_RATE		6000000
+#define MCHP_I3C_SDR3_SCL_RATE		4000000
+#define MCHP_I3C_SDR4_SCL_RATE		2000000
+
+#define MCHP_SCL_CNT_MIN		1
+#define MCHP_SCL_CNT_MAX		0xff	/* each count field is 8 bits */
+
+/*
+ * Cycles for one half of an SCL period.
+ *
+ * @core_rate: I3C peripheral (generic) clock rate
+ * @scl_rate:  target rate for the phase/mode being programmed
+ * @base:      cycles already used by the opposite half of the period
+ *
+ * Returns round_up(core_rate / scl_rate) - base, clamped to a non-zero
+ * 8-bit count. Shared by the PP low, OD high, and SDR1..4 extended low counts.
+ */
+static u8 mchp_scl_cnt(unsigned long core_rate, unsigned long scl_rate, u8 base)
+{
+	u32 period = DIV_ROUND_UP(core_rate, scl_rate);
+
+	if (period <= base)
+		return MCHP_SCL_CNT_MIN;
+
+	return min(period - base, MCHP_SCL_CNT_MAX);
+}
+
+/*
+ * Bus free count: the open-drain low period on a pure bus, the I2C bus free
+ * time (tBUF) of the configured I2C mode on a mixed bus.
+ */
+static u16 mchp_bus_free_cnt(struct i3c_bus *bus, unsigned long core_rate,
+			     unsigned long i2c_rate, u8 od_lcnt)
+{
+	unsigned int tbuf_ns;
+
+	if (bus->mode == I3C_BUS_MODE_PURE)
+		return od_lcnt;
+
+	if (i2c_rate > I3C_BUS_I2C_FM_SCL_MAX_RATE)
+		tbuf_ns = MCHP_I2C_FMP_TBUF_MIN_NS;
+	else if (i2c_rate > MCHP_I2C_SM_SCL_MAX_RATE)
+		tbuf_ns = I3C_BUS_TBUF_MIXED_FM_MIN_NS;
+	else
+		tbuf_ns = MCHP_I2C_SM_TBUF_MIN_NS;
+
+	return min(DIV_ROUND_UP_ULL((u64)tbuf_ns * core_rate, NSEC_PER_SEC),
+		   FIELD_MAX(MCHP_BUS_I3C_MST_FREE));
+}
+
+int mchp_cfg_od_pp_timing(struct i3c_hci *hci)
+{
+	struct i3c_bus *bus = &hci->master.bus;
+	unsigned long core_rate, i2c_rate;
+	u32 ext_lcnt;
+	u8 hcnt, lcnt;
+
+	/* SCL rates are only known once the bus mode has been set */
+	if (!bus->scl_rate.i3c)
+		return 0;
+
+	core_rate = clk_get_rate(hci->clks[MCHP_GCLK_IDX].clk);
+	if (!core_rate)
+		return -EINVAL;
+
+	/* A pure I3C bus leaves the I2C rate unset, run open-drain at FM+ */
+	i2c_rate = bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE;
+
+	/*
+	 * Push-pull timing. SCL-high is time-bounded (kept below the 50 ns I2C
+	 * spike-filter threshold so legacy I2C targets ignore the fast I3C
+	 * clock); the low half then fills the rest of the I3C SCL period.
+	 */
+	hcnt = clamp(DIV_ROUND_UP_ULL((u64)I3C_BUS_THIGH_MIXED_MAX_NS * core_rate,
+				      NSEC_PER_SEC) - 1,
+		     MCHP_SCL_CNT_MIN, MCHP_SCL_CNT_MAX);
+	lcnt = mchp_scl_cnt(core_rate, bus->scl_rate.i3c, hcnt);
+	reg_write(HCI_SCL_I3C_PP_TIMING,
+		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
+		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
+
+	/*
+	 * SDR1..SDR4 extended low counts. The SCL-high count is reused
+	 * unchanged; EXT_LCNT_x is the total SDRx low count, so that
+	 * period = PP_HCNT + EXT_LCNT_x.
+	 */
+	ext_lcnt = FIELD_PREP(MCHP_EXT_LCNT_SDR4,
+			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR4_SCL_RATE, hcnt)) |
+		   FIELD_PREP(MCHP_EXT_LCNT_SDR3,
+			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR3_SCL_RATE, hcnt)) |
+		   FIELD_PREP(MCHP_EXT_LCNT_SDR2,
+			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR2_SCL_RATE, hcnt)) |
+		   FIELD_PREP(MCHP_EXT_LCNT_SDR1,
+			      mchp_scl_cnt(core_rate, MCHP_I3C_SDR1_SCL_RATE, hcnt));
+	reg_write(MCHP_SCL_EXT_LCNT_TIMING, ext_lcnt);
+
+	/* Open-drain timing, ~50% duty derived from the I2C SCL rate */
+	lcnt = mchp_scl_cnt(core_rate, 2 * i2c_rate, 0);
+	hcnt = mchp_scl_cnt(core_rate, i2c_rate, lcnt);
+	reg_write(HCI_SCL_I3C_OD_TIMING,
+		  FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
+		  FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
+
+	reg_write(MCHP_BUS_FREE_TIMING,
+		  FIELD_PREP(MCHP_BUS_I3C_MST_FREE,
+			     mchp_bus_free_cnt(bus, core_rate, i2c_rate, lcnt)));
+
+	return 0;
+}
-- 
2.43.0

