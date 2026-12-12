Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797098496;
	b=Fs4a0rfadHPh66oG1bpNLQNxUYrlrVZF59I4Mr/3dUSjjfu36I3J9lmBe5NMkC/s4mLs
	 nC7NgWQbh6rvyp+omGJhPQ0fJ+gjNq6wENbrchyMCP1hXP9oz50trBu2DXAVog/2dCm1z
	 pkcYnkLmwMGZ7HcpC3+iG75pnUw+Lciu/SVh8HFu1xD1MKMvZqZz54CId7D+zatV0FpAd
	 aNEiaYRGpGokTyXxmKI38BI6ON90aFcp95ujUOINNKZ192CPlDRgGhID6IyHqzq1+qKKA
	 Kc89tvmtqjdfovuBsQpNKb3wRMzjBrZyNMxFF9d/W34lk8Uxdy0uKSfygmr2GB4nDtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4WdNMCJbQWQczQ8tpcCiPIrpqPIVmaG+54yuGdAAAic=;
	b=fSqdSqibiGB4sdTCr83IzzQt40sg6XHJu1/EfNjb7+goN36A38U6xiPx115IM9aj2PlO
	 qf4i40SEcgNZi5apXR5KSVWBjYPtIWfgRmxB5ZgmB/oBQSLbQYxBy5PCYPHXpU8FFsxWD
	 Gw6tQq/WNONKDK8r+HmM4JDosVhKksmFfr4Svz55PVdlbC+K+nyp8Y/87yOFvpOKg7bN2
	 e/CV+u3WW4jRwnHG8rUfIhITPquji7/BON5jCdi4SWU08yVRZ2EbMrDtkQrZV0fH4ktQX
	 6q640jp3VC0SKINpurbpCTd6YZvbcInYm2cCOAbWMkf5Jbn/3XgNPlEBQaKqHckrE9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NhnEx/2K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7039606A334;
	Sat, 12 Dec 2026 18:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhnEx/2K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797098496;
	b=rL6HJUoi1znAP6OvdDUeG8UIkKhILUj2lbHXecAhR3NL5nw+B3sjHidUOrbunF6C2f2w
	 cGQ1vTVLCwO0pzVVIqDDecU01d04ugKseWVaZnK7RBT+OVUh2+xgR3mXIzR/1Gv5NdNWt
	 wuDrLXhwEaOZrH+ZIy7vRu5s7qIxycuKWGUQfa5e+Hz1rf4PEWqM5Z9YF3xMJBqkABsAg
	 R7LJ1Rf78eA/Ch0PFV5TAgCOwHPyJGNcSgBfFNzjCdhJZ64Gz7wn2nOKB4f4fP6UhCETk
	 JkQJnDpkITMLmsDrOHqBHoOBGa5ABVm95ypz6raRvbapOa+mPta8SdLVJr5szkPnKJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797098496;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4WdNMCJbQWQczQ8tpcCiPIrpqPIVmaG+54yuGdAAAic=;
	b=lLkmrNrnI3WqdXMhXylbL33AZn5q7llzLtaV+Uuc7/DIu+WC4AxiWBBJa7nzfdZTOh5T
	 sDKakD192HEDD292cnLJsJnT11cx3XDFbsN8xpvMWO3B2wtfoJrVpuCGiOtdQN4juA6IF
	 O2+Y4UqAYC7TQ67vqVhQMJFw0XzF+LGhp15aZPWSOYEIZgZoqVxb3a2RsmR8cL4eTmlrZ
	 xiCuuExK4yMLfXQDkJgxAKMIBgMZ+Ic61Pd6BnEuTkba+Cf+XOn2IrlpletqQ5raBPYDE
	 7lahQdOKE88iksYya93CavU4IyGior8Vs7pzvmPWmq45z8LbT5lhK1cmY0hBvGih8RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E10B1F00936;
	Sat, 12 Dec 2026 18:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797098496;
	bh=4WdNMCJbQWQczQ8tpcCiPIrpqPIVmaG+54yuGdAAAic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NhnEx/2KW+LULrcydITr9S4VLSPajj12LZKSVGg30dbjCaZNm0G3GKUKObtDLYWGO
	 /RPoc9Hnj7kZVgfcxAPTKgnX3CcQQi0E/1voEOLJKgu8qpiKZUvmCnysEIXhDRshou
	 dpKPrVHLo75q9+VyJ2RQuRLa0F0ITVb9R3H8hPoVKMcrMZGzFQzhWov2cRX3M/8mkD
	 Q5yxc4nV4HGOKrB0DHhF4gjNmm2O78QPxtVUvZxKQFNhEvP1qnmOLejs0cvB8TqD0q
	 iJbiILBLASF06WyfusjhlwJTxVYmjW9QFuHD7Ry4STMYU9L4DVUGLxsrvvTaCYpbgX
	 cuCPZqS+7juLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF98952FD6;
	Sat, 12 Dec 2026 18:01:34 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 10:01:20 -0800
