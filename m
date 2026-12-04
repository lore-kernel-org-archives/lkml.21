Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356680;
	b=ddvXQVDM+JyFZw7Y8Z6My0u5QNqZIx6Jgfipn4lPkDV92VXkiTES/Q2nq75GVn6+MsJ3
	 z/XhJe7RKMieTYH5NT4KSJQzTvfiznvXoh2kyELUhylruF22QQ35CsSra1iFqwUNrmb1m
	 ufSOOu+f+OPQo1XYneVmLJdwJXMFuhiMYbfn/oO3xagIj1LotvR2SdS5H+fnIOn6fsp6P
	 X6weEL9gqSiYjCZp84iXGyJNPYS0ecaVjA1zX4yoH+KM+9yf2Dc0qAOKaRIQtw/rRoTgs
	 xXuL77XW5IRgD2l5Oqkf0w+wemZqEUyAxkhY5STkL3xEb9Fi3Qez2EFEKHWMV2tjGEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356680;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	b=ncscM+kI51kr6QpQQx2FD/93lZ3T2bHSF57lvPYFiP3n2d+73tfSP3YLs0Lbsi8wN32H
	 4nCAxqTOSA8p+Un/2VoT7SqU/9a9J31c9qQ3oDBMbNfD67QbVC3nzn6mc2CyCNB65phPV
	 FWzqxXG5jsseWZCKv+gpGpmyktXitMb4K/ThvcCob8nJwphGhK+HvWXfzuJvOSI6Nxmj3
	 xuIyprCr/DNJZyG16pjpfVOfvPAPMIjlQfhehgvjfuZ+14FUkMbTD5ctCtGus8dRS4e8D
	 65QYWWVjA07vh/08V7QlTpFB7dYpE0zVGaq1jWFT2hyC/23+Y3XM0fEYLan250YjIrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsFRDIUz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1CB606A32D;
	Fri,  4 Dec 2026 03:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsFRDIUz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796356680;
	b=W3lckU4L6502wxF02zYpl7RG7g3ifqUEL241d0TEpUkEoewlu2ItCx3Dd4gf7N17T2uL
	 g4PgDy+P+NwmKIX5ST3xvQBZojxPDYo4/V40I53mihGIWyJjcF30pa8jYvfLNHOo6LWX6
	 O8x1OOSJWAyZqtAXEGGEP/9farLl+7UtDtAsyzIi68eWL+v0bLL4O7VBi5hv3pRDmKK8S
	 s53bi8uZpumT5IU+bft1Fn+8f3T8MqLpXyRDzoe8ZGJP5j+vedtz+v2YsZUcGrCm8gtRW
	 llLFbM2n/iN5BcrABHJauvMs88VNYLnTLtlWdFEsS4tN+056hHQtZs7cm8kGv+EAC/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796356680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	b=aCV9JuUzZFBI+P3kmYQHFsOmbv1HQSagY2GM12BcjLFTw6FtbqW9P3datFZ6sehgmMcf
	 j25+f0+Y9nXL3NVQBV/fntLnZgd4XgsAbP69BTho3ZQVdjMK6k31HGjzKZn0rGbm9Y4at
	 wX6UZlL6RQfSHnfWHh0SiMB4dPfUFZodLYinj7vRd7PDYpmXtOc4bxUl/u9IZZojRAvpH
	 DRkN0BsPSTOwIqAxLlSOk5Rpuywo8JrvkhsNOK6LSH7i9gj+zgjhWBzVdvF7kIasF2NQK
	 AnukVYaqw+D7B5KPvQF8ThQQNuIOx0ZnwDM9CrbO89scNVLRzchhRE0K5cZP/Fkqnzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD5C71F00937;
	Fri,  4 Dec 2026 03:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356680;
	bh=iXfDYngTGXjnE/ulMrg88nhzUWlVAJD9XplBbEeQzzs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EsFRDIUzeaQ8W/OckmHMmz3eNi5Oobj9RRNi1YxsEQGtPWVIcEyAUbEl9pJK+axlP
	 W+6PCLYK5gsO+zoLt9dqfiPKYYX50dS3nRdLM+ifrznXgXQ8Q7Q275e5SA9d5pjh64
	 Zar04odvjcER1sZ0emD09OqH1z1SVgD4CDn5Qt2eX3e1hJWuf6vzdUA3dAI7+S04C3
	 6oaurlfoPOK7R7euA2DxXLr1rL3peoibK2wzosPwANrkeytdKdqrx461FXYHtvky8C
	 h0b+3XpaJWk/NDsOXmZLZNTn+zPN3EeCGKX/yLn/ejnyEc32JSFak7JpwdU+UyJrjw
	 Yaj11ETsAhIFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A7064D8E8;
	Fri,  4 Dec 2026 03:57:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:57:57 +0300
Subject: [PATCH net-next v8 1/3] dt-bindings: net: Add Cortina CS7542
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
Message-Id: <20261204-b4-cs7542-ethernet-v8-1-4b625ce9fe82@gmail.com>
References: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
In-Reply-To: <20261204-b4-cs7542-ethernet-v8-0-4b625ce9fe82@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796356676; l=5945;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=yJpboUqCukwTMRNjM+9EUZFGgLe2Bww+0uIVevU0Kyg=;
 b=JLpa/Ec1HeMlzVxnPKnol35tW/F9YkpZBQgvPaSRkv6IC9pIhQMRStpgBUopHnyU+BRYVbE7D
 weLSCpvpp/WA1kOgIES8lJJ5ACdvn5f0dNKKYx92kszglc/RkxSymHY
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


