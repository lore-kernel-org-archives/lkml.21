Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392244;
	b=T5qsh3FbYGUyCKTzlZtP7/gJ8RlDde5a9n+aSJFXSr2mxqZSzKVCZ+pzosUSjuFJaePh
	 zWPaRFyGAllI84VhgEXVE5JQzN2lev/EcSDR7ovdTsJtxIxPnlp0hYmZ9LsXrBdpRPnb+
	 0njhCgdc4E8mY8JQAyZB7Dnzm4nBXP8v9ke9Owm/pIuwgSkrU8zPhUQOIgnR9SuDaytIw
	 CXeP6uvyEEGyI6al2rME5UYXV2pdl9EqbUIX5lbwUwLG1WXE0PmRgAnstnoA3XtUNZg8G
	 cQlk7q9GSzkOYbYU+XrjK8eC7Sb26iYgBKrMFyihIpYsgj29pu730lBz+fklye8Jvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
	b=lu/dh1vG4+k3cOlyF96L+fvu27udGS++tI+HE5swIhSbbZD1u/GklTD3icbX16ehd3mj
	 83V2QsJwc4viBJD+uZ+UlDV/jggmbwZw/vCyv9x8JJvVCXkIcu5NKrCFAt2hvEEwj1zt0
	 jPo3TTQeZU9eM4Pnf06QSG14fqnNNoDZb9rF1k9MpXWrh1CHDMhXY7rcisiJqsk3Pv7L1
	 HlcsG62DiN93XwBkkBNQmjljiDyEQlqHyxkXymaS/5SFLmpR3lcJDO6Due1WVNwGyHPMY
	 XkRZdGWy0kXxjvvB9HpEufFJGfnVeGWjaloC7noz3Zv751fwev6dNpff5/8B+VCAKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dya/nD65";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BD6606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dya/nD65
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so414138b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392241; x=1796997041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=Dya/nD65DJGK3NOwWYgaAba4cGuscs3WFCdyjE2knZRt5i3u2kr6GNNxuVyxEqWmXV
         g4OQKrEZsCCwBuMJHo72ibliyATynWJeiJdP44lWt47VfRd65GJWK76UrOXI9sZzNs3c
         Q8iIerl/vDGmj/VubmSKoY1O/UDAkXSZW1HmNdaN+EyguvS5q0aMukc0wuXvuVM6rlFj
         72XTdiTWABqczLl33EBGa9UjaJMONUVPoH7KiaJTBLSEjxzIQq8wint38pp//kAU5tLk
         vsYux6EnSZdhKLMaV4hgjtUOrRoXVTwjEKQj5xxaKU3Xn6kabfPbQXeGm1NsBWNwGlAg
         bvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392241; x=1796997041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=vfBgdSjnKOd8rWFSfe3ax9PKIfTQJ2I/h9Op7C+FtqsXeC4P4k2hQy569wJ2jM3qqK
         un2ZMv+67spIwEa80UcpgHyjhakPrWEAUelvwQ1mluDyLcRVimgH4fYjwJHv2JZ90d6J
         37PcVSa+wdLBzGz23L7xz605XVDSN8JWOB/pGXialH8xoups8IoWx7oMJQmpt8HZHJy/
         7Gg5zmKxgV9UccYzisHJeK45njLIBa93YnZpioRXDd4Ukt1blx4OPUlgVPPuEzA8x1Ub
         SE6A8XshyGRT/WgPfL4e9UmXYu0ae8hbMwR47F+AibaxB3KFbU+jx0mIGwhTyO6If0pJ
         /4Pw==
X-Forwarded-Encrypted: i=1; AL+hErHEbl8q1n0ydCeImjiXfRb6GQyefQinhvQkwewNEB62wd+QP43WSQOWUvX850OFivf83v6iQ4nhlBdFcUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5VkjXeOvFBmVmuM6+97ywvBYy2gCjDlvov2xpYUNZCaFJeSpK
	7AZnA97hwYhRzJFxv0OTM/0P6ZdWvaSHjiB4jqLTf8YpGNf7A3kHTG9t
