Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864496;
	b=RbAMJ3b57G/DEW7PliBZlk5iL7hMRdNMlhLZmiNGEHUYmkBvBXLj+oGVZqeeWZEJAudO
	 Mi1+HvjHdtsDqswJBt0x1J1twEK7iijW8joBsH2SlO/WS8Yhz88Xy0f1C1yVyh+g4eGEM
	 Pe7YDV33oqGFoiTE57iEc03cyMTgWZD/+bT6i8Mxr9l+Qy19ba9hWt+j9SoUQQBkUcRqJ
	 fV/MRcwg/e9IPWyYGwnhDd5d84B3F+bMe6qTAlIoI2ilVBwOuHFAf06j+otJe3tHzjtaF
	 vYFViIBWHJu4BPYmjAuGFuuzob5jmApnzsJEQ0tPMMCB8uqcrjxzz4e12KRWDwgomeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mNWp2Ucg38kuKHwJImZfxnWlKf9ey1mLYYh5LwG8AUA=;
	b=OL85LzMNkqFXMDBQ/gmTPbeKovg11vw5BhJhyfdJkSO0aayjkwQVM3i4w0vW2lXSXPv4
	 xCrofnpc9rn2mEBfpgTT0tEG0R09L3CuO/gWTGqXGlzemnvqhTrwNfYJcmocbuYcseX1u
	 tgcbDuFXtdoMHctMsDcjeoPlT+mqGjVG/cGlryXYVU+P3SR4vdwcDYTFm2XpHUUmq5XRX
	 BZcBxdzeY9xAO6ywP8fjIh0t4AQZcTFYbp6AYiIfaImhz+vZwpdw9qoMRFEyLNXpt0lr6
	 U8yMleuJnOZPC7AkBO41yiz5FuBkutqIaIGzt2VPo7Bks4YeNVDzz4ZBbs37lpdfo2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H4/b6iyc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A80606A325;
	Thu, 10 Dec 2026 01:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4/b6iyc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63DF1F0092B;
	Thu, 10 Dec 2026 01:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864496;
	bh=mNWp2Ucg38kuKHwJImZfxnWlKf9ey1mLYYh5LwG8AUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H4/b6iycxHQATGF0k4Q79wdqWYViwRCTvDTBVIoBlkHHWXk0CqSfcwcEGR4K7Cpm7
	 ptdpeEs6wjAz/oLvPzZ6sJNPNoW8IR7yBp7sszzHbVCIV4umS+iaiuqqZOleo4tluy
	 nT92nm7hQUKt+cuzBG0hP56PadH9PhWmJvacl54SaA/qwlSafS3Jojg6QZzn2mEdE8
	 B2WMNBk8w2fj9OAGAn2wvKrDF0lkBfr2r84RB+7TQM8Z0o4x4LwB/AchXPU+6IofG4
	 IQWpePIfFAsWgXVoSK2XpZiwBP9vmqCg10Wyle0ng9BueqN1tjf66aUzqeuZ/hu88r
	 f+qJL/7kFTMTA==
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
Subject: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
Date: Thu, 10 Dec 2026 08:41:04 +0800
Message-ID: <20261210004105.7311-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210004105.7311-1-jszhang@kernel.org>
References: <20261210004105.7311-1-jszhang@kernel.org>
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

Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
interface mode and the routing of the shared MDC/MDIO signals are
controlled through system-controller registers.

Add the compatible to the common DWMAC schema and show a PHY connected
to MAC1's MDIO bus in the example.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++++
 2 files changed, 129 insertions(+)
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
index 000000000000..1d81f4934b7e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
@@ -0,0 +1,128 @@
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
+      - const: snps,dwmac-5.20
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: MAC clock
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
+        compatible = "syna,sl2610-dwmac", "snps,dwmac-5.20";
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

