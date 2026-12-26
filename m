Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277711;
	b=XTGKJfjXYwkxf9w6DiOUwCR1cg/43uXYa7XGpib9omkv/BySdQOlKxCMXv8/RTYpqALk
	 4G3J8iqT57dqa3oAq/S1S36j7h+fE+44mi3oBz4Pd3Nd8jW2HZrQBkDrG4aI9qgwXeBSZ
	 9Yk5cnj8eb7CCaVYK/+eB03X2vi1an5bgbHakfRwTsSEm3Oz6dyXJm5QN5Ho783/sX06B
	 /f6NHxm0yNr1O4G2F77P5hoIQ7GNxSIKJkb/f29gTNGmjn2+OgWGsYCW19GcLvmBcCU3k
	 1S8xbeV/mnQGXVEVRyV/3wEi+Ze8dS6XmGpke6EbzZfHriMCZgnMATiPci/fRpYccuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
	b=orKUW1uGdwDRUalbefCecVZopt0LHHLsWu7f9akS+szURclyB7onY1zwgimJzG5rqoUQ
	 4MWT38OGhoGruvhtuK6iH/i7r+KLGkAlEGwLp1LrLEnByy5rENJFdNcOEwTNjT4YN6teE
	 Xfb1xrwG5f3WiKlGByDfu7s9ncfEtSAiTM5tFrRkCXUfxmTJficHwD/FypwLLmuFrFhTc
	 jgCwa6T/uDtrqeSc98gutxkzOH6Ydoh4xAgf3x2WycC3+rGa5c+H3bpWhQMioM36d5rCk
	 72Yt2YGo7dIEHNPgsq5MKJ6KVi6TN857d8cE3ja2N1vhs7EKcNEr3RuDiVSMyWEvJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puyx81iA;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5215606A324
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5215606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puyx81iA
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4580774a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277709; x=1798882509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
        b=Puyx81iASLWz6z80pYlnpJDcz1HJayzRVHIRpbm44ayTPZ0bZrZTFyIwe1TILpjIrU
         NwIY9ZoZZcP2zlsPt/PLKwza2K2wQG+iPNCYp3FtddT37MdGM3HYvM5dj+xlnWQ6yBzO
         REeIP0n3srrvwTj6fWY8gt8EpF8bJvCplLahdTXMfdSFf8n//IZk104oSlzCrrzTERT/
         HmkKJ/xDftLthprKvXdLoN9LAjhD7J1wfmwXj3x2InFEC9pdU09RMcZ1kcRyRTi3mKw1
         ieNGE/P+yADgtl27rldFt5vrwGre3ZkfUHHzI9McA7wwBqCVWqA8q6WicB5+/GF3k3Fh
         xgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277709; x=1798882509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
        b=Ro8x1QlvgykU7F5RcMi9idgTlu2653iZ4llm+rzMpXsHk6l0lCyinNtQFBcePyIDbS
         QHAOGGucV7ZC+6Iuz3tvl92pKORdmmnxxyoci4Ut6dqYip6pb9Cr1+6OIXyquDTMb7A8
         vOnxwYPospGQJzFWHMmMwV1mhCTZTdBuB/AH+ofdJ+llycAw6fSa3g/WCce9SeClgBFS
         es+O3QywSFAm/wRJ5qL5ynF5h6KTfWMjV1Chy9hs3FUot4IAx5GZha5JwP3ECA480mPA
         4v+Uqvy+qkJmdTwY/wAsI9kgMM6/eiBeFWIDyVwRDttLC9d15Dd7/xmtkOmiOronrSkH
         G2FQ==
X-Forwarded-Encrypted: i=1; AL+hErEGHIlE+r2rEL8jAZcQO6ZyTNaNH5llgeNcx2T360HkTVr7JaKkpEFgmUGw6BGdRBSA6RX2HJR/oORnDUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcBYwRp/N/ronVpv1G1zicjzPlFbF/CzI1kGaz6U8q3S1ekt/b
	61ESErv9u4iankQz8InMwk2YW3YnkWgdF1/HHgjXkx3Ltmfb+UBaErYHQmQBbUdX5Jw=
