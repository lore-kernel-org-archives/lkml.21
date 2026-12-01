Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141236;
	b=NiJhjuPjyGg0yidRKHuE/NECU/Cz3uKcuJUSzC2LxsIDyVlA8Ykq9J4hW9JPpDpANs++
	 ohbW9UxwHa1pPZXm6ZuE0Hm6S3IvkcgSmq+aqWAuQEdgRdErxcuTz5BrR+fhr4hIv6Iqz
	 FamU8dFU1MyYabZBFrN4mBM0SJjGEbIexNqhNFSmTNlte87anxSaiB2qhpqqu83mVcLQz
	 lW1Wcl0Qe3Q5Y8P7JYTCZaSZrFnm5ZQTT3j+eEQicoZ7ycCo3h2TdHSbJsfrP9FNRN5O0
	 rQjEAwADrC7AOdh6LBtBL4UlP1EMW2JCH7nnNgXYVlcZNZ9cAExhbBhoAo1MQWn+04Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=4K3HpbsdUjVPLQqq/T8zMONiKc6PWpkoTf0GM6Fxn+U=;
	b=Y0jWMJWXfKjF3d9k3EpvheJhnNI/YlrH+Joa5AwJo4OJAaJZhDC3A41SbJfiwAi4SbpY
	 6sphFYVC+8ua/3tHLHo++cVdaU9tqhE2N0GmnDgzo7oSenA2PYWeEIjGjQvm07Wb10656
	 Dp4PQiRH1R26Vdw9rhEL/pRuvdFIghpoT7bYp7W3KQkdqgaeDe5GV7D7PQ9BqIlraaJU9
	 2o3xGpouNbdicCY24VIo7mVypzyEpK0TMACTv2ZSn0PCZycBXjNS3+Wwcr4Y3JyXSIDRh
	 VLKTBkbOFp4APu0mV/b2bcVe6ujo5DDoqSJAL2uoJNnDdTC7ulIxvcyKFVajzeTtesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=H6WwRSYV;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7475A606A320;
	Tue,  1 Dec 2026 16:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7475A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=H6WwRSYV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796141236; x=1827677236;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=c371+iWkITcbdEyflIF+HR9LSqficxWqLZaDwaJQFJw=;
  b=H6WwRSYV/zRlwU2w3v8YKiUt3VLyYEQx5vBv3piL2q4cuUwOWy79aw40
   E0tuCCLGbSFXAcZmsfUnC3sgEDr3qAAqooOKhnag6zwO2k2YAsKfU27O6
   zegP/KOszC9EaB33H1hm4//sE/aXBRkJISV8KBek37csl3Nuanv6pfJnH
   rHS5FSmVEJTaTtxoPj9pu7rXlHssS4KrZyIhR8rkNvCxduf83lS7hRUfg
   q7htLDVKORBRWA4TU/jqH6gcc8K28joFIr13I6UKe/mgaVwq1cZlQW1tP
   gqwYMZOnNCVb/Yy7X5uMm/74/nzdPS2M6NCfF8iuyXbPwsxLFor5zpsKu
   Q==;
X-CSE-ConnectionGUID: 6JySA+a/RCG6XdQgJsXesw==
X-CSE-MsgGUID: xGu6l6jST4S842vvBf/1Mg==
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="298709296"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:07:10 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 1 Dec 2026 09:07:09 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Tue, 1 Dec 2026 09:07:08 -0700
From: Charles Perry <charles.perry@microchip.com>
Date: Tue, 1 Dec 2026 11:06:26 -0500
Subject: [PATCH 1/2] dt-bindings: interrupt-controller: document Microchip
 PIC64-HPSC/HX NVM intc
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
Message-ID: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-1-e87ed786dc1b@microchip.com>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
In-Reply-To: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
CC: Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, Charles Perry
	<charles.perry@microchip.com>
X-Mailer: b4 0.16.0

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
 .../microchip,pic64hpsc-nvm-intc.yaml              | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
new file mode 100644
index 000000000000..3c5241a6724f
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pic64hpsc-nvm-intc.yaml
@@ -0,0 +1,59 @@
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

