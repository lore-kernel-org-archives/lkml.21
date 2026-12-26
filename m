Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290535;
	b=t6yv2kI5mTomOjeV0c6Bt2trn0veA7meX3iWABsgmyAsSmUtbPL6/mdHqNh5pInhTv++
	 weBb/gfRy/rQoD1dDqJzX9Hi7ZhzgVh/zwR6Tt6IvIRS4I5P4gCOb9m7fx0F3bF47RGbJ
	 RzerfyPZdKnLsHSdsZSy5VXhzEZ1hzYZn6qhNrlOi2uVIDzyOm45nrqzTinpwsixq/VoZ
	 M47lo1wEXI2ZpIH1jUMoJDHP/of3dL6GW5s8M0WXX5Thz3wxSarcHlKx9d7p2Mie4Dwwg
	 WKnBSXmP1zeo0GUX+TpiOUHltfIA7RLP4dwWXbM2qy9WyEA0sdO9O+mlsbhJLXqq/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
	b=cQ0STewPSWSoiniBkLsqZcxnAMyEet6Gtzk1lqHwwvvyzBDDgLQN8PuWTMTjoSRi0PhX
	 7OIYxSf1CDowav9CJBH23ge29calezOwcjHx+k6d07KHazbWS6zlzru2w68fNgsBBS+av
	 IeLvQVnJF7Cq152RZrRbNwxaCLyeirW5w7Jv4WmWZHVyBFnky5ADFX1KvecAxdYGAAaRb
	 LNsnHl6qSHMGUr0Rjks5JEETMN/kSdY4PXJtXa8Db+UUjku1NkDIiCAlQGr16W2aYrKQ8
	 Y+RRJ1iSLZmQ6gtpds8vS5f1+2AHA0mQJ3xnvnDx17DG+b+2LUfTXmQanrK8qJpb9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zl37cFhO;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB0E606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB0E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zl37cFhO
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-953962ef897so425388485a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290534; x=1798895334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
        b=Zl37cFhOY1/E3iwIr/NYSwuun3uw2hRE/Y+RAYobsBgVC2CyCp+M9PbxY8cRvGvXpq
         4VylMO2cD4ct0OMNdrLTfOgRXifMJrwmxxKnsFLzI7mVgksSRNlQh/75cqDYpatgputb
         fzuL9kVeRD00BUtYHYwOVMGUj6a5pl9cffmqPAE2ChjDupHgLSBldckiHPkNnxW81WZl
         G7jSp0/OjqGOwqbuiNUIej/C2johzZK9E3ai4wVClY2FYPFtlfx6njZA9D1ghlnXyHNK
         e7Woc7ugdMRmYX/ARVwgrmpPj3FDnMaytbAfljNHm6iPuM3jo/tu/BpZDO3qenOaPHn8
         madQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290534; x=1798895334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
        b=249LkmXxhLICnGjhmTCNzSH3dPzeSLrja2XqLJV4qOqE3F8lQzke4hvPVd0RsAVZfL
         Wjgg5+7NmsplC5g8kCouLswfIjfZHwdBWDOvwvF8/FBNHUs8iSfEUWkGBJOJMj2LF0/R
         BVrVfLJ7XLhbzCkIwxeqY02OvffRmQ5b/1Y8Kd1e24ymxBveU3UAojQEHaoSUk2RLYmg
         kqA8myZcAb/+zocFeqcz8JQ7tllkuvPqlIRxZx8I2CrR39zAwQxPjGVEjxp+xh4Tce3i
         dxpQKuPQrrXu1YjmEHkbXjrr1j+S6zBVAz7JKG+8p+FdNLkNuEYozICB/ELH7QrbGhOD
         x/nA==
X-Forwarded-Encrypted: i=1; AL+hErElAn0T8oW0h9JjrBU0x/R4b8Fiub1KhQouP3mKwPTI6u6e1s+OCa4QxSIbc/9W++joMO698iykhRt7Eho=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1oK9JIzqKkzPQouSqEuO3vesAwz2tGRgegqHbiLckhuZLkP4a
	OGsPaWXkB/Jf1+B59O/I1/pyaOpphyG4EirEPMMwZdyK8UipfKCFpoOmR7Z2ZTlRXmbJk/m7My0
	wpYyC79Rbmg==
