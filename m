Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994761;
	b=J9CNwJb4b85c9OofriLiYlYMj7b8inaqqRjPfWvrGjj8xAaA1UMbTudy0p9KoQoCAbZv
	 1kj8SX9lkeStoJUNt4OhSYTEgYKi+fkFzT5QKbsZtDRltdlx6u/JFAvbx0Xs/T7iY1OU/
	 ciL5Y7YhwWb2y11mPX9ovFWx6C1cLcjXzKhRciqvZziWFb9WG/6tEf/yH6OeC+vObHBhH
	 ASI2ZXlud/0NHaKJNfJHhaRveCTPaDRPnkY1Yy6RtOb//Ga0eeww9YqcEIFhUib1AAM9G
	 Yyu8UNcVeTVVuXzbU7KbYIFB5N7LdLlOBhoHesdzNheObXP26PeaJpFID7fj2DyX8wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CqJshLaVcCb7KeU1jvsxF4govdqIMoE0TBjg5Or+g+g=;
	b=S5/ljnWEhHT6N0TlZGc2ba9fnmq7g8K/aNdb7v1UIoOFu30vpc7LVecRllG3g3VmiJhZ
	 Eu5NqJ06NCKA8UUTQvQidLh7PM7QkQQwMcF/63Qjg+IN8ONhkz69s/aQZr97kTVsW+7in
	 lBh14K8zQwgmBRbhV1c0ioNX8mW8FLH6Jg2onueuOu3sSGHUYQhXbXtgKuA+In07YF/Ys
	 gkY8B2FeYVFTNSBGV234Wa4chhjvtU3wYN9nqjgSk9r4sc3UvkI4ydFHgc/f2NCiPgGoN
	 tdZh6vhVc+QbntB3Pxips9dXi7qMll73TZOVR0Ji5J11GZHpSdxp7NpA5DntJEKfG5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIPAJPa3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2263606A33A;
	Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIPAJPa3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994761;
	b=sJdtnqOi+vvkVT27aeOLPIJkeZp2LPulixt3cBwWTzDU5RjuLufC2MKzJvbsoBAV/UBd
	 qoJlONftczm7HZ1VF3+OGgcRhEvCiyyXgF1tCHJlmUAZVPhk4tx3Rj13Z4u6Vzo7uFZrS
	 G9BBB8bLw+1CQl7hhsAXJ2vRaGju/1VMJBqXmiPEA1urSfWCDcOfMVUkDMfe50p3uqQz8
	 +UehUrceI4fcDytc/Ccah1WQj60ql9omFzzka1UVmTjZjoAm5F9b+8DTSfeoHrNO23bkP
	 ACgeXM611WRLQCr04l6H9ziMu9FJU0Mk0bmy29aT6cayqIJcM6sH5wXsJEo6an/s7BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CqJshLaVcCb7KeU1jvsxF4govdqIMoE0TBjg5Or+g+g=;
	b=EYQe/P7hmYHhd2qmJSqpEu61NDzYlUJFNiir/PpKFdAROw3TH9jSb8hFpGvmyhsj0Mcq
	 cfUJc4sAMdTf0lJ2N7VlvHSzHJFo6HGLeJDUL3T245bl2G99RfbYfqj/skCZr61D4NElq
	 d/zrqkzS5uMwhsdRb2D7hlGIhnZy0dQ5A0VP+KlRfU4oivwH/h2Kefp6hgJMEOae6OuYd
	 vQkZKE8cPmE7QUU88TgB+Yk8m5LVjhkhc/gvr14sHsYu9qzERmYNu8L7EW/a+U/AeScfF
	 dKpLQg0RLrku1csIrop3Urc/u6Wj12e6IaUODoufdWUQkK7uLHbexkIqL2sODtF56RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2FB21F00A07;
	Fri, 11 Dec 2026 13:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994761;
	bh=CqJshLaVcCb7KeU1jvsxF4govdqIMoE0TBjg5Or+g+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MIPAJPa3fzZVf2dlPWeNl5e1NkmiiSOmdzMohkwY2sVqSZjGDyr8e3ISqRv5Xe9pq
	 MRTb9VDWLbMekk78d85VBM8Hez4XlqGK/SHAlQ5lEoOuUbg7ZXVWv7qeFNPD4dkp93
	 s5wxR5j0aO0nXWOKqeoPu4So/J+u29hj7yiAJbokH9cxdwhth0iW/rZHsN6H3w62n9
	 UtYT49b3NSqG8guRMTk60oVmgZ+U6gsNYcYap7BhN6Rnf2jyCIIiaKDntSL8TKR+Zs
	 X4A9+xT3W7KeVvqvpJ5mpfsqOacDy/cd6usCB6K44LpUhoxK4rWzKX7RzSt9mbZDrQ
	 XX04VxhKRPjZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70B4752810;
	Fri, 11 Dec 2026 13:12:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:12:38 +0300
Subject: [PATCH net-next v14 1/3] dt-bindings: net: Add Cortina CS7542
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
Message-Id: <20261211-b4-cs7542-ethernet-v14-1-2952383cd640@gmail.com>
References: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
In-Reply-To: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994758; l=5568;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=t8FBoeK0p1Spfnj2ApiHhLFovBOVb8Q6YW8HkRXm4eE=;
 b=NWc1ki7E+YghaOCmsZOE1uDxQw+UMeceONZn7zz3MNsis6ZehmqySWtmusHdrc72Y872K5Nt8
 KxAF00gAyecDMggDuKAXdNUFRFTPYGeF3VJAyAf4Cbp8Eh/jqhHWx2v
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

The reset IDs in the example are defined by the Cortina CS7542
global-controls series v7.
Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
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


