Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589495;
	b=qdXrQYSjT0W/EG29r+ym66xWXvqj9vLW9C9dGxMXamIoVOdeO+UirIlyTdZjPuzUlAMQ
	 3zdlGri5u/8jObjPIk38OM5sPyB3tTw9Iydcplq5GKDVWvZn5IwIEJBZljmMWrPq7x22Z
	 GSD/+zrK/K7VtnHHQwEepuJZC6zi3GLu3zCfmRb5MUGCNgj+bqaQc8PhWTGizI0F/NKDW
	 kU+1lbfijUXlBP24GUw87U3rT7gtLyFO4QaVVomSLB74Fqgaa1qSyc2uX8mQs0uhn1JJq
	 M19WmhQN91yUqn9hKMUeRajInSJOVbA6ZsNLOoEhryx1hYgd4zi0jMGtsREke4JrCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
	b=WLFmcg36MBhjNU0lXyF1OMCi18qjRaqU+DbaTZt0lr7Oo7GWQZzeioN23IM/rUMYGRda
	 aUvHmgUm2cI9GCfW70ap8Y4qB7xvh3963NYQik/loDEQWJDi+7dUZ2gDwJlON+Y5PvSgQ
	 OUyT1Ky9m6kVPb5+hohEoSzmG8afqdAGLpbL2RYg7j+91MJyzLK6j+z/iBgLlr2PVOdKg
	 45G/WnNDAXrge7MW56PMLIwLqjLidH7e+69Nq3Z2xrfUTj/v7SjRe+9acO/xA5SAtST2E
	 eSHcWw/J6ePFrvQDV3/3mbqVzwvhA8JUS/vmiBea61j0Ey1XMwyjfePTHsn+mP2dWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDku4OrA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8D6606A697
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8D6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDku4OrA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso829533f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589494; x=1798194294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
        b=KDku4OrAWOas0aKXCBJrYERZrxGY4j0TiyzywJAYErOXFmin/iVCe0P5amH02fdkeb
         cPNoZi9nb6gadxEsJdC9uYyZ+A98QRcFpIV4Suy0ZWjzwZuu90J1B0cUKnfIL4Y1aC2O
         afcQPyY7+P38UQD0ZxyMoAyuZ3tTaaQFG3Z1OWAnUqX2kMvQrxJ3TkD6Vgqb1RvsKNO0
         UlWzohBSuctonszt7uGIVf9gnKtQzOJDvs1B9wTiYFFCVw6Hjf8ilcTDX7b7g7YC64K5
         Ty06hGxGJdHQR1uppVBpIqb3E2LTfdDbjYBxbTtPDY2mgE7V+lON78z5Qy/4JRNyGHXf
         HG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589494; x=1798194294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TuvJ8veXHhXQa9WHdpIjWW+ZWkeWJFTOAWmn0pQu9Pg=;
        b=W/JwTc74fS+z/fjuac08Af826rkLY0IXNhuUdOKphI8DPh4AjeMUq5kE7UwhcrzETs
         q/a1qPw1s7bQx7yWsbt64U3f+tfKsJ52qPutGI0ngWQoxGuVvsOFDM8yA1n5hqElX7VZ
         SZW8XMQmY5PJfY4OOrEGeEH7FBevSsFEfSB6TZHOEBgs/HkmEb/mRitWazi3GDkTySfi
         /Nbv2yY06OrPWWHs1bJwUOTrUV5dzMnvMv/S7laiojcBOTHcHE+ELxeFr/5/1Jg+o9Xb
         Do9xuy37J+0XZ9fDcrNNBRTl8LajAo4HEmOR2qcytq9CrScS6JhdOE84ROg4qVyyM8wl
         Wxkg==
X-Forwarded-Encrypted: i=1; AL+hErE/pvVWPv173PORFMQCMzhR9EwLDdcjEh538nvJZlBlOj5Wkpq7SCTEqwVL+/mHBe8CJJ+kBAOWcwUSSzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgKdvXZgEAGkBZ0WbnB+NbwaVHg4/LoX4Cmy8IXAT0YJPin7un
	/+ryLD0iYA6sTstOI49RmWb/qrU9zwRFsxALQFI9uL9IC2OiF/7sqtmNy4gLA7yfMD6ScuBfsnO
	oMkh2
X-Gm-Gg: AZFdTZdoHxUgvm+UHIDFfVcTAGDbfnVLIOlEcRGECNtZTVEMdhY+UjMWMXC11jnRs66
	yw3xoMCQ+oTlUqtJdBuLNNqjPqGzTLH+NO+R1lg2ZaaA3+DXmUH46vCvFEGLxK/pXzlPvo0WMTk
	fuLvr2khbePHD2ZitBWac/5W47z8WwVJdPI6Ae7fNnGhJjSQZvgacmoKM4+CpEmCzgcv0BxpqZf
	NTd64G1QOpn2jdm18pblt8JyXfI1H8JSgg7iA6lVw3sdhT1aHcCQIuLHCeYFUcVtjll6vSg9JD8
	A/6BMmOjX91Vf+ZtQ900C8/WkpWDOaKCNCtniWcMrlpAQnEFHME0S1gcVx97smajRGiQlDgBkWc
	yZgSWbvulkmoGFbaG6mmvn1kzjACWnDUcPykC8+HFrKaSzN/7ltqMtTRgB/wA9NdXPLllQuLoXB
	AZhrQicgI1x7kLC2E11iTBumh5ouDYn7aLzjlNrwAp5ezTbvk2yKOjbYSxOhcVTC6Yx/Iq52PyW
	t7/Ed4Ayyat1v6MFfXFsRrUerR8njAlVWyXUa5Y5IJH0+uhC9SVsP5dT/dazZQtY/qgegTBAtqA
	CyOdI6dzbYLToKMXtLZa9cXHcKPlhBBmolB9YK4AZ5pTQT6mSMrw5f1CYxr8k+iEVh9GU8c=
