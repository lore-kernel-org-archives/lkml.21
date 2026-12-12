Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797096065;
	b=rGawcmSbUYy7ZEfJrRloIUx2CTXNUyulXPIXRHpB0CFWsCVHCfxSgMZnC5xFw59k2Dk/
	 bsBHt5RwD7hq5o3U479Kqg97VMxemJBdl2aoReOzntAIXHkS2lSRsRnjdGTCZS/I3VYlF
	 h/K9c7G/p8lbRsWLXmrJ7K3Cbx50OZzOtC78E8Gk4YpQCzmijRqoES5l21u1rG/0XUthb
	 MnOO3FbRlRcwiot7mQbhzCdR9xFKNCWCA+mlhPoW4wVmpPj+O5KZtpzXPJkKJOvU7GeFl
	 GS9HXNvK5M+KvMICDinAEmrjBUBDF200HbCP3mF4N5Zod6n3zoWMTLl7BgxeZG/CVTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	b=V/8L2l1pVFM7v67BarMLsF/QyO2sPvs0SDS6x3xIB9E5LYzCmOetxehGg6cVwajt2w+w
	 apogc89H627nAiIy3Q8FBApEr1mNsHGWLui9AdgUK9ZS0Zw0p/BJoQ28JTKHhoCJ2+n04
	 MAsOptwWlrKEvzK6wMJ71Sj51INSg6bwkvxy/CVged/3OX4vKQWXaQybJwvXWC1yuSQ54
	 Mz++1kFnMo7FHY3CVkxB1o2kRu/96kel4Bg5q/UTXr3KV5v9wiOfRmrVfVe5fRdvdUV+C
	 3R39SqzRZtuK8tMzW56kUMZfHizg4Lo34B2Mq+dyLN0ZAXUX06xpdapT/F7FtpaI7iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdRGqNVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445C606A33B;
	Sat, 12 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdRGqNVh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797096065;
	b=CNDj01GQGaE+qnZXrCTDD4bhaUKa4tRxo4mmijsj9aZGNxiOX3smogqMu+SC8cw7Cbg6
	 GJPAcoXe1a5xmQ9z0I6EIWBzsJlD7ND/urdF0nrLHNO8knxoHQU3t5kkwcFCPLX1PsQLc
	 YASQEMX+U+OIgZipOt3bbSdWPJo+JkLv55gR7S7N+7Wcduwr6AX11fq1qW8ADzffynS+S
	 ebyFLTAHZjrGjSXI6eKq4dqPIj6K8QpegIDy5Tvsi+oFDBbyuLmmdNfW/udirPjpVvobV
	 j21XanFkQHCZa+B0XzhfTAVSvKoUSl7U+TK8Srv+34AgfGUJt5/PROcFjjnUUJGorIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797096065;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	b=bi/nKAYW8VsZgvJiJcYndV8Wt8G9FESwUYqcoifIdvxdzpWJMoXdmzxS0zTtxupt7iHd
	 YDEzrCUSKBb4/8GrY/uNY+2WUzEAH1AxGd0Ppbs9AWsEAqmU81ZcXQbEnl+tZq8DznIYA
	 WGjzkFOuugvXAyrspCO6rHUfhOx0oK8nCdShYmaZRJg+zL+mUFb9J3PouHUyr6AXbIYGo
	 vUcEkNtr2LaPeS/BGDBWA+ls9EQwcJaHH5zOaZj26RWaa8tHZDndPRRzUGym+JrOL4Dtn
	 fIy93sBRD4xB/MjbcZNMSV+advfAlERkxfsB0omCmllZNBIAdtFqWX2hEyp+sKn/UXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C167F1F00936;
	Sat, 12 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096065;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XdRGqNVhXzpMPZGS8V6bKqj7ija314ERrz9OR75021Gn2KT3l7KCiEEtlhSxg+afN
	 YEQMNc/SfTZvdyiEny7hcGi88D1mFYFsoiYALYPd/GNxcA4Tw2st0K+nj8LiHmlUH+
	 jU1vLUFUUXfoFjEzCIdrFjYyvbD1CD0IVPE8HJDQjwd4+9t94St3iLW93ukEk3Xq6G
	 F6ztKRMovnTWUh2wsHaXgKcRTU4UJOiqwtW0Ni3h4BJzS/jInbaPxhjGYFfmh4uUyn
	 HHaE3JgBBsZib5aSZGTby3DmMUpnmMLlGP2RhvauY0IKsBTrKVECLo/SO+mJxY3wPP
	 UPKQ0gt2HtJxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B6C752FCB;
	Sat, 12 Dec 2026 17:21:04 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:20:32 -0800
