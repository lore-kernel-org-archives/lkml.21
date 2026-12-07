Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662633;
	b=GEllfNXaKD10wGOL7xupfOL2OiYoPLw5mtmVR9EAQBfmyjXl5JD24M2pEspR3zQfdvbi
	 ySbeoZuJIJzcU2VUsSJUpluuWRhj7CiNzwJQ9shCT8/k+6zgsha/dGGXlO2edDtGVVDT/
	 p0NGT5MZcgaww5CxCSxoRNZ5gu/zQ8BWa9gZ2mY+fEhgP+vah0gy1FpWqZi9sKnlKdbOd
	 gIYoZ+QJV73s9jPRjLEW9JmLm91h6pfYQKVpy5e1+ARKgvbKT/2swfYHEXmaxxnjgKTG5
	 FSy70HDYINPuj6oWJb/0ov3v++PzVKMviSzxQjnSbP7lbNcK7a5tqokQfENaeRVbJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
	b=SWEubRaA60YO6x90bmw0re/fpyx+lge6T9l1248lvkBAN2sPipYBhA0j569NqeizGAea
	 3ssk1kd9Ho1t9Wt5iQE7KS0GLLAfUMCSkeoEzwcvUL5F6/Hv32wnDYKAufUuLSi94c8rm
	 x24M64IWWF8gRhD3Zy1x1+NRUOk0XTyll+mUojL+/VLfDxxZ28NMXR83aRSzsrrL0C1Cm
	 CWohqn+TuaNoVdH8MpzbbJLYWgZzgroKEaptdCD19TigU9izK7ZGGWQgvQbrxfNRL3xOY
	 r9sj/LMR+XZfZpTE+4QhQDnuh8tpTzgkmJvEiR0wdtJifUi7zZu2RdCAKIYWW7EpSrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1klydj1;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56244606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56244606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1klydj1
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so2097918f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662632; x=1797267432; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=b1klydj1OyI5NFJ3H/Oti9GnDqJi0IIwXjl7O5IFPt/GTN9xsf6Hs2T+yCdAbdJ+ig
         SB27sL+mV7J65gOcaWv/q0x1bBm4kUH9+M3ShyzzR32/NQSueCOxC3wkdsNHUCyYkf7R
         oG0Wll8zXiDcOtrbNeQwpKnmRBfLSxDp2gb36prrZTR7J6MOAz2NpobAW6E1q4Ht5XsE
         XP6igWurZhBsjnHIPDaYDeNG7VQlSpAu18dWIACcqiJ3A+aC7IH/DngmNqwSxQAjbf9d
         Yl4mpfulDYO67RU23kUmNfv6tBAcHXlCNg2qInKvOrM4VrgJ1oEIHooH/BvrIdG6EjXD
         zd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662632; x=1797267432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=2hCmTjkDd7B1VRFPgsPOuENfRV29yAFN9nWPuJno43RaXxT2pU18Oq7gi0K3j8Bw1c
         lshAhTdLxsmtXnbrsBfEdb6nHzxnOPv3w0LlzHbGPadNwGgvMcmPov/z0Rl6sosE4dHB
         Movim5AReggEY4k8r/tC7yDsBWot00Da2jZsipzTKOReICe/K/WT3URQMka6EcDTFp7a
         6oiyVohH+jvxRdzmScOAsi41Y18uSWkv2OINCE37PgdcnUjcEcrxMkCmBSNixk8YyMKg
         TWXF4VrM+hnpMd3IcvLWjN3/yHaXHL/hfzIoJrbA1teyxWuIRXmsaBo+b0ytYhSY2ICL
         1vbQ==
X-Forwarded-Encrypted: i=1; AL+hErFstVDpkBG7tMDrfa4XwWhoWm/QJdUag+wr4Zi7ridqjQr776rARd7E6AqzjqZrisdiolRiSBWGZ5rGoHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlo235D/nsbE1ak+Goa2eX4amxYyjWW1A1Cx2OpmkhnJiKuOAv
	bvzjqXrNYV4VqxXD5dAXU1QpGsPAUKajR448IHZW0DPUY1c2j7LfkIoN
