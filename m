Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437031;
	b=Ehf+D+YkgJ4v7ughxFE1pfxVJkk9lHdpqLkUwGD9shaLlY5zbiiulSy93dU2MhAlTGot
	 6xZvdPgEjFynixFTfa4FpWAQ47QzFFiWqsYXtwQz4uEpX+YzALDjnGp1VxHa1hCPsrbiq
	 AchgZhcDUshR9AT70lnfxI8/wjAEK4LEuNw75tXhUbI/EEsaCgYuMZajQrXW7sK2ZQnOf
	 PliDdrS2RE0V6BP3fOdAH/jQMH4Qdh5xPAvPOFjH7BmlxskL8KKBXB8Or/NSKTOuqgBLA
	 7mcvc+iHCMrpbumOOGfI6cYDhADMCgkiQipqfvsT1GrjStdA6QSHLZOv0i8hNn/4ktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
	b=1UtK6iuJA6JQ9xC+Uhts/IBQO+QSq9FvdRgrmGVm2tYuxIlFI6cABlx2fAU5J7sHbCwe
	 gXXMcwgyGctOgYcPDOXwMyTAWgy+Oht8Y64aPfQMU5zK1ASQc6TV16/wTbnN/GrfMkefO
	 XOH36GjRJsa0x+BuPpMlemcRrJuCeNy0KjQDyhRUXyWvyijmpXFKCghHarVcsjYzP961D
	 Dp83DdfgFeXQ0dLJ9SeuPCaPaco3Y72H+hjf4QzbgN6oVAjn+RXB/vfw/DGNUbjRljXgd
	 8o2+EpBM6TiQWNLwx7xWidqpOmr1O0DwcWavhM9GjSHYfXBiUQs9LN8qa4rV3azSPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgcHm4ij;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07F4606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07F4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgcHm4ij
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2259608a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437030; x=1799041830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=ZgcHm4ijyjok82wcKAZDrx5fs/6yt6XPqLaRtErxJwMmVPt1jG1eBtb4SA/puxwvp0
         uP+GcIO3t+r0Naa1u/PwPytx5wq8eRXqqNvy3wHGNtCS7v2bJXWU1QWcjswZoGgDivzJ
         bOhB2wP0PFQJMef53XOdaiukonDE3+qM8kuYLLQiiafAklg+cuiyaglkGYpoZaIe2Z1r
         QqunF8dYwcInunkfDU8AObeyG5Zz6QjBYJoBaY9F9jpmwLVziqQowpn6y85GVxHaVW8y
         /MQod5Sq8NUeDoTEccbg4JJapWUC0+SCwDKz9aCepEH5mII8bb1YklTrZlUPLybJeKsV
         CD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437030; x=1799041830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=UbTtozWuHbdQVuTMlnX9+2whyCcXq63TOY6+pe5boh3pL81TYOBo9FOwoMZ8YEInP8
         X8Wlu9bqp6tewcw5scMak84BrlTQADBtgxRSNncuRGX5mV+GdaPnKR7SgL76VLPetQuU
         5FHwt290rxcLvTm1EeV3Q5s3J8uPZ33zwulezZi4eGnD2RAvYGlL4vM63GZnnogPz8J3
         f2KnEvzsNU3c0q3gV3PBRSHoGORs+RaWUGONTOC1LZpfJXso6dj+CYWpjlvp4q/u08xX
         kkk38maD33S5fluNyCDXGL5MvJWoCUxS/ExniH7pu4IfoNXO+aYu8YotKUgRl06mdVck
         qlTA==
X-Forwarded-Encrypted: i=1; AL+hErEyth8ukcpg3KNk0H5rMT0nQpZePkZRwE0M/ix0BtvDz1y7mBKwEKnV2lU7p1yJm1b7sHGYh1a1+Z/Ku3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzE/m4Hxc5WBdujlUuxKizu2mpKAN+S4BwwPae51EEiGAlIhLX
	jUJTQptLsWwxtId3p+3/Qu9BOsuSOSzBOn4+KAFzxfMXC318gstMx+a0
