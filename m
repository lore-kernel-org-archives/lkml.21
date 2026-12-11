Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002413;
	b=jSWfnus/2JXbVaRhrgLB+RjA6B3+IixGUVMPqxrt8EbfCl5aSZ87QhKcALFoKGRUzpRv
	 5GGMEaNM/ynVz5ka0IviDS8KP4lHlXvvPO1I5pEeU1bdawu1rozjRcfhnGWJpMN59rvTx
	 FifsMtgFWGQvOeK8QQfia4AuiVsfgJuwmjUwrFapbitXJx3tHC5tMjdnYMg22jTJK3bae
	 kGlsYzbaSC+5488sIc8FWW4MHODfvHZEFhowf5zzyYgPEJYLQmBOJe7H61/AdQK2nZz7c
	 XPeWfXoW5K+a3Q5fAY+kgjP1EuF+7tOSi0bembyTE4roNi/RuysfC6IECgJg8SkBU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N7llOUenDCmwywX8bG1WET/RnmQJN+qPmgNUJg//Nhs=;
	b=fiavl0G6eQ8LCnm7rCISkBWGAvku1dHrPm3+KV2MXvpb7frcdXEwidXJvpYJ9jJHzS50
	 bw7P+DE97sy4KJ+03hcPxaXva4a359hQW8QZSLbq82rRPPfMwLCPJua1VJl78M45twjZM
	 GDbvZggawiyaFjniG1cwsTKtJ8kzZbx3tGlqRyd+rl70Qc9TWL7O7CPQYfbKgvq4Sfw8T
	 RgtzYpFOdB/tWAbHnInP0iV/+PnTjes+WNEFpxPwcJhFaa9KkKDoOSTmmKwh1uWOtWAWV
	 mmvN6Qqg8VU9tt2f7OowMJGJy2eJNaoJtzEV+6wuhBfrGA2Iibt5G1mh9ec1YSgi81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqmnQUPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED661606A31D;
	Fri, 11 Dec 2026 15:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqmnQUPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C941F01562;
	Fri, 11 Dec 2026 15:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002412;
	bh=N7llOUenDCmwywX8bG1WET/RnmQJN+qPmgNUJg//Nhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PqmnQUPbYrQ3SWR35M4LocCaTVzkGr6xmvvrP6y9XHC5nc6I6HyF9Aol9abMBZAKO
	 wcpV8GDb5KEknS49dWcLmfUa8D31x2XHdoaWqADKB7i/JoBwrCkKUg2MCJMXg1IQDl
	 EqqK1agdg1wtb9QEUqY0feCEEGM2q+Oy/ektYOqDIbwsRnCZITBW3bGyMdxUQ05rHI
	 ABZgaSu2d8NOh7D84RQwA/k+Ay8B6bLuYSrMSuDtg1jNkYihfWHsRZYMd5xT50dSc4
	 v2Kl/0I/VL8x8cP1KJ0osxzvaZ6DWWYWaCtPX2JEMN43jeZcEdTo2Oxwn7hNro6NIF
	 Ot39n+spa9pbA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH net-next v7 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
Date: Fri, 11 Dec 2026 22:59:39 +0800
Message-ID: <20261211145940.9010-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211145940.9010-1-jszhang@kernel.org>
References: <20261211145940.9010-1-jszhang@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the Synaptics SL2610 integration of DWMAC 5.40a. The PHY
interface mode and the routing of the shared MDC/MDIO signals are
controlled through system-controller registers.

Add the compatible to the common DWMAC schema and show a PHY connected
to MAC1's MDIO bus in the example.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 133 ++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..619c389d8838 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -120,6 +120,7 @@ properties:
         - sophgo,sg2044-dwmac
         - starfive,jh7100-dwmac
         - starfive,jh7110-dwmac
+        - syna,sl2610-dwmac
         - tesla,fsd-ethqos
         - thead,th1520-gmac
         - ultrarisc,dp1000-gmac
diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
new file mode 100644
index 000000000000..42e8bf4463d1
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
@@ -0,0 +1,133 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/syna,sl2610-dwmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Synaptics SL2610 DesignWare Ethernet MAC
+
+maintainers:
+  - Jisheng Zhang <jszhang@kernel.org>
+
+description:
+  The system controller configures the Ethernet PHY interface mode and
+  selects which Ethernet controller drives the shared MDC/MDIO signals.
+  The Ethernet controllers share one external MDC/MDIO interface. Only
+  one controller may contain an enabled MDIO child node, describing all
+  devices on the shared bus. Other controllers reference those devices
+  through phy-handle and omit or disable their MDIO child nodes.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: syna,sl2610-dwmac
+  required:
+    - compatible
+
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: syna,sl2610-dwmac
+      - const: snps,dwmac-5.40a
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description:
+          MAC reference clock, divided by two by the SL2610 clock logic
+          before reaching the MAC. In RGMII mode, the DWMAC IP automatically
+          selects the transmit clock rate according to its speed selection
+          bits. The reference clock must run at 250 MHz for RGMII or
+          100 MHz for RMII.
+      - description: Peripheral register interface clock
+      - description: PTP reference clock
+
+  clock-names:
+    items:
+      - const: stmmaceth
+      - const: pclk
+      - const: ptp_ref
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-names:
+    const: macirq
+
+  resets:
+    maxItems: 1
+
+  reset-names:
+    const: stmmaceth
+
+  power-domains:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rmii
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+
+  syna,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: Phandle to the SL2610 system controller.
+          - description: Offset of the Ethernet interface control register.
+            enum: [0xa18, 0xa3c]
+    description:
+      Phandle and register offset used to configure the Ethernet PHY
+      interface mode. The offset also identifies the Ethernet controller,
+      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
+      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
+      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.
+
+required:
+  - compatible
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - phy-mode
+  - syna,syscon
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    ethernet@f7a06000 {
+        compatible = "syna,sl2610-dwmac", "snps,dwmac-5.40a";
+        reg = <0xf7a06000 0x2000>;
+        clocks = <&clk 13>, <&clk 45>, <&clk 15>;
+        clock-names = "stmmaceth", "pclk", "ptp_ref";
+        interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "macirq";
+        resets = <&rst 6>;
+        reset-names = "stmmaceth";
+        phy-mode = "rgmii-id";
+        phy-handle = <&phy1>;
+        syna,syscon = <&chip 0xa3c>;
+
+        mdio {
+            compatible = "snps,dwmac-mdio";
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            phy1: ethernet-phy@2 {
+                reg = <2>;
+            };
+        };
+    };
+...
-- 
2.55.0

