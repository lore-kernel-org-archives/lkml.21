Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662618;
	b=Njck2khOFhELrdGtGBpnG48DS1Jzs4bOpFWvHGliIcQVJd0rzVCLRe/25WVfNLcNGUBD
	 gYFH/569BbS1bJEl+vwzhwJVswpPy095a/H5+JfbuW8swdT9YkPsYcNxfLd8CNNG1ezxP
	 byoxXisBCb/B6avcJt7hbzI8KVr6W0+h1RqfLfo6PNxnSkQGbcv0utUfPFjpax5qbbzHt
	 MMgbaT1OVGDuRxTAGY0eo+wsfOQnp17D3Ui3okREimyUD0vxOnl7hYM5x7S60ummDepuU
	 G0+t8unM91n0iXUxvxB9uLiztJvomPIKuCzbCKp9h5c1ZXSS6GKxp6C4o8SqERR3HGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=;
	b=ZYCbxVMM7Xd6Uy871ExrjtMwd6zPt/qcn1COv0/2VtpIeTgO7RgCLEBt4jJeQpxDeuHC
	 EEbNFjbd8/kYYvD2fy/zklnHWeRuLS0sp/brrcE6iTue+L9qS3jCvaRD8fKi4O7gDJfDT
	 CAGgGfIS+q+1Vc1rJFADkqubTVnEfnYQAayesI3PNo0GbIA8d+Lo4u8oISK3DmaiyvQIh
	 wZTbCNSM7GUkGO8hqUATkfrUD8EP0K1z0XPEdPbkELW8Jpd9wfJQ76Adk8XpZlmYrP5m8
	 nxpLD0gea0vPSeWvXFUTNW8xxP9c+0ioE7jD3tV0aAuVgi+qxgLKWJY0X2NQkc6sJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reoH73Mm;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05763606A699
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05763606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reoH73Mm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2463185f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662616; x=1797267416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=;
        b=reoH73MmX+jPNFUHQcnbPTYM3zOWGhdLUacoPAzTiW+gc2W7/jorDpZSqZdQv+w50X
         lkFtq/bIRSIOpoO7y1HqCThPvbToBba6DBqtS/LGJ2AzG2UM+NYHFecHV+ameePCESmF
         /8IXaUecG18M/fspEPf/Sn+WYbVFGn+rIyQ9TWaBPr3D1H67VM/vWXjfEb0rZ57y/8Ux
         PGrC/38a8EsjfV3oNpEJvqUp4Qqo9SaQmTQhOgDxe3H+hkE8zzbyECalEAdnDRwppIXZ
         NfvgGhUYkdUMcjgaMijhzwJBNs4fziNCDG/oSp4GVi8mwvuHE4nxndnbS/4YAOK54qtO
         erKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662616; x=1797267416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWu7Ykm9k9ChzItdYSsD0rd2CxqBbNXTn24by5hH2oY=;
        b=fVIJ0QbmPXbmJkJ/XhrRI75saumji8HCTWT/U6H2Po9rR21jVi05gS4aWvNVGVdFld
         jubROcL9sY7v5PhOdPlSuki9R97RIUo5xsdZQBW+zeQOmVaCeH6mOzWfxknef63EKhy8
         B53bvJJBQNyaxUYyRDlNypCLFGEvcXfhYz1y1968eKN6kEW0nj3EA7VlX5KsKJr+sVvQ
         FFQk9w2pyU0GyqbseSQUpC1objNWQYCktGckCW5uJt2liAdrqLTxbZeQTUWxvZkrYeUw
         Usxj6Tz6bmaWcJ/Zs51VWa1E5j5JCoblZqxvrV7J28V+T0lTYccJ7/PhY0eY7tiyd8Io
         8yxg==
X-Forwarded-Encrypted: i=1; AL+hErFO8i4sQ3T6ys2XTM0SLQocFvNv9p/V/ntvCerhm1Z58H1e9bBy4aNGVUlka17wieLK57CpqpOwUdON4zE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHt88MWn43y0h2ccZS+ufInCA0q2U3dsX7RmGyaQcq1xqvK5gg
	GCkzGjeuotDaCJnuzXmqszZV8JUTYmwHj+AX3ZGRjUqWMkjKl97SUDAn
