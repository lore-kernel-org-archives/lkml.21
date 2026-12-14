Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232714;
	b=e/2uJM/2h35cg4Z+MA1YVmLfi7iuV7FLlrZ3xY+QAuiqMZtV02EcKqkE2as8z4dHg3T2
	 Orcyl+ercn1+hiFX16XukdRmRRDwqJCv1nBR644N9udwc3JyfYKjuZWyIYZg97qVViPrM
	 U0Ul8KhPqNx9xZLTriPNM75UyfFUFjbgv0mQnfhh+Blx6ISuQ6JR+Ip1vSlEHsm3YALx2
	 LruU3hlW3WNgtO0j/X2LxtnSRr7PYQb6TerG20VJic7OIxtUAo/H3J4i1euBGHwi9toWz
	 aAmTwOCsxkuECPWaJSR1a7EzlBJ5eLMRdgnk5dovnNH3GqWGsgd6EP7Pk6uPLuUhubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
	b=2PxMWZVfYZfKXO3hpEee7v/7D2olRjp1zQ6MXwU8XlHPyFihCs1tPGjxr2K5ENy5yVR2
	 2XsvCySjQ8byiMnxsVq12+1Gg3cXvcF93iWxhTiESqwzqrxgz+IBz3IR5jhnG6tmx0jGG
	 Mejv76trLpylBiZOy9fpoVMkfHb7FZImDwqXhM+Hcytymnjin9YhOYea4f3RDdadUUc/g
	 4xJan/4f8cbLS4IWlYj42RWQHzsKOqkvmwvTWHLSBid1RYjakPlQiBmjHq2cKFBTJDA5/
	 dIs56js5bs5JZDe/aZYVT7J4eYguykv1hv9REQnBDcRL519fjg22ZTOGoi800omIT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09356606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09356606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fLAS175452
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=; b=gypKznVJi3P0f8u9
	GR4o9NmIG03G2rfXv9bYtQnzEy6tyP6OdsTyTNcUjDOVsTjpHcQFU25xzbh+qBwZ
	aSs6Fu+LeQ8U5cMGk9NOgQ9gvQnlQxE8Lx6fKAreF5cn1w89ob8TMoNxnkrWmifv
	Wj72MSuVpmwl7IbeiapNFkq8vtTlCtlfHAgeULpoAeFOcW1UWUkNlOdTuETZ4z6O
	6tx1oyvo1Bi46eYiwOUr5Jxn+VbMui3uv+CErlP3K039CHGJyb0EIMsGAYhgesN6
	YxTn6mxmnjNKU2XuilFA7kVnqqW/39h06RXRzabx82efNtTHNjnkuBaAUGQyPiO3
	Io5Rkg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkvthe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:18:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5177171eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232712; x=1797837512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=eq1wptf9ij2VjSvhqBzVfxTBiFUVGKXMBEBC6p6R8PP0f2M1eEZxbkQWGpz5Vk/xvv
         vvPv5NwYZwxMIMvPlJ6FZIJLGlkbQ6ApilEum1KKmaIJk8Xz9qJdM93gHxc1yIdSWA9+
         Oz6jmXS5GZZ9pTvKT8wL506Mn/P5MAdrW0KGnbl83lbiVtpph8VXXhk/W3zi269fj2t2
         rL9IrDyYVsxO2D3DKRxvhdcUFbXU2QWRCsGff/wauSheRjJ3dUJ46Z9S26d+SRVsVNwv
         BMVzvk3uLNGexo/KDu2HgrHmHTJWdueHTcsA6fgRGltUC3j4mBjGPJbYKJWhMaWWjlg9
         qbkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232712; x=1797837512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=sRYpg4/fBBoQfm+JO39oUW3Y5MjnoOSx/3koDXHGnpC81G1NhZHHJrRp56VBmZsJ/Y
         2eaXO0Ty4obAanpEgP70Hre38KRuUMvBgAzgS82QycnFP/g8+YO5yxVdFawzPRNK7/JR
         RpujCA14/V0CR1acANdZ4hO1/JYm/n5grWAPArU3a79MQC4X3KoVxapa9if5QtP/EI+c
         bMA+Uj4ympPUe8lPGW97WlAXuQINfQmNCdCJhGr5gIePYqf0YjJYJd7ZT5gP+Za0L4TQ
         MbdS89Avup1c3sz7CHsG7FVQqRY7udu0LIn08au0nBClPbMGhtOBfxFlOW7nF7DFhWRh
         FBrg==
X-Forwarded-Encrypted: i=1; AL+hErEtHpsRv9HVm6h83uPjoPlrZhecrh82YHv26tpjg8CAuuWRzmFm4by0dRNmqThHLXg/oeChnCl+wIguUnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z87s337/uy0+DokuIUZVlzFIGwfrnzlIAyYNTk82Clw6PLVt26U
	SsWP12+ioECYEJalD7AyUHh0mJV+Cyh+u00B+ZlheJPItkBGQZIZjopCpkDTbJcHLhyl4Egynhw
	xkR3ktU2BEQTIegSS/cIBxcX+2UR/uFMzUTwgCweX1YgjsWEc3uUCxF1vk9MPOrzNMPQ=
