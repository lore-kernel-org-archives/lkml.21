Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063643;
	b=J3ahxspxjpALd63TTbMMmzwPniwQI0grmtLdQP4CzX/kejiKSPNvU4w/hUhSm1MUDr4Z
	 tdbT4eMnu+m9LoAKxtSkqa0olVxez81CGi477Gvp6HjNraMVzPimVnBHZAvru3wjPU7IS
	 P4MidYA96aS1bb3gbjWnLnQuVk0NQ4MfDoNuop92DUNgJnO2aTa4uNJK00Z+61tCXkib7
	 Dz4i3aca4Di7DciI6Pa1K0//7vib3ZyburTc1RXGHnojyOue/nqF0hToLgr/9jlmZnMie
	 P8FTJ/YP7QoAcV7JUnUcfkmhN/rBt/uWABnWdunROLCrLrTPYsMHEqPTVC2hrk4QFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
	b=i6dAW5L9cEJ3ljUVSUDTbvtduBxbEKHYhYu4upmzta8b6sRsayMbwr0WNRJsbU+32Mam
	 3L+alpuA/13FywSLTjzAO2F67NLlXKWBCeISUhsps676P8JY0gqwbqxCJiweZ7ikEPZgt
	 NNDOWQAXU5ikzgyuwF6e+7wk61IaGt/TRhCSEd61AAMg1+sWwCngeVgqGo1PtV7lZz3pc
	 3ovt+eWFBdmIQZoWCzq1V9N2ZdIUymGeWTWlnjQR1zoWa3rG1rO8JjfFxKSaEgO8mWvdz
	 meu50n7YHWIECcHoCy8EucJec/1c9Fy1KgkvfKoH1uMJ0HvHhEHpNgJhJR/bMjo97eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FF4606A69C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FF4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZf53uPq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso21655915e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063641; x=1798668441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=EZf53uPqUG7Qtjy7qvWbQMhryIsQFLxxHyd5LqG1goQ2D2b+90onMqmuHViHI1xgmB
         FrMuMZcN/2F2QusI9qROZqli4fU1R4pXEnlYEsvD2EcBRimlbBH9VxG3n2+Kn5R6Oo+h
         BOqbQaXr8CM2VCv6NOFEUkVCY9gOos4xKxhcfrj5vPcEuVKrxx34co84iFsJWw2yfC/B
         9IoT56+5NRYDnJC8mw53TRSFqI2MgNPiUv08IusMgy9M9mhL5bHVCmenZSfK5RZVsfDo
         sPmASnPsGBGDRUzaOtC+tlZ/g3NvU37Ds+G2LCx1mxvtjj3phF9nl8PSKy9zmMbAOypS
         VenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063641; x=1798668441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zA4D+8SKUgGyVfJbjgsKgeY+mdNsUV1AaXlf2Mue0Y0=;
        b=2R+TwwjeheHCVWBMESrs3fLVVUplqua4trY91HWOKW37hwFiQjfHMNL3dk1CkndJcE
         x6XQQqdjpm4wgL/tQzOE25gkak7QVXcdLFE+9sLlg8OiRf7Y6/VW6NPZlbtTDLmy04cP
         1KagUd6mk/LFa7avkEh6QTSRaOSGu0YXL+df4NcNmIjOZP2qHCRc47qCK64xP01gIrhK
         RvEwPQmTXyRQzi+LHyR8hvlOD0mv/tfY5Z8WQogYilRK7qkY1NCOxVgftVe64NkGM3jM
         3foeuJM1fvTpZZPtjDm3GDB4Y+17uY56QHaZFO/1Xe/kO4vGxk+ypM9qtFeUpR6T8iaJ
         FoDw==
X-Forwarded-Encrypted: i=1; AL+hErEvA+FlCzqWjDw6v2b9jipXXQnK0AhMXP/5N1/kfU8P0yuvQ6FpvtqSp7uC3ln8DWW/a7o1ryy5nDsqeRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1pXr+pc8cZ8a1mISbNtdVPFHqD+OAFD63jmMkrbSwzW21Qa65
	8Kue/ttnTfi0smFoeGlegDv8u+2qKNcYfWwTaKKtqIy0V4bwZvj6rLEP
