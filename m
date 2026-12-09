Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844878;
	b=Y8b4+6LuVxSww7MwqY1Xfgl/FmOfVoWSiR6q36IF1Nr0xlfphF7Ngm/n7fJrRIuK+hvQ
	 JeE+kQi+H5NHX+qKakdaX+Sf/nrBKGzowUFTzXZ8SZxmJGKj9oGcLrVyVxLDl78bUjRsG
	 osifwhxIZT0SwZPo1wNtAI3ghYRKHhABhlNyRO955uIZpP3zRzZu1zbNbmSuyu51SVx4l
	 R3XGHfem7nxjSzG7zY3Ko0BJmMZ26+kv0P4wgwtuQD/ZsFJUMIGDdUk6QYOWjd2tpF1C+
	 39LpVyeSvJmWhOYvQ/3u6gMulKeBZXBaBVXiU6oXoHCPu08AHmhgTSRWCJOcfEviz5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yz8wOkCvBR+fcjLSjkD7YwS39JBLxkVox1DR/QZJvA4=;
	b=jaVfOq5ZVbFFRGBPvHtFNlQU67cCTIVxoZrUqcHJxHDN26Om3dkbWp9Agjp5jS0lz7Ru
	 rHbOTqlvjYYSCGZEZVaAJOzgDENprMsFTCWjckchr0UoNILipJ6+Y+K0OICXFSvY1LVvT
	 qyDDgJg+szUXAN+6u1Zp1zZkEM/aeIckj6GrywDJOjvD6Fi1bHPvmhfZC2YQC2qN+wa7d
	 nw/sdeNkPjZgT+gxc/GROIWZ/eQ9wmzGNn7vKpJcM7mBrKo4VE3C2dB96i8s41rXSzkSe
	 JuKumvdq0zmyhEyydcNFhaKnlQOVlXZdQdj4CZnQ2ozAqBcXwab+9tR8Zn2uyjWUziw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVc0+NXY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0192C606A695;
	Wed,  9 Dec 2026 19:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVc0+NXY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796844877;
	b=rEUz7CdN97eoKDi/LFLZdxOOWP8qRuthcHJz1+1PvNkYuwvZ8Uj/coHI9l56K3tfVvPl
	 hHSvwPPVvaky3sifSEEow6qGCUK9WO38fuVZukkilpBeAAM1hrn64MU7hMZE5XVQ9vtEX
	 uXGP9lqd+gt3TCmj3k8AX3lLxSTDyToFlQR1cXntnJlE6wvLuwpCirJ+nOS96CeW+pVa2
	 E/FjIBWn8nnOnH84jgDzAUujtCUHtDr5s90Wjn1wzaU3YeC5a6GQ/cI0xMOjmAjvOHl2F
	 9ECS7fjk7neifbMw/r3aCyU/Bcd8jXpx+0s887eCehooEEetikANxycNKjHvbQ5lHxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yz8wOkCvBR+fcjLSjkD7YwS39JBLxkVox1DR/QZJvA4=;
	b=TYLmo2SYHkAOV37X3n3bKXGjYDxvMN6zIfq/a3HNNc/+MqQo6SndmSNartS6hdN3DirR
	 W+Sr6uOGVLqLG6FIf3n2GzNHz176DYZdsfK4REBKTo5n0/FFtl7cogtIbxqNBXhHOmdEO
	 vtdX7Ij21unS7MLhDcUYJQHJLXSCHixTfTAkATyTc+PJWv9LqMhdJNFQaznjf1LbDRQGD
	 I+QkaFeL9zN2L2pzqZAJuDUbwaBBXdkMIrrezXMEOglGoZBego4eXRwMDtBJEpBGx5I3z
	 V1GZQUeDZpmx8l54vmD3GLKaTATtI+w9A49/H7gdDl7epcuygfHa2qKEPourRYaLmiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0D2A1F0092B;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844877;
	bh=yz8wOkCvBR+fcjLSjkD7YwS39JBLxkVox1DR/QZJvA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oVc0+NXYMeBV4jOQGMVGl6ak/bR+t8LBlMuutC22Vf1C4MF8ENDqYL7uQzIu2588b
	 T3cJ8ufxY1uSZXXlSBDIjxtzL0jqsCQzJN5XINO8Wvs+waX2MM3YAAmvabBMFjWGGj
	 80I6sRmVAILXuD5JJs0WMfTW7/MsU20+VIfTNToEVVHOnvkFPVQmXUO9elL/1AMcHU
	 ZWhz7d+rLcYA7AFhzSUlIQj0qt8qvExX7bD58IRr2Ut6YSg4wYDiFiMH4HzZne53Kl
	 /oZhNcE1z3/BmWe+3376F3UfwHxOZCnAxXBfiFWP6I1ApcemmOtCsd5AWEW8hPwgxU
	 skjigKA4woVzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72BD851B47;
	Wed,  9 Dec 2026 19:34:36 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Wed, 09 Dec 2026 20:34:35 +0100
Subject: [PATCH v2 4/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add
 board thermistors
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
Message-Id: <20261209-b4-gts9wifi-followups-v2-4-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796844874; l=2808;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=zQQgyUTRaNuaGZtx5MeX6W49xWadszqxg/gTCqS55L8=;
 b=AQUoiFSpGz0L7N4QZBjjGu+kEGQuWS9yGLWnaiyuRVCYauxAck24KsxkTWcUyrrJp5RmjsrsU
 Ic3wY8UzcY7DJynSm+ISr9G6c8y+HSm4zr1p44JQ7CUBgnQXhay0DPh
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

Describe the XO, battery, charger and AP thermistors on the PMK8550 and
PM8550 AMUX inputs, and add a thermal zone for each. The battery
thermistor is the input that the vendor kernel reads as the battery
temperature, although its device tree labels it wpc_thm.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 88 ++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 2027abfaba75..5e51ac82ac92 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -162,6 +162,56 @@ platform {
 		};
 	};
 
+	thermal-zones {
+		ap-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX5_THM_100K_PU(1)>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		battery-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX1_THM_100K_PU(1)>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		chg-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX2_THM_100K_PU(1)>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		xo-thermal {
+			thermal-sensors = <&pmk8550_vadc ADC5_GEN3_AMUX1_THM_100K_PU(0)>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	vibrator {
 		compatible = "gpio-vibrator";
 		enable-gpios = <&tlmm 18 GPIO_ACTIVE_HIGH>;
@@ -710,6 +760,44 @@ pmk8550_sleep_clk: sleep-clk-state {
 	};
 };
 
+&pmk8550_vadc {
+	channel@44 {
+		reg = <ADC5_GEN3_AMUX1_THM_100K_PU(0)>;
+		label = "pmk8550_xo_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@144 {
+		reg = <ADC5_GEN3_AMUX1_THM_100K_PU(1)>;
+		label = "pm8550_batt_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@145 {
+		reg = <ADC5_GEN3_AMUX2_THM_100K_PU(1)>;
+		label = "pm8550_chg_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+
+	channel@148 {
+		reg = <ADC5_GEN3_AMUX5_THM_100K_PU(1)>;
+		label = "pm8550_ap_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		qcom,adc-tm;
+	};
+};
+
 &pon_pwrkey {
 	status = "okay";
 };

-- 
2.56.1