Subject: [PATCH 5/6] dt-bindings: interrupt-controller: Fix apple,aic1
 schema and compatible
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
Message-Id: <20261212-b4-n94ap-dts-v1-5-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
In-Reply-To: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
To: robh@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797096037; l=3074;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=GsKeK81Gugj7BGNK02oHtsW6t3Gg0xtzX02Z7K8Y64k=;
 b=2br32AHtF5TYaKbzagLulU8tQS+lAjYKrRXuly9NtwF3rEj1tNZLnRpHFgCfjlcapuiutnjG2
 +ldKepCguo1DzcIhK0SYxqKl39XKXqdxcyaU3ISE+b9+VD0VlrF60h9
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
 .../bindings/interrupt-controller/apple,aic1.yaml  | 22 ++++++----------------
 arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts      |  2 +-
 drivers/irqchip/irq-apple-aic1.c                   |  2 +-
 3 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
index 12bd136f9..17aa2c616 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml
@@ -4,27 +4,18 @@
 $id: http://devicetree.org/schemas/interrupt-controller/apple,aic1.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Apple Interrupt Controller revision 1 (aic,1)
+title: Apple Interrupt Controller revision 1 (apple,aic1)
 
 description: |
   The first-generation Apple Interrupt Controller used on 32-bit S5L SoCs
-  (Apple A4 through A6X).  Found at 0x3f200000 on S5L894x (iPad mini 1 /
-  P105AP).
-
-  On aic,1 (P105 lab): per-CPU EVENT is at offset 0x5004 + (cpu << 7);
-  the shared 0x2004 view stays idle.  EVENT words are type<<16|num with
-  HW type=1.  Do not clock-gate PMGR id 0x4D while AIC must remain live.
+  (Apple A4 through A6X). Found at 0x3f200000 on S5L894x.
 
 maintainers:
-  - Apple S5L Linux port <noreply@localhost>
+  - Shashwath <shashwath.manjunath@gmail.com>
 
 properties:
   compatible:
-    oneOf:
-      - const: aic,1
-      - items:
-          - const: apple,aic1
-          - const: aic,1
+    const: apple,aic1
 
   reg:
     maxItems: 1
@@ -39,9 +30,8 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: Number of CPU targets wired to the controller.
 
-  use-ldrex:
-    type: boolean
-    description: Present in Apple ADT; driver may use LDREX/STREX for masks.
+  "#address-cells":
+    const: 0
 
 required:
   - compatible
diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
index fb0d85610..d8e577ece 100644
--- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
+++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
@@ -251,7 +251,7 @@ soc: soc@30000000 {
 		ranges = <0x0 0x30000000 0x10000000>;
 
 		aic: interrupt-controller@f200000 {
-			compatible = "aic,1";
+			compatible = "apple,aic1";
 			reg = <0xf200000 0x10000>;
 			interrupt-controller;
 			#interrupt-cells = <1>;
diff --git a/drivers/irqchip/irq-apple-aic1.c b/drivers/irqchip/irq-apple-aic1.c
index c2eba37f8..b5e6dded7 100644
--- a/drivers/irqchip/irq-apple-aic1.c
+++ b/drivers/irqchip/irq-apple-aic1.c
@@ -1074,5 +1074,5 @@ static int __init aic1_timer_init(void)
 }
 early_initcall(aic1_timer_init);
 
-IRQCHIP_DECLARE(apple_aic1, "aic,1", aic1_of_init);
+IRQCHIP_DECLARE(apple_aic1, "apple,aic1", aic1_of_init);
 IRQCHIP_DECLARE(apple_aic1_vendor, "apple,aic1", aic1_of_init);

-- 
Git-157)


