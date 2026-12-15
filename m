Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339452;
	b=PECw5Xr4yI2Nu77hPSNYMXzFl2aUucUUURZkXaDh6XE5wPYKwa+vAWDas5WzowpWlh7U
	 FYRnSHZ/4lU6cYalbFjjy5SckzfcxawF438M17BI28Z+erEwewTB7PHf3e2oYy9qmBJ0t
	 aJLLVxbWd88BWcFjTN+yhXeQ/ryZC2jKqTCM25LEBOhvm+ZSLfoUFJktQSJNLYCbWe4Km
	 9/lh+QHFCYfS4ycS51CJ6dBQkZSSGJz2SyBV2F03eE8LP+r3l5Vpd9GD22yD+CUdE92lJ
	 zejx5hHgzgB0uBDI8yaSo6WTy9Ldf2jk0exB+BT/iCHAbMpBmE9z8T4+lHAx3zIgWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
	b=wnJbSga2I4pxVKKTeleOHKg57Q1Kueg4Z6zbx8BuZytwTviu6fCpRR0CT9HafP/37J6c
	 RTCpLEDo9puWFIdytLTTbbFefPA+nPKpL1WQ3irPHPGnHYRiI7LHBRjjwwCfZuGwkQbDx
	 vdO4JVWetSZEMrrkbyy7SOLyNTubE76P8Hk2hUW3YY8UIT7ut3xIaaKj2nM3LFkx8z0mA
	 /YSFP1T6etv5oA8aDJGEjrOEKFLKls81bvMyfx0QDsIL5gapJcX+LOkf0TdLqWguf25Fu
	 HPFp1csutPA3bLIP9xLi7xkByafhs8nzJWFe62hSysHZJ2Wg1/dxjfozsgntGCqQAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="VIHDMkr/";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73A2606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VIHDMkr/
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so754725a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339450; x=1797944250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=VIHDMkr/h2PZcDT6+/d9frH5q4oYnX6zcv26GMwAQPUbHr5JS1CbiVNYWRMuJX1gVl
         EEa0jn210sxMyRujFpQaZGpJ5PiZAoz4YoEmaQopAcT6VWyYocuA+ZTXGcY66y5MHodF
         VFmdqQ2NjsRLNtW0Gd1p2pCaIO4L6IFghxE5bejSOmpfvVfxsd1LtxxlPNDb7GMUNojj
         GIFhb9FvrYDMBn591wIGhAxQ+FCtBHXyDHfb4zW22xZyLe1wL/j1zMASTSeL1Pmqc+fF
         0L1AsajU9XQ6UQ/T0P3hvI1gXOEZpvEW00xPw5gERl5nkA8fjXLYEc267rGuHjom4bL2
         SpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339450; x=1797944250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=QkisFOD6/18ghuR+Et2+u5CzESz3KRBxd7PKh4c/vbtukacMJskwFBdpy5KlPga4ia
         GmYZIVsH6gpLpVFUNEX4HxIi5bcFb550XIZErq4E15TIxaaBIwTvoShf0ivW6N9PNp+C
         WvVbzw4YmFdR3KM6LWN7JzC/RJzmxJozFuQMsELqUrC5TFTqyO0K3yJCya1uzvU+kxXY
         hVJe3WtskYOQy7RUArV8Pu3HlZSgUXePiN/W3XLO8bKJ+ze0A3TqZ+kslFeWnYzAR/Oh
         9kiLIjRPvXDuPVV0GuCrCOgrNSxFCeUDdpxL0t6Qnb2hsnWVhK/sIT1NYCzihAtVyPvE
         DtMw==
X-Forwarded-Encrypted: i=1; AL+hErH3KzmyhKYzTywO9JHrgDJ6BK+IF3uS0gtA4jKfjAUQuAK3Et/OWyJ0L+MWU9d0X/xO6A5MdtwVmSMivww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsEBv/f5ioa07HamYxgz9dbMH4WZNIysnFbxK6onPhSZKoK3vf
	fOPnetTTXoBhxuZUCD2veJEBkxHXD9aexWkN6vLJEXG+0Rg5KbyjcgBfSpuNLD/04tU=
X-Gm-Gg: AZFdTZeAdFcxaWZ8OUm3Aa6pWPB4hR+3YorSGUm5A3bhWoY70hFqx4OW2CW5ULshNSi
	TiLcFQLQqXbJd1PKHKKPGU7GmR6XxDJfyY2LGyQC1pbdEX05btziTsigFLPEHGnle0AAWN+fPex
	utrVdOsDtKb0nULqExKW+9jhP73DRT/nhHWqJW3OW31Vt6sPqQnV0dyyWMGTmOeeiFZ3reRnsfD
	2Kbc3UskItSMAI1caIUl+AGVnwVFONUmPNDBkg0BH5cd6GrGjz82+jWG6a4FrXPhhnmAhKUNk74
	Kz52AJ9sxPq3AJjYJM+QjQJhGjGNIvF/c7EUYPTy0X9RzzLN4Ds3KvJtcXv2mZzMk/wSZNZ6dPu
	r27/9sFxcHaUTCkeEngQO3Ivqg1Df1mYYZzmNSc64HF8vYZL9Zw2ZYl1YltMId5U0O6auiNTFbr
	Vuqdp3YS5Uj3A8JXp4zUceI0DT3gZkdHFKuPkr9W6P4ECaAsia3K74dD6Z3jzJaWc2sdsq5sEzW
	K/DRM8c9GjywYLnPzM+yuq5EvDuFNXTxzctuPA0tXNzu41jYIC2II5UuHdqPEiYWSkfqm8zTjBS
	Nl1Wf7+/ss/1D6tL1z5A1Bir+q0IzgdeEf2a5UHzoNNQmlMnRgYu/mTqwKRMefi7dYl7lvrj005
	NWio1SEDbLVyksmfmtSjfxERZIf2TrnpKnOR6jiI=
