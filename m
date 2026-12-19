Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708024;
	b=O2bf8ex8uFaAJfOZUhiT93hD+B6srIdeLSsPtTppO6bY8SrVuvv3QSpahY0euzDkrVUm
	 1rS+ADTyLddkomndPwld4yNmlbPY6GZ7GfoTIVSJY2NFXHwiQIK0NqokPLCf5pwlrO+qF
	 ePdE65VM6I0b/io3mY8lHp2SpsggntPw6QfbWtujzkGMU6Ek96cfeM9oSaJHC+xHSTKlQ
	 fI7+oHpGeje1l8PVSm4TzDJ9SgTJ5/P1d52TbDFuGEO8zXon5MMn2Pey5K6navLNTBEcG
	 8jma3FPZ6fugAV+2wi3y/wVdQulSN2SnnHuV/0PULFlWQgt0Xucsq5JrZUhxj4vY6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708024;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=MoGrSTui+pKbH3Vfk11c1RLT1x/SZneV/tYHbsSn7cI=;
	b=eeOwsiqPgF835RRsBlpcllU+X4HvSuL68P6HgJK7tMJYgl34TU5vcx8ixGI3InJg7+0w
	 34lb7Slyj56ijuebYI3Q11YQetcw96bZBLDqDlJwiVqSEwbQtZe1YIcJsaUXkyTtOaev+
	 y8jLdUPYlxGZ5VXvMuM8z2DtrXrexpCSw8yOl5mvEhBz4xRhx0A2G2xT5JUqnMFpKNMJ0
	 68n0wi27jg80WGDXH5IERrZo7S4thpOI0QWHT5/3BGzb8t9O8I+66PmBpl4WoTZ8tAmqi
	 mj6ZV3IOcUuKtlVtWgZ8LJXFakF82qU8CoNuYSaaydP0YGMiSw7+R02CcO3aPmg9jaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ByMDCi75;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B2606A687;
	Sat, 19 Dec 2026 19:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1B2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ByMDCi75
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jsDr36JFQzKp0c;
	Sat, 19 Dec 2026 20:20:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797708019;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MoGrSTui+pKbH3Vfk11c1RLT1x/SZneV/tYHbsSn7cI=;
	b=ByMDCi75pvERwYZvTi8O3iatQLPeanfCMKJ9oe7UztXUOwdob7BMHsPtFr0cC5zJfu3yv0
	DdxbdZ0VBxvib8l3NkzJK92GgeKybSV7RiFb6/i4IJoj2fRVC9/Ld4+PsWkytp6rzExlv6
	gD3nJmbBo88DTVBxRvMz22RUFZSVWRLMJ5F6S9fetrkJpnPIyxrzEaZRcS+f5G5sBmMez9
	iqJ1E8zHpk2U8jsSnZENjlnjFTuZKktto4Vl0PzNtIRSBj4+OhBEc7yswpcOIy9FhFi609
	ExngtAitR0lra3jE+z5OdKvHhNUYYhnP2Ojib4xzIF1E8XSc6g6QWk6pWMSdzA==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-phy@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v6 1/3] dt-bindings: phy: Document Renesas Multi-Protocol PHY driver for R-Car X5H
Date: Sat, 19 Dec 2026 20:19:26 +0100
Message-ID: <20261219192003.84129-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
References: <20261219192003.84129-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 39605462303885c0ac7
X-MBO-RS-META: 36geyxcb7etnfeaxusksw87rth565nq7

Document Renesas Multi-Protocol PHY present in R-Car X5H (R8A78000) SoC.
This is a multiplexing PHY block with inputs from five IPs, and outputs
to four separate IO blocks. The five inputs are two PCIe4, two USB 3.2,
and Ethernet PCS, each connected into the PHY with up to 4 times 2 lanes.
The inputs can be multiplexed to the four IO blocks as needed.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hai Pham <hai.pham.ud@renesas.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Phong Hoang <phong.hoang.wz@renesas.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Tam Nguyen <tam.nguyen.xa@renesas.com>
Cc: Thanh Quan <thanh.quan.xn@renesas.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Vinh Nguyen <vinh.nguyen.xz@renesas.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-renesas-soc@vger.kernel.org
---
V2: - Clarify clocks, power-domains, resets, which part of the PHY they control
    - Drop no longer necessary renesas,num-lanes, the lane count for the PHY
      purposes could be inferred from the PHY mode
    - Increase #phy-cells to 2, to discern lanes in ethernet mode
V3: - Reorder phy-cells below reg
    - Add description: to phy-cells
    - Switch renesas,phy-type to uint32-matrix, document and constraint its fields
    - Expand renesas,external-ref-clock description and add constraints
    - Expand renesas,output-repeat-ref-clock description and add constraints
V4: - Rename and reorder power domains and resets
    - Describe two clock, the module stop is now handled via power domains
    - Update example to match hardware
V5: - Write Ethernet in caps in commit message
    - Replace USB with USB3
V6: No change
---
 .../bindings/phy/renesas,rcar-gen5-mpphy.yaml | 150 ++++++++++++++++++
 1 file changed, 150 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml

