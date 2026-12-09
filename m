Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825931;
	b=GhLBtwnXf/85TIrFrShHqCaWyKr7f57LbBdCN72cgugkcEvtN27DvoSCOzSOa9EpITok
	 WVQq5zsOeqa/S317fzPHov+AqJ2Go/cF3jxizVU7Ov8yxurMJss4QIiaewXhWG6gOtC2h
	 oEokyFy1fNfszUroCAq2uqF0EpJRkiUXjlHhHoXRkzB7/zO9FUDl6ES7dwBzEJJqIqt76
	 6oyGPUlcX/J2J9i9IXtmJn/O6sgEl9mTfnRHkK/xgKob+VOk1e3zloCBbvoUJQdzYS/Tl
	 4wsfDeC8uPJdr6DyukTf3iLvtlblN/SjZ+O/II44W2dvt/KtxQd7OTyzKLTmip7Db0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
	b=XBH26CK3K6HLIttMW/u7ZoUHPPVHpX9p6S0mZypaVNyTtdQECDFHnuobxed9zgPBrEbB
	 47kp631ByoWO2ATubGmQi3dKxeiTk/C0PkCBgaeaHw8foGRg0r0RatuldtxXhu5SKLebK
	 mnWJ0ysHjmsvlMqSFYnPf4Fh4grnCCur+HAcz+ABI2tMuA2axAgtTFYd1oX+XEyJBmQ0H
	 Iw8Oik5AhDVjAnY0O7yryoQA5w8Ubni//l7JrnLwx74INztubjQWrKG0EINsea5uBcWKP
	 KTL2tCddQYvPf1GZNpOqRoMLRwsDBD+HRIxaaO7P3d0yaiOoMjQDcZ9+2j0OD+BEe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="18TCW/L3";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3822606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3822606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=18TCW/L3
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6d290b10a35so408542eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825929; x=1797430729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=18TCW/L3ViUnJkqXz611Pn/oYitbXB1SkAd6WL2Q0p9vDDdjQw9mU9tzW6XBghIZ83
         1nvfo95qyT/iWA0QcnOviy+kpBBqHFsJtpRNwj0/F//H+ASZgjbadDfoFTr0ScMeNdnd
         q0tkmHLR0yxoGQZdJDz5k2x18zt8YzJ+0XhDbtPcHjXGgWJysLtmORJLRT3rMaT9VAYj
         1jOQ2ZhiGQmWYhm8vVfZwd5aE9nCtzigKNvtD4JIAbd+jDXpB2lR66tenfqI5m1S17pr
         jaBwai04iBUthgYGM09D70IbtYbGJPMEMgNfJd7lXytSyLsXAlr3xXGM+ndzqHMnzsEI
         C1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825929; x=1797430729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=FFQJe33PjlrZ1egM4oRcGxozkzTgVcxhv4Nfjz/joa5g52llWLTmts52GgO6Onl2aq
         P9jvql+caY9C28xa+BQvmmxbVJez3wtPO5ZhLGr9m0iRO151XO7dBOEL1qmtjxxw532N
         nkyymELotqTw0m3ddNGQQhl5hwpLRsGoLoaq18lJUnC6vKvl27mdS3M4exemiqAGVd1N
         XB7Kq+WdhhoeJSYrmIQbBIyGcuZ/ol2Vtf6B0s0sb7pdCK901ihqPUDp4u0r7HX8PL9J
         wDhyRNdVLDwlWfOnYmNSaiVozh6p0ET1Ucla2Ol+rxA3rm7ftZn6kvIMp/040aqEG2UK
         Xicw==
X-Forwarded-Encrypted: i=1; AL+hErGtFxhxl2xCk6r/agpN1d/VZW/03S+P3suv5+bfxoriTtV7HLECEp1vBu4dchS5Or5nm2z2ptKcylLe5yY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zFjhGnJeILHz7c0v9bIRTmTci87/Vtwq6kvgLWXjrmjLvY4C2
	WM1+Er0AYzqop0P2BWauu1MnrpA6SWzxpopTsMkUQRj7kynW3YM38fg9l2nDyZ6svUw=
X-Gm-Gg: AZFdTZdXhObp8xcm5kd4pc7dvmnRr+m3W9ME+hZFf9nzgMLdFPvQBUU8Jqri0pPKEMA
	GCrac97lLefbshIxk8PPdhoUzWfx///ocnn+10Mhac0aZH7FYKMDOdVdu6IwvTPpovUQWy298Eq
	sjMINbKw0TUpjeshhiuzpHzI78GdBtsh/m6qSm7lPn5hBwMtzOA0lGlUMCJlJNWTUvklul7BSWb
	yri2LsCFJXcVlZiwnIEahI0qwFKsC9wkgoEuLtyVlAjhK5NTkidjx5aatcPdhiiPlZfe3ZLPjsj
	98OEnij/nR/q9+ccuYl0bosnSmy8Tmx+M9ohFRZkWHfuccWWgtJtA6uqnv2kzM0fUCtgEZHjX6/
	64qVYsOERZS6BiyMvi97LJITVLe0oq814zi/K7rYVA04wDDuzTDjsHY54krn1yV6tV3E9Zsu2rl
	Vv0KQ9qbCHr7Sw0nZCyV3ToycsiZJWFhp8EMxxZhIWGcX2Qa/Akkf4EruBmE3i/qeiWvRLsB8uo
	uZp0ZjEFWkho0gsdPpcoeOWdnmfpZUN9jVb4Xxx5UO0/BcUDhhg+fxX5eATaWh63PB23QDfbmje
	kPL0NOo2Kt9p11iHWdeHrWrrEG3OIM2f9J+s
X-Received: by 2002:a05:6820:1343:b0:70d:77b7:686b with SMTP id 006d021491bc7-71c299e59d2mr1982544eaf.40.1796825929585;
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 08:18:37 -0600
Message-ID: <20261209141839.1235590-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d235461..dc62fc487645d 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

