Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949949;
	b=4dvLnk7G2cFnrVyxKgKlu9Ck6nKun74+Y+peIGZEc3Nj2WA8Kp1SoDe0bg5BmM9Xknw9
	 GPp9WbkrdS3aU27SLRjXP2I/tyXIhoXzVSUBj3b3QC7e4tFKklPdvon+z0UZunOPg8Icv
	 hyVoQSr5kqL36mFe1A9wsFfilcu1bbLTPKaU7C8t3d1gc5lPtiKQ2YeBPpt7JkNNoBiJh
	 4GVJm/WHkJVd2pleeKgnCixtc92rEE75BwrlEskXVFfEa3gferfCTLMNbyfWEFV4W10yk
	 a2s8BIfSpRsyBSfyN3W7A7v3UZnrCWLNqmv+TqPIfneBUZuVXPRyz5mZJNb9qatwXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
	b=CodCQmkN5YcH9D9hppYb5xCGuSXQiFYXgLvtLiJ52aiSZUPG0hKfuAgE2cWux7unBcEl
	 KV0AMW5ZPKr7ZAUgrmmkS+Go67vrXpyiUYmWi+0h8H638qGNzGr4eDuDhCTmHvL6m7qSZ
	 ka7RJWN9eeGKwb8PIikAm7yrMuBkv6MtV9/15P0Z8sCPR2KY/ul8bKo9i8aaeM12verzO
	 lgMH6ReJn9whX3BJ1nzV7TSxRpsappdxezVM7bV5cLn3z/sKJtfLeAascJnceiuMvwo6d
	 s5Ojh6qi2NiasRpf0p4spym4qOdN9HIoZyyW8AomMv5OSnFbREIaFPZ+wzaaxnU3vsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="gJY+tdg/";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA67460A2618
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA67460A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gJY+tdg/
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566cf8359cso145872066b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949947; x=1798554747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=gJY+tdg/2FBn2N/obwxnwvWGKEbnKdwuO9PJ/eYFzNxX7sC0J+JVemG8fp5wKfveiX
         V7VZr6b1itNJ89C4uLrpiVu+ZwjIImMpxchnrauBNNIPXYZpfK/450OyiUG+PYqqDEkv
         NNst0TYEoXEUjgs9trHJ5d08l6Tdyq/lw80jdKDxmevUYj/Zg8ENrvQhZxc6e1WbdcaG
         WdPh7GoR7hbD64NVFQuKhcblJFbs7GG2KcqRLrMkve6znaLzh4gd8dy4AgOcyuoxDIcx
         XiIUWs6s3/npWuMifDDEUcaCA0d+3YAde+zmiLm5YPo9BODSbwtCuhhkhG0UKrkvAIGF
         KW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949947; x=1798554747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=fccRrnkT447VQ2gP/dRkvtDenVaSF/rAByQAg8Hprss+d/rr4yvvOvGWtr6ch8u14v
         LEO1FPShk8lTJHomFgTf2iqj7bYhZRHMdBMkX2dMSvASBBx+9JYlvlPLyv9JcuhYvZlc
         9K0spiR7ejn56F3ZFTLwcFqtM0MDP/+0ps0whjBvl9lquAxX33YmN+j6KPTGy1Ts22U1
         aiBEFZjBgyWHRmw87c79tFxo5RlT2t56gDB0tQq5vwQZnTzwVuKsZIr3r1sDmhMl/1B1
         vILxlJCU/DBv9JYwWVsSBvDAdsa9YIVg7HQ3+GoC7ZqIddWin9tkBGfFW14L5lQknV+O
         GpKw==
X-Forwarded-Encrypted: i=1; AL+hErFCgsdMKlcjBUQkEw2lIlH1k+A+hDf+FVprciuh0tsq80557sS5nbJxyKpAnxYyehrkVmulgAipTeHQY1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeZG+sHPH1/B8uocJ75NydrVx6iW8ElolEmIqWa2Oi87ha2WKk
	n0p2j4f+EErMNX/zDwClGUzDDrIrPg0nYlGkxuHaTMbpT5Ty4czkpc6Fm6xnZ+Jraro=
X-Gm-Gg: AZFdTZeaAxlH3Skml9tIfn+uZxcOLjH0n/VlfKoX1JEtBNJuYBqBhnS7auDIoKrRqqJ
	fU4rKdBSYOB0axZ8CzCqv7GyAQP6wijDJxV2CXDZy+6Ma7EZf6EQjNrE2tEVZN1t+nFgoXaKw4D
	kDu92FXIZJ1YKekznysCxh+uu9CEWw93GXNmy1fFjAtXp/GKwcaDK+Ct/YPfuvcRKUhN9LFR4XY
	lnyV/TTmPNOPpNoff2AX8Ed+OVz2SWuc9LXN4NSumHfpJsIPzHwSzpqcONYCUHOj4JRpN98b6My
	79L7MmnrRmZBqLVF1u7n+0RsXoVd2U+7xBSwdD5NOgeCFbH4oNOzCkYQuW9iQnCWm6CG2MXspge
	NlcbTHFcao8ZOeAscVRWZELtJSD7GuNzOIiTSfMI6MWMg1Znn8I/0Q26WRfK2Akl1twt/tG6bre
	lJyBbUnvows4smzZQPUelUucJEXKD0hDUO2VV2RxbClNxOvTOrU16Gz2hHB3pWECVPnGh3et+3Z
	psLrc9RitU9GQdS6JEwZde8EpSdHHpeTw1hP9pLyihH28W7vAO+pdIpLywPB33sgHiKfXmAuXSo
	BRcMubCDRv4rgk5Dih/KyF+vCHGXarRoveJPth5y3YHddr2db9kwtYzUKHH6eLMbknVwteiE18v
	sz67Gi9OAbSKiBotfjIQ7ILWu1Pe7KLPNsJLjLJhDtFtXvB1HpA==
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c59ea82731amr157733266b.45.1797949947164;
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:21 +0100
Subject: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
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
Message-Id: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3866;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=+ihtO74UK3F3Fako2M/aiSvPIWsv0aBl9uiQOpPgC1c=;
 b=AWubHsV45GSOxawMWImhGx4rGXu7Nm0GWBaAatNaurfnyfhA9/tOJ9N/dOAUGQh2Vlv7HPO6n
 +iGhLrfswtTCv62EyaCkNxSfEPBMQhZfeF15cpMqlnD98oKywd7vVqt
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1306,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.56.1

