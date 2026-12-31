Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704856;
	b=Pa6+s00ujR5zl839sSuHy6yoFQ7nOp1FKam1H2LfVLW57pYnCQVsTAuiaX65q6ch+p7L
	 Rbo2KRoZnqXvibIda9m4vDng2e5I2BhmviQJqxbzYyHRFyMPG6PYkqxMJnfA0+U2AVqrQ
	 AvLfHAJpTZ+GZj2ozyAF0r4ER1ibr83JHp7dwTRG8FThqXpFceRbfvV0HRx02rXpEJPf/
	 ZwDR7IOtcpiyMZYFz9r3n7nHI9uzo3t8LHfMVLxtV/9hsmBD74AjPLjiVLupDvjPlEJ+o
	 AOSGPjpR9UlbvM2ISbMwuR0eUS/PSg/fTdK1O2/kBLtnLijxop5BRZFCMws5D0ABOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
	b=w/8a95o3fuyNXcdoa2ibfrx5NKbf4Yney9jC+eYt4UJnaabHyHy2vXpuvIxCqn/KnmdO
	 5ReLFM9GpnkoGeRjgB0IwXbHqrxyeZWTPfF1tIxOM/7ntODlXZCdGLM0x+GNkPeDLNgj0
	 94HQe29ztHOQhxrCrBlet8SIQ5vkClFi+4gv2DEfC1OAt2VXxTVz07kE+CgOWRqflxySX
	 LduJa/MnBq1H5/d6m/HZZUc4D0hMgSarnfz1YRw+YLLjBY6gYnm7OO9uV6o5BzOOv4Rbk
	 CBXCnlPUDacdD5ZfG3wqei3nLK33OmB5SSXq+TOl8C2NYBluMNBptuWKnvawpRXbwhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ThKRkLyc;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CA8606A68F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89CA8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ThKRkLyc
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso8195029a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704855; x=1799309655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=ThKRkLyc9OjBRIiaptoQcmY1DEd87zf/QRA5JtXY4PNH7MgDMOXe0UAtmbOvASISZq
         5PYHACsPmnoV0NFrGaip6VuoGA7uGTp7TMklsjRYPF14owkzVaO6HeJGDsTju6Ajco0K
         zVtY+v+14kPtPAQPzr3zmkbU4ignqdY+oqSQ69VHQuNbEESQuQ8hx/rH40ang1Glf1ts
         epE5YXEgZf6HrvyKF7hSRTUNQqLpwDBP2XV9N4lmt5pup4hLh+9fl19H8pdj0hIgjcUQ
         hDbOcACDKpR1ht/r0nj/id4rFeBkAjfiU2DskMe8vj2V0WebWdI5d1kt45tYVp6cnpYk
         PBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704855; x=1799309655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzz+z+IrQsqIkCSppz+GHyEqeEzRMDGbHPCkDuqYVVM=;
        b=W+U0a5lGPOSn0uXvpWDqZOxVv0ADcLTWlAPjIMBiiivnp19s/tW0OChQMUFCgeZb9m
         PFmIfN0ugzvGSrbwYDtKn1fIkhopERNjA8SmR2eRkvahzaLDizSKdf8ZrHHbtxLYUYX9
         IwFHo8pVfley1VPsQNmo6qRjxi9113aBS8lBJqDrE7o3g8qDXQFg2x1TOCzsEnzJ8iel
         0uiLbMdyogVnEJzBwIlMaSruik7msZ1cHimO5kOSczfPZUVMQLDjm6w1y1Xmycdd7eG7
         Julq3TgPra89PVebQaVp3FEceevBcO6B1jqCJGn9kj1j5WQG24yd50zIcXijUK+nAvEO
         /2BQ==
X-Forwarded-Encrypted: i=1; AL+hErFmTAYg57H7ntl2N8Weo3FcN1ZzjUQ5Ef7ACie0RAMXyEqQuEUZFdmAMdHScx8ieWCwA6izeGwQLvwl3rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKhf6y8zvGfd2Gt376xkH2qOTAGBxi6PBQLvyguKmBjCjBSBR8
	KjFaYqsZM6k1rdbhQJql3L5FKqSIkmmdn1A52UYuWUzXegDBZTGc2PPAMb5kMyfAMt0=
X-Gm-Gg: AZFdTZd9hyrm7T7VrD7P5FUAPT7PXrqhC7A4rrqSkVSq3M8vWs2AGQr/WKDAtgL93os
	+Svl2d7boo6lJxU+MEWs3LQtbg3b27C6xz5PiTr7rFhkaRzwVQuWOIFZsJPgSJxghmZWIUnORjX
	pxK7TSsHvsTgt1ZcM3nhq3+55VqMCc4n+n8GhWLyXvZYThtUI+OcAdZelfvKrD9q6BsYga+Apps
	iTK4f4qTGyj0Nlj2Gkn7vsQMQV8gRX6Rh9sJLH0Fyq6WHESLzdr5lSLgQkgE/tKMmL1pn8YwifM
	PTaf2x1YVUi5sCPfhgy6g0q4tuQqsD9TKhxxI2bfboyzWwGoRH+hW38FJyBMaHMjafpQ4DOlEQ2
	QoeTm01qfAK+vEXiHR0l1l+92D0hPw1DcqHTdu+CbiKwe8lwyr5OwRP+9WhHVdkoMve0gsK+VYl
	0QD0OVq8F7Rqcf28//nJqC5pHPZSXF/7az+WWELLIfCowblKYz/nAWqtNYX6dGYYJPFM4qtkIiY
	/xEYSxQ7ucGdjRMkULIUgAsrhNiZiAPL96fcL7Lg3hJXWtpxjA/5sHPeK872Qi5b6wjAJDsQSly
	8c6YFQzIP6Y3PugtIsLrMV9paMWFmkZub7a7JoIvWZ4znux31uVR2SvqfqNkSY9GxQDOgIFDz3n
	f2KX5g1fIL/3igOhIX+RKklLj6+tEucCr4ITzt3iBB2jksQzF1Vnj/p304cvVnxphN3RMxUR1kf
	UcIfdPaJIPDLv7R0NM
X-Received: by 2002:a05:6402:4513:b0:6ca:743e:f29b with SMTP id 4fb4d7f45d1cf-6d30083af83mr15501425a12.36.1798704855044;
        Thu, 31 Dec 2026 00:14:15 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:14 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:04 +0100
Subject: [PATCH v3 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
Message-Id: <20261231-px8618-v3-6-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=C3Kie5wWhm3m6SRQ13kLrASzwBHuBTX58cRK9dQ2bdA=;
 b=Je3GWUjHno0+fYLBKUgaaRVRNFfFI+fsnW9XwuObBAOCyvB8WbHkH0H1DQILTX8Z1xljxioAF
 26bzL33+RdQCgkwQbdi9vD+L22qZYjXoWKytlRCrEDbNEFU+8h58A7X
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
2.98.0

