Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058461;
	b=otus3+I12UOC5ksy0sWtu2cL+jSUFt9biEsPJ/uhaZuE8oRNyYTOIIp99D/mpzAdTqZS
	 rsFH+30LrsLgM0FDtB5PUyLuTXsJHNWNpFP4qrHD9uCzQi92QG3mG7u51ehdlZVP+G+G3
	 gawvmE7xQiCS7yao1zpcZenVYzFOH7mJ/46ff42va0RxJpUtIPQBCBfrR7fHrlvXMLNok
	 iNzhYigLhITT1ZP/8JXCDu66GCHA4LmG27VknGtFKesMcaoEQkJ8QYepsmvzsVjYAqd0P
	 OwyiPHJar6F1FMtkvdFUfQ4hyrkWR8DLc68So1ZPSzvew0aeCJysiaClA+bnXkRQRuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058461;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	b=0zQuAxEn62+/Y7i5MQgys/pN2EnQ0Jv9zfp+tLY2RrGXobHA1bhpSn+diWXtKHEoKUDZ
	 vnOVQ9TpPkml4EqOMlH+xGcInGcdWmOC5cQt96ZpmC05GbuSyUX1xxpCIO04jB8JcoKvH
	 JPIii9DNPWO07/bFui9g63Cqxgk8cMBjirkhIAU4uq1oAmXTPDt934rnNAO2tdRsuODEB
	 EsjObDOCwIRNrfWNmYKt24nyZ7FqJTuELQs0W/6EuFnQBsDCNCh1RLztENNnYDZSq2cLU
	 9EEKvcW5aDMpZFKIzFSdnywB5gd7FyfP3fc0DlPDoczpdFv4xjpBczJBH3kIxK6kD8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj7T8NKP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2571D606A31A;
	Sat, 12 Dec 2026 06:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj7T8NKP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797058460;
	b=A85IESjnaLyZLXC0ftpMGAXrbFteIrdqWnmAPGjN7MFe8SspxE/SojqiUe8+yzVL0276
	 CiGyVEGTFw9INOuPOEBAomahaOSY2cJO+SEigIiEEG9tosWmzcnGo4KOusvVF5P7Ep28P
	 XZeXws9VdEJVAkJa/sqSvgPOKgNk/HJ8HjpBHNv4zb5TsgH3gGt89+WJ3knxT9K6trO50
	 Vt32zu8gmYG1qVUVWVn628TUvCNTHyc0togfVHGk6QOe9X2tKt0ec5iztuHTjNo5+DNwe
	 x0XeI6+/qw+LDPFA6gCMHJiGKUaJnInzYiIFgSbiVQdDSpoa8PZJGrcNGP2YzlHNlPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	b=MuvWOj9IdLZP1MV2xv8P+3t0c5h2TSXgyyK+vlKufHVc6tPOSNb79ByO4myUuVoHtgh1
	 2NbgFWIT8Yme/p53HGswzk3ZM+8oOtaxiycYC3z+EKAJLxpQvU7x4g9Jo0+3jgbtJCRHe
	 eowDzH+PKON4wZxoFbRKx6vFgyLVCitqKbcCiS7W93FirRJIq2ftS8EBRYkc3N2OMSRWh
	 sVddenfNL2gENu0wEUIgnge4wsWfjCdJRmxjsSrpgGbE5R+cK2X/mDC25/yfkt/K/+jEP
	 QA27ue7JBNoMrqK2V7jiT3aTgpqjAKdzdh49J5R8X4r8ajIqGpYI6Dkp5UZwluUIzFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2D8A1F00936;
	Sat, 12 Dec 2026 06:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058460;
	bh=2P2PXez66znA+M8D0Hb0lF/jBiZsmJWhtcEKJc2o+Ao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vj7T8NKPiCyFDqn8DYReht0kHx9gn3z77+OiMOPjmKSiAJTzjuY0EZaUGtvGHDbl0
	 ueHuvaB/kufMbILRoV1rhVbSxD0XiOU66z1egVCc7njg8cR6RrjTomMkptds4Jc2Hb
	 PLJJWDZ8eNdHbId0FjzsnfTXxuJPMTpXPXTuFIpKe9LWG34/VY40OBlndYkZmGlTZH
	 1JF4fMDPnLUfSysA3zmso/y8JzKHKcquTPZj2RdszY0XuaFngHqfEqO/ql5p8i9BXb
	 ygg5HeBGAnWes2SIe8T8HrXDNMYe/W8J3lKV4E2psnjvKBoUwWwVta8e8OYhrG/h1R
	 Mk2AFvEfbLbvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7F0F52D0E;
	Sat, 12 Dec 2026 06:54:18 +0000 (UTC)
From: Shashwath via B4 Relay <devnull+shashwath.manjunath.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:53:29 -0800
Subject: [PATCH 5/5] dt-bindings: interrupt-controller: Fix apple,aic1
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
Message-Id: <20261211-b4-n94ap-dts-v1-5-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
In-Reply-To: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
To: krzk+dt@kernel.org, conor+dt@kernel.org, robh@kernel.org
Cc: Shashwath <shashwath.manjunath@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797058454; l=3074;
 i=shashwath.manjunath@gmail.com; s=20261212; h=from:subject:message-id;
 bh=GsKeK81Gugj7BGNK02oHtsW6t3Gg0xtzX02Z7K8Y64k=;
 b=eKm+KZqPnPiTYvzXvPYc77BpfkfsKBUq3ag+1eqGtMSHFwezrNxyNGelctztU1VPJVQvISmOL
 Fl/4M0wpb5aDvJ4d0vvLMByWEH7vEgdMNwiRHTaXryEYG8vch3J3SXk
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


