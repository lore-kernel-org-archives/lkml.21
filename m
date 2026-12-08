Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733257;
	b=0TuOV/5oCZ/8drIEXC9oYSqOT7w52Ki7po+kFS93P+jsopI7T7kxnBgq+NOJ9DoQT/HN
	 7N2pElVlMf06mY6S8yMwDdx/XYx2kNQ9hs360/X9yf6W1WZZYVyqdlafDYN7sPEwKJ3z0
	 dg79UtUaXNkPH2NmHKs9bJM6ZaDGvISLH8HzMB8JjYNlCroAm0i6aF2nXZ3Lih3rzFyFT
	 HElQwx5gIn4gWZeJBcKOnShDWD7bbQOG7mS0gnkPtg4BnPgde7+1gbHennoaycG4cFH4B
	 X98pnH8Vq5BQHHkLE7u9KN9jJ8Qhb7jWXzu2gMjG2TFMQ2qFLzBD8gPITjafmoOc/Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pUNpymiw5en4K4GjJ4d/fCxnu1jTl9/NaFZlTPtI+io=;
	b=T6prsJ9JsHXCHy8vO30cgb88L1Wht2K3D1Tqmoy4Qr8ustra0q7I/xo9TQ2RiqNs3pkQ
	 yIvRCiMeZlVbbjapoS9VX7mk4PkFuqTIX7Bzj9aGfqIaAtzHmvQBmy2h9B+Kfn02HbkLl
	 3Zt/6y0g11mEMU2R6mcRye8r+PYXXZqlnFb6VcmsWokbo7wLfkAibvHDexzHEEP8lFIGx
	 DQ2Ed9Pj5c3o5ptGpz+3nAppHabY1J6vZ7Dyrea/BFqJtf5LWDIkpe5zGXAj3XmwPV9S/
	 QAwBUydhz0rB7kRV81yAMFONfmhxVAo6i9cU5ff2xHS2E8vzy85z2LM99rewewWIiwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7RRvxNE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE69D606A686;
	Tue,  8 Dec 2026 12:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7RRvxNE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733257;
	b=mYhtnjvzOj6AoXgPEg0rUY7S4tndlFtAwRxZ3BYTSTfzF30EN7WAvMRMNV5KbWbrP1q0
	 +Q+fgFdhrJ/mK0NwwD7RUBpxdl28IeBAZFDFbM1FlXhgHRwas0DqfnRCZbIesFtJrhCQp
	 n8aOuOTkncTdtTYmVjGu6baYEGoOxKl1SA5dUrSQIo4I1Uy2BZXthq8G6llOvBRjuTdd4
	 S2R959qIHrU4ouNqUfno66coRIZa8nrz8o1hcoVejis6RbyLKz1/e42mbi2WUCtwRRHhX
	 u09Ph1ePB/2F0vmupFZGNw4eC4HTHT5V3BuqDuSVdKwsvREoj61LaKkXBQ4D866o2Qg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733257;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pUNpymiw5en4K4GjJ4d/fCxnu1jTl9/NaFZlTPtI+io=;
	b=jeL1tPqwp+ZJr7UFYwVrbDBpuEApXA7r7Z81ROkb9ynDv9DxLHdkrg4Pc2pofns5HZV4
	 Ym3HAbtJMOWb/zQ7N7YvV+ZL9qIHsBxY6J/roaPf3uiyz5/MVbxJqbROzYKGhsTAfTkuE
	 klTA5ayU1z4hDePR1bZyK/YtiS0/rCdtKigPFir507T8YbAiLkTdyrJrIcxVY/sB3BJ8U
	 lAOuo1S1Brddl3S6+koWmdItRdOQAVhuUGmaIeTYTxlqUml1TSVhC0a0F6K99fA6fNEOx
	 pikJdxORB7/FoNaLrdPPhJp3WQOtX7k8UaqC9mak14zjBxns4yAKX3bayksY9qs4kdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 607641F00A04;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733257;
	bh=pUNpymiw5en4K4GjJ4d/fCxnu1jTl9/NaFZlTPtI+io=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m7RRvxNEOm3LmhaJ400YyY9OTt/Md7SLZZzvWyMwiR7pqnpTYFdXya7zvTdp1JOsB
	 awVSHxBYT3Y6Ogsr2H0ojV5ZI04In7PqDSj5KYpaJSkqDDizzU9odvxX44ysYUEc/w
	 PtSGYI9XdyNhpRGBjGSvNAisIcbpwX4qZvsqvIxoqUnUmezO1vs8KYbNfB0gUZybRX
	 XHw1yth7wME6AaZBQR4wDprpp7mbJv+9fq5006mh3TNAN0hn5JthNjD7YsAkABu52b
	 eb/cHVFx0zEfHnUCCKCBeIlX3+BcQDZQszwlWgvBAH61FC4jX4DOntUr6QQ6uzcWFG
	 nIrIeHpuNZlsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFCD051333;
	Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:34:14 +0300
