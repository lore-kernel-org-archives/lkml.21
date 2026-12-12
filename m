Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087488;
	b=KYFTbr2jWrkUd/3E+aZh59Lv5BZjTgLGuCykfJMEZKdifAry3kRrp0sU4Ju/0+1t2lUV
	 7kFBgSctdI2a7RLcS7gnn4ZSX2jmDHmKMxy7dQeipB1NRMdmzArT6QyRB0Ut6V07riGg/
	 Xd7RdiE3wAJb01HWAi2lWfRYYoBwCWFxJUevbRiougpV3gP5v7+NuH4F1ZSZrGkJ9XX2C
	 HtA3ZWbu35gWIx59nme1tTOsX+lxo43yughOnlSqe8R2k8yPJlempTb6NbT9zFIvYy/2A
	 pqrVZrJHzQbyv63Z20dguiV3ptsBfnYZtMXoBXIwKS7HRQf16oI0ukAMZ3OQfzIif9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087488;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fl84nBq7TrjaZtosvJTT4MOHa6hcCKzBEhaF+hAoDLY=;
	b=y6lavFVRLF8wm9O19BILdzi94lHMfWG8uV0SApFpjEoAH05HrlhljmBt9pzg1i8SYVyM
	 xQBBrz2hUdp7q2YLzWXOLTyTWXXTWuTLo+IhC7tHZc4scjEetvGwLFV99XvAa291bYi0k
	 yaZcIN/v4at2glRxy1U2bvKM+zcnaVpjbYRraeVASpVPuDYF9W+xFzt4l8cdbL8sV391e
	 ABOUFzDacsbkSOdbMQSe+2mhFi2863fr6S3Qe6hCUPf6n9D/uAHM3GEsKBV8QYi6nMdAf
	 SxnoIZrO0bA3ToYU8zXw3F5nZX5ikPke4ydZhQRRqcigpg66aCEEqMBPn8X5r0jhVZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5M63yhP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432F8606A329;
	Sat, 12 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5M63yhP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087488;
	b=WcPGNQdY94StyGE13d5BDip+MW2CqmD9/nYLRubAtOxOZ2xs3RJ644BgVXOHBird+wub
	 idB8+iyMSx5zPoIiYTk0UkWnU1dmVjmaSrepA690MVZzX+l9v3iJgDf4Mj6YJd+QTMBoK
	 1NX+IxyAocWgE5XwTz8P51PkYP9tkjgvR84nQGshljpZBI3mUZC1+NVvF3ch24wP6xwaG
	 XX0m8HiYI4bFKaGd9xJNCEoJ5t7Vvnx32iOaV5DJmSiVr7hh0Jt2EPHybJBZBq/hbA3Nm
	 XKKxaI+wD174w8aIEy6yexGTcFmj41KiRij4VWRmmHnyA2bTl+TckkPAHBViae7PfZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fl84nBq7TrjaZtosvJTT4MOHa6hcCKzBEhaF+hAoDLY=;
	b=HVM0hAlIuTYyYHSqqlhZwB70w7NBd0wGrvvMpMfxfs4AszrZhqNlBOFve6NsI+S3Enr1
	 Vs19T/6KSm3EIHTCosL1ghn3cx6BQdcr93Ig/nIH8xufXq6ya5HjS+4gOQBbaaeLDjRp9
	 r4+Ipq67feKddSV14h2dOYHKcniN7zxEzIdNBUkW2MkLWBnjPlgiJhYaYdaHpeXPHl7NZ
	 sPhS4O6d2msKWIH2NCxjn4/5EOKQNjyYPzftwocrly+aOzLfVP47eowS9mOkubDRfHAyG
	 SUUqKNvB98Qlkjo8qiSAHLxGzlsG2DX22IfnIvlSCHLVLhnVwHegeXnOyMmvbiv7Fog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A7BE1F01564;
	Sat, 12 Dec 2026 14:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087488;
	bh=Fl84nBq7TrjaZtosvJTT4MOHa6hcCKzBEhaF+hAoDLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O5M63yhPnPafIuOLEmCMWH/5yekUDPLnPlph5sjbv3a5nA4pF+gh/dLFP8lHKcMuQ
	 LUO3Q54aDJvR2STeQHmYGmx/yPyzPDXTnQeflRojzZLWPto9DYA2tXGUPJ0RPgFj2g
	 Z5utMK0hfdQUM/3G3gZuXe2qZYRFDhoZVoK4eGuTW+R4FTZnhQDI2A5OL6yzEZoTSC
	 Urk6VcBmcmL3jFxWwexyg/EmVc9jPqhEcDG6ggrVrbB+BcVpBYFQb3G+tY82LahSNJ
	 kEhyBUgpOoRubX8V1My3tnMlX5D9zO6PIVOrGs4BjcaAe/B7ncPfsQsSACdb5w7rIN
	 3lYGiY7fBwiGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A50E52F30;
	Sat, 12 Dec 2026 14:58:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 17:58:05 +0300
Subject: [PATCH net-next v15 1/3] dt-bindings: net: Add Cortina CS7542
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
Message-Id: <20261212-b4-cs7542-ethernet-v15-1-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087484; l=5386;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=dvDIeTBp42c9RW9QoQiW6nZNxyDyZb097Ms9xPimZAA=;
 b=SDGjZGVi/v/Yf7Gf23OOFMwgUkmL/faZ6307d6nSqqdguwBbAUzbZ86ggrAZXHAIj3LIYhTF/
 YTHmYf6WbnhCX2Y7MtjLLDKWIiG3y9jTNfF6ph/iNHPHNpXYskY07jt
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
reset line.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-ethernet.yaml      | 162 +++++++++++++++++++++
 1 file changed, 162 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
new file mode 100644
index 000000000000..6389f8bd5ca5
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
@@ -0,0 +1,162 @@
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
+    items:
+      - description: GMAC0 CPU receive queue interrupt
+      - description: GMAC1 CPU receive queue interrupt
+      - description: GMAC2 CPU receive queue interrupt
+
+  interrupt-names:
+    items:
+      - const: eth0
+      - const: eth1
+      - const: eth2
+
+  resets:
+    items:
+      - description: Network interface reset.
+      - description: Forwarding engine reset.
+      - description: Traffic manager reset.
+      - description: Scheduler reset.
+      - description: Queue manager reset.
+      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.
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
+    description: Global control syscon for network drive strength and status.
+
+patternProperties:
+  "^ethernet-port@[0-2]$":
+    type: object
+    $ref: ethernet-controller.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        maxItems: 1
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
+                     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "eth0", "eth1", "eth2";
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
+            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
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


