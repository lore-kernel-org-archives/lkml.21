Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587284;
	b=tedC9nDHvpjl+4vDXg2SZkDn6THnnp1HdWNhGfK9pC8Ii56Y/0x69o1dLUxYkWLDm/dl
	 bkX6j1x1KQdCsiljQKIm0pWZhEY4OMhyMIN1VV7Lvg8Xy64V205OQwAEE3ZKlqtAR8Vk2
	 yZZTUUAJ2paJWmHzVp9NGwF5mWehnsqiqqD2RRzMLq6nChI8u0ePwLsUQRLrsB2vnZPHg
	 YWaCM61z+T8PMKxfDj3m2o28hCb9mA+0o5d3hIcsrtUGxGuIWBv7sh/mgNodxVZNZuJN6
	 oAy5229Q7cxF3VYADfQtIOAVLfJLulpsbVYsNOKZsVQlBBzj43KCPzQ1Pp+1SGr9RUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587284;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=/eHtkIhvhiDyFwT/dcIZPrsw+5IXeNxovUdvzAukChY=;
	b=Tm/p+sIqZVOpwn0Txyya0YM+hmLaKC6jeCmK6a+cv2sWZykxnPkZ/EnPh5KuN7y0FVqZ
	 vEKnwQCdVPv7jDgq+OSbyDh0IeiBN+ri7kuH0aPZnD9A9L+5POMc4qAlKox3fm7zlK8ZN
	 /f70Eq3IosXLP95ZmLWRLQjqVp6/nqu1yt6xgAtgk2Gj8MUuJGnLxWzgGLkVdxukru0Ia
	 W7AvSIeAz517i9IZSoLuYj4vi7gmn5iyuaFh2W/Lk2umuJ0lH4E9eQnGi/DsrMsOqkZaT
	 TRgqak1GYhK7W9Ng4NwdbLSKAjHaKLZHoD2poYmTZHSpdyT3Etx2EwA764sNzUdF2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oSZBLBV1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC3F606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC3F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oSZBLBV1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 44CC64E41A14;
	Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 128166054E;
	Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 71D24103C1CE2;
	Fri, 18 Dec 2026 10:47:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587280; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/eHtkIhvhiDyFwT/dcIZPrsw+5IXeNxovUdvzAukChY=;
	b=oSZBLBV15t96JWdTUVIGaSNe+k21O+Hr2+4V7nFamr6V2nwQ+MWMWMvKfvqBvbX2amM/vI
	WMwrcMj8znkme3QgpxOffZe8E0Qa/8AaqbpxgRQfgN1l/3+kMNRk7X/Vkzd34v7yaRHCai
	oiH0vmgGJnMWcoNR2YJ4zOtotGCKHQnocC6qQebqi2Cu0TCP28X2OrNlA/5IdgN4FP78/u
	uOrLNmRto6HpaZBj27jdM7ZRp3Js9IQ5iSQayqqzp5hlcrPXkkh2uB+RBdSGoLro0TKrTM
	/eNJ8AtsSzCuY8BSwHo9F2zkREdQYxmqDT3TyjSAg89yVNAEn4xOkIuwQPDcOw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Fri, 18 Dec 2026 10:47:09 +0100
Subject: [PATCH v4 2/4] dt-bindings: mfd: add Metanoia MT2824 CFG system
 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
In-Reply-To: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, 
 Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the devicetree binding for the MT2824 CFG system controller. The
CFG block is a multi-function device shared with non-clock functions,
so the node is described as a syscon and exposes the clock gates directly.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/mfd/metanoia,mt2824-cfg.yaml          | 62 ++++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
 2 files changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml
new file mode 100644
index 000000000000..3289040537e9
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/metanoia,mt2824-cfg.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 CFG System Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description:
+  The MT2824 CFG block is a shared system controller, containing system
+  configuration, clock gates and pin mux registers. The clock gate
+  provider consumes the platform clock dividers and exposes one gate
+  clock per peripheral.
+
+properties:
+  compatible:
+    items:
+      - const: metanoia,mt2824-cfg
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: platform clock divided by 2
+      - description: platform clock divided by 4
+
+  clock-names:
+    items:
+      - const: pclk-div2
+      - const: pclk-div4
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-cfg-clk.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/metanoia,mt2824-pll.h>
+
+    system-controller@10010000 {
+        compatible = "metanoia,mt2824-cfg", "syscon";
+        reg = <0x10010000 0x9e0>;
+        clocks = <&pll MT2824_PLL_PCLK_DIV2>,
+                 <&pll MT2824_PLL_PCLK_DIV4>;
+        clock-names = "pclk-div2", "pclk-div4";
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
new file mode 100644
index 000000000000..b646498cd0a4
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+
+#define MT2824_CLK_GPIO		0
+#define MT2824_CLK_DMA		1
+#define MT2824_CLK_QSPI		2
+#define MT2824_CLK_SPI0		3
+#define MT2824_CLK_SPI1		4
+#define MT2824_CLK_SPI2		5
+#define MT2824_CLK_SPI3		6
+#define MT2824_CLK_SPI4		7
+#define MT2824_CLK_SPI5		8
+#define MT2824_CLK_SPI6		9
+#define MT2824_CLK_SPI7		10
+#define MT2824_CLK_I2C0		11
+#define MT2824_CLK_I2C1		12
+#define MT2824_CLK_I2C2		13
+#define MT2824_CLK_UART0	14
+#define MT2824_CLK_UART1	15
+#define MT2824_CLK_UART2	16
+#define MT2824_CLK_UART3	17
+#define MT2824_CLK_LVDS0	18
+#define MT2824_CLK_LVDS1	19
+#define MT2824_CLK_IQB		20
+#define MT2824_CLK_DPD0		21
+#define MT2824_CLK_DPD1		22
+#define MT2824_CLK_OTG		23
+#define MT2824_CLK_MSHC		24
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H */

-- 
2.56.1