X-Gm-Gg: AZFdTZfTgPuupC9E8CSPpIVXZzcNK7kWPjg8Qt4if0huzBWu6UXc9emqKOTJlhTnC19
	TlWKLyXQ3AUCmUcwcfUfouPOsDf4go0VH8bWky9LMOclo1C9jhaRGG527FtPKlUPGWgnL5gq7Gv
	cEJKs5Ywu4ok9r+bxLCBbSWp6scKbPO5Lnef+JeuwYbGCThFDIZLz+VISICp/6sgab5hVKAbnSq
	wMNtPbut5iOFSLOukDd+ly/dxxBK4sI9HjDoOb4WpIbYS/rbUaszg3GDhSWIeq201CDrOIX75ta
	Bn1lYPJnAeygg5EVUaSYoYk1Mvf8uK/DhWC5rHgsI+1rAAoqdrusgrVGNBu4IA1RKPeoABw8gq8
	emmR8riW/SOVhIpJ2A5Gzb/w37vpwD/oeTRMjv9iuFUV49bYB7D4tQQGpunFEH9z4ov6P5ivHma
	kCeTH5Wy/Eh+/KBImz/4C2aipEXuHS8KunopJzzvB7oQhE0WSZ1ESoXbJH1coQNl1A3/0+jzqGT
	93bwkoFy0Ea9sPKi1kj9VgY0tTJDaVwH5zDai6wrgAt7W3Drx+51oLt+5qm1GR3jNiPNq/GVqLl
	XBnsHgbLLWSpGLB8qbPEhqMe+arYnY0hwbPUhE6UWv/LmKMfOLJjGbYhS49AkjVABDV/8xds
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id ffacd0b85a97d-4d1e291e0a9mr23043837f8f.7.1796662631752;
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:07 +0300
Subject: [PATCH 19/19] clk: mediatek: Add MT6895 vencsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-19-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 video encoder blocks,
vencsys and vencsys_c1. These gates enable their clock when the bit is
set. The gate registers can only be accessed while the VEN power domain
of the block is on, so use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |  7 +++
 drivers/clk/mediatek/Makefile          |  1 +
 drivers/clk/mediatek/clk-mt6895-venc.c | 80 ++++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f451d5a713af..9e2488b23b97 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -446,6 +446,13 @@ config COMMON_CLK_MT6895_VDECSYS
 	help
 	  This driver supports MediaTek MT6895 video decoder clocks.
 
+config COMMON_CLK_MT6895_VENCSYS
+	tristate "Clock driver for MediaTek MT6895 vencsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video encoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 504f1be13768..23976df49b5e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -46,6 +46,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VENCSYS) += clk-mt6895-venc.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-venc.c b/drivers/clk/mediatek/clk-mt6895-venc.c
new file mode 100644
index 000000000000..1639993423c6
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-venc.c
@@ -0,0 +1,80 @@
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
+static const struct mtk_gate_regs venc_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_VENC(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &venc_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate venc_clks[] = {
+	GATE_VENC(CLK_VEN1_CKE0_LARB, "ven1_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN1_CKE1_VENC, "ven1_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN1_CKE2_JPGENC, "ven1_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN1_CKE3_JPGDEC, "ven1_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN1_CKE4_JPGDEC_C1, "ven1_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN1_CKE5_GALS, "ven1_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN1_CKE6_GALS_SRAM, "ven1_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_gate venc_c1_clks[] = {
+	GATE_VENC(CLK_VEN2_CKE0_LARB, "ven2_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN2_CKE1_VENC, "ven2_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN2_CKE2_JPGENC, "ven2_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN2_CKE3_JPGDEC, "ven2_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN2_CKE4_JPGDEC_C1, "ven2_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN2_CKE5_GALS, "ven2_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN2_CKE6_GALS_SRAM, "ven2_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_clk_desc venc_desc = {
+	.clks = venc_clks,
+	.num_clks = ARRAY_SIZE(venc_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc venc_c1_desc = {
+	.clks = venc_c1_clks,
+	.num_clks = ARRAY_SIZE(venc_c1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_venc[] = {
+	{ .compatible = "mediatek,mt6895-vencsys", .data = &venc_desc },
+	{ .compatible = "mediatek,mt6895-vencsys-c1", .data = &venc_c1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_venc);
+
+static struct platform_driver clk_mt6895_venc_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-venc",
+		.of_match_table = of_match_clk_mt6895_venc,
+	},
+};
+module_platform_driver(clk_mt6895_venc_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vencsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

