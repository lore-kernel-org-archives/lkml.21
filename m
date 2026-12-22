Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949950;
	b=a90qQj3LyTsbUslzkfuHsFpz5WCcJpDctuYlSb1vC9D/6AjJ7qtncTjs+CPuhVowBBEc
	 NHvV2i2fi9EIR1RznWz1uB8PQ4s2KLh+LfGvdtmj3VTnfmfzxgdquBd8cSYiQrMrCEdVN
	 OEzh8bhtUY8Z/rsBavmD9O2vg+2vA+UdXTgUIviDvUKfjdKGP4q7psRarim65JrpvZic4
	 2zYsvKBu9EhHMtiO1qwpu84ivw8zVmMSga/Hvter8rHgoHY/qGXPhkRtrrZOPAMwVIqXQ
	 YdivfRg/1FuJRBFyB/Zx/6mj1MyQTIRx+D+U55EY/Jsa8jFtWT8TpdbaNfKcA9V22uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
	b=B5ECwmeMuLzXZLCM0IRcRdnJ+TOU+2XkMGqWVFRlFzVAqhAMmn0gnLHTDLQuOgmA+52R
	 AHZ6cxjFkw1jrNbzOZlAUughiGwGah3Vd7mDKIxdh9ULiY6kUaCmCDs/mCvBbbQOMIA6L
	 SNAwr3XTfFaMegpH3mbJwSEJRoVqe5D8o+xI9lLKSzdimWQXHWPsFOUSK2Vd1KdI2VJ5D
	 k1202WBl9yBALoeGPLIbxJ2P6nDIFG6cVhelfHssrA52CEJh7rul95InrVZsjtkdOEnKn
	 OnwfgmS3fGy/r80AOW2SOtscB9hDtWFwmsnmyIIwg3r7CKZGUct+EW5EqzjEquO3Hjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=d4oS7ne4;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A902C606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A902C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=d4oS7ne4
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598afac7ebso134875566b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949948; x=1798554748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=d4oS7ne4QTMrOyRA1o/iJsidv+ABuw+t9Jlx+BOF1oH++EGJTnY7kfafuen0uhFz2/
         BInvb1CVxQV6TRDw5cFX7M9EkFnuiJT52Abtl9qqrdQK0WpvxTyyat6e+MJrYkIMdjch
         9R36Sjz20ck1qZG4aHoT4/Ru8dpA93LR20JxkO4ZXDJriS8OMbpIfXWD90zJrJk5phbo
         B1p3qoK/5jqQAC9JqlYgYplhG/l6pLO8MI9qA86LzoWiqNyZwz5HzMv8n+1Xkn6jrQfI
         mcuUfC9meHucUuQlUyo8mNdu1buQ50QiZCqA7HgHCAUjCX2cDvHKu/IzAfnVHzWYlrCs
         97UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949948; x=1798554748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
        b=WfnNwwd2fravzM/LSB8KCjf0g68byHuGeb+W88ieFilqfLc5FdLcfpkvPfIdo4sr6G
         ECBSR3LtE8ZNKfVnzuDuYfBwGro1ExlOOsZmzV/dL56b6sKniRHkNflsS+wn8ogHT1M7
         vnpfVyuNPDRAaJKLvWs+HbkGWiQu+qNzEbJo1FV2PoyPy5i2fseIZVfXx+fYFZNWm6ae
         I+vkMkXIIMNo5YwcnDtD9Ym9xNOI0cZ3dL6YGyg05l2gfaMcHEdOUG22WJx8DoRTBHrj
         hr80+Rppoa2u7QXeN8nwMn4J9wu4k9usLW4MBL9r8sFY0vZfbqFBdKFLQ4APR5Sdgk9r
         D09g==
X-Forwarded-Encrypted: i=1; AL+hErEJXhUJFSY9mIWS+Rgva/Nz1iz3Mh+9T+cA+7onKwy9TVvf/ZEvxxQW0Tm8gSYDejY8bdbB/ySvqZeWjv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr0nUpJB5nnXWHwIGBHcGjUUvQFQq0OnxUUWWbnbDg927Xv9AH
	k5IfpXR/Q+o/nxpSiEFGQw4/6tTVtEsxjYhHuOQZixLS9sScKjUkd768+9UiXBnIOzM=
X-Gm-Gg: AZFdTZdmNZcnt2dfHA/Vd9ssGVx3zXnxKeH2dVLonO0W5ekBzP8uwURfMlcwnl/NPjx
	UtAtWBDj6WeM84bolB8+nvbzXToO+fI4h1A+StZte/q4I96HxPxSDXuRTGUN66eObChvecRz6zw
	1OizeH9T2Xp6R7re2yQci+V8ra6dcNI4mLcFHufv1i8GkYmoM7L/h5jPHKRn7cXlyqxGm/YotoT
	FAOWyx/HWhAOVt9dsizdHMpJB59n5uaZvPdZkR2qjZGxEX9qaxp8uhqDOQmZHWIJQVwmXEb8SzB
	qMn7oaBmkxxGL8+QR+CcdXHTA2k6xhHxG0X/CMykPwAPslI4q3nFIig0aKK9zLslt3+b7+HIT/S
	Ahzz5kFhcPX7MV9BsBfgsdiHeKyTE8cfNm9FylPPGqiAdWzARObL7leEc7gNQV7BIe/z0w/p6ck
	mv3rFZaKl/KrTJnQ2EB+xwRgo0iAWJ4OLPyHqXzM+vMBz+kUHpEsxp2NCuINB4Is0we9hF0pvJU
	/H8sYULtX7YEJYIryGH8lWcF490GgxRpMQd6J8qiB49VpfknBLLvKk5TjlM+OVWW+b2VcRgGBS2
	5r9TRLFO9j/eNn9hdy4nSeJfvgLvvrF41nemf8MutMfovM9iD2q7ffAkYGPEUCUk8VfJ1V0P5aB
	DXMWm70CgtGoUiXFsekN/0oSgtLhy
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id a640c23a62f3a-c59ea93b7eemr177275166b.41.1797949948094;
        Tue, 22 Dec 2026 06:32:28 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:22 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=4012;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=z2Yis1YRqCUpzXos4e+tSO8JPprmty58VtGhMBSeCxA=;
 b=BLVM2LLuBcv4u/oifd2OY1CM6xmA/xbVJz1fazQjDFfhdmVYV6Q5cF1H0DC5dKS/XqFoq0yte
 46GLFZvNAEwAvAfRXT+KleIqk/++/5ATclUat54SgWGrviaobFZtzu6
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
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
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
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
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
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
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.56.1

