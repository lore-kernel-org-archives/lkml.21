Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639476;
	b=cn+JHMrrNCIkPSGC8yR0gLKR2wW3jYs8j5bQnI27F8KqcvpX3pHw93sRMSkDvGS2Q8zX
	 RT3yhiFsoaIIzGOeakp3nrqkTxCrr8yoF0sn0PIe7xk5zpo0jEnyHXmx589C8RdIeeha0
	 ctb5f5MbkPc8j8FTkLV9uulCSKh8UYWxVSw5raj60eP9bdVj2/C4/Ux19ZcFUa7y2Vrjm
	 sI/l6AUEy5OaXj3F5raSaMp6kiYS2/KlXvYD7itWfIC+1mRgTXd54Xhi5NhuZS9GvuwDT
	 Ct8ED8qagJ/cHSLrhlbKFl2DncNuyTVuiID1J2NWqWYKPtEuTRosjOMvVinz3GBMqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
	b=2fqYwStCyK+WyyFTlYz+veWc/WojlQwmrLiTKqEIgRN/cP6Qb7/deii+07c95T+kQPDI
	 DUtYM9+xrCHLzCTdCatREgRUjxnSmFNX9m91zR8nfdXndFNgwSicj30yGxvBKjZ27GIMG
	 f2zDd8aLCTWV9/pVvAHQyrJyHDOVZusK4fEajG+n8aZSdTULK5K0QUFehkPEyepWbZU8A
	 4FUtA+0VGYH+cQklHZBWXIjbWniW/3SaMNRlGok0Nw5LXh58yrBWraM5nb4Q5ck2vkY37
	 0kvgQ51jaW6oiUIRyY23yLBYEkcCy2tbwKpFq+kio2ech31oLQjjbcye38ezHfu0JPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0489606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0489606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so51339805e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639474; x=1799244274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=GHl7Be4kvvge6Zrv3MYHpLN1Jb9qk0nY8NffQXMy2iVEOGLARoBOglM35Ucl0VXDRg
         I2GJ8zsBpv6fM4Jj35nZ1g7zz4GGeKQYXx5WZIZerGMWBfeq0D5YG6PbLfvhBZ0BO0GW
         S9vmQCEr+0GS//3fZTPReCfFTSQbcyIqlLoPKqrqeuA62YIDQVHA6gxqWzbG3YHT+Zs5
         SYm/F+SQJMmYcLHoHDVnwx072dO3VtWRNoVL9NAQAJJYfF2aharQg5C2tDeMeta4zGmv
         PzmelBotKo9ZD+GLyrXpkLmZpHyfuLqaex4glx8UVo2jG8KV0ZCX+lLB6a1CWC225aSU
         Setg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639474; x=1799244274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=r8LvnXsABydZ4uPVO2I03VHRLM9F97TWT2unbbmcIXXjVzcMljRwQV+tZzGYMzGa4T
         hch4+uUoPahPA7hgyLen28kHBJ6gXkJMdBrcvEcukM7ieaHUgUMzqnjFx+Kz3JekOr0v
         aTwNzY7R1RJ/TkqpxPM5KMrzNII1bpse7kj67oymLpJNUvepYC4pikiWygIsG4I1X2az
         qrEQ9nzvXMWepvxDsGXkrDoW1x7h6ycRhF2b1bB290v2T03WCASAR/WlKKXFmmuZ7KMG
         n7pe7pi/+RiwMkfaZe6Mstv9RZ1J/m7hdFYNowQOyfhZ/2hUeRWsK/4MK7Wv9VcrnqDJ
         371Q==
X-Forwarded-Encrypted: i=1; AL+hErEJ/X9Ska8HQh8Scbfn9mIVhlyysOvtwm9STn4U/vlTWwE1dzHr5qECE17ZgwY3ecxN8G3orEO99+3egWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbJmIfVTqEOq9jlWoDBOS+KANAOpYqmdcupTVfiywYtAomUQZd
	eYM5YA+yS1k+xlqaK5D9E/oIKnj5XJbNORXvW8S6mVzMS+m1SrTlTPPU