X-Gm-Gg: AZFdTZfFb0wSl/791aVclRkxMIaSGhB5QPCD2cOIB5wS4u8+Uw2JTDiUH3wd0NrULCv
	cxyQKIyYuTiQOaqmMUAwAzlPsiYEBgRYqYYQf3w/q9Y5pASUlZzbr+YlqmlbRKU+E4QcqkozPvS
	BTqp5C/slcwLcHxFuVt6Sd8Ae4i41M8b1GYn/R9WgfFfU3F7Q/P5iJFHSzNY8nSzovcp0CMvEGY
	6rIKDgvDcVjbaogVk/CxgJfntMDQUscX+3Oyh5zM+dy+3eLT9JguvDcSIluYFhlgx0HS1rg/1e9
	pKT6upDlH9Tsf4xfweLEnmycFUiUJfguEcs/6W7FtuDVShfdz7G88LciFB3HudM08ltUFmLawtH
	j4g/pOIHfeWqB4Q+qH+Hw4bJbxs91tqHNQr1yxgGUvPbbITXr627z9Q3zAaXfabgkoBSq+juO/L
	UqLc7I48hpEINlKhBpcavzo+Fb8gmk7eT8Xga0
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218241eec.14.1797232711813;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218200eec.14.1797232711217;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:30 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP
Date: Mon, 14 Dec 2026 15:17:07 +0800
Message-ID: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX/0Ic5g698mhd
 jJ+OBMiCRdRnA6GUEyGRnhI/Hbq0/Y66eJ7pMlb0LKVXXyz81X+bqAdPVD//I0WypiMo5hPrMlQ
 YsYUYxwqcixKYBtn0uT+EVDa/VAZQJQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX3XwfE4ejHVWG
 wCZugwCPM3PIyLpS5jji4EZ8S9OGEcCwUuNpnCIvttq9KNBPK8Ee4Fu1AKN3zjMmrDtr3STqSkZ
 whYya4eKZsP/mf6XcrGM17KAMNBeUS7o+SNen0UZhatzc209Jaq37i1iWsrrmyogGeLSs+LznRo
 ZmGchoehJUwL+nPDomUoqIDBUUb85skb53MEGt778O1zIxssQdccir+Y51B/i12WIeFdR7LOVkZ
 tFFrYLnTi9u+rwk1xR7dV0hrsPHQJjpZX4eNCtjhJxZWnvfq1Y+L7HJUa6lTa8sEmAzyXAMtQlr
 NuKJdRqI0dL4FKhwx16FcARrXUU25btVlPeraXPMMap3XVz48sgyP6y2h28KTCQwJJDOdMkOe2L
 fJ3b/bmZ+im3F68N3sP91UeA5fGPLC1urxd9Fbyk5qxccvQZvfcWruiKc5R8Va0FGUAdbPJJN9V
 3Sn9QI32c1MfaZlF85g==
X-Proofpoint-GUID: 7Lolbc4h9j0sZw9cJYKOUnbK_bEvCX9G
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f9848 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=8fCLvRzxrTBRzoNViqoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 7Lolbc4h9j0sZw9cJYKOUnbK_bEvCX9G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
connector on the SOM-DB5830 carrier board. The bridge is not described
as a bridge node, since it is controlled over the AUX channel like an
eDP panel and is handled by the generic edp-panel driver.

Enable the eDP0 controller and PHY, describe the panel limited to two
lanes at up to HBR, and add the supply regulator and the PWM backlight
used for the LVDS panel.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..28c3dcafd89e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -20,6 +20,15 @@ aliases {
 		serial0 = &uart21;
 	};
 
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pmk8550_pwm 0 5000000>;
+		enable-gpios = <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
+
+		pinctrl-0 = <&edp_bl_en>, <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -53,6 +62,20 @@ dp1_connector_in: endpoint {
 			};
 		};
 	};
+
+	vreg_lvds_panel: regulator-lvds-panel {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VLVDS_PANEL_PWR";
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
 };
 
 &mdss {
@@ -75,6 +98,44 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "edp-panel";
+
+			backlight = <&backlight>;
+			power-supply = <&vreg_lvds_panel>;
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	vdda-phy-supply = <&vreg_l3j_0p8>;
+	vdda-pll-supply = <&vreg_l2j_1p2>;
+
+	status = "okay";
+};
+
 &pcie3_port0 {
 	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
@@ -95,6 +156,27 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pmc8380_3_gpios {
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio4";
+		function = "normal";
+		power-source = <1>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&pmk8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio5";
+		function = "func3";
+	};
+};
+
+&pmk8550_pwm {
+	status = "okay";
+};
+
 &thermal_zones {
 	gpuss-0-thermal {
 		trips {
@@ -162,6 +244,13 @@ trip-point0 {
 };
 
 &tlmm {
+	edp_reg_en: edp-reg-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
 		function = "usb0_dp";

-- 
2.43.0
