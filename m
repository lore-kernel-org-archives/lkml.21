Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374351;
	b=4FT8U7AR+ffmmdEYqZjXP4HQhxG24aS74cFZGEjYELtrqXP0lh15WbMccD+eOIPGRF0o
	 2V1JhvpCkZ7l+dpJDoz+u52yyUlfA7NGciR1Ht58z6tHPemDZxO9lhWANs723gipNFTUl
	 SUfHqYejMUXHvIgEY/Mfsjo47XWfTxX4KYBjQd4py8OGLxXk/fCM0NHE6cm7SRPdN83oZ
	 vsGnLDZnSxZxknMG8mXOZyijJjgGCcfnI3En/nH32vn3KYSnCl1CYh0NA2x5ZRBjcBSjF
	 /XV19WJPavtGWXflE1OUsHLX3ym5oikQYeFETTWzEmuO9tr62CUgbWnPn8tMTa08Caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HZiT9Bo28ItjfM7xeFzsJeQSuRg/7nVY/wA9Y0B068Y=;
	b=DEAJi1Pwx/w6sfgiBkzyAy99R4jn6RuJeDUThNlVYP6sg6f+HYLYa7tyADx2832fUd0o
	 IR5ZTqETMdGm5C+ztg4P88RQfEyjOxDENOALOI975G49E6/AKLvivqOJ9Hn72Xtmdjo2q
	 1ftm+keOiOezfwgKFLveuc0NYZ06/lBpsVjSMexGs0GuhJgJHBCUM46RDgxprGbl7CT6N
	 VEcRXqFWyRz+JO9519B+1m0wTskZqqwYyMavTkqVy6Jb3Nh1hFxtEek+choRcSZBsMWgM
	 0BVTRbH9LEuVnXNzhdq/Ixgu6d5twBjmyDIIHwJ0GB60C6jMaIi4Bh2DPRJG/fFrEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2gP5CLa;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48619606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48619606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2gP5CLa
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so11854385e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374350; x=1797979150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HZiT9Bo28ItjfM7xeFzsJeQSuRg/7nVY/wA9Y0B068Y=;
        b=V2gP5CLafWqLVrhV+h8MVrY2ZMZdAAKp4FXwZ7EfLofY0RUCBFf5vUiKQ6q8DygW0a
         uQuMdZJiAK3ucxD/ZnCwlTCRJPOLI9bmBzewSx/x7Z5JE8PijdLdJsMNQX54pusZqHU+
         OjLsdhUeck0KAQObgfBU996czRGdS+HG6CmE67maVEh/mibejwEDhJOSBzYYRiQfbtIV
         sLFFd4/1ktuNo5UWWWoMG9UsVIwsAswczwiELDoz33wLm0BwC3u1puiV8+P8bWt8tak3
         2XpZQ44fpPFMCWP/9GQuEi56Q70w8SayRqIPiMDv4S4itCbgqNKL2S7APrDs+EEXRpLb
         LzCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374350; x=1797979150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZiT9Bo28ItjfM7xeFzsJeQSuRg/7nVY/wA9Y0B068Y=;
        b=gmo8o1T7jEl2ka/Cu79J/+35MSuae+A34ngJjKHBSfmp4oaJSI3KtnmrLNx7vUUYcY
         mYNdJV+z9suN9ZVItmKV5M4mjxxos/RzKbvbRRts8PBFQEeTMnia91nrYpbtPTEur95n
         Xu/xateydYAgyG7NFZ874xtvL5nLsj3dEEjXZ2gudKZXLUm8BM6x4sC/nDLCu77WVheU
         OzcfT9CUYjU4d8Dxkzgh1kN/S6iArXC9uSR1OHKPa+Bbnax9uE3L4R1lnNvQhGp12Mkq
         DF4EgpJuWGpxs/XDPu1h0j4zAL1DQHTMPVaSVwGus3fb8MHN/7gUQAX2Ob4Hbbzbskl3
         m4Uw==
X-Forwarded-Encrypted: i=1; AL+hErEz4ZsdHc1a+0xfSoa9or59rELGjBkbPlnGPrxyhhpxNZsv208d3f19bVWE0dXjVxNBIP0lv5o+KlT0yUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb/o87J6RjBzvGBTc7MlWjqd5IebFihGWemWNBQougNZNYTRfK
	BY2R2g2MHcCsKRB2NF0U6BP76qbCJKWFdCMdmhLO1r4hT/jYrhb1Gc9d
X-Gm-Gg: AZFdTZeUQgWKES+IPMMllntET1EkMyvYeG5O+5o+QL4ZclG6a/pCxIvqgIvUvmwg2UE
	Id68lnnf0aCAFddIYptLoUh73/0NXjwN8zp2fjwzU9y6SJpd0KNgCdGI76kdNj2l0c+ADUONJ/i
	fsGpwu6TCAN8sA8PBaCbNROYL1LMtoc8sbvc1UE1JaUkiIlZYFKY23ICsP3SgQuqJ65grPP6eg1
	Y5DAHHduTAAPYbgFmDOUyf1BtJWzybwAdcIAv+XNhbrQkwIh0SWSBfWClLL3nWavnDQgbARxnnb
	F2pZRudtdPouS4KHY1iVO6R3jQl/VQsba5nh20p/geoAaTzWIMpJk7jC5CZML8BigGes+w4qG3O
	UFI1UMPQc+5vq4C9xTVnzAk7SmHNudQf5KRPH62rn+CiEfODpJDj4j6Tv2Os9cdu2hnTMO12jdp
	sN2tCcCfiVb24S+eKcdQSvBie+jQvpApjBziaNbR7ImkyZw1YLxCOMwttc/927ltlQSwwalo9aC
	fI5VlDQI7UFmrFydx8Ur0h73UFLBrXmxwBPDd/91X+GsOKibTm2A7YqMxLq6zXsaif7MWTGmMuv
	NXb2GlKmCAunp6bvAg1BhXMbIg==
