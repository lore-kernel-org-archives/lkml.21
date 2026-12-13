Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184322;
	b=OB3969sCjD9oe09PcsmCjWLv0z/CkIG6VANIyKBtkaNz7LZMvdozCx8d58h9RRcqIOdf
	 PtX1he8EE6dvfS9D/jULUwr/QAqGRzJ0HxJdTrQQdxAevaaORMXRsN29ZgpJujGVxYyK+
	 KGRc9mXRo7s4C+jWGz60DHD7ZhBshyeY/989DvVxS2ozeATAo5136ByhoxK+pk7x3GnZ7
	 4RYtKM9q/elqoR3EUx5sQ40ikK1dFrfr6Ns2G7BwVqdifHB5uFDyn9gr/xN10+IKhKaSk
	 JzYQpSKVw1gRs5QjbyC0TgFjCaKh4d0mQNUbLPgiS/E4TMELccn9e21TtQtk67WPlHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184322;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b/0oJX+AfGjlqreKU2lyi3pQomPT0zBS2KvskZZddkk=;
	b=ojXdaCYoUQXqfk9nxeC8jNE3nSCfq66leelPMrOTJE25skNGngxjNgCPZCu6vFQXwJNL
	 IlCHE6MJ4/l5YJvuXE3A+utd9guystDiPougYi9d/K3mY/4S981kQxWBR2uGiI8CBMHYo
	 NWD2/ZspExkYz03x3Ws9RnKSN1wWxtT9QqNVFlqMzCLb+KE5roCj2DVGcpCpeFre6Ofwu
	 J8Me9qiB22HacsiTeEVF34Ea6Jg2X1y0VWByg4NfnhferHSky1igtTknVNbjPLFKkaKdc
	 QhRcnUySCEBWk4lJZxq94o/8M98m/ncUSIUh49OCE48RA5FEw2AC2z5sXMgvhvDipIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD64Ajmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A854606A691;
	Sun, 13 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD64Ajmr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184322;
	b=tK/oHPaN9yzaO1iAxoUVKROogohA+jofmJ/57jdHSsL/pQslQVLlZV3kOxPbO/YLFjO4
	 noWwYsg9AZfYrN+JmEKxf14iuLMC/lVTzfBVomniTocFpB9usmM/MDd7uYKJRrBxhxh21
	 XWhI0pAtfq7f6X3UgZUBQf2iTrlE8E2pyaFI/OLMYBPAZ7PngFj7kFSCp+uXNAZcgyOY6
	 zO1FFnHTRlKKNcyryYwTiBq8/aGgo2rq5k4SDU7UsBJY8OP9LEoULEZQu5rv66E7eailB
	 1eD9YgkXkJ6mLAvTJHDLNr+mFQMmquohIOuVeLkix2dxDaeCm1EJ1nig+lvbVlc4jMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184322;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b/0oJX+AfGjlqreKU2lyi3pQomPT0zBS2KvskZZddkk=;
	b=scbRQSqHf8/NmG1wXziccQ5IGAJhv+dxtd+jAx0VuHCdRGEk/CzQeq6+h4nljevAuz2O
	 3hOFSyPyzOd3NxCWdRTP/ijA0nAEMKEtsr2A/GG4daNW5WVsZHzUX5XY7wYqNI1GXrT+q
	 SPWdt0uRbD63bRF/CA8pNXUxvj1mJd/cIAwlVFjVF4Q5C/KgVdeQvpBErROSrXU+zNRii
	 U7CSH2ralhi/HBha3H2OpNlueZlYZkI9suCe12VPwujpCcBhs4xsygdx2zS/wLI5KNNJd
	 hShzpnaMnc/zMObI3KMZvHOGQCrBcPFg0N/KYaIYBI9TWXLQM3DGF6qm4uHwGSV1YXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F3971F0157C;
	Sun, 13 Dec 2026 17:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184322;
	bh=b/0oJX+AfGjlqreKU2lyi3pQomPT0zBS2KvskZZddkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oD64Ajmr3C7ZEfbaVjivaP2Lc5m31Lhs5LKCsDdI6ic57q9GaCZpztOWqkP8nfHHF
	 s6fG+NgjweA5eQ7R2byKeC1BChNm18C+y5xoLPEoICbEt2/k+PxKGQ6pX/ZnFINcSO
	 3jT1skv4eD3r4/IUQhbom1n1AEnSgDokapGWDNha469tio+f8s2q3qoZ2YxA6Spy2Z
	 heKQBQjUj5RqiJByxaN4TxAcdKSqxddu3Q7flsuEswd4Hj5a0L7D1BnB/H10Xn3Mr+
	 jSW9fBaYMQid0uUDbwIRSLJ8yg66XwBEpYWm/kvRio8CAAcXHJyNm5oa2G7ln7swNF
	 waRpoobBxROlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D1095362B;
	Sun, 13 Dec 2026 17:52:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:52:00 +0300
Subject: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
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
Message-Id: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184319; l=7708;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=+7haRLA21pwk+4BiDJ3uT3KufYUiM8ZNPGet3odDfKQ=;
 b=65nITJQs13kiT5gPOCj4bIL6mfnEXido8EFABXTaKgEbT/krmneu2OAeKYIs1q5cCg6Dg6ib9
 EIZKsmilnOPBPd0VhAyf0ZC7hY8GwXEk79UHEZRu9/nWsrnlXPirVj4
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the register windows, interrupts, resets, GMACs and reserved
queue-manager memory. LSO and SSP share the DMA register window and
reset line. The global syscon contains the interrupt mask for the
network engine.

