Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662594;
	b=x/m7ad+Ir92xXqX4yPFUwI5Zupxifc1mWustdGd3NRBXfqfZdEPfUCLlR+BONKnkrMHZ
	 quHQpU7VWgpm6rwwl6ohJEqW1q41MRFoHIn7UI5EqOq3N6H60Q48tDguc9HTjxjekdGfw
	 I86OfqdtYZmgP76NsNB+aod1c++K4AZvKB4hF32uxx40LCfv9czDdp4d5XoVf6Zx6dbE0
	 aTTgrDS6K1tgGi05wnVFhFv7Z0s4AEzePiZQmOwc53XBj1Qva4QWbg+CgjQcHsxutUla+
	 be2EJ9LOItiT3gfN8OeHGIWi2B8S78QcjUspLfV0QaI1+0azpGRuzFDaXzaozcYRLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
	b=yPK2RQ7I08CdfPFcX9hbaoRGrKMPAIvoHRzaVpKrWkv4OkFQxn83BW5xQFmViG6j56Id
	 /FUySG07PMOzanXlOCEGm0QvzB+4V1v1fBaee8BKAokACJkc+Wu+EYfxYJ2Xz1vSHqqa7
	 enZ8O+jpZI7pUL+0v9OZgaMC8JG4HHOOE5rJID46F8POYnNirOzfp08zp+9b5qNOU1xuX
	 enqxuuSZkMzhtX1yG71cIxy40R0Ee5OGrkGN5JVRN3PbO/dG0YJb4hhvDpERcRucWnhdd
	 55RuRu8iXUtq/Sh9a5hGZze7SFIDcu/seOeSGIVTCSpBQ6jrKCFclrYjEagz3FcqkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBI86KF7;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1241606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1241606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBI86KF7
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso3136939f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662592; x=1797267392; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=jBI86KF7cvJT0USmAoTRSzIq0akKVXPuR4TkEBA04Ku7sM4zjmYUcFXA5ZqD2TxPic
         qI+VLxG2jDDyy/XbgKS75sOVhcd1Vfk5qJUwm6tv3w4VmuufWa5C1tdBqwEF3wm97lha
         rVszh4yjCtZc83D0qQA1m0ix95MnVEUuVnF4/fTsLnj4ZbUDJ+3PM1iBAvtZ+HD9VOwB
         yg1T3mngzVnNIcOw5Sef6w6HlygCwd7hvRsMmq1OQWxF5iOJ8sbhM9vQvmL+8C5wPQVi
         ffPPIRiCqcRsR5PGA/m8F5s2SfVILOfeclvnmIShY7hpJp8s316ba6o8614u813MsTlD
         Vbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662592; x=1797267392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=uNT8ZSendqUftyWdxbxOQBNTrXHZiaa2LDZA+jtd0sr4WKVMKWDa1mWMcomtwtOc2h
         WHGaK1FOA4poUhgsXo4m0iqqhqKTRo+vMwSRuHo+7HAFdpA76iGa4yi8Qxur0jdZYr2B
         Tb/NMZnI+A5Wi3OpjBJxVFNJw+/spDqNEvwCXfWu5o0kP7bsomJxEH+U/rg7rBOLuL0a
         7Tqra9lZ+1GQ/ye9VzJEukt/grVHtg1N143IkoqQSklZgu0dHQxFTAQxKX/yfM8bOSQy
         oO3WztPaUJADpWOpBLi5IHF+xAHAPUQahUSU+XJuCa3f5tOCJhdVMkOX9IkZ0oXAsdV4
         yLGA==
X-Forwarded-Encrypted: i=1; AL+hErFfYn24dJSE0iNFIvGrxcX9ouIQ+hN57YpMBrxNGUihfidgH8vASHiQzlFIjn2+tWmAvdlkk5HnjC/kWjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ7uYziKlWZOkDd5O8Ga9n2F0Qd+JpNDrYkAnxB+w05lJd9/nZ
	SutDFFCryL4DLMZ5eyualMLcc38KAsKlNNAoPmuR7PENbMCDfrtyB61D
