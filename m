Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662611;
	b=JJbz+wcMfltbV5VO289i11OL4qc6wa0EAV+wQ4B+nzX46MepHMLohp8LSNpybYrO70ks
	 8GnxxWV6EnXnU6qTxZOa9D/f667etk+ZDB6sUS/kWt/96J6RjfDzDZCuIoRiw5HEqX8Qh
	 1rf3XDD80XIJoJJu2xeBgbzg5/B5e+mxgtm8iT8+HpboVWmqVaWR2HszU6mENfQFAGqR8
	 KvwG2thYr5MhNvwpMs/hdWVYMwDW9/TH5ugO3dXHEmlLuKkUdkjV49lLqri5efTOtp9bY
	 UzA4wANRZadyzVBHDEE3FyASUZcf/z2auMQvUl3HuRf3GE9SiZFUaYEfTpIg5MV2V4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=;
	b=yL3CUMoWkHxRsCmlfv74IikYk+PFQhdVb1iIek1u/JJl2Wj+ck3j2mE3vGPZOVTyaC3f
	 6UP4PTIncCp2uf5Yhf3B6BA4Fj4OOLxNDSjejiLAsyHf0O0FRkseRn0OenWZW9T/xX14F
	 wMjDRB62XEGNwRNoUmYHtRDe244+HmXpqlR4nh6KhRFv++ZKq4knEBbjGttjmwHUkIfJv
	 qyKAupW5qiF/Ikz655ECf9YHCZXw8sbsqbneV9cBUS7gTsCzo9+dXyClbdPCQfaWkq+FQ
	 4ApkuuMmuLSn9Ix+OY/gQKjCLhAOHnMHLFypa9Kmy0qYj0n3dlqi1Mn60rji96agtFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=us68SYd1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CC1606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CC1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=us68SYd1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo28940f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662609; x=1797267409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=;
        b=us68SYd1gCWfJ3jac2tP1osQML6APl2cN+5UrOAqswvZutcAOy9/dFj67sWZlulAho
         SjZIdWz7M+TVTtnRdthZnanIuwRsxnFF9H0jiVAWvEozWyJxSzy/hgq1CkuWgTr/0Gxg
         BCcrgsi0TiBP+cQ2aYkB5qytxQDH1Bq+k6OS/UEMUZjKA3MEGsv+r+T19/wqYAaF+XqV
         2C6fQrtNTMKF2FdAOnpTmtMmcZNK4plkxUPiBC/RChDaWeVzEKNCdAJRdw6p4qCX10qm
         YHtF9wpVBa9iusjNeO7+7kYr0LADOfN9qf0ggBECKkdCsq2xDfZkbVT//ORJLcjMg3Jt
         TGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662609; x=1797267409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=;
        b=geJ11sYV9mihKhf8YCOB3fuqpwPBNQAg8JHatsxddJFIZZx9T3Cd8En1ZzlE1aubwL
         UHacbn5/SfG085O8i4ZY8GtqWPDcfTrdLj/ph1nIcAgKcWsJopxUw1ZX3e1btltgJSPl
         bk8yVh3gB1UmXNk5UqQcEFk/bJQIk2aKnBD3+XMgCNC9OjiU9jYQbpTJxmNfrvMw1YWH
         bYz88yrOiX+iy7K8N6U+X+JwpmwUAU/NEHJNNQEmtBv823pfLwPg5GiS0+cU+XV0q4nM
         BjQ/5DUFye/BiZScMSrWGOa8Lo2mkPCgG+GhN0FY7rPLkWwdGH8Joo+6RcTvEc+UvBFG
         4hcA==
X-Forwarded-Encrypted: i=1; AL+hErGvICr04PT7L9x9b7EaTiam9/+pPzfMZX4+JOb+TmqxHh92ghHxTL+SsiLQucWkB7zZUtGxzM4Z6HuOr4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzymDyJMMIRfKwe00pGdDzPcvhUlkrmJU6BFc+conDRf5BUhRW
	rx6/V8iDM216h0+VQarYeYoDpjc9uzrtp4eFB7qkEpENN7cF3ceyGU8C