Describe all nine CPU receive queues, the network engine
and DMA aggregate interrupts and the three wake interrupts. Also
accept the existing three-interrupt layout used on Almond+.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
The reset IDs in the example are defined by the Cortina CS7542
global-controls series v7.
Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
---
 .../bindings/net/cortina,cs7542-ethernet.yaml      | 212 +++++++++++++++++++++
 1 file changed, 212 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
new file mode 100644
index 000000000000..d7f78cfeb84c
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
@@ -0,0 +1,212 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/cortina,cs7542-ethernet.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 network engine
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description: |
+  The CS7542 network engine contains three GMACs, the network interface (NI),
+  forwarding engine (FE), queue manager (QM), traffic manager (TM), scheduler,
+  CPU XRAM interface and packet DMA. The DMA-LSO and DMA-SSP functions
+  share a register block and reset line.
+
+  The three GMAC station addresses share their first five bytes in NI
+  registers; only the last byte is independent for each port.
+
+properties:
+  compatible:
+    const: cortina,cs7542-ethernet
+
+  reg:
+    items:
+      - description: NI registers
+      - description: Complete DMA-LSO and DMA-SSP registers
+      - description: FE registers and indirect table interfaces
+      - description: QM registers
+      - description: TM registers
+      - description: Scheduler registers
+      - description: CPU XRAM
+
+  reg-names:
+    items:
+      - const: ni
+      - const: dma
+      - const: fe
+      - const: qm
+      - const: tm
+      - const: sch
+      - const: xram
+
+  interrupts:
+    minItems: 3
+    items:
+      - description: GMAC0 CPU receive queue interrupt
+      - description: GMAC1 CPU receive queue interrupt
+      - description: GMAC2 CPU receive queue interrupt
+      - description: CPU receive queue 3 interrupt
+      - description: CPU receive queue 4 interrupt
+      - description: CPU receive queue 5 interrupt
+      - description: CPU receive queue 6 interrupt
+      - description: CPU receive queue 7 interrupt
+      - description: CPU receive queue 8 interrupt
+      - description: Network engine aggregate interrupt
+      - description: DMA aggregate interrupt
+      - description: GMAC0 Wake-on-LAN interrupt
+      - description: GMAC1 Wake-on-LAN interrupt
+      - description: GMAC2 Wake-on-LAN interrupt
+
+  interrupt-names:
+    minItems: 3
+    items:
+      - const: eth0
+      - const: eth1
+      - const: eth2
+      - const: xram3
+      - const: xram4
+      - const: xram5
+      - const: xram6
+      - const: xram7
+      - const: xram8
+      - const: global
+      - const: dma
+      - const: wol0
+      - const: wol1
+      - const: wol2
+
+  resets:
+    items:
+      - description: Network interface reset.
+      - description: Forwarding engine reset.
+      - description: Traffic manager reset.
+      - description: Scheduler reset.
+      - description: Queue manager reset.
+      - description: Shared reset for DMA-LSO and DMA-SSP.
+      - description: Network interface XRAM reset.
+
+  reset-names:
+    items:
+      - const: ni
+      - const: fe
+      - const: tm
+      - const: sch
+      - const: qm
+      - const: dma
+      - const: xram
+
+  memory-region:
+    maxItems: 1
+    description: Reserved no-map DDR region used by the packet queue manager.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  cortina,global-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Global syscon for the network interrupt enable register.
+
+patternProperties:
+  "^ethernet-port@[0-2]$":
+    type: object
+    $ref: ethernet-controller.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        maximum: 2
+
+      phy-mode:
+        enum: [rgmii, rgmii-id, rgmii-rxid, rgmii-txid]
+
+    required:
+      - reg
+      - phy-mode
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - resets
+  - reset-names
+  - memory-region
+  - "#address-cells"
+  - "#size-cells"
+  - cortina,global-syscon
+
+# Earlier descriptions list only the three GMAC receive interrupts.
+oneOf:
+  - properties:
+      interrupts:
+        maxItems: 3
+      interrupt-names:
+        maxItems: 3
+  - properties:
+      interrupts:
+        minItems: 14
+      interrupt-names:
+        minItems: 14
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/cortina,cs7542-reset.h>
+
+    ethernet@f0010000 {
+        compatible = "cortina,cs7542-ethernet";
+        reg = <0xf0010000 0x500>, <0xf0090000 0x800>,
+              <0xf0020000 0x4000>, <0xf0030000 0x400>,
+              <0xf0040000 0x800>, <0xf0060000 0x100>,
+              <0xf0400000 0x100000>;
+        reg-names = "ni", "dma", "fe", "qm", "tm", "sch", "xram";
+        interrupts = <GIC_SPI 37 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 40 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 43 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 45 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 1 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 12 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 14 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "eth0", "eth1", "eth2", "xram3", "xram4",
+                          "xram5", "xram6", "xram7", "xram8", "global",
+                          "dma", "wol0", "wol1", "wol2";
+        resets = <&global CS7542_RESET_NI>,
+                 <&global CS7542_RESET_FE>,
+                 <&global CS7542_RESET_TM>,
+                 <&global CS7542_RESET_SCH>,
+                 <&global CS7542_RESET_QM>,
+                 <&global CS7542_RESET_DMA>,
+                 <&global CS7542_RESET_NI_XRAM>;
+        reset-names = "ni", "fe", "tm", "sch", "qm", "dma", "xram";
+        memory-region = <&qm_reserved>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        cortina,global-syscon = <&global>;
+
+        ethernet-port@1 {
+            reg = <1>;
+            /* The PCB adds no RGMII clock delays. */
+            phy-mode = "rgmii-id";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };

-- 
2.53.0


