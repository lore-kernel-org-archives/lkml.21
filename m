Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662389;
	b=JFbwUQOjl3Xt7nm77T0/80NPSUCgdul+Yb4r6Q6rNiapC42pZhxJ82Et8KuEn3Tf9w24
	 0VHYwjHfe7xA1ogNl6rg4sjvhnwVd4HtiDTFImseqmoKwGXaikCV0wAyudYY2cUcZbsZ0
	 eTpyJ6KUBhIWf0SJ9KiocCkpQ04BbnU6OxlCLrQyjTkQqcb2XWkQyL+9vpQBO7ozDRX3O
	 dQiTjQZKMTJh87Xq5QnAflDE2fkmjiaUEtBJVWrrPqGsw3eXi9odTsI2jwgGhTrVRjbUG
	 ddVsrJJE2IDq7DkFi1jUPkYzFEO4eguEhw18U37iPSAh5KaU5Jg4T4TM6zqFYxltatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
	b=jYpn4ZfglV0IVhwxLxPms4fpKZNzzH6ypptu6CyuYDu+/lEg+mjr8spsYWGV39dHmB7I
	 SZr0LnVYQJnGg10ysELzkeAsj2rFRUr8N56hThAL8g0zsZCGbtoeDSx5DHWwC3taRE49N
	 OHdrfrZSd8AU0Ljbyw/+lGRjxLzzyz2X7D0p/8zuQ6w62jiEYePqxJTiMy0cHqDt91ETg
	 MvMDBHm8oXaDdy/zPxoDC5cfgrNObgSSs2obXvTxr3B5zfFeCUK4SeguZGo7S90N7eZOy
	 I7gRgTP4rrJ0YV3WbqEzifwH76EemOmSHSA2bPZhPeRjZf4q+WEuXFldj09nSPpptUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="soK6wu/Q";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3426606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3426606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=soK6wu/Q
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3943661a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662387; x=1797267187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=soK6wu/Qq7nGyaCc2bA2BGFJTzsFZflw+jMja7VFW6VzfS5kz6WgMjALHd5+3FGy4M
         ER27angAidjNPYa3fraAKGSGSuXbGbqek0fB62yrOJlzoDrv3ZaAK70yNc4F8DbwJHur
         kSgBz3jvxVi3g6n1WsfZ9o9g8YgDP+Q3NyJU03Dnqjp9ywyYXe4ZdiJJq4whvaz0u21o
         dYXZT4Bf0EdTFPREUvygNb9HY2chUK3sYOLZHzpi4V4+lKhF/m/0uJFTPsjb63H16yyt
         plk7yJ1o0FXUEZqPwSdYuj6SanpCzv8JFUEiEAeHnODuOSpPNiG//FAXyY6/UjbFxCVD
         h/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662387; x=1797267187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=KjRd53XeTBnXOkjHdHDO/hCqPLPhl22ZR/CxTHIufKXlkUScj0Lny9Q7aLvwKdvahd
         lZqr+8eTLZdOUMFD26epCPFTrStLxFUrF9qk/plfgzTExdx0ib2Y5ItrO6bvE5Ik8Qz9
         aeG+qI8Gb6oJ9T0vX7Ro9Il1aYz/gs5CIEqwq4D3x1Mrp/gxA1zncTqZdSpHG4lp9k1U
         T1iOgwPqNoEOxstlnMTz05iPiP1IbZQo+twX+ukBKfq6KAIsG1RGJLMkB8vG8Uc+Oo5k
         N6pg+QaoRklJjkFLWzzCtgc4Y0jgYOkDcIFiQlunxXwo80ucX8VXZlT96+wCk4nsAqpi
         Xs6Q==
X-Forwarded-Encrypted: i=1; AL+hErGnQBFj0Ou9M/awWQSavu+HFE2TyJj3IuURhH+c3nZafi8twQqFj+cOhjststaF7KWBNzDVLV7BBlgTh9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZcercIs+twpxI2Cc0971lyzgy9kGD8VG/xBxWi5NGDi6S6//1
	oHD8/tY+D6/gbsfNuT9MfY1Hs25Mj3Ct3Yr2qAZA3bWviaduH55lfRy1etBCVlsAWfA=
X-Gm-Gg: AZFdTZeyszHAl7f/X/kcgOZ3xhYbbmqAjsQAWn3Ib/tIb9QcvcoEzxc531M3/rrNpsV
	8mWZ75zenQk8YFyJ/7kd3eggwj+VR3k9rPFPVzFfdJi1VcUjR6bi0Cjovg76U1LLetAnZawVfsd
	PfFvsi9wBOVEZ/zReDsPfnJrW+xxE5JhOL2qJw5LmSf4sGeO2mlS5ZWzxn/dozZ58IVI5IUPq/J
	yeiwMNwsC2ehI9zHz5kUdQsX492lirry74JIH6xqC4n1VDF1UjC4+kYineuNBeJu9NSBLzWDRgq
	4OIjMZJka15IaGRAEq+l5rpA5bSf05sjp1PAuS0A8/WJQ/WlNfcVuKiZqkSHvluQK6WXWBCSWpw
	EjJjYTfN46xDsKx3hAMZwLWWnQjNep/7Zo8Py+2PTE/gBrncb0Y0Jjx82BPgOUQOevla9Kdtq3+
	d4R57JgN0bzC3z+AjqUtjicQ9bP3zotV3iKKj3fy+vA9eFUHwBiE+L7+IdyKB1zEwslgBtThX2V
	P3l3/BNffBH+MPqH40UMPl3tAq/Rf39K/T6lM0/iOjkJVyVbyJ5InnJWB5DPGlNW4AUkv/f2vXB
	tHnnyU+HDZXDNjaxYEd5j1M27vidxm6Vg66UnSr4ZtemFTKJIN/cmCDy1cDV1e4ic6lIFRTQEPt
	UJOs/o4QHhIqEPVvPl/V31yLnz211P/s2CD77Xvw=
X-Received: by 2002:a05:6402:249e:b0:6b8:791e:5d4d with SMTP id 4fb4d7f45d1cf-6bcc0c6220bmr6103035a12.27.1796662387534;
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:01 +0000
Subject: [PATCH v3 1/7] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-1-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.915.g69d5ec7298-goog

