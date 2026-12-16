Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417192;
	b=FUt6ioboUdEpKIggOgtxobC6YW4H/c5xraXNrVG/UVMUv1Nf9aoOXW3cDbD603gSR+/x
	 cHLfiXcuRgjy1qBwSMRw5U0dgWRO4NBBmNgjLHGw/Vtzi2AQEFVoBZBKTol8wQ1/1BFlE
	 3gbByKSUQ6HjzazQrif4UbD73KrTHhIq/wPckyRzhtzsaUkV61RW71Mg2zue9Qdttr0EQ
	 KEjcWGI4C+Ioh7GNWJ9RLdBV2V/OVP3BdmhZgm7Z25xR7u9IbIqDs37fvV0E+di9CmsEW
	 aNLWKA3ERMTe2bIRvVBZc7AxZSft/h8Sa3aOl09cMlineYmRL4S11AAQYSQZGQZT8lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417192;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=BsH5wmSv3ZoQ7YKdSjLjvHC6qzNwmXdaFczzhGsMdZvqf61oyfQdwsmPfKoTSCFopPem
	 PzxkiTOw0Spu1y8yrmxWgi3noUhdyoor3GwUiJ1CVhGeXa2fcVGA0d+tCvO5gK1mSF0Fi
	 t/JWpWefDdjWaHRuoK0OMmdZnyTxklE5SgFYtBcSsi3RCfE4y7d/Uhtm6Dz/EbVhyzbW5
	 VgXJY7tgqz7ewzo8/2gdezkJ7zdz8VDoGm+3Cvnfk6vAPf7VJ+F7Lch2OqAfyUHDnzvNH
	 Ngj5ygZXSLSq0QWpoD+4EwEGMJJHmXCPxUzEk4/R43T41XOD1hThwpzF0ihzCHQnUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BkevU7ng;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569AF606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569AF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BkevU7ng
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 02F3D4E419E0;
	Wed, 16 Dec 2026 10:33:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3A5260887;
	Wed, 16 Dec 2026 10:33:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F271D103C1EE3;
	Wed, 16 Dec 2026 11:33:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417188; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=BkevU7ng4uwGD4EkMgrt3gZ2WfAdqSU68hOy7aQVwMZgSS+NHlD5MXysHVO//SGgw2MjJK
	CiGykdbVpO48+9a3Y2DpaBxsZJ/m0uS/+1BcUu0Hefe5bD+r14Qgyu1QV+cloE4eEJIXpO
	bPBmObvDaENyYrgX3HAjOM9ow0r4ec6yoEV6ycesAgpPXYyflRQXdgYJxWpuqZlkWGVaJA
	Ya5Wq2z5hnqk3ElqesWiH1Ilxe8+oTh9z9osI9Uju4jl5v/xx6n5yNFPuKfwQx9qLLGzZ+
	1cke9DzrBGJkdX2w9Rmzyt85Tc34rISgFPO8jkhlP8o8k2X4NR29MCzFsW18Bw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 11:32:41 +0100
Subject: [PATCH v3 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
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
Message-Id: <20261216-mt2824-clk-v3-1-676473df6f0c@bootlin.com>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
In-Reply-To: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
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