X-Gm-Gg: AZFdTZcZlPQL627/82K/5DjUMWM4nA44KBqlmDF40fDGCDprEh4fvdZd7KxpUImzeoZ
	tDpIgKfGun7H6rb04tkka3+/qCfNWqwGaAUxx/Tn1Id8pE2iN6kCm9UEDPHrLgt0b31BWawqSMN
	klg9YNbf4zmyZrhVHCx2eNDzmGAggcTr5pBI+ZsWLW1XOeQvdAjMEp8REMVoUyZY/nJh3p4DTT5
	fwBRrCiNcl1Tex5zhQw5qAcH4C5DUkWYhrVfvgDdQG6cE1QmHKNWXRkLXnPcloOKsUCApJq2yCw
	gECgPL5tFHdhaqnln2EzNMJh8j5Exo00UmkYmAI7Vw9hEWGPU1Mt6qXeQ4LxrRlJ1xeVgVjPL5+
	NSDBjm7m3acsudRklcvj/FH+sMSWFK3w6+71kD8MGdMUfVo0OJZnT/iB+BWzKhm6c33fQ9113aJ
	pbHWtKJcVAJeQrXZBirUngUnk4Rr69ECAL0yGiIO7j3mH9l3PyOGVELzm1u/J4yQUCxFPUhymCF
	SwiQiFtbtMi3XQQO5xwcahrXGcZzVdrjDLHZvwOHy+kRYWEo8iebuPM8XryF7EsaQXihXeNJKwa
	zTApBWkUE7BcfFo0+aDHHg8Fid0n+9aIu5TxlY0Qgv0KIg==
X-Received: by 2002:a05:6402:42ca:b0:6da:7d63:98ee with SMTP id 4fb4d7f45d1cf-6da7d63a2c4mr669086a12.18.1798277709225;
        Sat, 26 Dec 2026 01:35:09 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:08 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] arm64: dts: qcom: sm6125: Add TSENS and thermal zones
Date: Sat, 26 Dec 2026 12:34:59 +0300
Message-ID: <20261226093459.3957913-3-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has one TSENS v2 controller with 16 sensor IDs. Describe its
TM and SROT register regions and the separate threshold and critical
interrupts so the thermal driver can read die temperatures.

Use the sensor assignments from Xiaomi's downstream trinket device
tree. It does not reference sensor 5, so leave that ID unmapped.
Sensors 9 through 12 monitor CPUs 4 through 7 respectively. Connect
each of these zones to the corresponding CPU for passive cooling.

Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket.dtsi#L1151-L1159
Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket-thermal.dtsi#L209-L563
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Sort the thermal zones, adjust property order and spacing, and
    cite the downstream sources. The binding does not assign sensor
    IDs. The register sizes and trip settings are unchanged from v2.
v2: Add CPU cooling maps and use 4 KiB TM and SROT ranges. Do not
    carry the v1 Reviewed-by after these changes.

An OpenAI coding assistant compared the sources, prepared the v3
patch and message and ran the host checks. The Mi A3 observations
in the cover letter predate this revision.

 arch/arm64/boot/dts/qcom/sm6125.dtsi | 338 ++++++++++++++++++++++
 1 file changed, 338 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index 5f558b54807e..7b1fcb95f2aa 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&intc>;
@@ -45,6 +46,8 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
+
 			l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -59,6 +62,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu2: cpu@2 {
@@ -68,6 +72,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu3: cpu@3 {
@@ -77,6 +82,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu4: cpu@100 {
@@ -86,6 +92,8 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
+
 			l2_1: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -100,6 +108,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu6: cpu@102 {
@@ -109,6 +118,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu7: cpu@103 {
@@ -118,6 +128,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu-map {
@@ -720,6 +731,17 @@
 			#interrupt-cells = <4>;
 		};
 
+		tsens0: thermal-sensor@4411000 {
+			compatible = "qcom,sm6125-tsens", "qcom,tsens-v2";
+			reg = <0x0 0x04411000 0x0 0x1000>,
+			      <0x0 0x04410000 0x0 0x1000>;
+			interrupts = <GIC_SPI 275 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "uplow", "critical";
+			#thermal-sensor-cells = <1>;
+			#qcom,sensors = <16>;
+		};
+
 		rpm_msg_ram: sram@45f0000 {
 			compatible = "qcom,rpm-msg-ram";
 			reg = <0x0 0x045f0000 0x0 0x7000>;
@@ -1635,6 +1657,322 @@
 		};
 	};
 
+	thermal-zones {
+		aoss0-thermal {
+			thermal-sensors = <&tsens0 0>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		camera-thermal {
+			thermal-sensors = <&tsens0 3>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cdsp-thermal {
+			thermal-sensors = <&tsens0 1>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu4-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 9>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu4_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu4_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu5-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 10>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu5_alert0>;
+					cooling-device = <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu5_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu6-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 11>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu6_alert0>;
+					cooling-device = <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu6_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu7-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 12>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu7_alert0>;
+					cooling-device = <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu7_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss0-thermal {
+			thermal-sensors = <&tsens0 6>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss1-thermal {
+			thermal-sensors = <&tsens0 7>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss2-thermal {
+			thermal-sensors = <&tsens0 8>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		display-thermal {
+			thermal-sensors = <&tsens0 14>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		gpu-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 15>;
+
+			trips {
+				trip-point0 {
+					temperature = <85000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point2 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		modem0-thermal {
+			thermal-sensors = <&tsens0 13>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		video-thermal {
+			thermal-sensors = <&tsens0 4>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		wlan-thermal {
+			thermal-sensors = <&tsens0 2>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 1 IRQ_TYPE_LEVEL_LOW>,
