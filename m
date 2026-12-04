Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385778;
	b=MGdGKrhMukPQ4KwoLX6WLSSLcOEEdF/0f8uh0M+TNjZSeb3sX2ki0W30+niS+SZurQoq
	 bIv1nQnYPppMX0dlgu16lIiDoQfTk0+2TZVCZUfdGm4VI4pPAqinh9KaWZeJbzklTKV7C
	 gdR09jj53op1gRvb6nShq2Oiq+oecfJCw0ThXFJHithMPQ+HsupPt2TJXlOlNpXHTP3/4
	 Y0CkeZrlQQbpkXI1cdXVJlYmzQlk4z82RWlS39Vrofz45Bpx7qOz1OThu/7BH0PyVLjf3
	 nfsmaY5GURTyt0+tj6QB/1IWn6GR5n/pnR5TpvPUADOqQQtrMeJWwt6xWn3v/eXkUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=iQzW8HNMconkqWGG96jYrAL42T5ws+9Fx10KxBF16nk=;
	b=01w3S+cS8D4d6ROr3/bRY+a16yTWaFFPG1Vm/6iO41ETdvOGZc8Mp4vR+xjjR+3N+ne0
	 CERNS6+Xchq1aM/TiRPMe0NUMztp538DzBSQdsSOj6SCHrUTT4683QDXseUIXblQLfYGt
	 nmSx1H/luAbU7wwLpk1B266LXoq6xKMFJryQwdqzw2FZGwIvsaXhuXGOxOCHtsvFZFA8N
	 9zrZn7rfgXZJl90D4gt2sgNovpYm8G52uvtjzuxdBo45qQGji8EOVF8BFY66O+oOT1pn7
	 D5Qq499csgNSS+VAZU4cfA8/9sjyrRBAY73+zz6eJOBqm46CP07u+YIV297/ApJg94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=p+3GGUIa;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D3F606A68A;
	Fri,  4 Dec 2026 12:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D3F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=p+3GGUIa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796385777; x=1827921777;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=v2yjZEk1yX37NdIVxysTGPTfE0mgaRtFfDuEKR2G92Q=;
  b=p+3GGUIa1P0XqA+OmSP2iirEjiSdWQq6dpndnp1mOSCVWxns33GKuejL
   rBz8ZTYYi1UUkWwRRlKi1H8qjN9t+IoO3jGlG2uRoCmJ2I6sx7hdg1F+a
   Yw+0HEM4dOwp49Q/pezCLZIIukImSWzvnj+pRDfBqBmQFI6h8+TxZm/7v
   LbAShDEAKjrNF+gZ2rwoWR06Cjw/MNsdhQcK3YzAsS8E182LltHPhoYrb
   8PQcx+9JlcxzNMbzZQKIJSGqDRI2Il/QEzfZz0kIfxbXA9zcrrirFIW5z
   Dtjbr2NW0LAXJB7UAKyqwxEWDmJjvlFepwAJQUf6Phuqa7pfR2MOLkzXh
   A==;
X-CSE-ConnectionGUID: l0BiFAH7SzizbgDAeiKrjQ==
X-CSE-MsgGUID: tUvh8hODQIujO7z4go/Xdg==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="78372022"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:02:57 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 05:02:56 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 4 Dec 2026 05:02:54 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Fri, 4 Dec 2026 13:02:38 +0100
Subject: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x switch
 family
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
Message-ID: <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

The LAN9645x switch is controlled externally over SPI the same way as
the VSC7512 described by mscc,ocelot.yaml, but the two families share
no child devices. Add a schema of its own for the LAN9645x.

The microchip,lan96455s compatible, the smallest SKU of the family, is
the fallback of the compatibles of the other SKUs, as in the switch
binding. The children are the microchip,lan96455f-pinctrl pin
controller, microchip,lan966x-miim MDIO buses and the switch.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
The $ref in this binding is to net/dsa/microchip,lan96455s-switch.yaml,
and the MAINTAINERS entry extended here is MICROCHIP LAN9645X ETHERNET
SWITCH DRIVER, both added by the LAN9645x DSA series in net-next and
expected in v7.5-rc1.
---
 .../bindings/mfd/microchip,lan96455s.yaml          | 132 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 133 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