X-Gm-Gg: AZFdTZcsQK8fHv1aQ+ojIQ4YO9Ft3gSGJLNCAh7mp3CAjLL10Tgjk+xwK+9IbGF08np
	KACT/CmPXh28hnVue1f4hQFWkAZHhPuJKJkSAO2WevnnWdY/vsJouWkTymFJYtZ8QRquwt4C4j8
	Z9ZRvU4b7gRlFkLbXZ5Bp11o0O1Nti+IVUYGsvn/JomdijgVTua2PynOyQ6t6o4UGPD8tiYCUt3
	QiprgoW/vkEhr58LEB9GIacFSEQAw1ZZMt5DEisUdTNGNB3iSmaxtwNNzbn3+KJTMb3+Lcijqgw
	n7H+hPUJG/IW9DUK7lIxc/zUUyP1kquyM+AhadWbM8T0ut46hAgTQkWECfmVqCeVMNRWz7asSdL
	Wfzt8fJw4dcTQtNpl0il4p3zEkdDHe33qQBoviJkrnchWJCJP6HQAuB2Ox3f/TEPKWIqKVnRSJy
	z7g+HZJDBV7z88R66g4jC1J1xIczw4XD0Akm45rm4Y6NdS9R5CgEauXAtGFDqOv4XGylPVkzuDw
	fM2NGQgfhdNyixwFsMAVeErlc/30RHecqk7v7cnx32UsKimH8rI1xWFwMgjGDbVWOTyQGJ44WGv
	PWp9SxOg30cNiLzf0csHVGG7sa4cKSSDMX2qvAS5UEXEay9eruPnPUENvzuWgMywnK8QaRqIg9k
	+QwEikBrUHUKTEJ0p4+LGiP6bqlgtqEA7RAlVeWGuuAVrJlXMlJC+DbYgCsuBlXz6oM6kfBPdZW
	y6AgT/OgOuGGJ3qQf91aNe6c4by6OrYcs=
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr124529645e9.1.1798063641126;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:20 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:07 +0000
Message-ID: <20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add ETHSW node to the RZ/T2H (R9A09G077) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
index 4904d03ca1b4..de874de60b05 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
@@ -1027,6 +1027,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g077-ethsw";
+			reg = <0 0x80120000 0 0x10000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 563 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 564 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 565 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 566 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 567 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 568 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 569 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 570 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 571 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 572 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 573 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 574 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 575 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 576 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 577 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 578 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "switch", "dlr", "prp", "hub",
+					  "ptrn0", "ptrn1", "ptrn2", "ptrn3",
+					  "ptrn4", "ptrn5", "ptrn6", "ptrn7",
+					  "ptrn8", "ptrn9", "ptrn10", "ptrn11",
+					  "tp0", "tp1", "tp2", "tp3",
+					  "tdma0", "tdma1", "tdma2", "tdma3";
+			clocks = <&cpg CPG_MOD 401>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G077_ETCLKB>;
+			clock-names = "hclk", "clk", "ts";
+			resets = <&cpg 402>;
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ethernet-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				switch_port0: port@0 {
+					reg = <0>;
+					pcs-handle = <&mii_conv0>;
+					status = "disabled";
+				};
+
+				switch_port1: port@1 {
+					reg = <1>;
+					pcs-handle = <&mii_conv1>;
+					status = "disabled";
+				};
+
+				switch_port2: port@2 {
+					reg = <2>;
+					pcs-handle = <&mii_conv2>;
+					status = "disabled";
+				};
+
+				switch_port3: port@3 {
+					reg = <3>;
+					ethernet = <&gmac0>;
+					label = "cpu";
+					phy-mode = "internal";
+					status = "disabled";
+
+					fixed-link {
+						speed = <1000>;
+						full-duplex;
+					};
+				};
+			};
+		};
+
 		xspi0: spi@801c0000 {
 			compatible = "renesas,r9a09g077-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

