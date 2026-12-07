Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662626;
	b=3AAGP3qBmhaXv1MxA/7+hGUTyF+2GVaB2qhGqitSjpJHJgqgk6vCjAhA49VgcsZk2GHc
	 B3ZK5y+0IuUwU7jsLcKpmsvYhCSBIrE8xO4f5MvdvVluUwE774zKwcWwTpZeXXHjt+Lug
	 aPCQM2iu3P5lJ668DEaUiiKm9S6Xu0nZajU5nbg/sQLX45PuaNpFy+JMFqRaa2FFHvakQ
	 0dJmJmvtUxZ9X3BRHXRXcm9/0aCXyR8u0OynEFx5A7Q+Bbtge+Dr/77vBnADSMZO4ojme
	 Kj8KAy0EVnRnC1C1eH4WXzZnZDS69M9yHo2mFKKeCXOJgys6EWFXVxy2aSpNRnen6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
	b=yiuNiiByIHrB/Ql5/eWScMwom0cafz7X0ygu4aVwjAtq52w1fv6rU+YwCoLcTo/bSeNp
	 X7nsSfHSuZ1m3sl3htuLDPCdQz3JALnloWD/KMfCjKHWWkO5h0UDM3jdBvK9phH09rYyb
	 v3cS4jm8zGPMqWTQB51rikl6GokvV0jHWoZHC9dKw3+KZKkqXcSaAFTuYTf38SyIem0d4
	 mUXj7UAqpkROiZt0JybV4y8SsHJ3JJJQIs9VUZVTozyJ5B+7/jxBII/vEZEVpJ3m8/A0i
	 tqHE+9hl5jSais/PpazFZckYaH/WEeEheTynOliFFa6xFSVcZf3xlQ+j7mTGs/7x/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQChZjjX;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AED606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AED606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQChZjjX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so2615805f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662624; x=1797267424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=gQChZjjXJGIBRbAQJuxvlk8xW7xuGj8q8s4v8YwbfgZHZgJPC9S9xrDwTIMw5fsURS
         C7+8RC3CYJ9iGkvQyvSGM29u2bDQ82wqnOBiBLxQYz98IR3r6DHz3Q1I0hKHxplHmXj9
         M+kgwshUyuY+0eHuXeU9oQu8TtvKFbGnfhdzoHpemLXPV2arwoDMNtlC9cc6UJndwv6r
         6cG7x/uOs1zct+CEp0YbXjeHMg4wceXJu0JY8L/ixq4kG21vkwHvyAk5hz4NiuZGEnLj
         Q5dRiQ7ktXxafnphxxKDVdo+Dplp+rvP8BoJU0czW7G/yvonfMjEHgSMsutuQ4aTO7JA
         l9Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662624; x=1797267424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=UO6vbT52VVKn23N2zR0OB+QhJcmo7Keq1Vs/IiA2JGSLCZscZNgEZCUOLHlxVTbR0f
         zBsBZ+4ztvyvpzhxTLDiZOg8aa/1ZA128AN8FipV3iMy+6u9V9u/in9t9swV2PrrLPiw
         S8ptNAxj3PVs22rKFvllBgzTujZ7dcOhmSaFXrwNbJ4wYnlBMLzYGSj/TMCOL9kK/2IM
         XkQVVZMpZYI7vrpF8Pxzgq5+T9SNybcgOmfU6NRyHeK38DR/FgoOB1E/VsjY7Z9G4aUo
         Wv0zOPhg6i2f6CkS0LMf1WtSDraimMmHXFDwmc06jX21neR6tumdnjflzqEWfMpIHj8U
         eW2A==
X-Forwarded-Encrypted: i=1; AL+hErE0DZ3JlUizufOWx5GbuLngNO8lDzIZyFFmKaildstBM1H3wi3J/oXB4+ExSGxg1jb8so+v/sF5LeAef/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J8G7cwYC3Uo/nhnQt6yAviEDH0vfgQBnVvEM2cNkn8Dz2OiEa
	P+8Lm/f5hTh/kqxcQGdj7k1N78xIYDWKfz0geF4l1Y9WQ/tcYgdwDJXZ
X-Gm-Gg: AZFdTZfC8hPqhOraM43YlXDP13h0567JN2BorAZEihjcjmzJDICUViDcDvaxxnXoL2W
	W8LSqFdihtsfNNTWYWcje4ULOx8Dbuv0QUHXHopHOswCEu6gu4Wohw1J9HkXJrIzZTWwGt+RjPG
	Nj1p0fRqh1lqBZaTqt9Z6jC8rWzcSQk+gnkusZcuXnGVFyYkkX7dbYCnOMX5FkVQY3P4NjXKbHq
	gcGr2lORvjlZoo4XMdGMsLwYG3iOw/0fd+sIsQm/pp3UyrX0kEfPwemi50D0K1pmZefN8PbtQJ6
	6xTfgqkJC03PDm0/FJBIyJsWx6EMXF+DyGLj7loQBiquywocQI9plcrbsA5pHDzBUdzfKYeQa+6
	o2ZKSmxaysAst6Hs3PYVNG0WVN6POnYH4z0R8mgq6+jDmHnTJmby+Ly+IjEmJQy+HouvCw5cmNY
	37VzQzX8z94JKuvqrpqcbpXBrM5l7n0jUT8CL2JvM19aQ1Pmw1pNyHPeYf196607iWyLfSv78OR
	UTlVtpsSICruEhOROZAYQraUA+qfRCQRmQrKRfSxsrC66mURgP8FugQtBkAWOoBIS5rIC2ASC/O
	LvVDmbujd/qtun6gyZdxMVbgVqAEfict6y1NLdtg133ApKR+97nAeFk23pg+LngHst2OqxqFcQ=
	=
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr4786125e9.7.1796662624173;
        Mon, 07 Dec 2026 08:57:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:05 +0300
Subject: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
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
Message-Id: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the MT6895 camera control unit
(CCU). The block is in the CAM_MAIN power domain, and SCPSYS needs its
larb gate as a subsys clock to switch that domain, as the vendor driver
does, so the controller can not depend on it and does not use runtime
PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 +++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-ccu.c | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 86a9b5d6253d..3cc889706693 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_CAMSYS
 	help
 	  This driver supports MediaTek MT6895 camsys clocks.
 
+config COMMON_CLK_MT6895_CCUSYS
+	tristate "Clock driver for MediaTek MT6895 ccusys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 ccusys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1acc505fe9ff..f30346fb5a39 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CCUSYS) += clk-mt6895-ccu.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek/clk-mt6895-ccu.c
new file mode 100644
index 000000000000..21c83c7afb79
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
@@ -0,0 +1,59 @@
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
+static const struct mtk_gate_regs ccu_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CCU(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate ccu_clks[] = {
+	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
+	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
+	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
+	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
+};
+
+/*
+ * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
+ * controller must not depend on that domain.
+ */
+static const struct mtk_clk_desc ccu_desc = {
+	.clks = ccu_clks,
+	.num_clks = ARRAY_SIZE(ccu_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_ccu[] = {
+	{ .compatible = "mediatek,mt6895-ccusys", .data = &ccu_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ccu);
+
+static struct platform_driver clk_mt6895_ccu_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ccu",
+		.of_match_table = of_match_clk_mt6895_ccu,
+	},
+};
+module_platform_driver(clk_mt6895_ccu_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 ccusys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

