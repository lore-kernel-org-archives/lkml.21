Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900293;
	b=zTVzu/SyctpplTI+d7QzQRiJu9CVzeooM9hODA8j0XDg21KCJYqsCPZ86l3WQfVOI7a4
	 /IODKcSiTpjKm3cvVb+AhbsZVpZ9Rjxko/gFtEKxistm0ivDx3/DnceBSpuuAjkFlc4Eg
	 JeFTnw97X8bfL1EJtXEWx7GluMy6O1Aco+rDBBI7a6I2mdm+ppoCWmXaAUbvr8rbWD5+E
	 pV34+FOilH5d/AWl9SxeEOoHrIT6aVh0QBhBdNUb/nr/c6FzemJjztv3QXRNDBp8dSvhP
	 d6EYeM/1RrkAeVzRae/m1AXysExjqaNoPBHmyqoOBoxJ+Km+0Ff9TVPglQ6PsN2sbJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900293;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=I7f+cj0hKHB+T2AhCQpT2b9VhPI9cFUgODteJBISCTM=;
	b=CslYJedXVkvrQPiEWrELbPV1hZV7S3/g2X3B4j1ibVw6AxUuUcWp42pkGWGKupM69jn4
	 XqAhirfY9+aJdWzMslXoqTGLsMrLkADZtZa1f3GMWO5Pz+csRnBZ0Rq6wrE+o+bMDYjeT
	 cW66fNVTM76+9oRuWJv/+uPJS2O8bb2x8oGRwu+Tvk0hgjMgTjCxpJ+v3T45yCHQvSMbB
	 IffFM0Z1kwleEH36Vdh9NPAXMm9vWYdnIUPfuMt9OVH/tVnbnaRuOCJ8zeZJlBRR1sHrZ
	 K9P5pm2IVWQGYVEV5uromgtfPbZA+IgSuD50/yGNu3YUjyDl1+lfCy0LvgyIbmnSreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RilEsNxK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F5A606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F5A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RilEsNxK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5E1804E4194C;
	Thu, 10 Dec 2026 10:58:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 28CD5604ED;
	Thu, 10 Dec 2026 10:58:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 446B411ED225D;
	Thu, 10 Dec 2026 11:58:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900285; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I7f+cj0hKHB+T2AhCQpT2b9VhPI9cFUgODteJBISCTM=;
	b=RilEsNxK+5g4ymZBGrkMLqbhMGn/rK3VcY+KStPEDv4LnWTpkozjz+ePsqN/xsP67MC/xk
	c1vnaInV89mBobw9Zusaaic3FXadFROcxqqDkhDdUwxfhF8Zqa8xCwgWiRayIUAw1eTy6s
	Iu0qcRFeFUxGd1mMrbhqcoVacgrNj1QmilnDOEKRAId2O1kO4u3jYXRXxj1a0xFoGY7OoA
	4Dj/k9x8viR3g9COZR2gykItz/O3NRLbjIrqI6eU6sC/PnuX5CYS0dtvbM0mWCjlrSDMKX
	fV1UbZjKEkAb3HTh4H46MgM9O5YITe4oDEMNQhn/D5laYC6bF/PrxhvPe73m3Q==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Thu, 10 Dec 2026 11:57:32 +0100
Subject: [PATCH 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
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
Message-Id: <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
In-Reply-To: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the MT2824 PLL clock controller. It takes the external
reference clock and generates the platform clocks (pclk, pclk/2,
pclk/4, and the PLL out3 clock). The rates are programmed by the boot
firmware and are read-only from Linux.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-pll.yaml        | 55 ++++++++++++++++++++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    | 16 +++++++
 2 files changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
new file mode 100644
index 000000000000..83ad8a08fa20
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
@@ -0,0 +1,55 @@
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
+  The clock rates are read-only; the boot firmware programs the PLL.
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
+    description: external reference clock.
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
+    ext_clk: ext-clk {
+        compatible = "fixed-clock";
+        #clock-cells = <0>;
+        clock-frequency = <20000000>;
+    };
+
+    clock-controller@10040000 {
+        compatible = "metanoia,mt2824-pll";
+        reg = <0x10040000 0x20>;
+        clocks = <&ext_clk>;
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt-bindings/clock/metanoia,mt2824-pll.h
new file mode 100644
index 000000000000..2abe657eff4d
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
@@ -0,0 +1,16 @@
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
+#define MT2824_PLL_NR_CLKS	4
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */

-- 
2.56.1

