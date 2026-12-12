Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058459;
	b=Bd3r0S7D3kcscalNTH3FJcZu/Wy5izUCy2hWDH1fN60apQZ1NN7Hps16nWLf0kqcxpNa
	 Y/+IT9mAxaLyBQkjAG5D8uBe5xk1XlKJKL8CLULr3mAtvSgV2o3HaCo3TA035nyzGDO5P
	 YbkUtFWZ5NnicZGsvc9sKR0JZaAwZzEcvlZ0j6znmuWlsNuWLKLrx2BdcFaaDwb5bPiGa
	 94IKkXYW0HDvW8ZaOU2LcU/FSRTapxTTeJULuSD/F3zZfAz4NQVbvpPejijAGwyt6S4Rw
	 FFKWm5evQxDjaeXX36bZeq0FXAMOeWKifxeaRzK3y4ThZkPyDgDekFFX8FBojiarFDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058459;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=mj7aDU4nQHGfyYtovEV+9id8uTxvYmJudeXVXX9WF7ZRZjBWyMOss/xRkfVT2oRbhVKE
	 LAZf47UCpY692DZCooXq0b1Dqo24rOaWxH1jszAVNAmOY//FAxiEZkMog5+IPlT6qApXK
	 AEHfsvImHqkXdiovMochVNm0pqoz7niqTNXmcnUQj7G4uzCmXEp7f8BuR9TfHHXlG86BV
	 czqG9vEYE24qUo9bkIgtrq7qDLV4cr1l+C9bGAoG+qWlF+yQXWv8jWd8drsXjhBAGDLhQ
	 hcx+eq/7OGamnYK59CO0j8CnWbxvis9AYVi/KftlxZITDfyf4+hYxRdUAEns6ObL0tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnSgflne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6794606A32C;
	Sat, 12 Dec 2026 06:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnSgflne
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797058459;
	b=NHz8nujH1tqlcUT5z86REhtkeulLD8v8o95U7PIrRtDE0S2durbtl7haJ01LCVGcGUxW
	 tIaGmtz+dAHL33OfBfuB9EeecFdm3aE+5EdEgHwXQTmbKCeboUYNCGS7RVxuUA4CnTD2b
	 xQoWaJf9ggyJ3paYNm1iRuKlVGGr++hDw1XZJDjd1Z89xcy/B4NzkDby3ZTzCH9VwjN2R
	 SxizNr3CHG+T+08kx+fJnn2BEJSHhE3GMsO8D7+cyU9CrgHzBc28oFbIGvbmpbbWPHmI7
	 NcwStqiYZ0NXAL3qtMdOeLG1+M1PbqGLdPLKm6odUaOxMefu60Qx7L450rwioYOr8Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058459;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=fKstmLKAEr/okFbw9lyaH3Nes9WPz7MKQAelZz2oVElhKfe2hOq4xqJQiYX/eKYtKugA
	 qvJ8fWO0b8jrhSvlAMKKq9Dl7BaFp7XyqMrCvkTyXhk/Yn9XJ+5ogFo8gdgIRwkl42kw7
	 w5qyK20C+E/TfNes79mQqbB/vIhvxN0x/Sof93LZZgLvNpMGWWY4SfusrUOHuI7gxL5Lu
	 VAhpaYe/e20UUvSrQJ9epFjYTZ2CD1S0eNZChZlWzqtKmcZeIlRiXvCVMTeXUuChIecMw
	 hmbKA0SjfhoPe2GtwdgwtH3cg5xGaM6CPKKgVaOKj5O16FgYIgTfBJACB2P/uIunQSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C6631F01564;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058459;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZnSgflneTZHTrzuoUJovl/BRgWQR83QE+WFspJNipAM5gbogDLAhcE//3wcAAyGl9
	 Zd2xJGjDKsQKZPpO+Y1x+LCCc/bXEOpaLpYZjt4K5eyOX1oOZdA6zeBNJzAUDZn1x0
	 et0BPweugP54B0bwNQk8yqrrsky6km3eGy2pgtomPQ4kEre1oonsHvhFZkVOkEnR11
	 fuilylWz3ot9MmhI4btC/gtLATpguGwLYf9f67Xz1lvUQswPsCCqiVwO+2WOPqE25b
	 j0l3EIoRQGbcRff72CKy63nl3XTzUJ5Dz/loSD2+ZrnOThpndE78E3Cb/sc9L496EV
	 JQJPiuVcxaGaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2927452D02;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:53:26 -0800
Subject: [PATCH 2/5] dt-bindings: interrupt-controller: Add Apple AIC1
 binding and Makefile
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
Message-Id: <20261211-b4-n94ap-dts-v1-2-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
In-Reply-To: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797058453; l=2628;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=4c+Vt81AGpSgDmnWJ7nUBFKgAOoMD2AkVvVcsu3ZEyM=;
 b=XjiuA7+KTH2i1ZF6p5AMa0tIw039VM/ONp+BqM5Ogfl+vjPEU+eINgC1fiEENd92ejlVyTH4N
 At1TPPYS5dtAOjDkGnXmC7JKvNhkMrmeFKOd8oOhCeksRaLSikwWAcU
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
 .../bindings/interrupt-controller/apple,aic1.yaml  | 67 ++++++++++++++++++++++
 arch/arm/boot/dts/apple/Makefile                   |  1 +
 2 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
new file mode 100644
index 000000000..12bd136f9
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple Interrupt Controller revision 1 (aic,1)
+
+description: |
+  The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
+  (Apple A4 through A6X).  Found at 0x3f200000 on S5L894x (iPad mini 1 /
+  P105AP).
+
+  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
+  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
+  HW type=1.  Do not clock-gate PMGR id 0x4D while AIC must remain live.
+
+maintainers:
+  - Apple S5L Linux port <noreply@localhost>
+
+properties:
+  compatible:
+    oneOf:
+      - const: aic,1
+      - items:
+          - const: apple,aic1
+          - const: aic,1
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
+  use-ldrex:
+    type: boolean
+    description: Present in Apple ADT; driver may use LDREX/STREX for masks.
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
+            compatible = "aic,1";
+            reg = <0xf200000 0x10000>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+            apple,main-cpus = <2>;
+        };
+    };
diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/Makefile
new file mode 100644
index 000000000..39958e03c
--- /dev/null
+++ b/arch/arm/boot/dts/apple/Makefile
@@ -0,0 +1 @@
+dtb-$(CONFIG_ARCH_APPLE_S5L) += s5l8940x-iphone4s.dtb

-- 
Git-157)