X-Received: by 2002:a05:6402:913:b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c7f77a6924mr1335906a12.4.1797339450272;
        Tue, 15 Dec 2026 04:57:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:26 +0000
Subject: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded, and they have no sustainable-power.

A 250 ms polling period is too slow for these clusters: on Pixel 6 with
both Cortex-X1 cores loaded, the big cluster zone rises from 85 °C to
above 100 °C from one sensor reading to the next (about 13 ms apart).
With all eight cores loaded for 60 s under step_wise, the big cluster
zone reaches the hot trip at 100 °C, where the hardware throttles the
CPUs. power_allocator recomputes its power budget only on zone updates,
which outside TMU interrupts happen once per polling period. Without
sustainable-power, it estimates the budget from the lowest OPPs and
keeps the big cluster at 851-984 MHz for about 90% of an 8 s dual-X1
run.

Poll every 10 ms instead. Add sustainable-power, lower the switch-on
trips from 80 °C to 70 °C and raise little-mitigate from 90 °C to
95 °C; these are the values of the vendor kernel's gs101.dtsi
(sustainable_power, switch-on and control temperature), and boards can
override them.

The vendor kernel polls every 50 ms. 50 ms suffices for step_wise, but
not for power_allocator: with the gains it derives from
sustainable-power (100 mW/K above and 200 mW/K below the control
temperature of the big cluster) it oscillates at 50 ms and at 20 ms,
and is only steady at 10 ms. The vendor kernel's own controller uses
60 mW/K. Using the vendor's k_po/k_pu/k_i/integral_cutoff gains via
sysfs stabilizes power_allocator at 50 ms (5-7 interrupts, 92-93 °C,
1.05-1.11 M iter/s), but those gains have no DT binding.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. Measured with
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" and
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" applied; all rows
but the first have sustainable-power and the updated trips applied.

Both Cortex-X1 cores loaded for 8 s, 2 to 10 runs per cell from up to
three boots:

  polling (ms)  step_wise                  power_allocator
  250 (before)  2-6 96-99 °C 1.01-1.12   29-30  81-89 °C 0.48-0.52
  250           4-8 95-99 °C 1.01-1.12   30-32  91-93 °C 0.80-0.87
  50            3-4 93-95 °C 1.09-1.18   97-116 91-93 °C 0.87-1.02
  20            3-4 91-93 °C 1.06-1.15   5-202  90-92 °C 0.79-1.09
  10            3-4 93-95 °C 1.08-1.18   4-6    89-91 °C 1.03-1.14

All eight cores loaded for 60 s, 1 to 7 runs per cell:

  polling (ms)  step_wise                   power_allocator
  250 (before)  11-75 100-101 °C 0.68-0.74  368   84 °C    0.42
  250           44-46 101 °C     0.69-0.73  162   99 °C    0.52
  50            5-6   95-98 °C   0.75-0.80  573   97 °C    0.51
  20            5     92-94 °C   0.71-0.79  5-389 91-92 °C 0.62-0.78
  10            5     91-93 °C   0.70-0.79  4-5   91-92 °C 0.69-0.77

A zone is only polled while its switch-on trip is active (above 70 °C
until cooling below 68 °C), so an idle phone is not polled at all. With
the switch-on trips lowered so that all three zones of an idle phone are
polled continuously, polling takes less than 1% of one CPU at 10 ms,
and the battery current rises by 42-49 mA at 10 ms, 20 ms and 50 ms
alike, and by 24 mA at 250 ms.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index b81c332e6c42..4be34b4087c8 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -12,8 +12,9 @@
 / {
 	thermal-zones {
 		cpucl0-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <200>;
 			thermal-sensors = <&tmu_top 2>;
 
 			cooling-maps {
@@ -28,13 +29,13 @@ map0 {
 
 			trips {
 				little_switch_on: little-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
 
 				little_mitigate: little-mitigate {
-					temperature = <90000>;
+					temperature = <95000>;
 					hysteresis = <5000>;
 					type = "passive";
 				};
@@ -54,8 +55,9 @@ little_critical: little-critical {
 		};
 
 		cpucl1-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <1000>;
 			thermal-sensors = <&tmu_top 1>;
 
 			cooling-maps {
@@ -68,7 +70,7 @@ map0 {
 
 			trips {
 				mid_switch_on: mid-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -94,8 +96,9 @@ mid_critical: mid-critical {
 		};
 
 		cpucl2-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <2000>;
 			thermal-sensors = <&tmu_top 0>;
 
 			cooling-maps {
@@ -108,7 +111,7 @@ map0 {
 
 			trips {
 				big_switch_on: big-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.56.1.987.g2ec0ab4260-goog