new file mode 100644
index 000000000000..82f7c6290004
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
@@ -0,0 +1,132 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/microchip,lan96455s.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip LAN9645x Externally-Controlled Ethernet Switch
+
+maintainers:
+  - Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
+
+description: |
+  The LAN9645x is a family of ethernet switch chips without an internal CPU.
+  The chips are controlled externally over SPI. Besides the switch, they
+  contain a pin controller and MDIO controllers.
+
+properties:
+  compatible:
+    oneOf:
+      - const: microchip,lan96455s
+      - items:
+          - enum:
+              - microchip,lan96455f
+              - microchip,lan96457f
+              - microchip,lan96459f
+              - microchip,lan96457s
+              - microchip,lan96459s
+          - const: microchip,lan96455s
+
+  reg:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^pinctrl@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/pinctrl/mscc,ocelot-pinctrl.yaml
+    properties:
+      compatible:
+        contains:
+          const: microchip,lan96455f-pinctrl
+
+  "^mdio@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/net/mscc,miim.yaml
+    properties:
+      compatible:
+        const: microchip,lan966x-miim
+
+  "^ethernet-switch@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/net/dsa/microchip,lan96455s-switch.yaml
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        soc@0 {
+            compatible = "microchip,lan96455s";
+            reg = <0>;
+            #address-cells = <1>;
+            #size-cells = <1>;
+            spi-max-frequency = <28000000>;
+
+            ethernet-switch@4000 {
+                compatible = "microchip,lan96455s-switch";
+                reg = <0x4000 0x244>, <0x8000 0x4c>, <0xc000 0x1f0>,
+                      <0x10000 0x134>, <0x14000 0x2c8>, <0x18000 0x1910>,
+                      <0x1c000 0x468>, <0x20000 0x1480>, <0x24000 0x468>,
+                      <0x28000 0x468>, <0x2c000 0x12d4>, <0x30000 0xe4>,
+                      <0x38000 0xb8>, <0x3c000 0xb8>, <0x40000 0xb8>,
+                      <0x44000 0xb8>, <0x48000 0xb8>, <0x4c000 0xb8>,
+                      <0x50000 0xb8>, <0x54000 0xb8>, <0x58000 0xb8>,
+                      <0x100000 0xa000>, <0x120000 0x1998>, <0x140000 0x7468>;
+                reg-names = "gcb", "qs", "ptp", "chip_top", "tas", "rew", "vcap0",
+                            "mep", "vcap1", "vcap2", "sys", "hsio", "dev0", "dev1",
+                            "dev2", "dev3", "dev4", "dev5", "dev6", "dev7", "dev8",
+                            "qsys", "afi", "ana";
+
+                ethernet-ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+
+                    ethernet-port@0 {
+                        reg = <0>;
+                        phy-handle = <&cuphy0>;
+                        phy-mode = "gmii";
+                    };
+                };
+            };
+
+            gpio_lan9645x: pinctrl@4028 {
+                compatible = "microchip,lan96455f-pinctrl";
+                reg = <0x4028 0x68>;
+                #gpio-cells = <2>;
+                gpio-controller;
+                gpio-ranges = <&gpio_lan9645x 0 0 51>;
+            };
+
+            mdio@40bc {
+                compatible = "microchip,lan966x-miim";
+                reg = <0x40bc 0x24>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                cuphy0: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..a61791fed2ae 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18294,6 +18294,7 @@ M:	Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
 M:	UNGLinuxDriver@microchip.com
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
 F:	Documentation/devicetree/bindings/net/dsa/microchip,lan96455s-switch.yaml
 F:	drivers/net/dsa/microchip/lan9645x/*
 F:	include/linux/dsa/lan9645x.h

-- 
2.52.0