X-Received: by 2002:a05:600c:64c7:b0:4bc:e426:9550 with SMTP id 5b1f17b1804b1-4bd936c6c07mr7450875e9.26.1797374349707;
        Tue, 15 Dec 2026 14:39:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm1443356f8f.4.2026.12.15.14.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:09 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 01/10] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Tue, 15 Dec 2026 23:38:58 +0100
Message-ID: <20261215223908.177979-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert the Broadcom AXI (bcma) bus binding to DT schema. I also
fixed the example, which had a stray semicolon in interrupt-map, and
added the missing node for the GIC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.txt  |  53 ---------
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 101 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 3 files changed, 102 insertions(+), 53 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
 create mode 100644 Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt b/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
deleted file mode 100644
index edd44d802139..000000000000
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.txt
+++ /dev/null
@@ -1,53 +0,0 @@
-Driver for ARM AXI Bus with Broadcom Plugins (bcma)
-
-Required properties:
-
-- compatible : brcm,bus-axi
-
-- reg : iomem address range of chipcommon core
-
-The cores on the AXI bus are automatically detected by bcma with the
-memory ranges they are using and they get registered afterwards.
-Automatic detection of the IRQ number is not working on
-BCM47xx/BCM53xx ARM SoCs. To assign IRQ numbers to the cores, provide
-them manually through device tree. Use an interrupt-map to specify the
-IRQ used by the devices on the bus. The first address is just an index,
-because we do not have any special register.
-
-The top-level axi bus may contain children representing attached cores
-(devices). This is needed since some hardware details can't be auto
-detected (e.g. IRQ numbers). Also some of the cores may be responsible
-for extra things, e.g. ChipCommon providing access to the GPIO chip.
-
-Example:
-
-	axi@18000000 {
-		compatible = "brcm,bus-axi";
-		reg = <0x18000000 0x1000>;
-		ranges = <0x00000000 0x18000000 0x00100000>;
-		#address-cells = <1>;
-		#size-cells = <1>;
-		#interrupt-cells = <1>;
-		interrupt-map-mask = <0x000fffff 0xffff>;
-		interrupt-map =
-			/* Ethernet Controller 0 */
-			<0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
-
-			/* Ethernet Controller 1 */
-			<0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>;
-
-			/* PCIe Controller 0 */
-			<0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
-			<0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
-
-		chipcommon {
-			reg = <0x00000000 0x1000>;
-
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-	};
diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
new file mode 100644
index 000000000000..fa2c59f1f432
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -0,0 +1,101 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/brcm,bus-axi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom AMBA AXI bus with Broadcom plugins (BCMA)
+
+maintainers:
+  - Rafał Miłecki <rafal@milecki.pl>
+
+description: |
+  The cores on the AXI bus are automatically detected by bcma with the
+  memory ranges they are using and they get registered afterwards.
+
+  Automatic detection of the IRQ number is not working on BCM47xx/BCM53xx
+  ARM SoCs. To assign IRQ numbers to the cores, provide them manually
+  through device tree. Use an interrupt-map to specify the IRQ used by the
+  devices on the bus. The first address is just an index, because we do not
+  have any special register.
+
+  The top-level axi bus may contain children representing attached cores
+  (devices). This is needed since some hardware details can't be auto
+  detected (e.g. IRQ numbers). Also some of the cores may be responsible
+  for extra things, e.g. ChipCommon providing access to the GPIO chip.
+
+properties:
+  compatible:
+    const: brcm,bus-axi
+
+  reg:
+    description: ChipCommon core registers
+    maxItems: 1
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  "#interrupt-cells":
+    const: 1
+
+  interrupt-map: true
+
+  interrupt-map-mask: true
+
+patternProperties:
+  "@[0-9a-f]+$":
+    type: object
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    gic: interrupt-controller {
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    axi@18000000 {
+        compatible = "brcm,bus-axi";
+        reg = <0x18000000 0x1000>;
+        ranges = <0x00000000 0x18000000 0x00100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x000fffff 0xffff>;
+        interrupt-map =
+            /* Ethernet Controller 0 */
+            <0x00024000 0 &gic GIC_SPI 147 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* Ethernet Controller 1 */
+            <0x00025000 0 &gic GIC_SPI 148 IRQ_TYPE_LEVEL_HIGH>,
+
+            /* PCIe Controller 0 */
+            <0x00012000 0 &gic GIC_SPI 126 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 1 &gic GIC_SPI 127 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 2 &gic GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 3 &gic GIC_SPI 129 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 4 &gic GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>,
+            <0x00012000 5 &gic GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+
+        chipcommon@0 {
+            reg = <0x00000000 0x1000>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 8f6a5f822f4d..9c4707538dad 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5732,6 +5732,7 @@ BROADCOM SPECIFIC AMBA DRIVER (BCMA)
 M:	Rafał Miłecki <zajec5@gmail.com>
 L:	linux-wireless@vger.kernel.org
 S:	Maintained
+F:	Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
 F:	drivers/bcma/
 F:	include/linux/bcma/
 
-- 
2.56.1

