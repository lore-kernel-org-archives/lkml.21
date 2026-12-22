Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956357;
	b=OINwHo2RAF+kp5wTdiq/RXg/2Dx/+1Sn4hSda3LgwbChxRBtsZdwSJc6S/kUV+mNoBZ0
	 6QomFoDncbnwzPnH6PlHZkeMtqRZ+ShMYNU7BXRz+Wh/9O/ClcWdfA3ad67qVGY3zSYaY
	 4lhgRLY3VBY6QGH8wzxWmwVkFQTP8vXJ0k2+j4Vkx+j7nGePAS8rPtaT2jJgkJd9TMzQ6
	 oSqr/tQC/lCUe3YK1vprGLJg0iHFSz1/y8X/zv7SDLBdEXACNAOeCm7nEzVpDInjDEUvq
	 Ce5SwF905g6gyfWG5+uUJ2kVxhOBFEjzenKbgoj6hB50tm0SGsU1NAw2hgjSl1T/T4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
	b=RZa+kLS6DxnIXwk/+jJjis4AvEAWpnVuCHK/ezIMaWEaCbdmlBbhxK0b0kXtIuZSHV6m
	 KD26grNqRbr336PS9uqceKIhpPs4wi8IM6ZzICqROZppO5ZhS40YMWOGUcmftywoTKVwI
	 BjqXt/CuWmjSe30h6Z3lNpt85xeVVunh389ium/6Lyo9lrHhmmN5TKjMSznq2uz9Vf/Vq
	 Vg5q6HP9Al2Rp5/G02mMEK+1wFui9rCYosq5JZIXoRQzntwVVeeiTt9eGDcKLdj2TXw1A
	 mw0Lg7BgakY8mzfyELkDze1BcSVTq2XCP53lPkMhpUiEzIVujSe8g/mLU7VhdAV62Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH4LhPl8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668EE606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668EE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH4LhPl8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8171065e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956355; x=1798561155; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=QH4LhPl8kxn4o67IERVCp15gndlGR2RpoT08znjWeWbCvmim3dzoHmbBsKh2zKLzrK
         w03nT6DlwuxuCGlVi8zBzTxNofBvDhoIcASEA2HlgBT++kM91Byo6aHiRSvKqlOJNFIv
         zY3SqHakgqHWaWea6iIpwVpc3pYpCD7DXwH3d85ai97P+lr12U6LDpjqqBcmFS3kuKlh
         6xXkho5MJec1R8zYr+iQR0YGvaKOeeA1ssAU6ODO6PB+TsJhyZrWYTho9xhlr8Fb9nuu
         j/D7M93UlCzSkLDdqC7wDqgHuAC+e7X9f8bwWsoT1RKIvJ9YFDVtME0mWBkk/CHIwYSf
         5SSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956355; x=1798561155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=jO1y9GtbGLhgjL3McOXjzugIOPwrIeJpPKWAoKmGb3y4IATO2DVOWmxnQK+9/JalxN
         2q19tIz3RGAVZU0nb7DWZDGuJwMu9U0IEOIitt18rTlVeSE2XYVDJ5bEWV9OrsOFaKrQ
         pj1R45HBKP1bClHOXupPK4g1Rs3JIsEmskgSCkpvF/ED6xO8tYU9YHeSD2ugQoZ1C1Sg
         dz4sqvAQquLOev84Srkw5jm6sMKTrn459ZlWzUm0GifOovmkytNoBV11sXiacX3QONlI
         JmXNddr5VmsLQXKDJOXNdR4yjbunYfXJJTB8CVP9Y14NXy3c6udApKWgwU5gl4qt9tvX
         LYIw==
X-Forwarded-Encrypted: i=1; AL+hErE8xAbzizj9L8C2VWdt3T9bhk0lmLZg6LCZPM7ctScibz7vUdKziu1qKapx1BXps0WcLONV93zX7qbT06E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi4yi+84ckrF+hYq31A5uErIoIuqx3W/Zf9ki9ZLfS/x7k/41e
	q8DC3ILgROECcKDlR4p46jZ9dgP29oaw/45eFr8o3BNqmFQP1w5gI0Nm
