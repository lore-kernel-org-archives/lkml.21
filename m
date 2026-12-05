Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460166;
	b=zI6u0x/lVXIX/FEFXxoCh/PSLTaAoV4GCA0E1GWs+rmamFNYqWjg7G4k+R/Uvm39TkSX
	 qjE5YhGfjmyF0Vn20uIJJsrGisRfVv1i74zr3S9Ojpv/Z6PVgxgorrlIp+cbnvL06okD1
	 +dyHjYtvjJgKDRa6AMC1T7dpemaGnB8sHrkLnSVebdFYNrbBjfNaj25Tu4FZp4qEfgQHi
	 Fxj0ZwCHPpnO590wRwfS5GhpXV12K2Ax2apIukYPuz4mLZKlaoPZkfa0JuHLnqJGZFnsw
	 AcqxqdsXg59y/vO8IJCv/G5gnntCwjh/br4CNxmuRrmYSNw2YsWRPg9VqfxjhQcHUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
	b=Zj1djBdicDCpGDu43Lzmq4Sf3ABSJWnE9TdJErYJD/Qm//tHYPKoNs3SnXURel6x0ZuU
	 VJrb5xgq6Jt6vUmNRX7b8vjl4jl+YhNQWzOTxa0sa6CaQyL7c7jdzIpKj9PMWOwqyYdT6
	 n3A3sMSqhxAdeGcb6LdvdbwRKInryQ29rhyqs+/fZ6DzFZrymxhB0sWzyD6qSJUsjiKgm
	 unUABvjp9kNppKaH1gsDkl9HypZbB5ZfgFAgoZs5LKnxcNJOzYzL1MbBjlip23EISiHI3
	 X7gnUvZ5nulnoq7jdMTY+HNT/32wiciwlBA9Uj4+E1AnS5z8jtuwKJoo42F5J5v5SIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCv2Syiw;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5388606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5388606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCv2Syiw
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1101490a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460165; x=1797064965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=bCv2SyiwO7f5C4wL2+G1VPdfchztPoWmxoenheJxZjwyM6tZ2Vl4tA667h2b5ypwmf
         TaXjkLATFKx01ri4SbeOhlzi0tG1V93h/53mQ1zlLPnuWAw3hwzIV33pvTfgAnuAMUmz
         TFSReTOacOt7q45vWrmFQHkHT+n4NPHqIipnk9+s45vzVnR5OHAw1byy5hUjLrBmADek
         OWni3/C0q2cPkNsZnKZOgKl0u/IZ1WW8590ecXTNSaAijAITxOa2r9G7vc4Ab+6o456/
         Ipj+yuUSIinEv+o0nKFasa+Uqu+w+q47mxxSPRxk48DBA+aTUwIoaezTcjqScPdWqSSD
         CujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460165; x=1797064965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=ZqWVbCtR1txaFygbB4w5umB+K85uXL838mz8lith9J9SlyRP5cVrAMKsbrUDTL+Qgz
         eyLbivV7Nhz4Y0711tfMYg0E+XZrn4YGyKYFpTgSNsthO17TCaJbkQL3RwmvKP1t6EqN
         A1Wt2AqrB09rTWAlHtUe3uccsHSvvrgM2BauFDLK4bovyjkIJPrQpZ1A/QogT6m5afa3
         sdIreq2AdciaaQbAruRQuYMuVehk/zK+/pLVWWwBJXSPKTxF90mxrEmROCSxdvUnEJA2
         fIkuoGfKFLTalkzOtDkao4T5CmIjEleijz8BoTpyIijv6nwvvoiPl9WFV6A2BFG00N3P
         +qNQ==
X-Forwarded-Encrypted: i=1; AL+hErH1Nme7ebqcD/A8OXYmxmNQcmnGMpTyFTDUaZe+by6ROpiZKArmml33ml998fJio/uwSAJlHR0yA1eW8RI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzVr6+r4i70oxyBNK/ixfySKmTCe7qau5cEQACfqZhdERhPfr8
	1lx/flaxCQt172MWwbe6+SAyFX0XEOL4DAiZ7vHLAbYofUDsg3MR350P
X-Gm-Gg: AZFdTZcZRbf8HPVutSJV7+Nl8jZnYqQLN2wfNzRySbUG430S4TVjjsFkeAe9/C8aguN
	npWOyTKF9S+XrF30V7Put2izEicNtbf1Oq+GujIU1od7JU1VPqF/SGvPfeS0DZ6GkDmNeZ7cGuO
	T9dlkAw4U5ema2T8KR5Jm4PykZrhbP6m92+y6Dnpfth9tbnQLPxb9ehZ+Y//3onLaiWPrc+NuPU
	0E63FQUPhHyoSVhZKHOGd5uAxCs7LMVn++tEUqRZVLB35Gb6xEEqN0JxQA/ZoeFG6+P75hGrLag
	wywYX/wn4NlzFOW00Ne3ii0/tNsy2gtkkZ6dikg96+XS5qSa19LM0VGeRUsn02MyIxJQ5eSDY3X
	8jM1umQtMB5HsZLpKeRmLWEgzf5Ii4P9/kROVfg+gv3hFgDUVoGmUFUZhlXlnRAM7t6BRn2anRI
	RUSPfM9IGaM3G9OybktdOHC4BcAUdryIuFFLEfhHT+5wK8y83q+gSNRvVKUQtmCwpitwvfGDmQn
	T9CEybI3/TagzW4JDPm8toVUpxOg1w7ItsA8hX1YP3Ljnzp++h+1BNk+pEH0Gio7PV1ZqkPmJjd
	H/EnyRhFZyn1SE34sN59UsTMQCLf0QicUlNrVmJAz+GC/edtfhCUAJzD8czvJvpsMIP75XQzSXL
	9Cgcsme0C+6ONZ5YcQPE4ez7zz0uuG+xENnSnbSGnguI=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr3933542a91.39.1796460165175;
        Sat, 05 Dec 2026 00:42:45 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 2/5] ARM: dts: bcm47622: Add GPIO blocks
Date: Sat,  5 Dec 2026 16:42:18 +0800
Message-ID: <20261205084221.1564842-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 has four MMIO GPIO register banks compatible with
brcm,bcm6345-gpio.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f7953effc1..f0359f7ae8 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,47 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		/* GPIOs 0 .. 31 */
+		gpio0: gpio@500 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x500 0x04>, <0x520 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 32 .. 63 */
+		gpio1: gpio@504 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x504 0x04>, <0x524 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 64 .. 95 */
+		gpio2: gpio@508 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x508 0x04>, <0x528 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 96 .. 107 */
+		gpio3: gpio@50c {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x50c 0x04>, <0x52c 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			ngpios = <12>;
+			status = "disabled";
+		};
+
 		rng: rng@b80 {
 			compatible = "brcm,iproc-rng200";
 			reg = <0xb80 0x28>;
-- 
2.53.0