X-Gm-Gg: AZFdTZcXkyQ0hj0qD6H/tqQj18dEkb3G/Q9js2Ht2t8zb1BSXLVysBx41OIhNbTdu4Z
	W8r7eApYpJPsMlrqlRMcj9NjJNhdvnKzMtdbeA3AxboJ0VRWP3AaOHeN5TuBCYfpYaJy6WnItmX
	EJqj3eIhhX1oh02PrsnyE0URiIEbkwG72Ck3h9uCa48ffMpphY9+1aJcMyK72GWA+9Rq6a8C29I
	O+QNTTYdHmT8Dwt+yDPD1YnjV/tj2XH/QPucfeaLHynIKo83yJtpMfxEyU7KkguTzAubuBgz/35
	55BXXYnkh9wXHEWmtfMFaqjB0U4zQhjaeVXck7fKb75DUbauXSsP+4vbIVgQabcdNvCgxU6clKH
	zjN0KUnd9SKNCCoZz+lrdLEGCCe83RuzreYrTnBHSCGkN38wnKgupRa7VQUftAlBHA56L09gab2
	n51gd8UdnSmFRPcwDO6GcDTGgCVhR0+nVDpVkUZX+xviJmy38ykFeBLi2riTRhDOzldTkDj34Qv
	LDG1anW9s4pHwrcfYOkXZmIbUgGEyzFWGluCzwsA8ELZSkjktR9sqIcMW7y9pU4bMr0BylaXBSL
	zsH7lXtS/z8TtT4Ecgv8VXKO1Es=
X-Received: by 2002:a05:620a:a718:b0:942:a42a:78a2 with SMTP id af79cd13be357-9562ac99957mr2173504085a.31.1798290533816;
        Sat, 26 Dec 2026 05:08:53 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm1723102085a.13.2026.12.26.05.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:53 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Aleksandrs Vinarskis <alex@vinarskis.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 08:08:51 -0500
Message-ID: <20261226130851.25985-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

On the Dell XPS 13 9345, TLMM GPIO 75 controls the power rail for the
I2C-HID touchscreen on i2c8 (0x10). Currently ts0_default pins gpio75
output-high permanently, leaving the touchscreen controller powered
across system suspend.

Model gpio75 as a fixed regulator (vreg_ts_3p3) with startup-delay-us =
<5000>, off-on-delay-us = <100000>, and regulator-boot-on, and wire it
as vdd-supply on touchscreen@10 with post-power-on-delay-ms = <200> so
i2c-hid-of powers the touchscreen down on suspend and brings it back
cleanly on resume.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 OLED (ELAN 04F3:4216 touchscreen on i2c8)
across short and 8-hour deep suspend/resume cycles: VREG_TS_3P3 binds
cleanly, disables in suspend, and touch input resumes with zero
i2c_hid_of errors. Combined with disabling five UEFI-enabled unconsumed
PMIC rails in qcom-rpmh-regulator, overnight lid-closed deep-suspend
drain dropped from 0.60 W (29-minute run) to 0.435 W gross / ~0.37 W
net (3,474 mWh over 7.99 h, 0.88%/h; per-patch share was not isolated
separately).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -279,6 +279,24 @@
 		regulator-boot-on;
 	};
 
+	vreg_ts_3p3: regulator-ts-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_TS_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 75 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <5000>;
+		off-on-delay-us = <100000>;
+		enable-active-high;
+
+		pinctrl-0 = <&ts0_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
+
 	vreg_vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -932,6 +950,9 @@
 		hid-descr-addr = <0x1>;
 		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
 
+		vdd-supply = <&vreg_ts_3p3>;
+		post-power-on-delay-ms = <200>;
+
 		pinctrl-0 = <&ts0_default>;
 		pinctrl-names = "default";
 	};
@@ -1360,12 +1381,6 @@
 	};
 
 	ts0_default: ts0-default-state {
-		disable-pins {
-			pins = "gpio75";
-			function = "gpio";
-			output-high;
-		};
-
 		int-n-pins {
 			pins = "gpio51";
 			function = "gpio";
@@ -1381,6 +1396,13 @@
 		};
 	};
 
+	ts0_reg_en: ts0-reg-en-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wcn_sw_en: wcn-sw-en-state {
 		pins = "gpio214";
 		function = "gpio";
-- 
2.56.1