X-Gm-Gg: AZFdTZdoi2eWDEJsNBHblHOZWsbD2yYBozbR2Ofv3J0UVzDzlzbT33DL5cwY28vnsl+
	MmNJiNtygCq8L5u1knM040a6UDviAWX82pWgxUlia5njQaVeiJFZF5BDXo+9bCey5R/QNghn0nY
	Xbr733lIO114oTuWfh8nUpLZRoY22XJkQknjXn/ix4gbO2HNYPK+fHmm4AaD5sWpj8jJJpfbfAf
	cYAB5be31Z+TkUCup4cIeb+84izSXibZzr9+g5X3bJWMEyAXoIO2xLRvZpOXiXqsPqeGdMysLEP
	IC7ND3rBRjtpFq+yo+tbs5H1UCe5PjVcCDPRc7cFbV9bk9t6X2I2cLwLGEsfUhAKwzyT3++CO1b
	62m0Fm3JRqM0igBUYnAIgtuZkUqcP/x26tXry5SyOSuskx8OEOy3ESeqK+RF61G88bkO0o1c9JR
	L/1e8TzwP7vFP2ieatmDUyOltqouwn07zmcSqadula/JX8BrcnpI556D2CrBDnHwYmPTnPikbgn
	PgN3spf+MWqSaVha+8jY1DdDmz6nLKRGradc9edUQ/Q+l4U3HVPQnC9+F2saRBLw5KOXyvTEBJU
	ywLngsSFD81H3yUEj1suYH7kmDRHjlHxBL3c2/GYlQsW0qfV45IoNsGwnNbwY1BSE9Zm/RwVFzc
	PgsaIlYpRERTJWuaPJ+rZ9qLh
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr35256095e9.18.1797956354758;
        Tue, 22 Dec 2026 08:19:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:19:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:09 +0100
Subject: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document support
 for Airoha Ethernet PCS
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
Message-Id: <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8261; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=RgLIOfdpSDEhD1be2bqm+AqxWiU4zww5geBM9xgIDRM=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLC7CONGTQd/KfSyjJZ8wQoPUCbJaTqoHJWJ
 7uXKPu4/L6JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwgAKCRCsAB0Jrb/q
 14jOB/0Uytk3V6lLXdXf1RhIw333Tnvj1NErrxd5WmzonyyPUXC+5XzsrjmujOi4Xxo+lf5/U4E
 tACjtBvOO4HQwt3UC/o8g7OmPCADNzusggl8EW5aTsZOyyFLUL6bbd+zg8YzqN650ZDvew+nQCh
 DuBEzaoATBCSqq6drnX4GUEFknV2e5JSTyIJ4KJrtbLltGrAmIBy5uWuLujE5ETyllHUlwh+/iQ
 nuTtHJ5V5GDYUpuN6qfLguyExg9VHryg346oDm+l7gKW9NwB3qDMaggHJfOs+IFwRPgtIAsDiFh
 J8FT/Xr42CqZ+3krpbWhcm6/+3oZOTZvCo0cQwQg6UAK37Ji
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Document support for Airoha Ethernet PCS for AN7581 SoC.

Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
the various Serdes port supporting different Media Independent Interface
(10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).

This follow the new PCS provider with the use of #pcs-cells property.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/net/pcs/airoha,pcs.yaml    | 261 +++++++++++++++++++++
 1 file changed, 261 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
