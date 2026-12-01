Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796104685;
	b=W8UeqoFpQINIiCRqfsB26BlxGt4vZ50LGeIBls3Sw69sQTAdiezfvi7jv8iA7/7Q2iWQ
	 UpyC/KIT+v67tozCBUBP/5mCdehUUllv67Rb/aMLbw6mHfwdcrD6HmKxUlG1Gh0a4v0Bk
	 Z3xLqfd/28LxWcyCGbjt8b9Yw9lV7XTLoEfO5YVwBJRMIG8EwK63pgAhe1e/EOmWM+EbX
	 58onk6j4zB5jgbCctXSaGvuz0p9PNBn3SBFv/1WDhuoYM+lPBTa3+c3uj17Lu+XM5O05K
	 QPG2sUy/xj6iOFm7Tk5n11I3lmr/pBqB49gnSIi6GNzauFv1jIR+Zg8SXKhY99t1Ezw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104685;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	b=NA6qfpHx2q6AKqBdOsCuLTnoW/n8G81mkQvLcGw9Sf2liiU2wfl6pxt6mvjAfygQ2lqf
	 R7tvzBlNiRPDBSWGXoXNs1aRF35ew46m9ZDRzNpfxGXM0q80rJUMlBiKb1P1f7NAdR/Tv
	 J7TRA74h0fQbAgkqJYjLDXrTlLcWJIInnkk7O3ek8z0mrrgIyU/TLPawqY6K26kO0xYlC
	 vUYq0e+ELi0xFdFA7xG1eogAX7O9zT3Gzt5QbBm1mYpwANu94lNg/lIyz/pYcjLxD1eQk
	 ea5iiaxQkvOxp9XiNu7yDEe+Y3qlgxecYNfglgOnn7sw6FZBM7wV6WRJPrOm/OqHORw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IThnFcwL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49D9606A327;
	Tue,  1 Dec 2026 05:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IThnFcwL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796104685;
	b=e8B2KeT1dIaX+kWLT30CHNe4I2E7EEppBFp7ncTBktWMNB1p1DTyVwEVxmVFEUGX44u4
	 DldLnOBUKKTxfYIId4DA56Tb5xW0vIJejYQhYXKHxBq2+CdkwbbBu9oHdGOZjOFY+sPAb
	 U6h/pmF40NpXj12CvHRMByXMA135y/a1KOw8vBeDS6Koz4adFgg2O51Ca+tA6AQibrC/c
	 yyx0vmjhPraDSJL9rSywARwxgVFp5KUlAXHPg/nVm4Nr4OWFrYYlSoH3UIpOqxtpvGYOr
	 d8lubCOOr17YZJ8JdrKwl94JkIpRXYlmSgltx0urDImiQ6q4iClHKCshO0J3V7JbW9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796104685;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	b=grlXBTINN1fGP+hXoFqeB7u+uDDEEGLurgM38boi2iP0afijtwg7iEU45EhPkbEvcNyc
	 k/qeHAyaX/fiJXZDchUxgMlhlBctMvRl2ZykP0K2OaNisiBrdjCNiaF3wigLy3waj0D3B
	 IqynXlVl0Uea51yLZ8hHG1qRmqk8y9bDPc5FsxnqLnXoUxt2yGP8UABWI7tDK+RhyLfqB
	 BrM1C5I5N8oxQO91+FBpoBSOs8SRGvE0EMIVfJl4Z+wcNRV25YPF5xWgLED3BHgM6fUF9
	 +brYVtp+E3XDZ68JV9UwvSWBEDjErdrLqfdNgkI5gApoHWhVZ2tq52rD++WedplG4QQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EC431F0089A;
	Tue,  1 Dec 2026 05:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104685;
	bh=Hf4PCkVLe4C9mj55hr0JQem2q97kwDEzG8r1Ux4pINo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IThnFcwLq+sub/QpTxrsjgbYKm+csPERlWU6LQPeg0xQzZZ+IHRrNt+Nkom0cEsjB
	 iohugSwSkeiSgd2+NQMS+70AjIWugRu8euNl0Q/1I993+Ky1zLiig9d2EH7ephZDH4
	 /AUOlz0LrbxpMDzjwTfaRDimKfFL/TPHt1O2ZAttMQ66zak3fzujlMXbE/nWxkq2S4
	 kUuLHrJCxwvv7tsOzAwCmZL/VUzqL/6S8ZOgKKYLnfWGVdSAKymalu1Uf18KnLvtUw
	 LV5gjSGEMGXxH6Su7O0UbdvZuPAXYUxEB1XcQNv765sKZC3zyqC1lcMSce+UZxZUZt
	 bvMDE82GQOOoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15B744EBED;
	Tue,  1 Dec 2026 05:58:04 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:58:03 +0300
Subject: [PATCH v6 1/3] dt-bindings: mtd: Add Cortina CS7542 NAND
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
Message-Id: <20261201-b4-cs7542-nand-v6-1-e6b0d712745b@gmail.com>
References: <20261201-b4-cs7542-nand-v6-0-e6b0d712745b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-nand-v6-0-e6b0d712745b@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104682; l=3294;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=0qXWSMESZjG+Rrjv+OyLzyU3xQh2VijD/dbwXnwp4EU=;
 b=AaJegnhtpL0o0dXQuDljvmylPLP7yIiO576J3cLur4pnDLZoPnEy+Atpcn1fYgyB+qRWBVUTK
 voZuN7pzSDwC0m/8Oi5l7UOgXgrAazUHfWF0XD/Al3F6mack1WCybCT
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