Subject: [PATCH 1/3] dt-bindings: apple: Add S5L8940X (A5) and iPhone 4S
 device bindings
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
Message-Id: <20261212-b4-n94ap-dts-v1-1-77da2825c743@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-77da2825c743@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-77da2825c743@gmail.com>
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797098486; l=16104;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=6GM7Uy4m85Q0A5jIB8NN8FFhhPdj0YT+r32rPcd1Crc=;
 b=s0SfpzzVHUpAVoeGbNicH8f42pdpMZCvUlmRgEwh43ZBKcUSvn79yZGarr1NJPQzxH6Gayepl
 iSVjxlnfOxnDTi+f/yBRUD46as7xc2kBV7C6iUlf/oPAJ8LK68uiSbL
X-Developer-Key: i=shashwath.manjunath@gmail.com; a=ed25519;
 pk=OqQm/YEIYLuONoRtwHHf3VSE6Jg4wn21ww0OWzg6Wgg=
X-Endpoint-Received: by B4 Relay for shashwath.manjunath@gmail.com/20261212
 with auth_id=1852
X-Original-From: Shashwath <shashwath.manjunath@gmail.com>
Reply-To: shashwath.manjunath@gmail.com
Content-Transfer-Encoding: 7bit

From: Shashwath <shashwath.manjunath@gmail.com>

Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>
---
 .../devicetree/bindings/arm/apple,s5l8940x.yaml    | 23 +++++++++
 .../clock/apple,s5l8940x-pmgr-clk-gate.yaml        | 20 ++++++++
 .../bindings/display/apple,s5l8940x-clcd.yaml      | 20 ++++++++
 .../bindings/gpu/apple,s5l8940x-sgx.yaml           | 20 ++++++++
 .../bindings/i2c/apple,s5l8940x-i2c.yaml           | 20 ++++++++
 .../input/touchscreen/apple,z2-multitouch.yaml     | 20 ++++++++
 .../bindings/interrupt-controller/apple,aic1.yaml  | 57 ++++++++++++++++++++++
 .../devicetree/bindings/mfd/apple,pmu-d1881.yaml   | 22 +++++++++
 .../bindings/mtd/apple,s5l8940x-fmi.yaml           | 20 ++++++++
 .../bindings/phy/apple,s5l8940x-otgphy.yaml        | 20 ++++++++
 .../bindings/pinctrl/apple,s5l8940x-gpio.yaml      | 20 ++++++++
 .../power/supply/apple,s5l8940x-hdq-battery.yaml   | 20 ++++++++
 .../devicetree/bindings/serial/apple,s5l-uart.yaml | 21 ++++++++
 .../bindings/soc/apple/apple,s5l8940x-pmgr.yaml    | 20 ++++++++
 .../bindings/spi/apple,s5l8940x-spi.yaml           | 20 ++++++++
 .../bindings/timer/apple,s5l8940x-wdt-timer.yaml   | 20 ++++++++
 .../bindings/usb/apple,s5l8940x-dwc2.yaml          | 20 ++++++++
 .../bindings/usb/apple,s5l8940x-ehci.yaml          | 20 ++++++++
 18 files changed, 403 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml b/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