X-Gm-Gg: AZFdTZetlBJd48JFH/yz9TWKc0zXufZ4eWx4sRyGrN0NrnOCpAWqIVkbPXUot4+zMli
	6Ah03Xd7ZTgAJLoVb9KoXGtMsLeIm4WPIN89e3Wylu4QlVkj36A7u3Qpcp0mjuo+sUl5r+gr7gR
	aNWUkOqHDvhLuFWvV66Q+i92PE9xPFWNa3snEmOTcUXSn0MJRCP8xIGoRMlsXw9BnAtx29+oC62
	Razt1fCL4XXVayQlFsknUb6VrBIBHkj6XVirgO4Z6eC56CVoQfn3TZeXbdw3mMrNdBiC6yG4ax4
	4kZu9T0INr72hnvkd7o9WvKPdmNwq//UjmrUrA4QCiQ1PGUnV4w/M3/TwxZs7X8A4/Ya5MAte/c
	Gqj3vsEuOAGqIyLiinClwZCo3m5PrPtNM8TiswSUh2KlDiskepdtxicuWO+xV4UUWoRXWQpvxZh
	FjGD254RSXB0J2RldKD/IWD9O/0HIBoKWmTlc5i2nHlnmeZN1AC/nXMMuVjfOLCKHQWldJ8QCbQ
	IE9da+dE/GjHggkC+mOgv0BleYc3u3OOzM/ac7UeHIRX47fxfPl6tC6eMXhp4ABoOGIlOUQDKC8
	wuvtGu2VxUT9rdyO0UaQCckqpvwCa2bkaN4LrqTNz3JAvrQN4WXbCHbEjZoi0vkjbbu40tA2
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr48405f8f.24.1796662608722;
        Mon, 07 Dec 2026 08:56:48 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:48 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:01 +0300
Subject: [PATCH 13/19] clk: mediatek: Add MT6895 mmsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-13-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add support for the clock gates of the MT6895 multimedia
infrastructure (mminfra_config: GCE and SMI) and of the two display
blocks, mmsys0 and mmsys1.

The mmsys0 and mmsys1 blocks also hold the display routing, so their
nodes are bound by the mmsys driver, which registers the clock driver
by name. As on MT8196, the display clock driver therefore only has a
platform_device_id table.

The vendor driver never gates the mminfra_config clocks. Describe them
as plain gates instead: the GCE gates belong to the GCE mailbox, and
the SMI gates of mminfra_config, mmsys0 and mmsys1 are needed by SCPSYS
to power their domains off, as the SMI acknowledges the bus
protection. SCPSYS gets them as subsys clocks at probe, so these
controllers can not be in the power domain they clock (SCPSYS would
wait for the controller and the controller for SCPSYS): like the mmsys
blocks of MT8192 and MT8195, they do not use runtime PM. Mark the gates
CLK_OPS_PARENT_ENABLE, as on MT8196, so that their state is not read
while the block mux is off.

The vendor driver parents mm1_sig_emi to an undefined hf_fdisp2_ck;
use disp1_sel, the parent of all other mmsys1 gates.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig              |   7 ++
 drivers/clk/mediatek/Makefile             |   1 +
 drivers/clk/mediatek/clk-mt6895-mminfra.c |  67 ++++++++++
 drivers/clk/mediatek/clk-mt6895-mmsys.c   | 200 ++++++++++++++++++++++++++++++
 4 files changed, 275 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index b0b850ca28f1..f02a2c9a91e5 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -397,6 +397,13 @@ config COMMON_CLK_MT6895_MFGCFG
 	help
 	  This driver supports MediaTek MT6895 mfgcfg clocks.
 
+config COMMON_CLK_MT6895_MMSYS
+	tristate "Clock driver for MediaTek MT6895 mmsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mminfra and display clocks.
+
 config COMMON_CLK_MT6895_UFSSYS
 	tristate "Clock driver for MediaTek MT6895 ufssys"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index a79950db9afc..002989d7ee0a 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mminfra.c b/drivers/clk/mediatek/clk-mt6895-mminfra.c
