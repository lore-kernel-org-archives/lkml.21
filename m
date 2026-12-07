Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662602;
	b=JC1n9XoOngSvBgriEutQl+YKA1FKEcpncNi+TLwqbU0m5lTGuUU+BQJPviHLFiswkgrP
	 065fml+riP0G/nWxD4HTPlgceGFCZz7c+2a8suKkXQKfA3ZBerJDfObFpNgGYzWfysV5N
	 Vr3EV9AxT9MgzYgdHWXSxCe0//mwp/tA2A8eEXb1BiHZ2GoJffjgP7Bx6zs5NNJq54I4E
	 0GMQPvEtpLwFW9ULEu/M+eTyCnKj68ufwkAkp1Y31F0Hsa7ZzN8v46CxB/wYQErVeGDn4
	 LJ0ZqiCVLh6f+n6e8pZSgFbLNmbfXbNPElEGrwF6a3R0p6mNalC0lKahNgyGB3Gv6CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
	b=zaBjg646xIZGlg0folTJ8ueHSjtMHXZkwVMshfsJe9l67tLSmIxUFYjrga+5Zn1YjIqY
	 Njj0LTNjbWb5ESJe4766fSLQ2Qrhc+YTjQM7kUhtWRGBaoj2P2U7h7ui22UaFqaf+5A8H
	 QVCjcYaJdbo6fvKlIa138sR7FPgfhBinf8+sV/pZ9qCO5B6lcB7Yul0iXWM+KLUREMCd3
	 kssV5E7pxwMisWL5Eo3wFOOfPYO2y2MOJU8MrtNvcEvZ8sR1/cbzcBToSGCbejGJdpKWN
	 EOLbLKuVagPt4PGsnyjFBGYkXgRYpUzjheN1mqBvupK+ZiNmeKCwvfBxE+8pnIUmMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxEIx1Ip;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD00606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD00606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxEIx1Ip
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo28863f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662600; x=1797267400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=hxEIx1IpjNxtdAqKnTlyqUrGE0RDgfhbOzbRjUaJaD858amE5lRxkONeuE8Z0i3vtm
         Y/pY7F1GUnEKoQDg90iSbbSE4Nz+4+6RVcuyIl1UNvtr7hJs96Krmy97xDflXVhQaayE
         dLIpNmKmnLlWV2LDM8NcrRWC1A6+eiUF2XfxGQa37lWY+U7bNlKXCnBFfBFEIPxx8XkY
         APK5Pm5OtazepdlCaiF4TE4/2l7Wr3a2E5wLaojitS+B1AccxdM4a09+CWpM/ZWLCdlO
         hp27ny2jLL4pNgxxpOqMCRuoUPMRYEPNfiQ4CeUDKxRTJaVNXDOFjosH37Xna0sFTcVP
         qJeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662600; x=1797267400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=0qQoaO31BS0MFQHdORbgMiodw7Z+8VhzQCBTsPgANUmNuedLnDO5/O9T6/9HRn/gma
         FO/WKTME1xwIH9zohtgNJO2cpRImBGVdIpfo10v8w1jebk1RVKOed2t/JjZuyLnPzNf3
         /iMJB1CEZq0cC7HInBU5WC3s1XtH6/rMyOKD6HrtNQPcdhGrS6vIuhRlPOCCX7OS8Ee7
         wykojOUZpi6B7ome1PtGw3BXj0pqX1nCaXcP8MMXa9nlNJt8xvrkg0KfJGs6vVyh1lr3
         2blYO9n3Pwm0OgMR5wFhdzftHVu8KLDz/r5plxyC2u8lDreBDc8B0TKtziRAL5vE8NkT
         Mt5A==
X-Forwarded-Encrypted: i=1; AL+hErHCCJdHsZuJY1rpPKRL9epXDH2BdtemQjCqUSHXgogQfqnnCrMybveiaBsnZ47++tZNZSzN+P2WmaGF3J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPFfXS8rXbqmD+GQbqTuHj7cm7616YYzt69gEPHlUN2YDkRuqf
	UiBAuv92M/LIOtdsNe3ohthABGZh0P1yx4eib7rWYkN2UEplASFPTsxk
