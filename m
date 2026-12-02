Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796194227;
	b=et+37ZR4oTrDZ7ImXIeft8jGrrueKLPW/hQdvDzhGvJlMzqy66FF1yMthMxQtNj124sR
	 v5ukIKiPBY2vezLi8Wrsm522HPE1ANb6y40qK+YA/jv4jyJd/us0O4pMKIo9hzVz7//KY
	 euBMygNU9x8gb4jJ+spzHbiHZcb2Xdk4/yzGkGnGh3TFrkHiN0vip2Pw/uzbs5pODNn08
	 hZNwFTHw9G4oy+/fMolACesvjl/pQPEy9eURYUwPDAy4ONKaQfx4YTrDxPc0uBI04OsH6
	 YvFg8ddL2c+ouojeH5djfvNocdP1bu9v+zvK5XYjR4hv3u+p5S6itO7vuYan+y9B8Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	b=xkH4BUrILbiVw54RRbIguFsSzjIozNQCZe1wwAAGoGo2QzmV5XIwhPJn+JervoOmFQo5
	 GzYHQTIH8kbTPD/2hdDyjzvWbpc8WttSATyjPe41ko+PBUxkGXB2z18CwGx65aYT2AYge
	 drxsZt5Z+C8HAQt6gOhxptT5wHJwm+37gmeehIWuzKruwTZA+GVqFbQ8VgZ6WYRdVc06q
	 f69gnNrMTX2piGLHtUqQhCE8/HLlSVKBV/ylHR1JMCxT/kYgHXOXSGWzQeu0DnODgL1qT
	 flWel99K3g6xxoo45phCFnuYk4NR4ZyhxDjhXEBzKbcyzh2J4KXYxifMlatisGtkLaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECkU+eJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB6A606A33B;
	Wed,  2 Dec 2026 06:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECkU+eJF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796194227;
	b=I4/mjpgUnkSXOcZxbcAFzhEHiePKrwbgmnuLlre1M9NmhnE0fH29ifciG7Cbql4Q+pQi
	 yC2ZnrKjDq9zPrPZ1CXxSuj+XJjVS875MQjr1Mh1vnkwVIFG6R+fz8h9G7NLTXAOI/rUH
	 /nVBQXWZPRnxkQ7uDhjdoNpVYzKUmMsTl4VZ6FAY5A9Q/vH85DoZA+lL1t2PL4hd+qZ9j
	 rSbF+nozTx3avxq8XGcUr2UnZ/vmnpPhRx1+ww6U6NdcrDreFaTam9kSf+PRc+ex2nhuB
	 TAJ1kGlu+jannLjW0sgTGbN8Eqay5pFg4xpsxjF9ofFYjQagniHVLrIdxLTes7Y3NMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194227;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	b=BPQWmlH1CDKGYI5vNKC+W4uBPxS5CV/q3Wn9g8AizPQMO7zxr6sQbnlOzR5kVuXpxL1k
	 ZSl8RyQCCbiDrbTu6+XN7FCUbdY2Cwy2OLqeaecd5advr4qcCMHwduXt/qaz9Dwmvn7Y4
	 3/WZKIHO1PwM7HuhXZQXS8kICU8PEmsjk0Nagb0O5fLZElF23W1gHLc/qCowf+n7SJsPY
	 731iZPH2i/9qdrczX3LkHgP+iShLXHpOX80QR3yZgqEFTXlwTd4eNyjOSVjjDTTc3+fN5
	 9+4vkqfv6bJQKKjyl3mKU3GGU4vSQ72yzYlAP4diYcAxxook/SASmo5XVMDNkT7cHRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DCAF1F00893;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194227;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ECkU+eJFSARBZaYYVcGao4PXw383tJWC46OaQALSwBnNXdjtYMXtxnnaM2QBwOI7k
	 AL7/pJTX/v2yxruJHHDyO5J7YlsJqI9EeLLcCKcNgttHbMdLgIE7MO+xGV/ylPKsCe
	 KkNaHblSPrjdNOdnb0qGmTc41/X+BwofyQVhYE5OLliiASNPgNBspsKM9TBQJ2bF3t
	 eUlIMXeWYIg+CRR75faV95vjkR8alM4gjKeO21Yi7DSvlq7blGSTvNq/hawpOCu/iQ
	 7LLUT/DkJHCsqreRt1u0LNrgW3QLj1NJBpKzuHdNHQUPbwOKWUvwKcTS2f6LTDJA2W
	 0HxFHDzSrKvCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A14A4F2AE;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 09:50:02 +0300
Subject: [PATCH v7 1/3] dt-bindings: mtd: Add Cortina CS7542 NAND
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
Message-Id: <20261202-b4-cs7542-nand-v7-1-81d3ed341c77@gmail.com>
References: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
In-Reply-To: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194214; l=3294;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=0qXWSMESZjG+Rrjv+OyLzyU3xQh2VijD/dbwXnwp4EU=;
 b=WELdt9H4P5CSo5Kfz0WDQ4xIjDpES18BgDIuK+8oUj7N+na5ERwSU8KgRSchMPhuTZ96zYI9a
 Fx3bH3kTgFcA+6Yj5M8vF/7y2sAvhoVXMt8qF4y+IOjJdWjklwDN6mc
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the flash controller registers, optional banked data aperture,
AXI bus clock, flash interrupt and shared flash reset. The controller has
two chip selects, 8/16-bit bus support and Hamming/BCH hardware, rather
than only the configuration supported by the initial driver.

Inherit the standard NAND chip ECC properties. The example explicitly
selects the ROM-compatible 256-byte Hamming layout used on Almond+.
Firmware initializes the NAND bus timing.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-nand.yaml          | 90 ++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
new file mode 100644
index 000000000..3b7fdf6ee
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
@@ -0,0 +1,90 @@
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
+  Firmware initializes the NAND bus timing.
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