new file mode 100644
index 000000000000..62ed1440a5cc
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mminfra.c
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs mminfra0_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+static const struct mtk_gate_regs mminfra1_cg_regs = {
+	.set_ofs = 0x114,
+	.clr_ofs = 0x118,
+	.sta_ofs = 0x110,
+};
+
+#define GATE_MMINFRA0(_id, _name, _parent, _shift)			\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MMINFRA1(_id, _name, _parent, _shift)			\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mminfra_config_clks[] = {
+	GATE_MMINFRA0(CLK_MMINFRA_GCE_D, "mminfra_gce_d", "mminfra_sel", 0),
+	GATE_MMINFRA0(CLK_MMINFRA_GCE_M, "mminfra_gce_m", "mminfra_sel", 1),
+	GATE_MMINFRA0(CLK_MMINFRA_SMI, "mminfra_smi", "clk26m", 2),
+	GATE_MMINFRA1(CLK_MMINFRA_GCE_26M, "mminfra_gce_26m",
+		      "mminfra_sel", 17),
+};
+
+static const struct mtk_clk_desc mminfra_config_desc = {
+	.clks = mminfra_config_clks,
+	.num_clks = ARRAY_SIZE(mminfra_config_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mminfra[] = {
+	{ .compatible = "mediatek,mt6895-mminfra-config",
+	  .data = &mminfra_config_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mminfra);
+
+static struct platform_driver clk_mt6895_mminfra_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mminfra",
+		.of_match_table = of_match_clk_mt6895_mminfra,
+	},
+};
+module_platform_driver(clk_mt6895_mminfra_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mminfra_config clocks driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mt6895-mmsys.c b/drivers/clk/mediatek/clk-mt6895-mmsys.c
new file mode 100644
index 000000000000..2198bb70f34f
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mmsys.c
@@ -0,0 +1,200 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs mm0_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+static const struct mtk_gate_regs mm1_cg_regs = {
+	.set_ofs = 0x114,
+	.clr_ofs = 0x118,
+	.sta_ofs = 0x110,
+};
+
+static const struct mtk_gate_regs mm2_cg_regs = {
+	.set_ofs = 0x1a4,
+	.clr_ofs = 0x1a8,
+	.sta_ofs = 0x1a0,
+};
+
+#define GATE_MM0(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MM1(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MM2(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm2_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mmsys0_clks[] = {
+	GATE_MM0(CLK_MM0_DISP_MUTEX0, "mm0_disp_mutex0", "disp0_sel", 0),
+	GATE_MM0(CLK_MM0_DISP_OVL0, "mm0_disp_ovl0", "disp0_sel", 1),
+	GATE_MM0(CLK_MM0_DISP_MERGE0, "mm0_disp_merge0", "disp0_sel", 2),
+	GATE_MM0(CLK_MM0_DISP_FAKE_ENG0, "mm0_disp_fake_eng0", "disp0_sel", 3),
+	GATE_MM0(CLK_MM0_INLINEROT0, "mm0_inlinerot0", "disp0_sel", 4),
+	GATE_MM0(CLK_MM0_DISP_WDMA0, "mm0_disp_wdma0", "disp0_sel", 5),
+	GATE_MM0(CLK_MM0_DISP_FAKE_ENG1, "mm0_disp_fake_eng1", "disp0_sel", 6),
+	GATE_MM0(CLK_MM0_DISP_DPI0, "mm0_disp_dpi0", "disp0_sel", 7),
+	GATE_MM0(CLK_MM0_DISP_OVL0_2L_NW, "mm0_disp_ovl0_2l_nw",
+		 "disp0_sel", 8),
+	GATE_MM0(CLK_MM0_DISP_RDMA0, "mm0_disp_rdma0", "disp0_sel", 9),
+	GATE_MM0(CLK_MM0_DISP_RDMA1, "mm0_disp_rdma1", "disp0_sel", 10),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC0, "mm0_disp_dli_async0",
+		 "disp0_sel", 11),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC1, "mm0_disp_dli_async1",
+		 "disp0_sel", 12),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC2, "mm0_disp_dli_async2",
+		 "disp0_sel", 13),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC0, "mm0_disp_dlo_async0",
+		 "disp0_sel", 14),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC1, "mm0_disp_dlo_async1",
+		 "disp0_sel", 15),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC2, "mm0_disp_dlo_async2",
+		 "disp0_sel", 16),
+	GATE_MM0(CLK_MM0_DISP_RSZ0, "mm0_disp_rsz0", "disp0_sel", 17),
+	GATE_MM0(CLK_MM0_DISP_COLOR0, "mm0_disp_color0", "disp0_sel", 18),
+	GATE_MM0(CLK_MM0_DISP_CCORR0, "mm0_disp_ccorr0", "disp0_sel", 19),
+	GATE_MM0(CLK_MM0_DISP_CCORR1, "mm0_disp_ccorr1", "disp0_sel", 20),
+	GATE_MM0(CLK_MM0_DISP_AAL0, "mm0_disp_aal0", "disp0_sel", 21),
+	GATE_MM0(CLK_MM0_DISP_GAMMA0, "mm0_disp_gamma0", "disp0_sel", 22),
+	GATE_MM0(CLK_MM0_DISP_POSTMASK0, "mm0_disp_postmask0", "disp0_sel", 23),
+	GATE_MM0(CLK_MM0_DISP_DITHER0, "mm0_disp_dither0", "disp0_sel", 24),
+	GATE_MM0(CLK_MM0_DISP_CM0, "mm0_disp_cm0", "disp0_sel", 25),
+	GATE_MM0(CLK_MM0_DISP_SPR0, "mm0_disp_spr0", "disp0_sel", 26),
+	GATE_MM0(CLK_MM0_DISP_DSC_WRAP0, "mm0_disp_dsc_wrap0", "disp0_sel", 27),
+	GATE_MM0(CLK_MM0_FMM_DISP_DSI0, "mm0_fmm_clk0", "disp0_sel", 29),
+	GATE_MM0(CLK_MM0_DISP_UFBC_WDMA0, "mm0_disp_ufbc_wdma0",
+		 "disp0_sel", 30),
+	GATE_MM0(CLK_MM0_DISP_WDMA1, "mm0_disp_wdma1", "disp0_sel", 31),
+	GATE_MM1(CLK_MM0_FMM_DISP_DP_INTF0, "mm0_fmm_dp_clk", "disp0_sel", 0),
+	GATE_MM1(CLK_MM0_APB_BUS, "mm0_apb_bus", "disp0_sel", 1),
+	GATE_MM1(CLK_MM0_DISP_TDSHP0, "mm0_disp_tdshp0", "disp0_sel", 2),
+	GATE_MM1(CLK_MM0_DISP_C3D0, "mm0_disp_c3d0", "disp0_sel", 3),
+	GATE_MM1(CLK_MM0_DISP_Y2R0, "mm0_disp_y2r0", "disp0_sel", 4),
+	GATE_MM1(CLK_MM0_MDP_AAL0, "mm0_mdp_aal0", "disp0_sel", 5),
+	GATE_MM1(CLK_MM0_DISP_CHIST0, "mm0_disp_chist0", "disp0_sel", 6),
+	GATE_MM1(CLK_MM0_DISP_CHIST1, "mm0_disp_chist1", "disp0_sel", 7),
+	GATE_MM1(CLK_MM0_DISP_OVL0_2L, "mm0_disp_ovl0_2l", "disp0_sel", 8),
+	GATE_MM1(CLK_MM0_DISP_DLI_ASYNC3, "mm0_disp_dli_async3",
+		 "disp0_sel", 9),
+	GATE_MM1(CLK_MM0_DISP_DLO_ASYNC3, "mm0_disp_dlo_async3",
+		 "disp0_sel", 10),
+	GATE_MM1(CLK_MM0_DISP_OVL1_2L, "mm0_disp_ovl1_2l", "disp0_sel", 12),
+	GATE_MM1(CLK_MM0_DISP_OVL1_2L_NW, "mm0_disp_ovl1_2l_nw",
+		 "disp0_sel", 16),
+	GATE_MM1(CLK_MM0_SMI_COMMON, "mm0_smi_common", "disp0_sel", 20),
+	GATE_MM2(CLK_MM0_DISP_DSI, "mm0_clk", "disp0_sel", 0),
+	GATE_MM2(CLK_MM0_DISP_DP_INTF0, "mm0_dp_clk", "disp0_sel", 1),
+	GATE_MM2(CLK_MM0_SIG_EMI, "mm0_sig_emi", "disp0_sel", 11),
+};
+
+static const struct mtk_gate mmsys1_clks[] = {
+	GATE_MM0(CLK_MM1_DISP_MUTEX0, "mm1_disp_mutex0", "disp1_sel", 0),
+	GATE_MM0(CLK_MM1_DISP_OVL0, "mm1_disp_ovl0", "disp1_sel", 1),
+	GATE_MM0(CLK_MM1_DISP_MERGE0, "mm1_disp_merge0", "disp1_sel", 2),
+	GATE_MM0(CLK_MM1_DISP_FAKE_ENG0, "mm1_disp_fake_eng0", "disp1_sel", 3),
+	GATE_MM0(CLK_MM1_INLINEROT0, "mm1_inlinerot0", "disp1_sel", 4),
+	GATE_MM0(CLK_MM1_DISP_WDMA0, "mm1_disp_wdma0", "disp1_sel", 5),
+	GATE_MM0(CLK_MM1_DISP_FAKE_ENG1, "mm1_disp_fake_eng1", "disp1_sel", 6),
+	GATE_MM0(CLK_MM1_DISP_DPI0, "mm1_disp_dpi0", "disp1_sel", 7),
+	GATE_MM0(CLK_MM1_DISP_OVL0_2L_NW, "mm1_disp_ovl0_2l_nw",
+		 "disp1_sel", 8),
+	GATE_MM0(CLK_MM1_DISP_RDMA0, "mm1_disp_rdma0", "disp1_sel", 9),
+	GATE_MM0(CLK_MM1_DISP_RDMA1, "mm1_disp_rdma1", "disp1_sel", 10),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC0, "mm1_disp_dli_async0",
+		 "disp1_sel", 11),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC1, "mm1_disp_dli_async1",
+		 "disp1_sel", 12),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC2, "mm1_disp_dli_async2",
+		 "disp1_sel", 13),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC0, "mm1_disp_dlo_async0",
+		 "disp1_sel", 14),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC1, "mm1_disp_dlo_async1",
+		 "disp1_sel", 15),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC2, "mm1_disp_dlo_async2",
+		 "disp1_sel", 16),
+	GATE_MM0(CLK_MM1_DISP_RSZ0, "mm1_disp_rsz0", "disp1_sel", 17),
+	GATE_MM0(CLK_MM1_DISP_COLOR0, "mm1_disp_color0", "disp1_sel", 18),
+	GATE_MM0(CLK_MM1_DISP_CCORR0, "mm1_disp_ccorr0", "disp1_sel", 19),
+	GATE_MM0(CLK_MM1_DISP_CCORR1, "mm1_disp_ccorr1", "disp1_sel", 20),
+	GATE_MM0(CLK_MM1_DISP_AAL0, "mm1_disp_aal0", "disp1_sel", 21),
+	GATE_MM0(CLK_MM1_DISP_GAMMA0, "mm1_disp_gamma0", "disp1_sel", 22),
+	GATE_MM0(CLK_MM1_DISP_POSTMASK0, "mm1_disp_postmask0", "disp1_sel", 23),
+	GATE_MM0(CLK_MM1_DISP_DITHER0, "mm1_disp_dither0", "disp1_sel", 24),
+	GATE_MM0(CLK_MM1_DISP_CM0, "mm1_disp_cm0", "disp1_sel", 25),
+	GATE_MM0(CLK_MM1_DISP_SPR0, "mm1_disp_spr0", "disp1_sel", 26),
+	GATE_MM0(CLK_MM1_DISP_DSC_WRAP0, "mm1_disp_dsc_wrap0", "disp1_sel", 27),
+	GATE_MM0(CLK_MM1_FMM_DISP_DSI0, "mm1_fmm_clk0", "disp1_sel", 29),
+	GATE_MM0(CLK_MM1_DISP_UFBC_WDMA0, "mm1_disp_ufbc_wdma0",
+		 "disp1_sel", 30),
+	GATE_MM0(CLK_MM1_DISP_WDMA1, "mm1_disp_wdma1", "disp1_sel", 31),
+	GATE_MM1(CLK_MM1_FMM_DISP_DP_INTF0, "mm1_fmm_dp_clk", "disp1_sel", 0),
+	GATE_MM1(CLK_MM1_APB_BUS, "mm1_apb_bus", "disp1_sel", 1),
+	GATE_MM1(CLK_MM1_DISP_TDSHP0, "mm1_disp_tdshp0", "disp1_sel", 2),
+	GATE_MM1(CLK_MM1_DISP_C3D0, "mm1_disp_c3d0", "disp1_sel", 3),
+	GATE_MM1(CLK_MM1_DISP_Y2R0, "mm1_disp_y2r0", "disp1_sel", 4),
+	GATE_MM1(CLK_MM1_MDP_AAL0, "mm1_mdp_aal0", "disp1_sel", 5),
+	GATE_MM1(CLK_MM1_DISP_CHIST0, "mm1_disp_chist0", "disp1_sel", 6),
+	GATE_MM1(CLK_MM1_DISP_CHIST1, "mm1_disp_chist1", "disp1_sel", 7),
+	GATE_MM1(CLK_MM1_DISP_OVL0_2L, "mm1_disp_ovl0_2l", "disp1_sel", 8),
+	GATE_MM1(CLK_MM1_DISP_DLI_ASYNC3, "mm1_disp_dli_async3",
+		 "disp1_sel", 9),
+	GATE_MM1(CLK_MM1_DISP_DLO_ASYNC3, "mm1_disp_dlo_async3",
+		 "disp1_sel", 10),
+	GATE_MM1(CLK_MM1_DISP_OVL1_2L, "mm1_disp_ovl1_2l", "disp1_sel", 12),
+	GATE_MM1(CLK_MM1_DISP_OVL1_2L_NW, "mm1_disp_ovl1_2l_nw",
+		 "disp1_sel", 16),
+	GATE_MM1(CLK_MM1_SMI_COMMON, "mm1_smi_common", "disp1_sel", 20),
+	GATE_MM2(CLK_MM1_DISP_DSI, "mm1_clk", "disp1_sel", 0),
+	GATE_MM2(CLK_MM1_DISP_DP_INTF0, "mm1_dp_clk", "disp1_sel", 1),
+	GATE_MM2(CLK_MM1_SIG_EMI, "mm1_sig_emi", "disp1_sel", 11),
+};
+
+static const struct mtk_clk_desc mmsys0_desc = {
+	.clks = mmsys0_clks,
+	.num_clks = ARRAY_SIZE(mmsys0_clks),
+};
+
+static const struct mtk_clk_desc mmsys1_desc = {
+	.clks = mmsys1_clks,
+	.num_clks = ARRAY_SIZE(mmsys1_clks),
+};
+
+static const struct platform_device_id clk_mt6895_mmsys_id_table[] = {
+	{ .name = "clk-mt6895-mmsys0",
+	  .driver_data = (kernel_ulong_t)&mmsys0_desc },
+	{ .name = "clk-mt6895-mmsys1",
+	  .driver_data = (kernel_ulong_t)&mmsys1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(platform, clk_mt6895_mmsys_id_table);
+
+static struct platform_driver clk_mt6895_mmsys_drv = {
+	.probe = mtk_clk_pdev_probe,
+	.remove = mtk_clk_pdev_remove,
+	.driver = {
+		.name = "clk-mt6895-mmsys",
+	},
+	.id_table = clk_mt6895_mmsys_id_table,
+};
+module_platform_driver(clk_mt6895_mmsys_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mmsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