Subject: [PATCH v13 2/4] dt-bindings: mtd: Describe the Cortina CS7542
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
Message-Id: <20261208-b4-cs7542-nand-v13-2-d9af48960d05@gmail.com>
References: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733252; l=7388;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=QY085wObeFcg7LgAMqbm9KhztsZ4meEO6JKpS/Lr8Wk=;
 b=rof8Owtm23w9lbhuNdfHAYkupUDiTLQ96jOOjmse5iIgU/4I9egyq+TEBiRYGdrynCwOX0HeY
 bebjKc99owNAfKsBVAlaOlvGbhT9qIK7CdsIq+WBjElnXqGu3l/ibOy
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

Use the generic memory-controller node name, as the node represents
resources shared by multiple flash interfaces.

Describe parallel NOR chip selects and the serial command interface
under the same controller. The banked aperture and the mode selector
are owned by the shared controller.

Use the common NAND chip properties. The example uses the 256-byte
Hamming layout used on Almond+.

Codex assisted with drafting this binding and its validation cases.

Explicitly reject unavailable NAND chip selects so that the common
controller schema cannot admit them through its generic child pattern.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 219 +++++++++++++++++++++
 1 file changed, 219 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 000000000..f3f3d2c97
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
@@ -0,0 +1,219 @@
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
+  ECC with 256-byte or 512-byte steps, and hardware BCH ECC. The parallel
+  NOR interface selects one of two chip enables and extends the address
+  through a register. The serial flash interface uses its own opcode,
+  address and chip-enable fields. The interfaces share the flash type
+  selector and must serialize operations that use the shared resources.
+
+properties:
+  $nodename:
+    pattern: "^memory-controller@[0-9a-f]+$"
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
+    $ref: /schemas/mtd/nand-controller.yaml#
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
+        $ref: /schemas/mtd/raw-nand-chip.yaml#
+        properties:
+          reg:
+            minimum: 0
+            maximum: 1
+        unevaluatedProperties: false
+
+    unevaluatedProperties: false
+
+  nor-controller:
+    type: object
+    description: Parallel NOR interface on the banked flash aperture.
+    properties:
+      '#address-cells':
+        const: 2
+        description: Chip select followed by byte offset within that chip.
+      '#size-cells':
+        const: 1
+    patternProperties:
+      '^flash@[01],0$':
+        type: object
+        $ref: /schemas/mtd/mtd-physmap.yaml#
+        properties:
+          compatible:
+            contains:
+              enum: [cfi-flash, jedec-flash]
+          reg:
+            items:
+              - items:
+                  - enum: [0, 1]
+                  - const: 0
+                  - minimum: 1
+          bank-width:
+            enum: [1, 2]
+        required:
+          - bank-width
+    required:
+      - '#address-cells'
+      - '#size-cells'
+    additionalProperties: false
+
+  spi:
+    type: object
+    description: Dedicated serial flash command and data interface.
+    $ref: /schemas/spi/spi-controller.yaml#
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+    patternProperties:
+      '^flash@[01]$':
+        type: object
+        $ref: /schemas/mtd/jedec,spi-nor.yaml#
+        properties:
+          reg:
+            maximum: 1
+    required:
+      - '#address-cells'
+      - '#size-cells'
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - interrupts
+
+anyOf:
+  - required: [nand-controller]
+  - required: [nor-controller]
+  - required: [spi]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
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
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        nor-controller {
+            #address-cells = <2>;
+            #size-cells = <1>;
+
+            flash@0,0 {
+                compatible = "cfi-flash";
+                reg = <0 0 0x01000000>;
+                bank-width = <2>;
+            };
+        };
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        spi {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            flash@0 {
+                compatible = "jedec,spi-nor";
+                reg = <0>;
+                spi-max-frequency = <10000000>;
+            };
+        };
+    };

-- 
2.53.0


