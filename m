Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797096065;
	b=lbykjrfN6Ck2JDevu2T2e5N0p0Bfi0kzi+3+8zEEqdexr7ak6MrUwkoWgo2vBTY2l4xx
	 Jj9r9LyKuxx6SVVq7IW4pPtuBiEvZqnNpPaz0NvJ1CQ/iJ3RugmOE9WMtn0jF5FlZR8bT
	 y+dVIb2oVe/txMuGwDf9KM2vwVk07MaGN3aAPyfx7SWCJ+oK7MN0wveKjGwSltPiFWgux
	 5BPJZGY4SjBZJ3iFGNyJBb1hWYUDMXE2r/GrfRJwS3QIlowaMClTZy53HDLVjI9JdGmVF
	 UKxCstt/rXX4U6Ozq6D0oOc0YhN51Jr/ddJMYK4gHvJlDL3y6oxQKD+SnMgXtrVLqpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=Vqq3uj57pI5m1linYilvl4PJhC9FvIkCAycYHDi/6pBpqqh8Kabm08OMyUsstdU1oX1K
	 PJy4ugwdxrjcLs+rsA0kgNcPMfQoMVc/6PKqk2MMSuMUVWuRe83H9Ep6KS2tO1SHiM6Ge
	 inW6/O48dkjorOmBcqESCOOwrh+rrE56WItV0/Al6lDixtSn4o5O5Sm17MV5H9ojd8Ctk
	 5gwpCorn4J21CqNSA17bFY1VDyT5t8SYCop72Vra/RDZItS+HmlHaddgsdMid+L0z4of7
	 7AUfguPpodZei5tfG+dMFiz7YO3lHqteZTDsw0nexTxD09OQSQUnQAj5We5wZVj9boQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwciOz82;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248A3606A32D;
	Sat, 12 Dec 2026 17:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwciOz82
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797096064;
	b=PlNdAWp0BcFBB5xVqGg5H7DD8OOwNp/JtS6L6mZpu9RDQSDuGbH7u/en7BpMLKO9dppm
	 vK1EiqBbXRM8/kofuH46DiDaqkRdlWBpJsvPZM7VH4wyoR9ErGX/zcFbusMhs4GzKjdfR
	 McWQz1I1E9p3OoTmBTGtzXGj1nA6YnKyuX6ggJCc5Xc7QF8FzX8WlG847SgunQxmbSDrC
	 eMp+0Sr7gy6rodBKsNsoJzhJSxsiglXQ23jVYEE27ZLLzykQGQ0XKcNETJ9AcFHOFMkL1
	 swOOXVcIPVvBB47KUgAwSPxqCWJn7rUtuPjykX8XEeGnarA/6xxO5GjggQoNcnKzCQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797096064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	b=rGU+iG5uYakMATP1kVsVwXuoMUmbBMVi8OSP014VGkfPfRvdahhqm87Cq9/kIzgefSHB
	 81uqPWom24rRGvFVOu+6jrhGYg1ajn5J/X70zOVDmugGKLaF8I1zTlbxeEO3YI4V5c3S4
	 jicby2BkOzsKaorpg3/dAfR8EwWmbJRLscOOWmbv/+02/dno01btPV2RiozcXq+zhEkT0
	 VAPmSCn/uk2Befk7/rklMDy87KFauf8F74iUxDmPryQi1k8UwQNpVJY0/yF7X7j5lhWNR
	 9ALrLd6lcUiHs9qPyWKftJBpExHx359D/c3evQZIGNVp8mABrkfcKm66GEOHNsev9CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C139A1F01564;
	Sat, 12 Dec 2026 17:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096064;
	bh=XhZ79SM4w5DrLotA+TsdHk+gkEAvz73SmQNOtqS9zbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YwciOz82PvEe9M7LLhRF+SC9tjZGRiqVLyUvR+K+3/9MhoYKPnogYciKIlhsMuWu/
	 NzfOVrLcfJJnNoo1ufu9vloJTl56ID/ov72DzSgejRr5bXo33tGjWkGv54Wo8OmyA9
	 IB+uh/ozLaJF24BX+WhGRbKAe91fuw4Ex0e8D3A11AvFzGGPBHFA4dSR1tXZQt2mh+
	 S+bA1SDJHaebG/NrYfLSaS8FP5K4OdX1FC2axm0eSFP8ra1hX4h6BMuZJosNUr8JGM
	 AMmfefxo+h2ynx6bHM+XX0e49uxZ0jI+tBWriaHfNt8qWaRxpPiqO0++Nb+rN+/OB1
	 TON7vb7lJRCag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E4DD52FBF;
	Sat, 12 Dec 2026 17:21:03 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:20:29 -0800
Subject: [PATCH 2/6] dt-bindings: interrupt-controller: Add Apple AIC1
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
Message-Id: <20261212-b4-n94ap-dts-v1-2-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
To: robh@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797096036; l=2628;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=4c+Vt81AGpSgDmnWJ7nUBFKgAOoMD2AkVvVcsu3ZEyM=;
 b=xsGZUupkEVc1DA6xMAvNFXcZbCAzapQvegNd7WTTlZuulEKGpbbRhj92fIWDZ+fGJXmZpSZUQ
 933KgvxjLhWCoJbxerVj3iLE/azdnT6mLfp86GdljFuMqqSZB640arT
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