new file mode 100644
index 000000000..6ed26ef39
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml
@@ -0,0 +1,23 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/apple,s5l8940x.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X (A5) SoC and Boards
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,n94ap
+      - apple,s5l8940x
+      - apple,arm
+      - apple,pmgr-core
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml
new file mode 100644
index 000000000..fdec88ee8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/apple,s5l8940x-pmgr-clk-gate.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/apple,s5l8940x-pmgr-clk-gate.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X PMGR Clock Gate
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-pmgr-clk-gate
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml b/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml
new file mode 100644
index 000000000..3e3a801f0
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/apple,s5l8940x-clcd.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/apple,s5l8940x-clcd.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X CLCD Display Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-clcd
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml b/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml
new file mode 100644
index 000000000..c7c51d54f
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpu/apple,s5l8940x-sgx.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpu/apple,s5l8940x-sgx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X PowerVR SGX543MP2 GPU
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-sgx
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml b/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml
new file mode 100644
index 000000000..bc7f6c10c
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/apple,s5l8940x-i2c.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/apple,s5l8940x-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X I2C Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-i2c
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml b/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml
new file mode 100644
index 000000000..60c49abd2
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitouch.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/apple,z2-multitouch.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Z2 Multitouch Digitizer
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,z2-multitouch
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
new file mode 100644
index 000000000..e31081de6
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Interrupt Controller revision 1 (apple,aic1)
+
+description: |
+  The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
+  (Apple A4 through A6X). Found at 0x3f200000 on S5L894x.
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    const: apple,aic1
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+    description: Single cell is the hardware IRQ index.
+
+  apple,main-cpus:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of CPU targets wired to the controller.
+
+  "#address-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - "#interrupt-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        aic: interrupt-controller@f200000 {
+            compatible = "apple,aic1";
+            reg = <0xf200000 0x10000>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+            apple,main-cpus = <2>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml b/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
new file mode 100644
index 000000000..1933a8a88
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/apple,pmu-d1881.yaml
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/apple,pmu-d1881.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Dialog D1881 PMU
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,pmu-d1881
+      - apple,pmu-d1881-charger
+      - apple,pmu-pwrsw
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml b/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml
new file mode 100644
index 000000000..dc2493f16
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/apple,s5l8940x-fmi.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/apple,s5l8940x-fmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X H2FMI NAND Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-fmi
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml b/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml
new file mode 100644
index 000000000..887d27aed
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/apple,s5l8940x-otgphy.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/apple,s5l8940x-otgphy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X USB OTG PHY
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-otgphy
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
new file mode 100644
index 000000000..8a98c00cf
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/apple,s5l8940x-gpio.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/apple,s5l8940x-gpio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X GPIO Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-gpio
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml b/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml
new file mode 100644
index 000000000..7bdca540e
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/apple,s5l8940x-hdq-battery.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/apple,s5l8940x-hdq-battery.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X HDQ Battery Gas Gauge
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-hdq-battery
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
new file mode 100644
index 000000000..12b8e9f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/apple,s5l-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L UART Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-uart
+      - apple,s5l-uart
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml
new file mode 100644
index 000000000..d6e021a7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/apple/apple,s5l8940x-pmgr.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/apple/apple,s5l8940x-pmgr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X Power Management Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-pmgr
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml b/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml
new file mode 100644
index 000000000..0691cd46a
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/apple,s5l8940x-spi.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/apple,s5l8940x-spi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X SPI Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-spi
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml b/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml
new file mode 100644
index 000000000..f6350f870
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/apple,s5l8940x-wdt-timer.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/apple,s5l8940x-wdt-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X Watchdog Timer
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-wdt-timer
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
new file mode 100644
index 000000000..a1531975c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-dwc2.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/apple,s5l8940x-dwc2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X DWC2 USB OTG Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-dwc2
+
+required:
+  - compatible
+
+additionalProperties: true
diff --git a/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
new file mode 100644
index 000000000..171c109e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/apple,s5l8940x-ehci.yaml
@@ -0,0 +1,20 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/apple,s5l8940x-ehci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple S5L8940X EHCI/HSIC Controller
+
+maintainers:
+  - Shashwath <shashwath.manjunath@gmail.com>
+
+properties:
+  compatible:
+    enum:
+      - apple,s5l8940x-ehci
+
+required:
+  - compatible
+
+additionalProperties: true

-- 
Git-157)