new file mode 100644
index 000000000000..9c1d116c1b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
@@ -0,0 +1,261 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/airoha,pcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Airoha Ethernet PCS and Serdes
+
+maintainers:
+  - Christian Marangi <ansuelsmth@gmail.com>
+
+description:
+  Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
+  the various Serdes port supporting different Media Independent Interface
+  (10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).
+
+properties:
+  compatible:
+    enum:
+      - airoha,an7581-pcs-eth
+      - airoha,an7581-pcs-pon
+      - airoha,an7581-pcs-pcie
+      - airoha,an7581-pcs-usb
+
+  reg:
+    minItems: 6
+    maxItems: 15
+
+  reg-names:
+    minItems: 6
+    maxItems: 15
+
+  airoha,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the SCU node required to configure
+      the serdes line to the correct interface mode.
+
+  phys:
+    maxItems: 1
+
+  "#pcs-cells": true
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#pcs-cells"
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - airoha,an7581-pcs-eth
+              - airoha,an7581-pcs-pon
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: USXGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: usxgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+            - const: pcs_pma
+
+        phys: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-pcie
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC 0 reg
+            - description: HSGMII AN 0 reg
+            - description: HSGMII PCS 0 reg
+            - description: MULTI SGMII 0 reg
+            - description: USXGMII 0 reg
+            - description: HSGMII rate adaption 0 reg
+            - description: PCS MAC 1 reg
+            - description: HSGMII AN 1 reg
+            - description: HSGMII PCS 1 reg
+            - description: MULTI SGMII 1 reg
+            - description: USXGMII 1 reg
+            - description: HSGMII rate adaption 1 reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) 0 register
+            - description: PCS PMA (Physical Medium Attachment) 1 register
+
+        reg-names:
+          items:
+            - const: pcs_mac0
+            - const: hsgmii_an0
+            - const: hsgmii_pcs0
+            - const: multi_sgmii0
+            - const: usxgmii0
+            - const: hsgmii_rate_adp0
+            - const: pcs_mac1
+            - const: hsgmii_an1
+            - const: hsgmii_pcs1
+            - const: multi_sgmii1
+            - const: usxgmii1
+            - const: hsgmii_rate_adp1
+            - const: pcs_ana
+            - const: pcs_pma0
+            - const: pcs_pma1
+
+        phys: false
+
+        "#pcs-cells":
+          const: 1
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-usb
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+
+        airoha,scu: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - phys
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/phy/phy.h>
+
+    pcs@1fa08000 {
+      compatible = "airoha,an7581-pcs-pon";
+      reg = <0x1fa08000 0x1000>,
+            <0x1fa80000 0x60>,
+            <0x1fa80a00 0x164>,
+            <0x1fa84000 0x450>,
+            <0x1fa85900 0x338>,
+            <0x1fa86000 0x300>,
+            <0x1fa8a000 0x1000>,
+            <0x1fa8b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa09000 {
+      compatible = "airoha,an7581-pcs-eth";
+      reg = <0x1fa09000 0x1000>,
+            <0x1fa70000 0x60>,
+            <0x1fa70a00 0x164>,
+            <0x1fa74000 0x450>,
+            <0x1fa75900 0x338>,
+            <0x1fa76000 0x300>,
+            <0x1fa7a000 0x1000>,
+            <0x1fa7b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa04000 {
+      compatible = "airoha,an7581-pcs-pcie";
+      reg = <0x1fa04000 0x1000>,
+            <0x1fa50000 0x60>,
+            <0x1fa50a00 0x164>,
+            <0x1fa54000 0x450>,
+            <0x1fa55900 0x338>,
+            <0x1fa56000 0x300>,
+            <0x1fa05000 0x1000>,
+            <0x1fa60000 0x60>,
+            <0x1fa60a00 0x164>,
+            <0x1fa64000 0x450>,
+            <0x1fa65900 0x338>,
+            <0x1fa66000 0x300>,
+            <0x1fa5a000 0x1000>,
+            <0x1fa5b000 0x1000>,
+            <0x1fa5c000 0x1000>;
+      reg-names = "pcs_mac0", "hsgmii_an0", "hsgmii_pcs0",
+                  "multi_sgmii0", "usxgmii0",
+                  "hsgmii_rate_adp0",
+                  "pcs_mac1", "hsgmii_an1", "hsgmii_pcs1",
+                  "multi_sgmii1", "usxgmii1",
+                  "hsgmii_rate_adp1",
+                  "pcs_ana", "pcs_pma0", "pcs_pma1";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <1>;
+    };
+
+    pcs@1fa07000 {
+      compatible = "airoha,an7581-pcs-usb";
+      reg = <0x1fa07000 0x1000>,
+            <0x1fa90000 0x60>,
+            <0x1fa90a00 0x164>,
+            <0x1fa94000 0x450>,
+            <0x1fa96000 0x300>,
+            <0x1fa9a000 0x600>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "hsgmii_rate_adp","pcs_ana";
+
+      phys = <&usb0_phy PHY_TYPE_USB3>;
+
+      #pcs-cells = <0>;
+    };

-- 
2.55.0

