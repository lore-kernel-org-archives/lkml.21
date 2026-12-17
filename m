Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546865;
	b=kYF3DOk9v0sLkxmFfjK97IylmiBau89U+D2u035V3q12viXGNoH2Vb+hOtHBrQF56T/1
	 Ys/L5zlgepND3t1zH0IGV22FeU9m5JMXwSNHN49LSJegkF6O4xija6S+J1rIOHSDuiGF5
	 yaWHbfZqeXL/hadY0xHrMAgjdtvHc508rde5nwHq7SNmLEWA1Hl49uu3C6uXcvcJg5ank
	 tpZVlgm4DVV52ZgIxTs/ss5Vp0XH4Fa27v4/wDJr9Cbo6M8PCKuLi33wdO2+B6chGuJH3
	 qULkl6147+8v3cqP0bOJEFmU9ojneGNLYu/T+/4ZQaDkZqUCALpIxDZV1Ld5RPIKpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
	b=IGqSNs+HUJI0/RRJheLqEoqKp4uQgBxHJa9iLn6FVG82ewMzbzDy+OwkbQITPcaSQlzj
	 62egYpFqwTmVrNTVxRJe6J5tEJAaTHR+fwoxCPgqSVtgZwva6AurARuWY666wE7wKIaI7
	 zJ5aHFOEBuu8r21lTu5LaoIIkcAQW/JVPUz3T3a8PHB97uRY/+RBBE2acozPuiYE9Sbe9
	 qp/LEltxrFzhjVQJjanVornhUdganYC2RwZScUkwsW397gBMDuCWb1AsdAK+qvffIVLgL
	 FS1bR9b2GkKX6QtgM7JGw3c0ixd9uJd8bAeV6bkseytTnju+07+Kr9okvUjEqcXnIdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB39A60A5BC8
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB39A60A5BC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so1617806a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=Qxvq3TLXzZqgJGUZVz12a7A2noEcjE0Hz3WmDc01KTSOS+sR0icfbYJSY1FjsojdNK
         37hZie/IzfEIE7LVx6yGsWpzH6YZKDQ3JuT/PrelTG7ZnvFIHtEC50jFG0a0q9cPWIBX
         74iG0dAeDnsZuljhFs1ewY2IwsQfxlbFnic4Mq2PHb1LQ/SpgMVXESsSeoEuafLaezvC
         rDVq+O+md4D0w3H2AUX7vXgzzGmjpJ3YayQvONHXfFqKivxSZuMEGWxOKtkkYlsUmT4w
         InB8hGdsPL01gQ3As4jOkC7QxBnOVZF2jie3dvkClxtHz4nDMGnfxSO0VOq/7wTD0gGY
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=JISZfj84t57atv8/nknU5G575WGOS1B0i2CacR1iKiS2Y458bLtQG1t3TYgu95sa5m
         Kh8O5R99fazfTLpdWUBbaDiPyqLjvHlZUZxTRGtqURFAy3URXGFSYkX8P9UpczCUQ3SF
         +DR3kyIufcnS0AblHNc89AKqfxTBM8VY5whQ0/CdqUl0THBk5pv/8UgZaQzYEeRx60FG
         ZfG/rGgSUi0ttMYWpIDvI1S0DgeRpI5V1Qg+38aQwZckdPpCZMI0L0jJFIyAgpVe/7bp
         0e9VshrqapLKoIgEslwVLbq46ab8RdrjnQ0m8FUlB+0Xqf22QREjwjZQae1AeyRHipiU
         3H8g==
X-Forwarded-Encrypted: i=1; AL+hErFo6Yq+h0wx2e5gNfr5pxWoOpaU6UxmU0cPnZW0meT5TXl0A9bK+UOt7dsqgjHgynbSGk/Mg0g8BXkXiYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFulVnRNh7+PTGNPALnCUhDe6TpVvL/3WQr/7R3Op/KFmO7YGnR
	b/g2LEh/dgs63Y/LGsM0itNWw1Z+1lYK6mGuaxclJza3G8/ARhPwHwL3PihFvB/duas=
X-Gm-Gg: AZFdTZezNAURtVgeCxWTmgfN8EnbBzjyW1ZPEFmycBEOe3y8qSogysf1S0olTXoRrDR
	5TGLJIRr3EZI9yaEGg9qrzhsG2mfbBLWJYckqrhV5JVp9RQHEL/K+6VEXuFhECu90GN6UoS9QYt
	LezNVbPPP2ozY8DVMEzZvvOIGLncrr38LTZpwP7t1y1SxqU9dRqUmTAO4aoFvjVNT/LWx1WZMkH
	RWae2G40KEypX1s+ogObpnQ4MWZ9aByiEHAMjdE9xT50BVJydntx3FOlx1iLH0M6AaKheviPFNm
	OWkXPgpw80NkK6V/JmuDNj972/j21zHoAp/YxrY18OE3fYNVx8hkUUNpS12aEEKPlw/N/rgPjDt
	9/HrlnfwTt703gT7XJPWgIvvdHHLP5bIOROAo6IMEa0m/x5o5ZWkY7EoSX2Or4TKMm3tXggfo/P
	HPibbcL1tnvZwPHhz+oaJODKzxS4yaLxQXSAwzKL1kZmZhBYTwEtmTfl8G1WpAbIZAM9RcwF9WI
	EVm0Us3IKXGRD+YQ8bWaY3GoEIHJ2GSg82sCVisxQhcGZvm9KM9AeNNntqVE6yT6X80V+BYGIcy
	AnmAWai5+H2L0lr5AaGtP9EU5mCkS2Jt0ZaXElU+B2xOj3+iAmGKlrIT9WhnatgL7qhDt/X2HMc
	EwsBbIZTYYc1bOyolM2nOSPESpOxDkzFk9tfjk9k=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
 and hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog

