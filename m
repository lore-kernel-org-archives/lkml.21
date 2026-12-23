Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063644;
	b=fwSwBi62xIkWSPSLItTim+il5gJvuKtzr0QENs6lMi5WYBNwdBlQVtdWObZKDG7nx7Rz
	 2sM97jRKQ8w1Md5rAgeQXAJRy/z1YI5jFGKQZkRr78C7bSij1hzvE8kT+aX1uEy5LboHc
	 akQHeBff+MIB14mskRSS7YC0z0agcSDEPXxpojDGNRZdKyfHjeGySCuat5p1VkeCXi5vS
	 49BW1WqwxVPs8B0GsYE3pvbQJNX9+ra5l1elv659q1zuUZa/gapUvgBt0tbt8KGelueXQ
	 Yc6QXBoMnunokuzWLUm6fWjZ+N5u3QHJst5BZWqBq6eBRHiIjG8003Rt1XX2SHG+hwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
	b=J0Su4TQxW5i4TIv3FQm8NRu2rwfVYBVoKL82dhopgzS6/P4yolxkQeDrF7S0X4vGrhtx
	 LLfyAHQ5+EoGHD/JPh0pF0PVRz2YMFonF1w+dfgMGysupQd+yi3pO01EslZ6tqsmB8qKe
	 tue+srrzNK6Ech0PskHQWXPST7ZtBysEuwRBk2PfzUkMloSdUScBeH77mcfHyaRu/s0mM
	 jBRqwtXND5taqIJKRnDDI6isv+Wl6sQr1wxU3I4JHZder/dUm4+2satDT+XoRu93hQWJO
	 43Mqpwt6nbMey6S5P3ReGg+ouy97FUBY5oytby8fIYNPhJspaalcmVoBgHUM9GiE8YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDF3606A6B4
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDF3606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1303697f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063642; x=1798668442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=fpmFN2BaGwNomIRL+f9fKda34tCBm4FxQBSIKAJ+xRzQRi+F09dFLCy22cS9wEtDcQ
         D/Kqtpd25ZUXx7hHauRefWbHp09O+EPxS1lrtXiqiq8OF+C/xurtvB51nWmDbwOQ3GXu
         NNwy/1ZVqCr+3Svct42wuk3ZKTsUsDiHtaQUyPRetkXiAm3mkRYM2L7eZ5hkgGjuvlT5
         ujuxa5adYdpKyhtwCbu/BmmI4MgYaEAhWAIRE9R8nrn6fYkQOdxV5ODK2mlv/sF5RSjQ
         QT3wLPUOC+BqUdwUxCmnHVHvySRYJ0Q4trKqYXHwtmSLdo8Dia7M/lPf25dlOgoQXVpP
         v43Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063642; x=1798668442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=B+c6eHCNkbNokYfohMPDegRgAsSdYptg4nxpqFuFkiuSGfxEOstS8QyUp8J/oCFT6c
         63eB9A2agUYmUWyqJ5jmr902O+/b5JXsuXwpIrSB+etgAQgaVDVwb5kkGrpQind+6EJp
         euGVmEgURYnfFqoUmDI7Zp2uUtgSVqRT7qfYqoYtY2TxpwFD/6UJ9VJEUtx85u5QxS9F
         j/lkEPm7hsau9CBjBmFqY6CUzdAv65Wt+C7VOiw61x04YlFpGQK7Lc7zcUY4Wo9O6ImS
         1w1ZZs9pKhf8j5EUrSbTVFTv6hBN7EM7W12WW6pqXPhVRhHvQLW1gLMBVsDTuOI9STl0
         bDRA==
X-Forwarded-Encrypted: i=1; AL+hErG/T2aN8Qk7Uy8UHUP0jnxoEk9NJ8LvqoeoCdjFZAcSmPv/v8ETn4VJkHGt3heUBIm2/1L9LFIAGkFAjIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiIxfzzZXf0nqMle6LhT/EMW1wAAgx/fY3TZgjEXosQtGURwop
	FERujaMoaoVy3mOupNO82qfoJFYhZZ42Ce7HGbKdehc62f+voyoEmiYX
X-Gm-Gg: AZFdTZc6z373ZyLhwV7k9TqD8Q/oorm3ekFs0h0wMeAjzjmyuiKqfXX21eCEs2isx0m
	EkXCIED4q/FWqUWfsK4Fk4xrxCBQAtBIwUSKnWmFhwTqIMm7fhpGdEj+5dmfrs1sSV73VpWQadX
	bcbTMIdQu3pASx25qbpbolvEmqDc5Z0dGejKOA1kFvwx/coLcqPG33zfZUn/Xjbbo9vXatbdYMM
	IIEVWmDC9k8TlB+/mt57FWvgcdKJJWWvNnzNB325jVl/IooCIL7fBgfAFit4PnElgYDnN+D9Smz
	XSX4rZePCzRAX31Y1rZdEpXAb/ZWRAFL/MIM4znZP2hViS/zZxDs1oX2BWmilm8vZY/VvC90e/u
	G4C/SyYkqVhUSq5Z8t0xkQZMD3jnWLbu+BZ3GeDMOEkiRARDFXVE9sP3r/pBlJ/e2/5c6e7oOYI
	nxi/IcRGiglWo2zbsayTwkvTZ/wkBShVvjnpGm58qA5qEdD07tBwnyT4mK8ChSNLaE9wbkCj9UH
	CiCWpbEwm2dBRFNVKH6b9BcMXdJ3tktYGEkLr3DeU0GDLMm8hr7owrByCOFrgb52L6VOJMtNMQz
	sY+xS/ZcjsDXngkxiXNPNuZxp+GYoQRVY/9Wgw+hRlXbGryS7hbzSoGPzkDwMFWlx5Qagl+q2EB
	z4A7JRrqo7mLevVKk4yHVQVJfL23WEMehEq6C22EokDHnsDMdeR9+iFq2euFALOJCnB/O+XveAR
	CrVTItgOQj8TBwUP82b0HHo8cDS6GCpw==
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr5777808f8f.41.1798063641873;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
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
Subject: [PATCH 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:08 +0000
Message-ID: <20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add ETHSW node to the RZ/N2H (R9A09G087) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 1838ffe4f2e1..1a7f3090c90a 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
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
+				 <&cpg CPG_CORE R9A09G087_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKB>;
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
 			compatible = "renesas,r9a09g087-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

