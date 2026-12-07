Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631162;
	b=IGQL3Bd2D3V1GnOReaS7jjNUk1Po0jSyJaabdwDSrc6nd1LKUZpCQ14WXUsRqDRoT1Dp
	 kYuTzgIOG7M2ln53jlBnOiZxDLe4W7896Pm8D7aAItWbvIkx85UwLR1f354igQfG7kYdB
	 gT/lGG8AHJRurOw5nCNr+S2YAl9mHnZ3edN6E+QIVHymgDh/yRywMqHhjdshe3MkRSWfH
	 OCiHoHkMwHUR2JlELtALUCHLCENh71UrDSFqdQwcAaFWwG5J5UIjVg1hUJLLyBzKtFmoL
	 O2K4Lk0kg2IBhmP2bvf2tqrsjvCWdvJsa2tDgSv63BpvDIj0Idq2xUeRTOyCihycLtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9eSwR1YeIIWfmmae6tNfMMv5YbrBc+pWhEhLbF0DF3I=;
	b=gqRftKTc8RQl/HqOayvfbI7FSOB7KgFX1USjp0bS6yU956e84fisxPRh4b4R0hNLleC/
	 Y+R0gScSuFRdKQz/aTUl/Vd0VU86v49PJXyboTSQLnBs3UdXrhtZX/ti7TQTt8gOTDe86
	 kcWW8WMohjEANlTgsn+B4ogZJ5hRdlBYPea4QlJe1sZ3qX9dtzNG/Fm+Mhyk8dtyF1r9o
	 P3wPWy61DDWv1eY9AC5KqbPgmkpTgEYOLpY8qmh7YvA0AXS3noKy8G/vR0Csv1Y5wViaN
	 2ECVUIVZNfPiCYa9+OB3iHoPDvWxodyrt+UDztYI7cMopXz7YTgxBhbGTYXN7xseS4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9tBdwfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E4E606A6A9;
	Mon,  7 Dec 2026 08:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9tBdwfV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631161;
	b=LxNshobZvwSkQNW7lCXGmbs1K8LtCdWWPRmmK4eMGoT5Ypm2Ni5bUx3JCprKNoHSr+/d
	 5tDlJkCrnpkiJoMXIHNACSnpK5AQ6ob4TayVt/C8sAzZYVh+w8DQM87RQiZLV1NHHtHLK
	 XpUKNtUwGS1kiWVy0N37EpimIHdEdWFccm/NDvirH5JHhDTmjSXA+edxBFo2vwZBpelDi
	 52a5kPj/zn8Q5yVgpzzPDE3pK6kdaRhcf7I6kOIwhTxspPeA8z0pSWE8NZmc3uhtU/Njc
	 gcmhwiAh4YWoNKAcvGEOLzHBRWXzmV3At1qBy9WX35oU/mjErDAo9cvhcIJvolDMFdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9eSwR1YeIIWfmmae6tNfMMv5YbrBc+pWhEhLbF0DF3I=;
	b=gYJ1LM9u2oNcw5CQU2znHcc9ZNE2Pymjq/HkxajuE0w6rVHhIIH5mLaXm1JGJ2MV3+ph
	 bm5QkSrfPb2uNLnPxangSKkaNz+/YqYUfYihUHLGvXXKT76qTODT+PjhgRnRBExuFutku
	 9Om4l43AbwC+X1MzAQO6pkI5gifdenFGiF/qkzM1/GXTgacJHLfopfpUam9jU7DDDQu82
	 GmviFrVg6DvoA/7oTti8cTcT9pCdbeYBfQR8tdLYKH5XA5x7jaZxqwLeGnlZ/JWa3VA93
	 9cwJmqECKzUxzppKLxkl0W/+x6K9e+0foB00/jp4aYk3OPC4rDaQFow6ftz+R2+xk1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9448A1F00A13;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631161;
	bh=9eSwR1YeIIWfmmae6tNfMMv5YbrBc+pWhEhLbF0DF3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l9tBdwfV7hQPvGlHPbuCuQzR40rurjDRZu5KydtDh6axLC1TjI35xmZYwUEVtcaE/
	 l1/2+JVhoCW4x75n8J6VVD5pK9gyVPqK3qELLxPpsIaKeq5WJrbfJuqnUAoVayK1dr
	 uHhje9l8mDqb/3ecfBRHBvvsvIOFmPxMku8pTsVDazosWWNOKc7lV3MgOnZ4FUFP7i
	 hA5IcJM6s8pVsOku1OXIvmJNt2NTq5NoSWMNbWBPk/5DgFf6SZV9JYetVcTBdYTLwE
	 d//YFJ5RVl9ydOZaIh8LymZpRU7U2YqgH6kck9X9x8dxQ2WFWAgVTtJxt4wF40vWYC
	 4VagSdWHpaZAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2178150BB4;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:12:40 +0300
Subject: [PATCH v10 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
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
Message-Id: <20261207-b4-cs7542-nand-v10-2-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631158; l=3236;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=uSqLWobzrWXO0nTyMcURZP7AEzL231H/xkWAPL8f1RM=;
 b=0UKQFbJDW2cUarxf+04iEZxLl6I64w1JfAFPqBaMgMztbAvO/77xv+oxlcv0/ucBkl6b9cBt0
 Wi9n2zdEaJ1BlUYRkIOQfLwYZipqWImSXX9iTHY5wdEFsbheblACoNu
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the flash controller registers, banked data aperture,
AXI bus clock, flash interrupt and shared flash reset. The controller
supports two chip selects, 8/16-bit devices, Hamming with 256-byte or
512-byte steps, and BCH.

Inherit the standard NAND chip ECC properties. The example selects the
256-byte Hamming layout used on Almond+.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-nand.yaml          | 90 ++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
new file mode 100644
index 000000000..552521c36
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
+  The CS7542 flash controller on the AXI peripheral bus can be configured
+  for NAND, parallel NOR or serial flash. This binding describes the block
+  configured for NAND. In this mode it has two chip selects and supports
+  8-bit and 16-bit devices, programmed I/O, hardware Hamming ECC with
+  256-byte or 512-byte steps, and hardware BCH ECC. The controller registers
+  select the bank exposed in the data aperture. The flash controller also
+  has access to the shared SSP DMA engine.
+
+allOf:
+  - $ref: nand-controller.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-nand
+
+  reg:
+    items:
+      - description: Flash controller registers
+      - description: Banked NAND data aperture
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
+patternProperties:
+  "^nand@[2-9a-f]$": false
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
+  - reg-names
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
+            nand-ecc-algo = "hamming";
+            nand-ecc-step-size = <256>;
+            nand-ecc-strength = <1>;
+        };
+    };

-- 
2.53.0