X-Gm-Gg: AZFdTZe8A0qd8K1UMQ87IJuMrWdi4Ziqw5/pSuxzSaYh2N9EXvbyFwecAyBCjRm4ZZC
	tWqf0VHvyqNGLf7jJ1GUncoNCy1j9NK+E5bqNjEV0BdQYZEaMuJ86SSid/DtnDrbK1boqswT2EV
	zthVqmFKi3x7XPolXwqu4IeNyjo4s+8zO93UWsM2l2XtxoyQeMtc2Yzgqn1B7pVJMxIBLPl8ZAC
	k55Jq9Ix89VxEaZ2IwtYh2VpGsOl74K/EoLGMUx51o+nLS1gnv3stSTKZq/349R5yzj8FSlBHiP
	6/VAlm6ZMx5j35+BqW0uWgpG75/JKJLCt1fpHMSztXNUjVZVesn4fEPagSPE/CxTEHk2xZMll2J
	9zqRFNw83rmg4guNBCBvvX0dIkvuc2mCCK0lomRGBZ4ZcQC82LnI9kn01Kc2Ftq6UmOhNij2Vey
	keleXwhZ+JEmFBQcLG0MNBr+4DQyr2EWj+qOurAJOIko+OcwUdmkvHSpr/q6tMDxNA/UYp1VAyD
	T4I+gyOxsipBLEtJCTEEEw6I2kyq+TZLXWCq27YJXJ2fPQJdLK1FdQHzORnhQl/yqKuMj4ROwLu
	1VWYJwmTll1bRy7U+cpqNGw33BWzkuDklqZ6AwBen4gpyC8osyGGrrETIglLXsprOoDOkxAneQy
	c5el1Uik9cKRCQ9RlbA==
X-Received: by 2002:a05:6000:4513:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4d1ea1d26c8mr15595727f8f.30.1796662592221;
        Mon, 07 Dec 2026 08:56:32 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:57 +0300
Subject: [PATCH 09/19] clk: mediatek: Add MT6895 I2C wrapper clock support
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
Message-Id: <20261207-clk-mt6895-v1-9-50b3bea13c96@gmail.com>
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

Add the driver for the clock gates of the three MT6895 I2C wrappers.
As on the other SoCs, their registers can only be accessed while the
I2C clock is running, so the gates enable their parent around every
operation.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                   |  7 +++
 drivers/clk/mediatek/Makefile                  |  1 +
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c | 80 ++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8ea40f08a24f..84838e1f8c68 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_IMP_IIC_WRAP
+	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 I2C clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 06db20ffaac2..c902531fae24 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
new file mode 100644
index 000000000000..ec9b8f8ff5cf
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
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
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+/* The wrapper registers are only accessible while i2c_sel is running. */
+#define GATE_IMP(_id, _name, _shift)					\
+	GATE_MTK_FLAGS(_id, _name, "i2c_sel", &imp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate impc_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C5, "impc_i2c5", 0),
+	GATE_IMP(CLK_IMPC_I2C6, "impc_i2c6", 1),
+};
+
+static const struct mtk_gate imps_clks[] = {
+	GATE_IMP(CLK_IMPS_I2C1, "imps_i2c1", 0),
+	GATE_IMP(CLK_IMPS_I2C2, "imps_i2c2", 1),
+	GATE_IMP(CLK_IMPS_I2C3, "imps_i2c3", 2),
+	GATE_IMP(CLK_IMPS_I2C4, "imps_i2c4", 3),
+	GATE_IMP(CLK_IMPS_I2C7, "imps_i2c7", 4),
+	GATE_IMP(CLK_IMPS_I2C8, "imps_i2c8", 5),
+	GATE_IMP(CLK_IMPS_I2C9, "imps_i2c9", 6),
+};
+
+static const struct mtk_gate impw_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, "impw_i2c0", 0),
+};
+
+static const struct mtk_clk_desc impc_desc = {
+	.clks = impc_clks,
+	.num_clks = ARRAY_SIZE(impc_clks),
+};
+
+static const struct mtk_clk_desc imps_desc = {
+	.clks = imps_clks,
+	.num_clks = ARRAY_SIZE(imps_clks),
+};
+
+static const struct mtk_clk_desc impw_desc = {
+	.clks = impw_clks,
+	.num_clks = ARRAY_SIZE(impw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_imp_iic_wrap[] = {
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-c", .data = &impc_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-s", .data = &imps_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-w", .data = &impw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_imp_iic_wrap);
+
+static struct platform_driver clk_mt6895_imp_iic_wrap_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-imp_iic_wrap",
+		.of_match_table = of_match_clk_mt6895_imp_iic_wrap,
+	},
+};
+module_platform_driver(clk_mt6895_imp_iic_wrap_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 I2C wrapper clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

