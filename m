Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781459;
	b=awyEq8ARoyfxPWGlHLbxsSRm+C3skcFMgTJ4aJwhYNmSy+NQxgGiC47MAkZZc+a3KDE4
	 71faqBq3jxrYvGngI7pqz7wOuHNkjnPCEEwULONFh0cCxnJp1idndAXT7q18hN575YZD4
	 KL9JtaAX0FXvgroHcNCBWQ6rqo/bLdanpArxhTdFMOzTWfguua4pquE/sZUtSuw51sc+O
	 /vQTuUKUkmqgFekfg2zLYkzOhAkD/89McworpIhf/sJdYFfTJVcw/aj4Eq2vYcmMPpGlj
	 Btysg0PEyfdQZPZSkPH0lH1DpU1GvsELW6GTrxIRE+6TydSQCmvBM50HdgzW5U5/JCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781459;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=lQqe67cvGBf6r9qAODSy6+m8JSKusAlMt4+eOOGnWkw=;
	b=Yh2CofGMvZFUtGh/AVY8GTt1RCwlE9or5Nw74pErNtYTYRWVtfvXx4q2yV4O6O6EZG38
	 XYr5w4Wf58hh3jZOxWtDm3n6Hh3O5HR4zUb5CISu4uCbsgKm08OBZgx/ykzzyA3CQN0CL
	 Ff5GzeC5EOl5CovczgXVdu90H0gn9psFm3Sbp3On1UnQHw62FqPrq6+DdQsU77BnV9CuG
	 RrljaBSo7AdrnckjPZ1ELDI+XeVpFUaLOkjUs8vObqe7/xsZImn7ouoVBAwmS5trNf1e6
	 +/+M2S7eM3b0J9G13sotnNLx71Vnx81gz2EldOAAuVFL+VTXIbzjbQ7ligGRLaMbmmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="s9Fwv1/V";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D266606A325;
	Sun, 20 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D266606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=s9Fwv1/V
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BKFi88c94057688, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797781448; bh=lQqe67cvGBf6r9qAODSy6+m8JSKusAlMt4+eOOGnWkw=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=s9Fwv1/VC/5oTw+nuh/cRtlD0PImKH7/VTgRaWLiuEgBOhQw7HdQMyd5wkedlRJFi
	 hNlts3nEERRnyKAaRyOrw5y2s1z7RlMnBCjXQRYUpb7J7AuZFRXkmpSAqzQ01yAuZa
	 ZHesnL33QSyI+o5AKH0TSEl0gKmS/q0e6i74YVECu47wakI3ojgP+rD2hZtPP+OBkP
	 yDAJaTkjIfRt4njQRPIWigVIiNpqZwk5ktKX1/cnRkTPgiKkosqLqdY5YwJnOU8SoQ
	 OGt1iFPZ2INxBhg9phMdeGm5GhYKSfJvjY1hJN5oVN1F1uCQF2h4i02Bl5AqQAG7yF
	 0iXanmjA5tuUQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BKFi88c94057688
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 23:44:08 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:44:08 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 20 Dec 2026 23:44:08 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <lee@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <tglx@kernel.org>, <radu@rendec.net>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.tai@realtek.com>,
	<cy.huang@realtek.com>, <stanley_chang@realtek.com>,
	<eleanor.lin@realtek.com>
Subject: [PATCH v6 1/6] dt-bindings: mfd: Add RTD1319 and later system controllers
Date: Sun, 20 Dec 2026 23:44:03 +0800
Message-ID: <20261220154408.2351892-2-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220154408.2351892-1-eleanor.lin@realtek.com>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

Add device tree bindings for Realtek RTD1319, RTD1319D, RTD1619B, and
RTD1625 system controllers.

Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
---
Changes in v6:
- The interrupt controller registers are scattered inside the SoC system
controller block, so describe the controller as the syscon node itself
instead of a child node of a simple-mfd syscon.
- Add two compatible strings for RTD1325 SoCs.
---
 .../bindings/mfd/realtek,rtd1319-iso.yaml        | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml

diff --git a/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml b/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml
new file mode 100644
index 000000000000..bb35aa6b9ec6
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/realtek,rtd1319-iso.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Realtek system controllers
+
+maintainers:
+  - Yu-Chun Lin <eleanor.lin@realtek.com>
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - realtek,rtd1319-iso
+          - realtek,rtd1319-misc
+          - realtek,rtd1319d-iso
+          - realtek,rtd1319d-misc
+          - realtek,rtd1325-iso
+          - realtek,rtd1325-misc
+          - realtek,rtd1619b-iso
+          - realtek,rtd1619b-misc
+          - realtek,rtd1625-iso
+          - realtek,rtd1625-isom
+          - realtek,rtd1625-misc
+      - const: syscon
+      - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  interrupts:
+    minItems: 1
+    maxItems: 4
+    description:
+      Contains the GIC SPI interrupts mapped to the external interrupt lines.
+
+  '#interrupt-cells':
+    enum: [1, 2]
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    syscon@7000 {
+        compatible = "realtek,rtd1625-iso", "syscon", "simple-mfd";
+        reg = <0x7000 0x1000>;
+        interrupt-controller;
+        interrupt-parent = <&gic>;
+        interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+        #interrupt-cells = <1>;
+    };
-- 
2.43.0

