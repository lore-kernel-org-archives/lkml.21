Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396060;
	b=JViiB46obYMaUKP9O1KB/BDoq7+/fF+bd22GVj2YGjXKxdMdiNtWY1Qcu9RGUOo108rM
	 ssnRwutvFS81XrtyQiVSEiOe+IMkLpS1VUg94SiYizoj7wDk33S9qEe1vVcgGA6JMdBpG
	 0tmgk9hjnzLjmBpubg0cAjfV6yYYdeDPE3UnXApA+MCL6j/ABXL7V1RPF9TrvNVgywscq
	 gM0iGouhgvD8eJCqFWh+/1eZKzYnq0eB3XFmeyhoUcSeDCs1IKSbqScw7JtTXJD4QiVDT
	 3Vw62G5vGhhr7blMwWpAYCMBpm9DLekUjHsk3HDp3UvAmbSzNqqmGW0/iUuQp5prMLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
	b=O8Xzz/HDTESzsE6bq7xyND+yKVtOob0f1rTLKD9d1WDz01o/rM+Ilp/PFYoVjIcGtv/o
	 a+lOjutEQE0L9dWjvmQOwAf8U6anh4fBmZ4YPmuBGaicK4BbAuRi4L1clMa9gM6EZ4V/h
	 Qgn/0V7KV0tHJO/eF8YwX6BhwEgOeL7ZArWImoek9/J31cFPX+cAD/FV0PkHbkm10TUbi
	 WSiD7ZUE7wuAY16Lqvmb4YYdCgweuw1kXL/tsAzJILXdd+ViVJnmmRuDXrLA3koUfo1D7
	 RUO5i6jHceiSvI4wFwK4UK6IwX7Y6noZVN2mWXcoxADYvVdrSsBXMlgvabOeANNKa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/72egf4";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C883B606A331
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C883B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/72egf4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3019612f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396058; x=1799000858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=P/72egf4JP4CWi91RyTFrVz0rQOeyzETtHap2I4bZB0H0xdqjJbDB/iIQz3M3flWgl
         /hEomUvE/HCV8DX/I4IpUL8AiE3idNQOiXd5BaBZtrBwxgPaoTkB+Zg+FzOK8B4Lu6Wo
         Tj129etyqeME275oZX41dLmH1L0Z1bohlmhKLPzhFmegW69XzUzKQBGdGypfnZ3brqc/
         pvTaT0Kn+KindTIFnuoZ6BPVQB2lX7SmL8A6zftzd1s3OXkYYbElrx/BLVSQ2qtiqlET
         awWFa+ieqJxWfLdChoOv3LYCEe0quiDYUpNb8kBVvES0xSyPyTYr6/jcrosqwiwog3yB
         mSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396058; x=1799000858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FI3V5XbiGuch5Mq9WA60Pd0PXyCLbHKyHC1+jt39fg8=;
        b=DFV985lKIv2EEDoLmVEcB92JSY4q6o5TcVuMwYy9MTMBS7PmRhRH6d9rC+aQfI9IXD
         fDCwxiLWW4L7ilkIwK0U3twYCKMHr6GW8vFazHCO6UtV2b8W2lr+J6kVGMLz3zmkVxZD
         dnYdB1qQL5LxxnuZtVJS7lMAruCacwNQmdadFsrrXQmMFqKZYo9F/FBzd7cvVinCCDRp
         voo7306RA6XOD9kM8zY3KyDpO5YoaSypro2pTzwc5ZvirpPF3DHIKV1+681WFH/Cb3Nc
         Bpuapz8QLKwNwbwHXJzTlGiln8k9y8wyf0goomug+sqWQa5ihqy9AmkdUjYyEGRoPNWQ
         HRjA==
X-Forwarded-Encrypted: i=1; AL+hErHorNXngOZ5yDEWT0gPNupBlRkT7ceYk0fUM6iBBjJNqoDOPKLPUd2Vd6dTF+xiN9miIVi6f6uEpUIpkb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmOf4zVuBJXrT2WgKIWcJpr1qGmwQuZW86tWMlq1mJ5TpU+8qC
	YVmquOMHXBmIV3JW6gIxJ7XH89AETwowBW50MovdOf/dvn12y2Z+JGxJ
X-Gm-Gg: AZFdTZfdwvQzA40YcnZCRQQzNqP/iNe2dokomKsln+xOJAvBMsZ3FnYlc+B9HNIkQJT
	YV53x7MksROA5Ku2LunCuOSHMZYTM3xIjq/sQTQYaEW5NIW95BC9UQp33LEdug4Stbx3taHPXx0
	H1AWmTuYhRiyxmjhTnjTV72hwupWYnS3jUC/Qqyr+8GEbSVFTJhOcu4fNQ9/d29LoJ/BqSkvqlC
	GnIBvOY5l5mQlWVRX0mHn8eSqebbyEoLFeWCR0VWhQ9LqE+fxNuUQmaetdvpSHUXpXhL89u285S
	PDbmFxs2a26att8lT8YGVPjJuKw7AvYjkMuCyKzMv+qgGgS4YBEJ9X9fqP3MmiO95TdyWdOkcH6
	v4zjr11ucqi3agn/CCPBKWt0GI8AusjPKkbluSlwBMSSOdifDxW9it9sOZ9GoCKAv7Hdjb5Yu5g
	gAH/jepPDWT+7Wz1Q2Bm38g7mT1wa49wtfStSNsxja7RazqSXpVxcuolvzb7hHnRTVgJ1eD6rmj
	c8uEda9z5G6SZwpp6kpAhu0N6BYy+3FPSXrWLeZ0y2oj7kBL9EaFhcgye3W853fvdHORXNMF8Hn
	3cdiHlP8l5zmgO/bLcXi+xhBTV0kBu3V/osOyaeENb15nGrcUV9ufaRKxfbbhB2P4uNGg+SBj0F
	Xjl5U1EUeieqr9ubFEtoQKMaXKAb7RreVHPP6m+/NTVAH55pW5ppfm8a/L+t3r9yAKH0HF6h9lw
	bUcfxTnIlVQ8EWSRwT1rk=
X-Received: by 2002:a05:6000:18a6:b0:4f1:5c65:3432 with SMTP id ffacd0b85a97d-4f15c653688mr11326823f8f.33.1798396058193;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:37 -0800 (PST)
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
Subject: [PATCH v2 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:42 +0000
Message-ID: <20261227182644.3573308-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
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