X-Gm-Gg: AZFdTZfWu+XPQESo0ADQ+woi0B8x6DkYBJD5rJaG4IjmwXjKGs8USvh/A71H4r6de4+
	mn5kp2YhaT61O/U0MYE3PpNnqddZAWhtH0U69CNlx94CFM/ZZFrCro4pBVuCTXBosScbjdnrh3/
	2mMf3zNsNwiFOKOUCMEMuwu+9nOLcVpzvPX7gTyc/FQtrE7z60ckgCm3T8zZJxE4WkvE2rmRi1l
	/skwqDHkB2dCtRc0KR+Zd8A3d6Ft5gEV2J2kefD/QqxTpkAYPBy+GNxBuLLTgm9ACtGyLMWzGmu
	whdxzjPMwiNzp8NjtSEwY1ywfYI5YyU1k2JbjzqiWtVRk+tqx44TsvB5lxaJzZED6B043vPhXHq
	V3rCXNaY3wvxpwDhVFgqsP3cXxbc/tFVGaLYPDKS8jwFWNZNcELTQUs2JIJLM59NsG2EYqfST66
	qDNZO+kERNj9YyZK9KW9ixCdADs5TtKvoaDEVYx1rfZrVYliNafbpc+ZY7mAbvKQ/ERzd8YF1jF
	O9Noxm+F7HeAnfD8lB7vB+AYLTaXCHMTlh2vvKpgvWO4lDl9PXYMB5WUNrh751nlU/qf2iaU+yk
	RiPCXxw6/ZwJGDYWMejlOpeiKKNnpQU0fcISlwlrXxx9da0YvZmgRng4FLiLgs4HQfkRCqeG
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4d1e2b0796emr22647952f8f.7.1796662616479;
        Mon, 07 Dec 2026 08:56:56 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:56 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:03 +0300
Subject: [PATCH 15/19] clk: mediatek: Add MT6895 imgsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-15-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the MT6895 image processing blocks:
imgsys_main, dip_top_dip1, dip_nr_dip1, wpe1_dip1, wpe2_dip1, wpe3_dip1
and ipesys.

The gate registers can only be accessed while the ISP power domain of
the block is on. For dip, wpe and ipe, use runtime PM. Powering
ISP_MAIN off times out unless the larb gates of imgsys_main are open,
and the dip, wpe and ipe blocks are only clocked through its other
gates: like the SMI gates of mmsys and mdpsys, SCPSYS needs them as
subsys clocks, so imgsys_main can not depend on that domain and does
not use runtime PM. Mark the gates CLK_OPS_PARENT_ENABLE, as on MT8196,
so that their state is not read while the block mux is off.

The vendor driver also registers a second clock for some of the gate
bits, only to check the power domain state; leave them out.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 ++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-img.c | 147 ++++++++++++++++++++++++++++++++++
 3 files changed, 155 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 5b299dacd7d1..8821fe6a3e8b 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_IMGSYS
+	tristate "Clock driver for MediaTek MT6895 imgsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 imgsys clocks.
+
 config COMMON_CLK_MT6895_MDPSYS
 	tristate "Clock driver for MediaTek MT6895 mdpsys"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 3446246c874c..27a1834dcb4e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-img.c b/drivers/clk/mediatek/clk-mt6895-img.c
