Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393043;
	b=OW+zXfnBDjmXmpVmMPkB4RYFkQytXhz0+V628VC4fxWUQDyF5fqnQI9B/BW8fKd2Jl/2
	 7dE6acr2We7rR3DFfpdvUpNgEDkMIhFVZdRMib8qL9NKIET0/DgjfY7/GMjEczKIZm54s
	 WuvtF8Gm5mted/O5Sxgw220bxL7m8vyrGaQhUdEKXbTmOJNa+/4MuCdTpXzYd2NVQVylp
	 g5AHviUefiyAyNdjmnKcRxiMlX7PmXdoTvtJDsiw2BKk7QTNF+LFcrpHm4fTK7RISwj5N
	 v7u1fbC6gNryEkA9En+1cQ99irtoIUJDK7k7UhqejQ0yyaqse4uQET5gKV0d5tYQLdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393043;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q/Wmrto91usbvOjnTaqTbT9rfw7km0W7u5ujUYqLJVQ=;
	b=ygfk6mJ2WoHbLVJCcc0hbZJenOyHFOGWpZ04OBN6zQnCd2B0LFdYUXdKDQXqOHDFKzxw
	 3kBmUJW0OcrmweurTZKiQL7pxAEiDTak5YIvWoHmy7f34B4Kb8a8k2FJcMrJkJpV0bCts
	 L9BxV6A8kLfCw1JiBz6nsG8xIjxvRh5R4j42PxLdAriRNOhtV1PHV1sFf25NDe5G/dQU1
	 Azzu/XJ3V70JN4WCKn1qk26YjPn6y+wPk9U+0FgTrhVqqExvsJ1FgaYB8Dp2+xjYx70Su
	 ZFxyCWSlBLJhiJjfQIhpHgnJf+o8czGx9rCbaMUlodjDfVLiUhP47hfeVOpuzSMDL2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwjgCtmv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C20C606A32F;
	Fri,  4 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwjgCtmv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393043;
	b=OE60gKxKSn/6qejcOBfgK6s41+2hnUqOHEJ0WYqXTTpbleUJLYpffp2V66R2cyE7lxA2
	 mxypM0Oj6R5yjX3QxiHLQkbu53oLb3lVJnoSawSt0GP8PE1vn8M2wjeXubuS0rkmors16
	 F9AKu/CJrFPzpkRmxGS1ISbab4rQtm6txPAWRqF5lGxYheTgZ7fCipgPYcUsfYTRFDjV7
	 WQzg0+BIe+qM7lb3pXTFYQpNXRsI3ZOHRoQG1EuPfvePHVirI5tTY08wGBvwqrnf0QaKa
	 mW1LtZvtY6r89xl8d9KDVrERi5wepSKJSjx/4lmYTJL5bfCYOOJoRWftbeLRvVcmtVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393043;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q/Wmrto91usbvOjnTaqTbT9rfw7km0W7u5ujUYqLJVQ=;
	b=tAxDCntS1IoTSvdOFX/cZqHMTIYLC2SCZnGfaTwz/swADqYUPhYg4PqiwyqA8lMjNYdz
	 6Yz3ASiZoTAULcFOzf63cAwTdpncVNhgHYE4HvvtY1u53d7WrEiQr63/qIPVtTBVPaA0J
	 I73o869OJgiNwP8tECUJw9AcXUz0jrEHWowDTFxIklCyVq4oE3Gd58JpihV90TBKxe3ru
	 FqafCXHcmXEyBzoFe83pDBBUn4RUhLeQoyFxn/Ll3eyGAH0mXopZHvyX5A53buJ1aqdcg
	 zkA7gkMEzauVVk8Qf5N9escBLGBr6aPiDTVV68cc2tmJ1Szdh/MwsjOT3AatXrfsTWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 822AE1F00936;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393043;
	bh=q/Wmrto91usbvOjnTaqTbT9rfw7km0W7u5ujUYqLJVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BwjgCtmvbh2NpdrmobuatLLADP88j8ad8zDd6ALRtO3gU4Lu8rLc8inaz3BV5eFZ0
	 HsrwjDoDcpV2tUPWS1KhWJ5/0gJYTiHTI16Kx1dPsCFj6MV71XayUMbzVKNnycf4T7
	 fWDCOU9w7XudzH3ljnjBnrQWtRPyYrSyKwevcsBK2ByhYpgm6thTq57NJr+0crBr3S
	 ihcPTeE60nnfaG3pkOw/hAGtYgILgmNPDAFH20zjM80IUs1ZMW2MtiTKNeP68TcYIJ
	 wzjihrzW5qVFP9iBlMNjuJCHHvb9FPXD9jBdQJ+QG4tVQGNNX74ZbbvxBt1CQdYn+n
	 /tGu4axkbO5bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1377B4DB28;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:54 +0300
Subject: [PATCH v8 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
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
Message-Id: <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=3187;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=l/KB6cFbmBpXvzhcDw1/+l0KgFDywWxM4R9nNpLhYsY=;
 b=CM9bZnDIYCwulL1VX1ePdedcqG2StuAb8plNJWC95UGezXLx+XftRBkOF8onpbXhzzCCD+HuV
 egG5GV85sK7B2L2B1+0us76MFrxckEsSOO/077z5LfNt9AL42PoOqiM
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the flash controller registers, optional banked data aperture,
AXI bus clock, flash interrupt and shared flash reset. The controller
supports two chip selects, 8/16-bit devices, Hamming with 256-byte or
512-byte steps, and BCH.

Inherit the standard NAND chip ECC properties. The example selects the
256-byte Hamming layout used on Almond+.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/mtd/cortina,cs7542-nand.yaml          | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
new file mode 100644
index 000000000..3bc5b1411
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
@@ -0,0 +1,89 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/cortina,cs7542-nand.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 NAND controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The flash controller has two NAND chip selects and supports 8-bit and
+  16-bit devices, programmed I/O, hardware Hamming ECC with 256-byte or
+  512-byte steps, and hardware BCH ECC. It is on the AXI peripheral bus.
+  The data aperture selects a bank through the controller registers.
+  The flash controller also has access to the shared SSP DMA engine;
+  the programmed-I/O interface does not require that DMA resource.
+
+allOf:
+  - $ref: nand-controller.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-nand
+
+  reg:
+    minItems: 1
+    items:
+      - description: Flash controller registers
+      - description: Banked NAND data aperture
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: regs
+      - const: data
+
+  clocks:
+    maxItems: 1
+    description: AXI bus clock
+
+  interrupts:
+    maxItems: 1
+    description: Flash controller interrupt
+
+  resets:
+    maxItems: 1
+    description: Shared flash controller reset
+
+patternProperties:
+  "^nand@[01]$":
+    type: object
+    $ref: raw-nand-chip.yaml#
+    properties:
+      reg:
+        minimum: 0
+        maximum: 1
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    nand-controller@f0050000 {
+        compatible = "cortina,cs7542-nand";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        nand@0 {
+            reg = <0>;
+            nand-ecc-mode = "hw";
+            nand-ecc-algo = "hamming";
+            nand-ecc-step-size = <256>;
+            nand-ecc-strength = <1>;
+        };
+    };

-- 
2.53.0


