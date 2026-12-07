Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672179;
	b=3/RlFgi4aSv781BSgF2gJS0IELGTAvq4tcpXgYsgE6wcEem9hM8hfTTk8FTu8unkDvGJ
	 kfFmunBJea7EW8lXbvHNx6C250Awc3VVDxG9QoUtOkgyUHJuSZEHM1Ix9FLrE13dWwmhA
	 8jqR5Zw15Nn8PMD7u1AS3u3eczPCgkzTFSgo6c+Qz8VdZEl8+9g8rjWPhxvOS4wqsJg65
	 3RZqb9r12xnJlrH2835Q8Vb36Y8tQu2GkUM/GQIMILeLXH2B+bpFbQaDFvs99kShy09Y4
	 c+yySLA62Yi3vRZ3P/Rn9pSAtLN1mRONj2DnUzXMNrv/fveXsYHglAYf4KClQExnXUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c/bUwDn+pucLgnpSqxMIouWjqVbrl5quzBBIfm+QBEE=;
	b=VF5iXSLmnnnLsQZBjkmf9T4eA7mQYrVnM3DiltD2Cmf+/Puj+Qh0pwi86Yj1VcGKZgIw
	 ROtbwjckoW1z9i6ngzKgZqjH1GIfjDCtlIRQL1wBkebb3qDF/klbholh+gBSumczWbq0p
	 9zTv3qChZ5A0TdcOPK+VXXF/PqkXofPS2UbGre3iF+rbu7ATo+wZtDgJpw5IEsvs0xRor
	 ZMcTwVUqBCblvuRfm1D10WAExjzc4AiBrbh5DyrL+xw8E0l6K0tZso171PhSMdhFzz82S
	 TuTm0Y+cUEAb3Jj0t8W5pl1WW4MKbIhglcgnAPhUId+SC74XXjLQG2Q57lqseyckvEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLo+e0Gm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A05606A330;
	Mon,  7 Dec 2026 19:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLo+e0Gm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672178;
	b=z2pcOCMloC/jUACTabMEkV60nUF8PJNmE3z4ZYKV86qCwxuRE9Ew3OaX8snym1l/ybuu
	 lFM5kLVQNeMpLJXCtdWlVF5keiuiuDBA1lxM4nOF983Cx+KLzZSXYkUoXfe2eViFoFqfe
	 cM6t7uvgWXl9eaLjW+RfQAcIABy6ICjwezA4SIH8u0IuF9EwQXM62SM/L53PZW/LmARUS
	 XVYVbcuMCW34+FCfKly5HyU010u3i6W20VRvER9Pp0uwh+8d0JKBdodoz4iWRXKfvNv32
	 zpz3RF3Z8klKK/2ZfILQ6AzYUzWYE/D++dh+NgDvkTDX3Ck0+CycT7q+tqxv1jneQKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c/bUwDn+pucLgnpSqxMIouWjqVbrl5quzBBIfm+QBEE=;
	b=NAUSZe54jf2Ncwzfflv6uMtu26aPw+LQ3Mn8BWD+p3sYnQ4cepFSplkWk14eRbO3Qrug
	 1BFf6DrpOv4TXgGZw90vbU56pc166UfIsTWljaQdAn4pxXxxCNCP7uJffpVnVndDdHOUN
	 2gd1kX/g44MZEUFYV3Yb5yImup3k1uGNF6gQBgOihNOy66Bcgs4apqWgAjo96bLW8zv8Z
	 nXD5IFsA5doBMKasqAKltHMhgWuZho+dzvB3gBgjRuKj6M73e+A1XRc3Bocj4Gk0hzL/O
	 XF/3gfSy4bYK06p/EohRlszQorBDGoGBh/wdSEtw+TycSzqQ9geL59O6XV5CTEpYemw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 032B41F00A14;
	Mon,  7 Dec 2026 19:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672178;
	bh=c/bUwDn+pucLgnpSqxMIouWjqVbrl5quzBBIfm+QBEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KLo+e0Gmw+lJ9BwoGQKXet2qf+dqJs+1h85nG5wn9KsUPxTR/znId0VQYgU3KAYHi
	 8ES7LK2YTECoC6tyN3+aqwFasCy+mlYib60c1SpixVPMEG7PYK5if13UBnmvoaYbfd
	 olZGvhPbGWtuHReXVjBZSXBwGYk9uj5FiT+YOxyqM3OnrZXBWXPSiq/6y0stP/B/Xb
	 O2ZxuoO7EG4Q2p6OWflZiAux4IZePVZTavSmpdl53D6byyL+eIIR2HI1GJFEkhfXmy
	 6grC+H36Wi3jnDbzEU1T5sbfQ/cnADroD4FJQxH2RhTGKf6qvhdeAD1YttCMZw2Iwj
	 5SomHbxtQqPGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85D1550EB9;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:36:15 +0300
Subject: [PATCH v11 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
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
Message-Id: <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672174; l=3779;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=r8xnjm1iUs/I1dIUh7mhK2zuWO1eYaojuWku0fdVzxI=;
 b=/VqXbEVaxei4RuqbLmE9B028SfVHURbfD9ztNZUtMEuKoQQ7bZ0M7WMdl/ja8I1Kcim9H6Vfu
 tVnFMkztRD7DIKxfd7CRamk77N0Co3mUtvkE3GQrwDqfKygijPRcwyA
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the register bank, banked data aperture, clock, interrupt and
reset under a single flash controller node. Its NAND interface has two
chip selects and can use the receive and transmit sides of SSP DMA
queue 5.

Use the common NAND chip properties. The example uses the 256-byte
Hamming layout used on Almond+.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 114 +++++++++++++++++++++
 1 file changed, 114 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 000000000..6015b5a26
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/cortina,cs7542-flash.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 flash controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS7542 flash controller on the AXI peripheral bus has register space,
+  a banked data aperture, an interrupt and a reset shared by the NAND,
+  parallel NOR and serial flash interfaces. The controller registers select
+  the bank exposed in the aperture. The NAND interface has two chip selects
+  and supports 8-bit and 16-bit devices, programmed I/O, hardware Hamming
+  ECC with 256-byte or 512-byte steps, and hardware BCH ECC.
+
+properties:
+  $nodename:
+    pattern: "^flash-controller@[0-9a-f]+$"
+
+  compatible:
+    const: cortina,cs7542-flash
+
+  reg:
+    items:
+      - description: Flash controller registers
+      - description: Banked flash data aperture
+
+  reg-names:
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
+    description: Reset shared by the NAND, parallel NOR and serial flash
+      interfaces in the flash controller
+
+  nand-controller:
+    type: object
+    $ref: nand-controller.yaml#
+
+    properties:
+      dmas:
+        items:
+          - description: Receive channel of SSP DMA queue 5
+          - description: Transmit channel of SSP DMA queue 5
+
+      dma-names:
+        items:
+          - const: rx
+          - const: tx
+
+    dependencies:
+      dmas: [dma-names]
+      dma-names: [dmas]
+
+    patternProperties:
+      "^nand@[2-9a-f]$": false
+      "^nand@[01]$":
+        type: object
+        $ref: raw-nand-chip.yaml#
+        properties:
+          reg:
+            minimum: 0
+            maximum: 1
+        unevaluatedProperties: false
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - interrupts
+  - nand-controller
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    flash-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        nand-controller {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            nand@0 {
+                reg = <0>;
+                nand-ecc-algo = "hamming";
+                nand-ecc-step-size = <256>;
+                nand-ecc-strength = <1>;
+            };
+        };
+    };

-- 
2.53.0


