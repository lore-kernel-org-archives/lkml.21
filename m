Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496842;
	b=dfK8Yl+DWFBfWb8zKOCSLXDrsFVDQ9r/AqyrPf3zBI24pdLvIbw0Mh/7vNDNKnsfIewU
	 MoZuyglhQmMUDcXaCkhEpi9O+SP/wTwywuritxtUqVHOJ9HsltAv3YrYBgS7DHlGpoDxk
	 VxENbZTYd8AU+XnZYUqxq5RcDoqcH/zL6XtH0c6v2LzDauaL4iGvo2N3t/kx+hHKKmdVp
	 Yqtx/acaDu1y08v1W+zRCNuNojmfBvbwFVftCT9UB2ywpM3In6ZpNZA0ywcbBtdmKMGtz
	 F7mN7smSKFZWjH9WLiHgwk94pLxQY6RM8VEXdcID826S4wV0CRE9ZSd/Nfahbox8f1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
	b=EReTUy22keDIfTvyt5ziuxyrlTgfT1g78LI0P7oLPIq/G6HC1JStmnM5+DQp8/YGMjYb
	 tqSalq5mBBYXHFW7rR5f1kfVgLOm+87udcmorSxoJQWb67laiUqg08bgSOrTIEmQChbnl
	 dL220cq9jf/lUMLIXXgQp+1fJAG5ymk8xUnCUAjZ6t+wfYjNLXfB3h8kfMzqB2GSWlR5P
	 65kp0wn56o+lEZ+KqcllrXKeE86QD6Oe7Rhlqev0RBLJrkVgjGuKvtm9uLSRWODalJeyu
	 r1/N/gZ6Cny1tQE92ITqojBmWqgJCMvW3oCmWNaE84ITZY4tq7hhlfXBloVgaQcfr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6922606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6922606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUPTpZib
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so3871775e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496832; x=1798101632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=oUPTpZibSACWLvRcj3XIdoqe5XYxIm4DrWUM+tfN2VRIpx/KpwAkMGktJaj2bWXtGL
         rCGPdB93KW3YP/fknnxMGg80S31L8PDHx2p/z8AGbIAtFDrMFYen9HFcz+a3wvtKUvFH
         rWpSCH+d36hsZFeYV0aeVeBol1K+UhgTi6CVUNVY25GdRk1NO3p8C6Q5C+xUatJ23NNi
         eJKT7sPsIdcHRMNkY8c3835H63FEleJKAgLeRWSslOU6wIhajlcgbCiCj9pSV4fniNRM
         sZ7pdWR5540JpJUEsTPwdAmuqB9t1FVGTjwuk5fW7Uo1mbnrmpwuSwqNB8jasOvUlWJV
         /7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496832; x=1798101632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxEHo42kJMfW5OoDD2EF+MW9FYcRYUD7a91EmhC1hpc=;
        b=lgNDsBKBFla7JuP899TNEterg1I9SMaXcfdmQKcKondiKgSmz7lUjg0x21UF2Enykd
         f2c0Jv1PwZWkigiGwFUiLTDRmTuF/3MPLJSNd9ABGrvbLj8yqLOOv+ZWitF+6VjoFSZ/
         CkdovaZTljnY2uA0pScV/WiysJba1dREJnj5lSSt++rio4LUCwwZfxFMj8/ARa8eaXE+
         /865JffYAlK966uCaV6s8l3o/gtVFmjPU58E2oKwY8t3oOd0TFK0m50lBQA3UESRFtK+
         zJyrrRQpW/V4LXedgWuJtR3f/gghpx3Lyn0FnDGHCx0rZ/a+LCI0x9zhpPehlKuGEr3D
         sjeQ==
X-Forwarded-Encrypted: i=1; AL+hErFjsWo4ionfHlUucJ3yFSEEaOjetmaSGba5KBVPU480l0EeUW+mISguwgQNPaJjGwNXCFl5bcGdnsqvcDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM6+n7nlNRKAMH5QsKzu7GaT4kiTVrYtBzTBwgmjojl/Ijq+kH
	Q5ebTsf06gifBBxwQnJ7JHRRYbhaXhdQPTgArslR/kF9N1wR/R+XtGyd
X-Gm-Gg: AZFdTZe9M5gC9aXwaBa5Igjkx6+3xgyDdK+bFZJDUomXIf9yeNE1W9edfzQnEpniEBf
	ebSgfHsuAZWToOchHf7qjXgjk6fBc16o7PsJ5B2O36oMsM95p7sDLX4twk6Lu+10NHYnyazRS3R
	urPjFNrx5/yK7DkAGUU534IFqas6HoGHXbPS+5fgyvJB73iAuMrd8rAflnDtzzRMuHZj09O3QJ6
	vITLlzE7rniFbHkM6sa/SGHxHhTR517dKEZH8FCXkzm4CLE5QCBIhfaXhRj76ONpC6XsMpkoCM6
	PH2Gj46/1J5eL6mDwM5Wc0hO+39qYJN4P4WV1NbBHuNdM9WmW1OjRc+Br2FnK+Kmx5oviJVAeHR
	7b5F7ldC3CLqpBLrS5oVjoEsiIJOMXi9qNPfXiO4/NXD2DwwrhSnZF9LLojasjV85CCn1e6U1bS
	t7nPowehAi1btNFPxCY1OhjJuagXQKM8sxE2K3r93l2ReNHxmT3b2d4fUWvBWFNgtMPANBOtUds
	B8FWqUFWwi3eYsoJQLdRRHnwUpTqbh3syEOaJwsXSVhZxGebN8TuudnpoUKEUVd+LauLkHk2GBy
	Iz1tvAp9MyUw0I4S/fNC09QDMSkmbBTfpYk9ic8ugwzKXD10F68dWhzJTCrTqGQrq5QTk0dU
X-Received: by 2002:a05:600d:e:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bd9e0bae79mr16090005e9.16.1797496832213;
        Thu, 17 Dec 2026 00:40:32 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:31 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 09:40:23 +0100
Message-ID: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
register, so the FIFO size and the features can't be read from the
hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
fallback.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
auto flow control and DMA.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0

