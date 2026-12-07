Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670293;
	b=t3kw4UGAPL04Cwlly5AYQzAoLtWrh05zUHWhlUDi+8cwEUHyoa19s+D9KTju2zc7gSrF
	 zl2i4BRrGdkeDAEjlGgiyn1aBGAu0ek+v0KiLlBUUFqwDDwROos8Mc2y/cDA/D4GARj9b
	 bO5UXZsOT2wIP1Mw3M2myKDSA4PL+bkjQppbe6bp4DmM+/i6F8128d6MBzbrSQv3d5ZeF
	 9GImibO0bWKRCNuF33D6DLnDbFrOFQtn/VfbE0mrbcz3HC7VrTg9cBZgfPualv2gLO8YM
	 nP14HUdeMXY9HIbV3jtJeFBhmD86MI+RPyUpGmrkhUdo7ABokkoAio7UgRT1MlLCUTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ekeN1/CxxE5m+1IaMmB19K4WQss1DITQYp+9/R+YmyA=;
	b=v0EjydTWBt4kw/1cgMm5pW85uVu4ODzpFCcXqiMWFHwY9+Nroo28E/fA8ccmf9EVrNn6
	 HCVVlxo0zmHeQ4ZvvwK19Wc3vlLSH4/xkeyb5K/CbysUY7F4eCNavVkMVptUUkD6T2P6S
	 sulWwE8t3/hR2EjKhVlU2nihO0Xc41UqpKgPYYZKOtuRA8ZWv8SCWZVpJjijAAoBuRJkR
	 9kQf28NtdObZtfOVgrHELnEJK0hBiXwn484oZtbvNjO9WKKtwCBt/C9TL5FAnPZFxxIaF
	 cUYV5u74I/TqQD+8deC8SMUgG70iGh2B5lpdCyeTYUAROtI4UR+DpNLVifzrFarWHqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxsaFPij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5D8606A335;
	Mon,  7 Dec 2026 19:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxsaFPij
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796670292;
	b=m0OGu/TV2eFh5OLtINcM2YkePsZzPCxzst2elkNNo3m15l6HVdzNX9KI67wYplE9dde8
	 qpzu9nw/bRkCx/USD+PlUVi7nwhdb1lOcwxm2pxxdut8vzpRetukO9o5/8cnzG1C7+SoH
	 xE+Gq4aqyRAXpO7ubJSs6FXodlbovRyiPZNdBvdMKwyTJNJS+4hKRkEDK4HX90KtjSkTS
	 BX/0XYawdQUODEG15TX23O4Xm9Ji26jtNy/nEktRh1EFDTg483d4QJ8XqhpdSJEfnObdL
	 oMLB+U1lkJpK8iKTPLIcADOvcw+2W3GyMr3iU72udzwdvO4OH1BQGKd65rk9H0L+P6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ekeN1/CxxE5m+1IaMmB19K4WQss1DITQYp+9/R+YmyA=;
	b=dHG7VKORvT6v2ySrbRtES1rmjOEHvGAIIQhQF7yHF2jb/GV+XJmYVP6VrdI/OIBzBlGk
	 i9e+BI42DDlriZLyp4o0Oc+hd5h/aBq3Al6OuVDtJxuQWy/D4xXI8OjcjSOHbQ7WfS8Qu
	 F5RfTkgGp9ih8rBIBcK7kIR/sX18COC0+D+B7mMLpexIjsMZHmoohqdHJkhqUU5Q6BhsL
	 DUKHXenasndZl9eFuN0FG/qio/9Xo4fCYhSWIgBngXlm9xNd1QJM0rpWu2j6AVR2Xoxue
	 ZzzdoCdNIkg+aiwCFS3mhoDCS5eoLAwdadjNWirnlW9l0WHfT42Cj8bFiPkWHa1K/OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F8BE1F00A11;
	Mon,  7 Dec 2026 19:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670292;
	bh=ekeN1/CxxE5m+1IaMmB19K4WQss1DITQYp+9/R+YmyA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TxsaFPijsXCJ7o9uTzXjUEsMbLTXUAmXqjy27VvrwghrbzvNtV4xD/qVu+yRU3y0T
	 xoJFWpDXS3kYEEpJ2DBL8vrgiyImloLnKdOhbm2EAweYUNywAWTonEwPj3GWY9Wi4U
	 W7zRY+O5CAtgaNTmL1QPwoMRlMDJN7Xu7e4P9IkB+1hWMSymdyZoBwhz+IOSSiSFDt
	 rIJRPuowtwaF702zVhbnfw1ZEvVOPsm8dbSEiGbRNaV+rGWn4U6U4fLiGlQykPFujl
	 Mp7dLR1PnnaggN8qE0fxYsWRAqhvlnypVhCxv8Tro2eY+NIuKNYP1/idweu+DAypO4
	 4axrhb+w/yfPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 809FC50EA0;
	Mon,  7 Dec 2026 19:04:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:04:50 +0300
Subject: [PATCH net-next v11 1/3] dt-bindings: net: Add Cortina CS7542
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
Message-Id: <20261207-b4-cs7542-ethernet-v11-1-caef8eda49a3@gmail.com>
References: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
In-Reply-To: <20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796670290; l=5951;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=/xcfgFnegJa2sVj605MP6dZ+AGl0Uu01I2Cojdx1Cag=;
 b=UCVU2ADUZMT3OX9AY0Y4RCgRl1UPq5ZZm41GfPRSIreCDWXsCUXy83OCakSSFLkvvpLJYJ6/e
 jQzH3fzB676BUbQ8mesZox3zZHaGvoE6kv0WUDbAaPyTYNhSSS4QhGt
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
index 000000000000..c5ba9b30e215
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


