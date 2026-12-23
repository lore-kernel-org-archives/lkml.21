Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030555;
	b=RJtzPDTH9msGQUhCsv40uX0o9JSsVaBwSDkMH1XeS47qNxIUjNutnJXwgOmE2c0jvdtf
	 ss7XkPtO5AZJ7KDpU0Ww20a8KJ0beFxLat8kxo3zpDD6uhXLRwr1PMWQra9yADyhftE8h
	 si53OzmDMlWVYKJUrQTPabiVhODHDuGFIH8wkga14XOQuPtbOUDpfrwwcd2Q3VysbLFXt
	 JV2xlQqjpcNvCixM1U5nklb3SuU6iU6zukjU/PC4i/dW+MEfy7GfTIMTljH6JA0JdsYp5
	 ulWZ6OrPhzg/VnpYjISbidRyTD3mWjylUOEKaY8BEXDdk4j4NkR+uVFE3HmQpvBuo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
	b=P/UxR8C98xw1bD68EmklfkJnGW1qTTTamlIY/JR199tVlSStCFqsuxEKkoETZxALg5St
	 6L3bTrnHKNVLqogCzj63d46dKt1Xu45HKgl20TL6wBbRuQXcTndN/LQ7dvo6K8SeDeTnr
	 OY7xOqKqUX60xacECopmp7HQHa2nY/MKEszEVo/f64WvPZGw2/TxHI85J4tcGML0S/XtL
	 TNhVya5wcTQOsRaanuQ78PUEAiyouNH4MrvezJ8uBCslgEVr0QcQnt4we9SRx9GqOdGC4
	 h1O6p0wTnGJJcu2Rd5J7BmLcak82VwiFPDT0TIpLTSYbuZUXFezCe2aZ5AtaGL4fxqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l75KFAEp;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04E4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l75KFAEp
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71bcc2762so10386315ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030554; x=1798635354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=l75KFAEp+etMUq6gZHiUmhhQUektzswPGXUdVHCqQQGfzUNYfz5thLD1Y4nmvbnmnd
         5ZDBBFx6Ipk0QZDgw11p16qMX42mbhYGZ7QRsdHM0PaQYqxOGijZ6jQmKYWOMLwdudnC
         6EjbbhR3trHSnDjGD/D/vC4EbGkHESMfp+9IPJy4oLYbhjrrUkkTKGOqh2X19vz02sdi
         63BMRzscjsy/LvKoXMFdpT7I2KEMmJ2oxPoRkPBTrXsB2tl5iLY34wlwBlZ8eHRhdC/L
         KyF5vfsuIWJm0v+Eq2OsOTI5kvMQoS00aD5eXz3+j2ONT4Ycx8M9ePs2X9Ke/kOhf/yw
         HgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030554; x=1798635354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=hm97L6f9V40gYmOIBtCDy8YFK28DOnPISHBVdDg1ondvy9ZjjDMOCg7+OdJVFzYPOS
         JxpQyuih9pE6bf3WFk3lICWsJ12UXyHAc6l7+yDjFJ4bfeIWi5rEhINOcFYCCxIOXYQi
         +3TbyebtKEBZRA6/CCEBGTHjdsivB3DiPrLxxodwPxgxTKVbigcjGnezxRaGN3meOIAP
         MfGQaj3eRSIsRBfjDZDoFNM/Y3SpcdJ/CsOdSo0x/U199WMTBpR7PQnEJcrpikpvo+d3
         vbe0BkBmzWlUFcYd1ZUYL3Kft75jElT6NjVTzInq14MV2abXSF8TnsuH/hhWPH0RUYiO
         m6Bg==
X-Forwarded-Encrypted: i=1; AL+hErHGX0EZrM30LlIW4iMjKar+xAC7XQc4I7eTyPXedb8+HSiITqOJkLhCJGXhVyihNiiJ0RAW4Ikfg95qsvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTUSpeUzTQE3mPl2dfPNotXlOS+274f9inWiRbWDoot6S28+Ts
	lmQ7p5OKV6RNOk5eW6hPFQrUbnjCLXmxAgXzGigNfbNNhFMyjS8KyaU1
X-Gm-Gg: AZFdTZdAq7/eOwuvNlIB27RlAqo5mz8nzu0E+4S33GUNufdp1GFiY1htw1c1O4YSACG
	Yy3i6eSENIIeOaXNR8D7dlOqeshRFHQP6Tbe1qSJ6/FEPJQ9z2+gvnobfkZQsCkHydeJN9+M62y
	ak2S34FjGmqwJQPEfYlwjicN7guD4Hzmk24FV2vNwnup/DsJGgt5lvwggxrCXeWbN+ARSetPjDm
	+0FhTa5x1zPnxoebSvltRKB77kxiTnwxazChByrgujOkvoMTH+mLE4KoLnKVTHPj3WmV8HAWbur
	F3LRJsAOxXbe9ZXM6flY5WlmmMhPulV2F1qvZUJhOrVMW758eWqFTF17GnjuFmmFbibtOAlV0oD
	9AJ++3VU7VcoT4pDuzwHSO31lZh9aFvI3REJ6dvwzZTdtr/2fLeefD6Hg1LWjIgTSI8QttfqgcL
	JIKlo25lJSlo8SLoJGd5ZfpG/+ey0bGShFzWxWdTGLqplmQAG090Ri5/PX5A7opIqsT6udvLCGj
	EHXpN6ATZH9W+oQ7vOu1AtfwU1refzPt0OX0sF9DAXc5htOXs/c3QSr4LS2/zo7/gyvisJjMV4q
	HWOO5UNvZxuzyAX7PrNNOxHMN7fz8b1+KDo2K7TdB+ELbQKDR2Ii9zyclyo4fjnaI1uNuoNP12L
	8qwvIx39k5K5XAbNBf+JZ1w==
X-Received: by 2002:a17:902:fc85:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f772356d9amr45959095ad.36.1798030553821;
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm62820715ad.35.2026.12.23.04.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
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
Subject: [PATCH] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Wed, 23 Dec 2026 20:55:27 +0800
Message-ID: <20261223125527.1800305-1-chou.cosmo@gmail.com>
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

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..a394fac10df6 100644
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
 
@@ -1582,3 +1602,34 @@ &wdt1 {
 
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

