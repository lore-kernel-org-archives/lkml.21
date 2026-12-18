Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587282;
	b=iJYRuQNo2DeFCsQ0KJXef2Vi/i0+k7MBOLyJPxid4wdXmwy4zyXh+ArcPckuU2h/Vv51
	 VlEfFQy67WXWzT5J82g2KoaKXmoVvZ6lp9B79+kCj2jOdnHG0ZMw/j5aOMoNkAbimKQzi
	 zPrISA/m2lorh4equ2j6NoeeKLFEqJMMjUtpv4/8qzhXQag7vqWTNZtuPe7IV9mnbF2sY
	 5xhi5JCUulcSmHzS/4V6JNvqYCkF00kTq7+3EWGq/J0JL9eNncyqmd5bGMy5drhlwK3dp
	 3sXPwQ6ngSM/XaLyIn6WwA/lqsE37akj1mgI4h1MabgX4deZmVujhn43QORbA/YQJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587282;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=NeyN2wjNngq7sp8Oo7cBLnbzo26coOEHVCvB6/HU9Lkzea+22uWmU3VVpxLP+NbqxXbI
	 cBrMNxPla4BDdVR0PF39zCRwhGtrMA7vGoJje+NXXjYIu2Pa/h0g+lRsfIY0ajWLUPNOM
	 M5a1H5mu0e8DltfBfvlOc90VfsGJd+0t8YhIIMdiHXM+Fq3Py4pkU4/+PD5hStrpTvYNp
	 pLrX506HSx/Fg1m/OIOWnwY0bj09u488CdpAhasTUz43etYBEfBEtyuDY2Ov7ZE72PmVo
	 aIxRGyTxzDMIwqUaGDgWyAd6iycO2kEzWGyi9O0Ae2Awj9AOXUK+7JeFonzIbcjlkWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="iCkcF/5T";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5718F606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5718F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iCkcF/5T
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 56BC8C072B8;
	Fri, 18 Dec 2026 09:48:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64E366054E;
	Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A907103C14BA;
	Fri, 18 Dec 2026 10:47:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587277; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=iCkcF/5TandoWUy87QOOcjuCqzbU5SMPHmECmolI+tK+FrPQ9QTx9ARwXAC7TB/edBvcdj
	RJ6UX5qO8KHJlMIeVLMgWns3dqA9iFoPPESZsgUr0AluEGx6fGoGqTWWOgn8HnjBXBpp5s
	j0FFHQvnGz4sDcvgVuRFtcSrbCD8DQd5DA+Q1h2QG8+DBkdFZU48xh0PstvohLrAVJJUbj
	+zLfCsGpYnyFQvoifedWVwvCXQKQypW/9uv9H8vQ6f/M6FfANKWycbpr/8kH3dyQQSwQR/
	GX8EfIWzUBixxAlzOlP6T8BXqdKWAhAWxhKEq98SuOoByvmak/JKOgPUFUQZdg==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Fri, 18 Dec 2026 10:47:08 +0100
Subject: [PATCH v4 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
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
Message-Id: <20261218-mt2824-clk-v4-1-e0b6d7f79c2f@bootlin.com>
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
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the MT2824 PLL clock controller. It takes the external reference
clock and generates the platform clocks (pclk, pclk/2, pclk/4, and the
PLL out3 clock). The output rates depend on that reference and on the
PLL registers programmed by the firmware.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-pll.yaml        | 51 ++++++++++++++++++++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    | 14 ++++++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
new file mode 100644
index 000000000000..27ad9b8fcb3b
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/metanoia,mt2824-pll.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 PLL Clock Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description: |
+  The MT2824 PLL block generates the platform clocks from the external
+  reference: pclk, pclk/2, pclk/4 and pll-out3.
+
+  The reference clock is provided by the board. The output rates are
+  derived from that reference and the PLL registers programmed by the
+  boot firmware.
+
+properties:
+  compatible:
+    const: metanoia,mt2824-pll
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External reference clock
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-pll.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@10040000 {
+        compatible = "metanoia,mt2824-pll";
+        reg = <0x10040000 0x20>;
+        clocks = <&ext_clk>;
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt-bindings/clock/metanoia,mt2824-pll.h
new file mode 100644
index 000000000000..c943c2be375c
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+
+#define MT2824_PLL_PCLK		0
+#define MT2824_PLL_PCLK_DIV2	1
+#define MT2824_PLL_PCLK_DIV4	2
+#define MT2824_PLL_OUT3		3
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */

-- 
2.56.1

