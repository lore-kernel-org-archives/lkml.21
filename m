Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570149;
	b=OtQ/4mpVDX67B6ZriMwqROonfeLgyB1px3B4/3uDMPBpKkDFgbyHVXjkctDboncw5skA
	 kNnPcp7v0XLQu4ak2vvLGSwckgb6WSujPffjhBTiXQPjbpjiD3lveToN0KyeNPbWL2gRL
	 iKZy3fO3m2CKH8zbzoUTaj4l5H9hogy0E8s6mxoWlyBFuCDLUyroU3/WkuWxO6aY6PITF
	 Jn9jkEuOcgJW4ig4+DH2xuyZSJJOAGbJ4ZAhQrdtZXv6s6sg83OCB5Y79m6MT1euQHJX3
	 /ET/3/533DZHeJjNJRo8AUx/n15YG67cEtExnVsBnS6xwrOG2u3yIeVa+PAw8uAqN0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	b=CnTifc36AQkeEPv8SSNjrD5iqiD9PhGzFL8b00TtaS3eE0vrn4uPH3LpmpQM9IQkdPxx
	 zWAwBcJTXV7vZ7eKTyJ5jNZr1oCTvjvL59hEh5qlDEBcWQmrmI9bxOSpveZc9+ibCvOll
	 1hlbx91VhcjqYCU/fTHTBOo/MzFMDW5oUbngTGd8JYnyOpB18rAH3PmQliXkteyIee+hJ
	 Uvu7BzslpFK5NFdo2bt15sAzOUkwbyFD5hVZZLFiBYvue0ASidZ4oLewOSSyF1pVr01ku
	 7yXvxkhFUf6938CLuIk6BelYd9eqCC/rjzd/QF9zTk2aPN1E7/NWGrWocoIDA38LgKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRniXiJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441FF606A321;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRniXiJK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796570148;
	b=xXrf12WyiOtGYCdSAMJ5K+nZoSRuVcu/Ihc0KTYtqHPhFUYTmWop3mLD3WujXONNDdnB
	 M/oixM3S1j86tzcb3ASd3DvHuHz+e9HIDgamQk+gCQJbVB7TFALKuoamNO8ElvBGhsxDG
	 ylEk5dD8zeWkAM31ZxfADgFiQHP6oaxfjOwSUOPCVCzn4+Zc51pdk3/q0aQi5y0DfqdDG
	 2krB8rP4MpDXUZNAzUlpHZtQBaUs2lXQP0d4ICxuzotMu8sZH1kmWDsv44rZ89ScwGjEz
	 eu1qOkxdihoJn+te7SfoyOI55zEpe2+mUqS5Fl3yeFeP0hfcHtzKnORLAh5XkYuF7Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796570148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	b=H7ri94J3T8/8rNuN97GJPsm4ymp1gv9xASWEFPq9zhwj+UJJ2hEn3YiG/AoX6YGzeNfx
	 FrteDqmFLw8R27k8/vpf2e8+1dewlrEZM047bEjZPJRqhWBA1gbdISgMFBkQlPQ8OG99h
	 lda1uKfZlUBdx6RY9QYJpoA8U6xOrp2n1EkiReyQS1bFrSeLVo4OWv6gy9L83f0Tes40F
	 szJlrS5pzRRtp/P55zbOaNz/i7JusIm+Y9ngD4fVCzO1olI6XRxeDS2HliS2lyuxSmXLD
	 F1nZ9CCsR3+SNTdNDUxqCXEhVd6c+Fs+WEOVksaXO/2MvNGuBfxq4/H1FHFnn/VeY9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2141D1F0093B;
	Sun,  6 Dec 2026 15:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796570148;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iRniXiJK2EPHpP4eA/09pQAE8Bgw3df/R4phbJmkSDeQlrjAcK2g1kXatNDsPxaWe
	 Bur7N5yI8OcJClEjTg+JmhdLlU9SLreXrNohB4nQmMs1B7kMK9KlnhkshRJJjNE50N
	 LU+Oq8nT93xnSkCXCIV+DYMhnU3u4b7bM7m40w9iC1QPt9Ir4f11p6hkYN5kPZvAH5
	 mffp4k540xsZyYDG/22uA5zmM4ArA2PpXvBR7oxovycxdao0auvZIYd4/XpDfshFJY
	 TJ37/dBx80u9kxbg6URXBL0KXX6CMCYgtNeKxoKlUXD6ZJhRT119V2ne8zmNCn8Z03
	 cTrezHhQsDk6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2369507C6;
	Sun,  6 Dec 2026 15:15:47 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:15:34 +0300
Subject: [PATCH net-next v10 1/3] dt-bindings: net: Add Cortina CS7542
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
Message-Id: <20261206-b4-cs7542-ethernet-v10-1-d78a9c49c6e9@gmail.com>
References: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
In-Reply-To: <20261206-b4-cs7542-ethernet-v10-0-d78a9c49c6e9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796570144; l=5945;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=yJpboUqCukwTMRNjM+9EUZFGgLe2Bww+0uIVevU0Kyg=;
 b=+QowkFvtQP9fV34y2Q1jkD+QknNTiNybaNohtbB0E9zs25hVFOWq909BwvS1maaQvaC/1+5jU
 OnsfN65DUWZD0kFhxwsnIUee1vK+xjWRl85CCTJjVuEdmBXB/uDFFtF
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the CS7542 network engine register windows, interrupts, GMACs
and reserved queue-manager memory. Require exclusive ownership of the
seven NI/FE/TM/SCH/QM/DMA/NI-XRAM reset controls from the global provider.
The shared DMA line includes both LSO and SSP. Use rgmii-id for the
example switch peer which inserts RX and TX clock delays.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/net/cortina,cs7542-ethernet.yaml      | 162 +++++++++++++++++++++
 1 file changed, 162 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
new file mode 100644
index 000000000..c5ba9b30e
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
+  CPU XRAM interface and packet DMA. The CPU datapath uses the DMA-LSO TX
+  queue and QM-managed RX buffers. The complete DMA-LSO/SSP register block
+  and the combined reset domain must be exclusively owned by this device;
+  a separate SSP DMA consumer cannot operate concurrently. A NAND controller
+  using PIO does not consume that DMA block.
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
+  cortina,global-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Global control syscon for network drive strength and status.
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
+    description: |
+      Reserved no-map DDR region used by the packet queue manager. Initial
+      support uses the upper 64 MiB of the 512 MiB DDR layout at 0x1c000000.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^ethernet-port@[0-2]$":
+    type: object
+    $ref: ethernet-controller.yaml#
+    unevaluatedProperties: false
+    properties:
+      reg:
+        maxItems: 1
+      phy-mode:
+        enum: [rgmii, rgmii-id, rgmii-rxid, rgmii-txid]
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
+  - cortina,global-syscon
+  - resets
+  - reset-names
+  - memory-region
+  - "#address-cells"
+  - "#size-cells"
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
+        cortina,global-syscon = <&global>;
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
+
+        ethernet-port@1 {
+            reg = <1>;
+            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
+            phy-mode = "rgmii-id";
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };

-- 
2.53.0