new file mode 100644
index 000000000000..02593dfb4456
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-img.c
@@ -0,0 +1,147 @@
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
+static const struct mtk_gate_regs img_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_IMG(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &img_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate imgsys_main_clks[] = {
+	GATE_IMG(CLK_IMG_LARB9, "img_larb9", "img1_sel", 0),
+	GATE_IMG(CLK_IMG_TRAW0, "img_traw0", "img1_sel", 1),
+	GATE_IMG(CLK_IMG_TRAW1, "img_traw1", "img1_sel", 2),
+	GATE_IMG(CLK_IMG_VCORE_GALS, "img_vcore_gals", "img1_sel", 3),
+	GATE_IMG(CLK_IMG_DIP0, "img_dip0", "img1_sel", 8),
+	GATE_IMG(CLK_IMG_WPE0, "img_wpe0", "img1_sel", 9),
+	GATE_IMG(CLK_IMG_IPE, "img_ipe", "img1_sel", 10),
+	GATE_IMG(CLK_IMG_WPE1, "img_wpe1", "img1_sel", 12),
+	GATE_IMG(CLK_IMG_WPE2, "img_wpe2", "img1_sel", 13),
+	GATE_IMG(CLK_IMG_ADL_LARB, "img_adl_larb", "img1_sel", 14),
+	GATE_IMG(CLK_IMG_ADL_TOP0, "img_adl_top0", "img1_sel", 15),
+	GATE_IMG(CLK_IMG_ADL_TOP1, "img_adl_top1", "img1_sel", 16),
+	GATE_IMG(CLK_IMG_GALS, "img_gals", "img1_sel", 31),
+};
+
+static const struct mtk_gate dip_top_dip1_clks[] = {
+	GATE_IMG(CLK_DIP_TOP_DIP1_LARB10, "dip_dip1_larb10", "img1_sel", 0),
+	GATE_IMG(CLK_DIP_TOP_DIP1_DIP_TOP, "dip_dip1_dip_top", "img1_sel", 1),
+};
+
+static const struct mtk_gate dip_nr_dip1_clks[] = {
+	GATE_IMG(CLK_DIP_NR_DIP1_LARB15, "dip_nr_dip1_larb15", "img1_sel", 0),
+	GATE_IMG(CLK_DIP_NR_DIP1_DIP_NR, "dip_nr_dip1_dip_nr", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe1_dip1_clks[] = {
+	GATE_IMG(CLK_WPE1_DIP1_LARB11, "wpe1_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE1_DIP1_WPE, "wpe1_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe2_dip1_clks[] = {
+	GATE_IMG(CLK_WPE2_DIP1_LARB11, "wpe2_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE2_DIP1_WPE, "wpe2_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate wpe3_dip1_clks[] = {
+	GATE_IMG(CLK_WPE3_DIP1_LARB11, "wpe3_dip1_larb11", "img1_sel", 0),
+	GATE_IMG(CLK_WPE3_DIP1_WPE, "wpe3_dip1_wpe", "img1_sel", 1),
+};
+
+static const struct mtk_gate ipesys_clks[] = {
+	GATE_IMG(CLK_IPE_DPE, "ipe_dpe", "ipe_sel", 0),
+	GATE_IMG(CLK_IPE_FDVT, "ipe_fdvt", "ipe_sel", 1),
+	GATE_IMG(CLK_IPE_ME, "ipe_me", "ipe_sel", 2),
+	GATE_IMG(CLK_IPESYS_TOP, "ipesys_top", "ipe_sel", 3),
+	GATE_IMG(CLK_IPE_SMI_LARB12, "ipe_smi_larb12", "ipe_sel", 4),
+};
+
+/*
+ * SCPSYS needs the imgsys_main larb gates to power ISP_MAIN off, and its
+ * dip, wpe and ipe gates to switch ISP_DIP1 and ISP_IPE, so this
+ * controller must not depend on the ISP_MAIN domain.
+ */
+static const struct mtk_clk_desc imgsys_main_desc = {
+	.clks = imgsys_main_clks,
+	.num_clks = ARRAY_SIZE(imgsys_main_clks),
+};
+
+static const struct mtk_clk_desc dip_top_dip1_desc = {
+	.clks = dip_top_dip1_clks,
+	.num_clks = ARRAY_SIZE(dip_top_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc dip_nr_dip1_desc = {
+	.clks = dip_nr_dip1_clks,
+	.num_clks = ARRAY_SIZE(dip_nr_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe1_dip1_desc = {
+	.clks = wpe1_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe1_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe2_dip1_desc = {
+	.clks = wpe2_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe2_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc wpe3_dip1_desc = {
+	.clks = wpe3_dip1_clks,
+	.num_clks = ARRAY_SIZE(wpe3_dip1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc ipesys_desc = {
+	.clks = ipesys_clks,
+	.num_clks = ARRAY_SIZE(ipesys_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_img[] = {
+	{ .compatible = "mediatek,mt6895-imgsys-main",
+	  .data = &imgsys_main_desc },
+	{ .compatible = "mediatek,mt6895-dip-top-dip1",
+	  .data = &dip_top_dip1_desc },
+	{ .compatible = "mediatek,mt6895-dip-nr-dip1",
+	  .data = &dip_nr_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe1-dip1", .data = &wpe1_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe2-dip1", .data = &wpe2_dip1_desc },
+	{ .compatible = "mediatek,mt6895-wpe3-dip1", .data = &wpe3_dip1_desc },
+	{ .compatible = "mediatek,mt6895-ipesys", .data = &ipesys_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_img);
+
+static struct platform_driver clk_mt6895_img_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-img",
+		.of_match_table = of_match_clk_mt6895_img,
+	},
+};
+module_platform_driver(clk_mt6895_img_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 imgsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

