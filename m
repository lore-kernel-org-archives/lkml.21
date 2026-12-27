Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396061;
	b=rdjpOsNflG0I3xRHNggbZ+E37Jp5qhtuBW83YMXQ/Bjm3S5vQ3Kg5sBtmqX85L7nAHMQ
	 4N07F8hokQryoi06YKK/BIe+4KMdCQlxjgykbghDVK9408oGbU2I8kPbNfFDmMNBmrOHO
	 /lXeklW/WznHjraoRr1RyZxL/gUSJ2QcymA+OyIUmb9B2ljb7n6GymVd9WVqPkwYxv03v
	 Ubwki9aR3rkMFlD+88TpmL63rpyho1g2b0l4tePLgiVlHu9qS6twEpDp5zDkqrVty3kKf
	 kaOkDyByxlAObo23OIou6k5MC1htAPCHML7zhDHPGb1YHO8CgHdy+o9YufMGWe7UEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
	b=a3QEYJq08Vr+qkgInD+X92npHWJVsn5gL9Bw5GHFe9OdFvZGl5l+kJ7sW5IHDowlA3m+
	 /d/BenFt/LFDaBt31lomaMbM+AuSjwK/o4Qzw4IKz6E+cmLMECtH+E96Q8n7F3KnhpH7z
	 8uU7ZKAzAe3/qXhTK+y9puE5SF0+aJ85FwcH8s8tND479K66E+41Kf5a5GSWqWUekiMDd
	 HOJwYsUqHFq5p0nYd6UOFwVUnO1RJEUvvW5uVYoBozmQrvPWlfyFkCPT1PlckZRcV8z4g
	 4FrAdI0FIQ1/s5kcoi3viN+bL7icZUhFwU0YoWswyfLdX3S5J0SRsN4OQ2id76Ch7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70C0606A6A5
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70C0606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC3vWxkx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so42171515e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396059; x=1799000859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=iC3vWxkxYlaNEm0CXQ2b3r+c2tiddZXbl+BijdW9mEBXiT5dUAP8FbeOBPO2PrKWln
         6F8FbKYvtau/0hFzgZzy4NzbowYJ/uSd6B4pAeLQksVRudaAtt4+L6VMtjtny+tzawco
         /gu45W1eIs7lQK8dDMEyvXoYeYFza623wzd5FixdbWzi9B8XLtgpIfqDEyrSEsUiqflB
         u25GnUR/OLF5rsL1hN5nHdCnqBJGlfoKSiMiCHj5e//mS5D1VvtUUTZNgJ83X3jhqz5+
         6xPGZWD3e9flgZ583/X93AxKdiZn9k1JR2hZ/6iIrYKCqU17JuLokHPQmTDCaT/jbRjV
         23yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396059; x=1799000859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HelGfTSxpjizcWjpy0gXcvmPMkPEHOpR8IIN8v7SroY=;
        b=BFOqIYzKyxmBsRL4uNKtjY90b/4rVqjHgz6LdSAeR0l0coECiyVSemr1JXKm6+duRZ
         RrMBI0KyT8BBqi2PXAW8OuLsg/pt+AfpqKrBgsrCnSsH+2hGU7n/r3es7RkiDFNQiklU
         fotcntd3sEpDB0fa1cSIsLZsvXTFKwLZOKbPL+SDP/bT0QwegvricSyXs9EilLDLEDeX
         Z/YoTre/5of1v8LxWGd/jfY315fv8pIeIpO/iQTfmqgvqn6tQeSoo9dpvMmXbFDfwSVQ
         M84xqmqfVsxvFOvbp3HFWV1ZGwo6HJzz1ztQfISTzIfqcRMde22rGmmMehWRJlvy4ndh
         KIhA==
X-Forwarded-Encrypted: i=1; AL+hErHw5Y42AEw0jvFW4vS1SnOPVSMI3bOlVrJETHjNarsDJ2gqXDnwhnByizMBF7b7xJGyWEpm40+cQbNOe6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpB4rOrpvqFjia+2u0yde0RH64gaD+aQlSf9fO7zyT4zKrrIKB
	YyyDZstEr7rarxts9Qvt2qvfFR0OJTaG5sgbIGn+ufXYMegxTtlfQWl5
X-Gm-Gg: AZFdTZeCzt+1XG11rw9V7MsJsSEZe1t7611ySbXOwWLFaEk+Mm+RZdT2ue6ZK+S/VOH
	tjtGw+eEnEnpa3a5uHPCQYJTjOrb3H9cUZMJH5KPuwfXqLJBD451/4u5srFVEsZpkctEaPKJE6c
	9/YSHGyR4aIE4HmpdUs+TB1uC9YnK9CQCkj2MkHdNoKIUCbIoidnbpED9g7vn9qhEcoykiuWeWj
	MOXuzxBMwBKrVVqil4uuLQc7VwoTZvqft7eg1p0I5c5xCzph6EbgSpoNH7MNU/oxidkXtP+Ijv2
	+tEJ5JuD1VAb6TnopnoocMd9+Akv07df/GAHs5PGI6xMJDQ+1ihc9j/cJdeqD94VFRUpzzyPkBh
	QSgXe1UfxFYwtdZETxWaxdJtuh2EI6uVnH8aGBioTUjtsSNYigH4tbSOAbbMFPq0FSvJZ7kb8dQ
	aL7nSxvVJcuk12jMZfAfpOsOUyS49Wcj67lU5yOMXfPZvaKUDdgzYGlJUQx/LYQT0g2TDxA4G9w
	5rVm+dcZUFUpjyTAOGH8c7oVEb2OCerAEMwWFqYIML5ZGQ8jUKACINO/JOlkFZ1+MaG6kutLZ3P
	3e4+lF4qbry+WlNbttC1ElYHk/HG6l1nZCYhOyiB4X/DxrT1Je4CkN+8KLK5SyKGpmCWyyvtbow
	XmmDhyJEo/tUvZ0c2YtDb+uAJBwD7Ms7HlBRgYpzqHurjIDipatROCZ4fb49Yd/Q831T86sRZu/
	OT4oRO9ErHK7stN9SxZz8=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr210379135e9.13.1798396058997;
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:38 -0800 (PST)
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
Subject: [PATCH v2 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Sun, 27 Dec 2026 18:26:43 +0000
Message-ID: <20261227182644.3573308-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add ETHSW node to the RZ/N2H (R9A09G087) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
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