diff --git a/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
new file mode 100644
index 0000000000000..ad4a930b98420
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/renesas,rcar-gen5-mpphy.yaml
@@ -0,0 +1,150 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/renesas,rcar-gen5-mpphy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Renesas R-Car Generation 5 Multi-Protocol PHY
+
+maintainers:
+  - Marek Vasut <marek.vasut+renesas@mailbox.org>
+  - Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
+
+properties:
+  compatible:
+    items:
+      - const: renesas,r8a78000-mpphy   # R-Car X5H MPPHY
+      - const: renesas,rcar-gen5-mpphy  # R-Car Gen5 MPPHY
+
+  reg:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 2
+    description:
+      The first cell is the PHY ID within the MP-PHY, the second cell is the lane
+      within the PHY (applicable only to Ethernet).
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: USB suspend clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: usbssp
+
+  power-domains:
+    items:
+      - description: MPPHY common part power domain
+      - description: PHY0 power domain
+      - description: PHY1 power domain
+      - description: PHY2 power domain
+      - description: PHY3 power domain
+
+  power-domain-names:
+    items:
+      - const: core
+      - const: mpphy0
+      - const: mpphy1
+      - const: mpphy2
+      - const: mpphy3
+
+  resets:
+    items:
+      - description: MPPHY common part module reset
+      - description: PHY0 reset, and if Ethernet mode also XPCS 0-1 reset
+      - description: PHY1 reset, and if Ethernet mode also XPCS 2-3 reset
+      - description: PHY2 reset, and if Ethernet mode also XPCS 4-5 reset
+      - description: PHY3 reset, and if Ethernet mode also XPCS 6-7 reset
+
+  reset-names:
+    items:
+      - const: core
+      - const: mpphy0
+      - const: mpphy1
+      - const: mpphy2
+      - const: mpphy3
+
+  renesas,phy-type:
+    description: PHY multiplexing configuration for each PHY within the MP-PHY.
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    minItems: 4
+    maxItems: 4
+    items:
+      items:
+        - description: PHY mode (PCIe, USB3, Ethernet)
+          enum: [2, 4, 7]
+        - description: PHY mode index (PCIe 0 or 1, USB3 0 or 1, Ethernet 0..3)
+          minimum: 0
+          maximum: 3
+
+  renesas,external-ref-clock:
+    description: |
+      PHY external reference clock select for each PHY within the MP-PHY.
+      In case PHYn clock input is supplied from external pad, set position
+      n to 1. In case PHYn clock input is supplied from repeated PHY(n+1)
+      clock inside the MP-PHY, set position n to 0.
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 4
+    maxItems: 4
+    items:
+      enum: [0, 1]
+
+  renesas,output-repeat-ref-clock:
+    description: |
+      PHY repeat reference clock select for each PHY within the MP-PHY.
+      In case PHYn clock input is tied to ground, and PHYn clock should
+      be supplied from repeated PHY(n+1) clock inside the MP-PHY, then
+      set position (n+1) to 1 make PHY(n+1) repeat clock toward PHYn
+      inside the MP-PHY.
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 4
+    maxItems: 4
+    items:
+      enum: [0, 1]
+
+required:
+  - compatible
+  - reg
+  - '#phy-cells'
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+  - renesas,phy-type
+  - renesas,external-ref-clock
+  - renesas,output-repeat-ref-clock
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/renesas,r8a78000-cpg.h>
+    #include <dt-bindings/power/renesas,r8a78000-mdlc.h>
+    #include <dt-bindings/phy/phy.h>
+
+    phy@c9a00000 {
+        compatible = "renesas,r8a78000-mpphy", "renesas,rcar-gen5-mpphy";
+        reg = <0xc9a00000 0x100000>;
+        #phy-cells = <2>;
+
+        clocks = <&cpg R8A78000_CPG_S0D8_HSCN_PCI4>,
+                 <&cpg R8A78000_CPG_USBSSPCLK_HSCN_PCI4>;
+        clock-names = "bus", "usbssp";
+        power-domains = <&mdlc_hscn R8A78000_MDLC_PD_APL 0x68>,
+                        <&mdlc_hscn 3 0x64>, <&mdlc_hscn 4 0x65>,
+                        <&mdlc_hscn 5 0x66>, <&mdlc_hscn 6 0x67>;
+        power-domain-names = "core", "mpphy0", "mpphy1", "mpphy2", "mpphy3";
+        resets = <&mdlc_hscn 0x68>, <&mdlc_hscn 0x64>, <&mdlc_hscn 0x65>,
+                 <&mdlc_hscn 0x66>, <&mdlc_hscn 0x67>;
+        reset-names = "core", "mpphy0", "mpphy1", "mpphy2", "mpphy3";
+
+        renesas,phy-type = <PHY_TYPE_PCIE 0>, <PHY_TYPE_PCIE 0>,
+                           <PHY_TYPE_XPCS 2>, <PHY_TYPE_USB3 1>;
+        renesas,external-ref-clock = <1 1 1 1>;
+        renesas,output-repeat-ref-clock = <0 0 0 0>;
+    };
-- 
2.53.0