X-Gm-Gg: AZFdTZejlYJSMDcu815qDCzQjilpdv9YS2KQggw7kxZnkmb7D5GSkNqzduvKaUm4HHZ
	HgpeEcqLUFnkmxhj+gLLp6a+STvvmn7khj4csJfdnw5voO+27+iPbqUr7+WaZtB0YkxqikusDzY
	QuNOHqop9/ZCe1ZCm+zRvVPLxLiT6Y8sj0KZW8W1zxjYyoc41+KwkMTEDxmu2or4D5PfNZOAp0c
	pfd0nRbdQm3Zw6n7lehgk8S9Db0+IMHOx1qmgypqE47hPpMqusAh/OUhWtsSTC7hg91PPxoez11
	tZasT0XbYG1gjb/xRRkBW3Iy4FrB2ymBOD5dEvtdXdE/CuDEVrJFky9jyYg6ezDfYxxi9JLzsDw
	VENyWSRTa8/HfFdpDzVXw5lYxam8CPyR193tIkdmYmbM6v0bzv0ZVZIU3OskXTeszMM8l08cUtD
	Jx9DHxyUCe33ptPVwIJ+0NdPvFEgB6qOZACWTjkmYiBLpoiCGh06BvUuneeK3ztXRX4AtFUT4Er
	VUPgwSf0g4cggPY/h71tzvo1pkTIvfdFPpgkkY3+kjT/Sv+BCy5KmAZ4p0CjFpj6k6E6FSR/V7j
	VETlZ2BMNA8KtW5JhUEx0pYGLLlv7hiEH0O1cFxFZbNiYdMmufAHfo1K4CiHzKrjMgYto2ygRPc
	hGuDY9UqYcD8p4p3U+pjh
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr14045396a91.49.1798437030239;
        Sun, 27 Dec 2026 21:50:30 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm12446141a91.3.2026.12.27.21.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:50:29 -0800 (PST)
From: Cosmo Chou <chou.cosmo@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	tan.siewert@9elements.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	cosmo.chou@quantatw.com,
	Cosmo Chou <chou.cosmo@gmail.com>
Subject: [PATCH v2] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Mon, 28 Dec 2026 13:50:21 +0800
Message-ID: <20261228055021.24152-1-chou.cosmo@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.
Drop the unused GPIO line names for these pins (GPIOF0-GPIOF5).

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
Changes in v2:
- Drop the unused GPIOF0-GPIOF5 line names, these pins are used as PWM
- Link to v1: https://lore.kernel.org/all/20261223125527.1800305-1-chou.cosmo@gmail.com/

 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 56 +++++++++++++++++--
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..2b7369787741 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
@@ -205,6 +205,26 @@ iio-hwmon {
 			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
 	};
 
+	pwm-fan0 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 0 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan1 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 1 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan2 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 2 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan3 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 3 40000 0>;	/* 25 kHz */
+	};
+
 	sled1_gpio_leds {
 		compatible = "gpio-leds";
 
@@ -1471,10 +1491,7 @@ &gpio0 {
 	/*C0-C7*/	"","","","","","","","",
 	/*D0-D7*/	"","","","","","","","",
 	/*E0-E7*/	"","","","","","","","",
-	/*F0-F7*/	"BMC_SLED1_STCK","BMC_SLED2_STCK",
-			"BMC_SLED3_STCK","BMC_SLED4_STCK",
-			"BMC_SLED5_STCK","BMC_SLED6_STCK",
-			"","",
+	/*F0-F7*/	"","","","","","","","",
 	/*G0-G7*/	"BSM_FRU_WP","SWITCH_FRU_MUX","","FM_SOL_UART_CH_SEL",
 			"PWRGD_P1V05_VDDCORE","PWRGD_P1V5_VDD","","",
 	/*H0-H7*/	"presence-riser1","presence-riser2",
@@ -1582,3 +1599,34 @@ &wdt1 {
 
 	status = "okay";
 };
+
+&pwm_tach {
+	pinctrl-0 = <&pinctrl_pwm0_default &pinctrl_pwm1_default
+		     &pinctrl_pwm2_default &pinctrl_pwm3_default
+		     &pinctrl_pwm8g0_default &pinctrl_pwm9g0_default
+		     &pinctrl_pwm10g0_default &pinctrl_pwm11g0_default
+		     &pinctrl_pwm12g0_default &pinctrl_pwm13g0_default
+		     &pinctrl_tach0_default &pinctrl_tach1_default
+		     &pinctrl_tach2_default &pinctrl_tach3_default
+		     &pinctrl_tach4_default &pinctrl_tach5_default
+		     &pinctrl_tach6_default &pinctrl_tach7_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	fan-0 {
+		tach-ch = /bits/ 8 <0x00 0x01>;
+	};
+
+	fan-1 {
+		tach-ch = /bits/ 8 <0x02 0x03>;
+	};
+
+	fan-2 {
+		tach-ch = /bits/ 8 <0x04 0x05>;
+	};
+
+	fan-3 {
+		tach-ch = /bits/ 8 <0x06 0x07>;
+	};
+};
-- 
2.43.0