X-Received: by 2002:a5d:6f0b:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4ed710a2cfbmr2537144f8f.27.1797589493673;
        Fri, 18 Dec 2026 02:24:53 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:53 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:48 +0100
Subject: [PATCH 4/5] arm64: dts: qcom: sm8650-valve-deckard: enable audio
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-4-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cXJXYETKXxhVBLGX0IF79AgV/FV/3STjSKMe3dCripg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnxd/EusRELX2rHX35ISg3fWGt3gapwGJuP3k8c
 TbCVVG+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8QAKCRB33NvayMhJ0SghEA
 CZq92kUMVBlJqePxFbRY2VFTVwbJyMBK1gjRWMR65uEhclgaxzidi/u6TgKFHQ5TIIjNBA1YXjE5Zl
 RVGdB3C/mIbeRQegZTzY79zQBLlDzrSa18bPXoEBsBo85pojsob8t8kaazrRi3mtklN2LEN7/r0umX
 ICMvFvWedouJBczf48auek0aq25pX9mLqHXd1o99BHjUyl0fi3Ut5h1Qw6ljpXGT0JhUBFvO5VMLOt
 jWce3piLsbyxTfcz/8NySc3oieybKJ2/V+HoRZZOMhUTna0kDdROi54W3zXlBIjqGnJ/LIEiO3Fww0
 c0hwWNixeNmsl4EbjzmeZUa6BsOa+tcZJcBzVtBvuIeJFNzg0tPk3YppxQKY3ll0+ptNJrArXkFJsy
 OPnTZ83qiLzx6cXAnNj3Ccpy75boeRQSnhqmtcsa48Kq6QlGS8kx+SC1vxlNxSubZOnQsl//YuRUKu
 xZnKEYN2hdHuwAkLq3BuD1GagpYcNYMJFTk3iwNrQ7raR6n88nplkbri32D5OsL7MhKVMbIJh/Nyqr
 ochADdNjEf49TjJYD7dTHUU5LM6H6Y/k/aAb1+zWpo+qr3L75cmFCKMLMsE/N/aToahRtvv09m1D0c
 N3kJXoZ8aUSNpX27Fjg4xcTSZ4RXXFAny71MbGTdcHjD92WXXlvEvgavqwhA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Deckard boots Linux at EL2 without the ADSP audio firmware, its speakers
and DMICs need to be driven through lpass-cpu.

Include sm8650-lpass-cpu.dtsi and add the SM8650 sound card with the
speakers amplifiers on Senary MI2S and the DMICs on the VA macro.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 81 +++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index af434a9d0c64..d6cc2c73ca25 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/phy/phy.h>
+#include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/usb/pd.h>
 #include "sm8650.dtsi"
 #include "pm8010.dtsi"
@@ -221,6 +222,38 @@ framebuffer_mem: framebuffer-region@af400000 {
 		};
 	};
 
+	sound: sound {
+		compatible = "qcom,sm8650-sndcard", "qcom,sm8450-sndcard";
+		model = "VALVE-DECKARD";
+
+		audio-routing = "VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb";
+
+		speaker-dai-link {
+			link-name = "SPKR Playback";
+
+			cpu {
+				sound-dai = <&lpass_cpu MI2S_SENARY>;
+			};
+
+			codec {
+				sound-dai = <&left_spkr_i2s>, <&right_spkr_i2s>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			cpu {
+				sound-dai = <&lpass_cpu LPASS_CDC_DMA_VA_TX0>;
+			};
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+		};
+	};
+
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 
@@ -988,6 +1021,54 @@ eeprom@50 {
 	};
 };
 
+&lpass_aon {
+	status = "okay";
+};
+
+&lpass_audiocc {
+	status = "okay";
+};
+
+&lpass_core {
+	status = "okay";
+};
+
+&lpass_cpu {
+	status = "okay";
+
+	pinctrl-0 = <&i2s2_active>;
+	pinctrl-names = "default";
+
+	dai-link@22 {
+		reg = <MI2S_SENARY>;
+		qcom,playback-sd-lines = <0>;
+	};
+
+	dai-link@19 {
+		reg = <LPASS_CDC_DMA_VA_TX0>;
+	};
+
+};
+
+&lpass_hm {
+	status = "okay";
+};
+
+&lpass_tlmm {
+	status = "okay";
+};
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l10b_1p8>;
+
+	qcom,dmic-sample-rate = <2400000>;
+
+	status = "okay";
+};
+
 &pcie0 {
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
 	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;

-- 
2.34.1