X-Gm-Gg: AZFdTZfMlF/jxlmbMaDc9n8JQ7mKy+evUKLM61AyxxddmSaS7sbqawg6MufGOro4ASu
	JcckKk6m8nQUUdQa0zGuhKFiX8SsfppWxSHyA9ieYKwA0BL/UC+x3ismqBnv3Ko7vJJ+rG8U/b/
	NpEcNQnWQV0Itb2Sxif3/qqOm4zojBIW8oZIPTg8pICQOi6QkUIk+z9DWVaarV4YYJbVHwqSRGG
	fhmfVhEbLzrdeMqXy2KTkJ4EhbD+KgGlJRpBTh3ZTUjIpxV13KfFq8VXb/QWzes2iv8Yuc8LR8w
	jrU5pbgNUTuJSoPDjKqu3K6qlRtUCN6JrPHFjbYbLyo1TjEq6VE74KBsQM1J10gK9QCuUfV0U4G
	UlSisi3rEXMdIKN/ZQEdUkgZamiTHs8UEOPhwAoj5VABWES/sPFy0XMLeT4r8ZVmadyJXx3jr4v
	lxxMF1tXPIC7ajb4ieJIJY++nwXvmVYD26UbgGbj98ckh+PLM0CxFi0qiXyJAMmv3d4O+QiwDg9
	3btnoObD+h92nz8VagABgpFXkdseNYp2+Obs2thc9Un5re2f8/4Q8F3RPUff68jeNWanIE6egPv
	pAXG2yry4vIA0ImaQEzpBOMmTvgRoW9X7SY=
X-Received: by 2002:a05:6a00:b4c:b0:892:fae5:f979 with SMTP id d2e1a72fcca58-8de2e7c3d4cmr1938663b3a.55.1796392240815;
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:55 +0700
Subject: [PATCH v6 3/3] arm64: dts: qcom: msm8953-xiaomi-tissot: enable
 front camera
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-3-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Enable CAMSS, CCI, CSIPHY2 port, and the Samsung S5K5E8 front image
sensor on the Xiaomi Mi A1.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
index fccb9c4360cae545b52fbff06bc5ba024a62da75..3fe1a2486bd132bccbaf18d71dbde93a51cfa2be 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
@@ -76,6 +76,57 @@ vph_pwr: vph-pwr-regulator {
 	};
 };
 
+&camss {
+	vdda-supply = <&pm8953_s3>;
+	status = "okay";
+
+	ports {
+		port@2 {
+			reg = <2>;
+
+			csiphy2_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1>;
+				remote-endpoint = <&front_cam_ep>;
+			};
+		};
+	};
+};
+
+&cci {
+	status = "okay";
+};
+
+&cci_i2c1 {
+	camera@2d {
+		compatible = "samsung,s5k5e8";
+		reg = <0x2d>;
+
+		clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+		pinctrl-0 = <&cam_sensor_front_default &camss_mclk1_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+		vdda-supply = <&pm8953_l22>;
+		vddd-supply = <&pm8953_l23>;
+		vddio-supply = <&pm8953_l6>;
+
+		rotation = <90>;
+		orientation = <0>;
+
+		port {
+			front_cam_ep: endpoint {
+				data-lanes = <1 2>;
+				link-frequencies = /bits/ 64 <420000000>;
+				remote-endpoint = <&csiphy2_ep>;
+			};
+		};
+	};
+};
+
 &hsusb_phy {
 	vdd-supply = <&pm8953_l3>;
 	vdda-pll-supply = <&pm8953_l7>;
@@ -169,6 +220,7 @@ regulators {
 		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
 		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
 		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
 
 		pm8953_s1: s1 {
 			regulator-min-microvolt = <870000>;
@@ -302,6 +354,13 @@ gpio_hall_sensor_default: gpio-hall-sensor-state {
 		bias-pull-up;
 	};
 
+	cam_sensor_front_default: cam-sensor-front-default-state {
+		pins = "gpio129";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ts_int_default: ts-int-default-state {
 		pins = "gpio65";
 		function = "gpio";

-- 
2.47.3