X-Gm-Gg: AZFdTZe9snpHWVhWxKBJhGcgsva16MMtPcgeevl2nEpAy6MZK4qO7ew89zw5suUrLsb
	7x+4ndVuLbte+D22rNVYNn0X62s6pZuZWfgNcPzYoeRQvtWn6H5um/gHj4cxo35ryrWePbLfsr4
	C8qimtG5oqaHRynXjQ6SZhemYtrGow8FxE0TeqsLMF5JRKFdu++Lc3FNGAd0uD5FxR5JAeVr4/T
	XAgIDJ0IwG0i5rAtU3g2cghegL/nbfh3VTYNT451ZwTFtaGRgj+M/ag8YiYBh7YWVSTnypGoqRZ
	yEV7E74vWo+DumV1DNQpJH0T7gvGzA3GGIUJIPbrIWGOhEx9aZBzxuIZedvm9iQg+lSOM+tT6HC
	WNNnibcvYQmWPo2XYvGG7IsMeI942SKtnA7goT1FO/A6zcnMnxeUX9mdsRJH43O+hKZrvKONT2I
	g+zZoTDDd4O+H9AHGqNmU7grb5bjgtDUhBDmiPknsUkx6I9ERQDc5gzJS2p0X4/qltjQqA5AGPw
	YKwOZt0S1YlVcCsyR/Q45CVTh2i2Jm/g6sVGFZES4tNBD33tpEFTM7HUAPL9j477c0RqdqZ88Qd
	ZsgtkIGihBzQS6R5NxjPkFaw0cVKwo1tMhzZMv2inr2+Y+KL8Mc22ajONIHJHkytgY9lhMEXGdN
	RZwARUeD9BqS1E4l8tA==
X-Received: by 2002:a05:6000:5c6:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4dd80ec148amr85075f8f.6.1796662600310;
        Mon, 07 Dec 2026 08:56:40 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:39 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:59 +0300
Subject: [PATCH 11/19] clk: mediatek: Add MT6895 GPU PLL clock support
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
Message-Id: <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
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

Add the driver for the two MT6895 GPU PLLs, mfgpll and mfgscpll. Each
is in a small controller of its own outside of apmixedsys. They are
the second parents of the GPU muxes mfg_sel_0_sel and mfg_sel_1_sel in
topckgen.

On MT8196 the GPU PLLs can only be accessed with the mfg_eb clock on,
so it is their parent since commit 19024c9980c3 ("clk: mediatek: Add
mfg_eb as parent to mt8196 mfgpll clocks"). MT6895 has no such clock:
the vendor kernel accesses these PLLs without enabling any other clock
first, and their registers read fine with no other clock enabled on
xaga, so they keep the default clk26m parent.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 ++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-mfg.c | 73 +++++++++++++++++++++++++++++++++++
 3 files changed, 81 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 84838e1f8c68..e16542cdef75 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MFGCFG
+	tristate "Clock driver for MediaTek MT6895 mfgcfg"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mfgcfg clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 2cd1f94b0510..c437368c7b30 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mfg.c b/drivers/clk/mediatek/clk-mt6895-mfg.c
new file mode 100644
index 000000000000..44606b2e864d
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mfg.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+#define MFG_PLL(_id, _name) {					\
+		.id = _id,					\
+		.name = _name,					\
+		.reg = 0x008,					\
+		.pwr_reg = 0x014,				\
+		.fmax = MT6895_PLL_FMAX,			\
+		.fmin = MT6895_PLL_FMIN,			\
+		.pcwbits = 22,					\
+		.pcwibits = MT6895_INTEGER_BITS,		\
+		.pd_reg = 0x00c,				\
+		.pd_shift = 24,					\
+		.pcw_reg = 0x00c,				\
+		.pcw_shift = 0,					\
+	}
+
+static const struct mtk_pll_data mfgpll_plls[] = {
+	MFG_PLL(CLK_MFG_AO_MFGPLL, "mfgpll"),
+};
+
+static const struct mtk_pll_data mfgscpll_plls[] = {
+	MFG_PLL(CLK_MFGSC_AO_MFGSCPLL, "mfgscpll"),
+};
+
+static const struct mtk_clk_desc mfgpll_desc = {
+	.plls = mfgpll_plls,
+	.num_plls = ARRAY_SIZE(mfgpll_plls),
+};
+
+static const struct mtk_clk_desc mfgscpll_desc = {
+	.plls = mfgscpll_plls,
+	.num_plls = ARRAY_SIZE(mfgscpll_plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mfg[] = {
+	{ .compatible = "mediatek,mt6895-mfgpll-pll-ctrl",
+	  .data = &mfgpll_desc },
+	{ .compatible = "mediatek,mt6895-mfgscpll-pll-ctrl",
+	  .data = &mfgscpll_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mfg);
+
+static struct platform_driver clk_mt6895_mfg_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mfg",
+		.of_match_table = of_match_clk_mt6895_mfg,
+	},
+};
+module_platform_driver(clk_mt6895_mfg_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 GPU PLL clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

