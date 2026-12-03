Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321779;
	b=WkOh5Rzxo30iquenCgyyzh+LMmwwZeeSz4Fk9E8m/1KCftc1X2Y0hl8FLeParaUeQMk3
	 Kl5mxZOkqokjzo/dKE/O9cBsNyeN6jpRrkzClU1kBTVba9pV6FZmob8Ttf/jyyIdeo5yA
	 QW471fSL54FW1O+/HJ4RsDk0rjKyjL5NKx5+05umn2fY4ogMaaByTDOIJ0F9J+u9YiRSj
	 Ll4vmPZ7D5FAHNm7BrgUZmyD4jaw15QBGELhDl/39WfI4Y1YD4/ix1UxGiCiXJlp7scb5
	 eZWuu2o+iRlzldInsTdR/YEpCXWKXV1Gc5fn08GXp7B9nmNHlx14DiTB3u354huGP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=Wu84V+LZ9oiH0d+LMia/bddjJ9fpePuj+vgdQFDebJc=;
	b=TfEKueGtsOO1W+TcakoBSTN3fPIIKlNsdIkoMA3XbwmCR2glnNUIB7e8XydoegBc/k7u
	 k3N51jFlZ8ucSlTgaK2747EczPDLDIWWNR1sUu8CPuzweooItq4F9NjcmPoHgkbXZitL5
	 McwHQcPKVjGiBY7AsLEIBBIhV36jr66mOa7FoEaDNZUg5rTyzQKVlgsACZR4GHU3K2JAf
	 a9cXzz9UFWlNy+rN3vLAXytlCUl6vujEi52uZaOn3MxKRzP2dz35MOSzXpgduUVIaZs/O
	 ysKQk3M6SBan12iRQJQAhIKneTypX6pyprMHuc9QK4CIttIqUdTLnrHLnKtJaf9O1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=IwDUZIpW;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8657606A682;
	Thu,  3 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8657606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=IwDUZIpW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796321778; x=1827857778;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=L9cLmhm8ky5K27UcBnFPUsCSDm6cCvsQjE8TQFbYOYk=;
  b=IwDUZIpW8ccoaU288idSXL5pvr0TjqM2+oMtZJ1kqOxPL2YPRf5jYJhK
   b/oEquAEYk31bqo8hZhTgoOgOXbb5FwQRPX6JsLamqxhVJ7pkgy0h0BoE
   yRYtWDF3m75S3nYWFwNx1CFnWFvSaTgPeG1OWwBatGDWLU91I1PfUnEh5
   yWmWghmo3p0zXR26Br10m/aBgWplTmM3LqlcHknm5XMBy/LXJ1NI47cJz
   eujonYLkf8HLo87H2ReXd+Qt8Zltebm1MfKLOoLm/Oq9ux9xP5R9MxzxK
   8idlxqyiacgrrdKaaOKV+rj1cgm32ZSJXyopBkla9XjZjq6JvdYAEPaLS
   Q==;
X-CSE-ConnectionGUID: 0LIf+d8BQu66cVKF1PPi9g==
X-CSE-MsgGUID: tRIOJUsLSE+FHmRe4gJQdQ==
X-IronPort-AV: E=Sophos;i="6.29,77,1794898800"; 
   d="scan'208";a="78318348"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:16:18 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 11:16:17 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 11:16:15 -0700
From: Charles Perry <charles.perry@microchip.com>
Date: Thu, 3 Dec 2026 13:15:16 -0500
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: document
 Microchip PIC64-HPSC/HX NVM intc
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
Message-ID: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-1-a2621f8147bd@microchip.com>
References: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
In-Reply-To: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
CC: Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, Charles Perry
	<charles.perry@microchip.com>
X-Mailer: b4 0.14.3

Microchip PIC64-HPSC features 4 NVM subsystems, each composed of a NAND,
xSPI and pflash controller. PIC64-HX features 2 NVM subsystems, each
composed of the same controllers as for PIC64-HPSC, with the addition of an
eMMC/SD controller.

For each of these SoCs, the interrupts of each of the NAND, xSPI and
eMMC/SD controllers go through a local NVM interrupt controller which then
connects to the APLIC.

Document PIC64-HPSC/HX NVM interrupt controller.

Signed-off-by: Charles Perry <charles.perry@microchip.com>
---
Changes in v2:
 - Add the clock
---
 .../microchip,pic64hpsc-nvm-intc.yaml              | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
new file mode 100644
index 000000000000..ca3e2a6a2491
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip PIC64-HPSC/HX NVM interrupt controller
+
+maintainers:
+  - Charles Perry <charles.perry@microchip.com>
+
+description:
+  The PIC64-HPSC/HX NVM interrupt controller is an on-chip controller that
+  aggregates interrupts from the xSPI, NAND and eMMC/SD controllers.
+
+properties:
+  compatible:
+    oneOf:
+      - const: microchip,pic64hpsc-nvm-intc
+      - items:
+          - const: microchip,pic64hx-nvm-intc
+          - const: microchip,pic64hpsc-nvm-intc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    bus {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        nvm_intc: interrupt-controller@4001c020000 {
+            compatible = "microchip,pic64hpsc-nvm-intc";
+            reg = <0x400 0x1c020000 0x0 0x518>;
+            interrupts = <80 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+        };
+    };

-- 
2.53.0

