Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341176;
	b=S9qk3yWuAAxTSw9a5x95iaC1LkswnGP4EB6vhFhEQ3ubW/+6gVqxcOsQrNU/LViIQIu4
	 wFoQmsUffmJI9XqpotHIm65NJj1GfNgdIAdIID4v+unptHspcVqC3zuLJsgv8QC0buyWU
	 Ar9L1JhV6Mn+6aA0kFTLnQxaP/TxWt6nJFNRF4D0rElvASg13kpkaUwDRR+zHgiAnKCQV
	 0/rkT25f7Hlt8Apk8pdTXk962AT/3ljFDFAWlG9P/tvwT5tbvuO3K6fiEA8qGgf5qZRus
	 iqLH0Mq7FcS+Z7xXnt4IHmlrqDODVDAcB57nFnS+8BJlEmVo5Vc7kbhd7sG7939R2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5Us6Z/zLDb76CR/1GX3K97VzlvSCXdCuZqF7lvm1wAA=;
	b=1fvPECO691b3iNCZ9x4W/W63OFyWS4Gys5nm4B6N6DfU4psaoCCSx3F8pVgGlMB1O4qS
	 u4AkzL3JDEHoNPFkZsmGLopSQ1QFQ1WrR6UwGUX+F5ts1QH6e8PW0a4Xfrd4ZtVbXdgkU
	 eIu8f5hNhTtTQflL3bMEcVLmM4SeSNphhtQP4juqbaUR912qUUUfpV43Ta16L31Zx1rOD
	 hUEzAM0Lemxnhrl4ozvlSdWlhpl5MKWR1a4wWl0Fei2SKHRxYMlBDMja2Y87LEIfKAjFG
	 a0c26in/HHh4bVlOxjf58hyhdv8QvlCu9req3RQUleh+bWAJ312/+s4IECZsGQLLafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOHK+bdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA75606A324;
	Tue, 15 Dec 2026 13:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOHK+bdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB5D1F00936;
	Tue, 15 Dec 2026 13:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341176;
	bh=5Us6Z/zLDb76CR/1GX3K97VzlvSCXdCuZqF7lvm1wAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gOHK+bdTcDOaDZ4q9ruM27Lt9aBHFZ0GmmvsKzHKTSGDhmOrIGx/nCVByCD44sb6a
	 QWQkyo57hS9SBRy1TbxmYLjZgvp4z4EofH1EP/0biNzJp70Jn4pe7mwNlWr/o3KIdi
	 Ur3Up4AHIlGl+75nPzhYIbQ5yIJ6fLZJpMDcPEkSdo5YZ0uqVrdWOCKxMKZT/nLsLN
	 UtdKWHlkWhZdyAnN8Cq8grdEWGxp94GZ/qeKlZpSX4/z8/Jd6TUZQd63zOkVE5y+CR
	 ss38PyhZUQuiuBidpUNRd1dScwS80GVKGwppmD0aIy3CU3xvnVABPRATGiK5va7BNf
	 PV2Vr7jN6ynbQ==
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
	richard.genoud@bootlin.com
Subject: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
Date: Tue, 15 Dec 2026 21:05:40 +0800
Message-ID: <20261215130541.17085-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215130541.17085-1-jszhang@kernel.org>
References: <20261215130541.17085-1-jszhang@kernel.org>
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
---
 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 134 ++++++++++++++++++
 2 files changed, 135 insertions(+)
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
index 000000000000..8c21139f9c10
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
@@ -0,0 +1,134 @@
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
+          MAC CSR clock and reference for PHY-interface clock generation.
+          The CSR and MDC logic use the undivided clock. SL2610 divides
+          this clock by two only in the RGMII/RMII clock path. In RGMII
+          mode, the DWMAC IP automatically selects the transmit clock rate
+          according to its speed selection bits. This clock must run at
+          250 MHz for RGMII or 100 MHz for RMII.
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