X-Gm-Gg: AZFdTZcFPBr1c1ofIgIuBpdpgbPpj7hDgDo3DST2siARHMpSxhSpLYP02eJAsAwOMbV
	vZnQVg7BCCSPs2pofxdyuHQMxeNu/zq9le9lQuSD17I77R51YHFw/QYMLXZ/O3f45qc61R/k2DG
	INRQN6+YSfXtdfDu3kuIPTcYWP28Z203a/YJRfL/wkPBN6okdnIThvmakJsDwNMs6IW05qtMqzV
	wUFuGVdDlYRBRYgUXnIW3K7+/vqGpSYLJURTZskJPngUZDoN1GwgQ/2QpaZj9GrQzIPZoIMm7T5
	feQhASVq5iKBCl3OPbr14QS0j/Yj4+eszNbBCI47XXl48FVYi1CU2qOh240bMPiGIzeZhIyIuMQ
	Pt+RPWW5TKTN3LEDhyhUhD7I/uupVQHcFJ7oWa3K3p30L0W/uMofutQvrNKEy3xiM4u++pej8IR
	ZYTpJZ+981vKM2ooPjlkjoMvRV2vM9ezvJqTlqyX8AQEE75O+AxrjNvjLa7Z9Q86vhA4jSfF2l7
	QY+PyAP3EYvv2mwf2xz7n9tBAfrdAmgYVXSv46Q6R/FeJ3ArbvDr7JRiXBbGE/U3oFPyzCSVmGm
	Lfg6PR0ogqtzaTAmy1tG9RxTKdCeyypvfrT5qE/x6w==
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr413384105e9.28.1798639474102;
        Wed, 30 Dec 2026 06:04:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node
Date: Wed, 30 Dec 2026 14:04:07 +0000
Message-ID: <20261230140407.72041-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 86 ++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..96f49a2b4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8250.dtsi"
@@ -79,6 +80,17 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	camera_wide_vana: camera-wide-vana-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "camera_wide_vana";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		regulator-enable-ramp-delay = <135>;
+		enable-active-high;
+		gpio = <&tlmm 31 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_bob>;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -342,7 +354,14 @@ vreg_l1c_1p8: ldo1 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 
-		/* L2-4 are unused. */
+		/* L2 and L4 are unused. */
+
+		vreg_l3c_1p2: ldo3 {
+			regulator-name = "vreg_l3c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
 
 		vreg_l5c_1p8: ldo5 {
 			regulator-name = "vreg_l5c_1p8";
@@ -401,6 +420,62 @@ vreg_l11c_3p0: ldo11 {
 	};
 };
 
+&camcc {
+	status = "okay";
+};
+
+&camss {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+
+	ports {
+		port@1 {
+			csiphy1_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1 2 3>;
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				remote-endpoint = <&camera_ov13b10_ep>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	camera_wide: camera@10 {
+		compatible = "ovti,ov13b10";
+		reg = <0x10>;
+
+		avdd-supply = <&camera_wide_vana>;
+		dvdd-supply = <&vreg_l3c_1p2>;
+		dovdd-supply = <&vreg_l1c_1p8>;
+
+		clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		clock-frequency = <19200000>;
+
+		reset-gpios = <&tlmm 93 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&mclk0_active>;
+		pinctrl-names = "default";
+
+		orientation = <1>; /* Rear facing */
+		rotation = <270>;
+
+		port {
+			camera_ov13b10_ep: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <560000000>;
+				remote-endpoint = <&csiphy1_ep>;
+			};
+		};
+	};
+};
+
 &cdsp {
 	firmware-name = "qcom/sm8250/xiaomi/pipa/cdsp.mbn";
 	status = "okay";
@@ -498,6 +573,15 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	mclk0_active: mclk0-active-state {
+		pins = "gpio94";
+		function = "cam_mclk";
+		bias-disable;
+		drive-strength = <2>;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

