Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407422;
	b=rQquBPIU8L6dd7jAFrxVuahOspl80pJN8MvIlvo0K6YeEQzksWrwKUPP1fGC/Tvspma0
	 nE3vOjUNtopxpeGciwZ5/SC2e86/Vz1MHNTjxjAbbtwjZzvOElLvsnxOJe5EpGiQKzlSw
	 35jQLKxGZTNsE7XerxBBcsmi5IqroTp3MeWwcuvF3OWXpyYQPfQh+1aa4cBjpyErr8jcp
	 lEFr8ZvUEsmydcWJajssk3mvQX2687th16E9zf/vGpKmIrMx9mwODM0JNUiIvB1DFzM9f
	 6Gl5iQpp4YknCP2cYseh1or+MqmuEqkjT2oi80fnqsjwCDfBQDlkBZBWFZGlx8lEsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AORHH9mPWse+afNEzuJ1uqF7Byl+wtlW+r6SWYcnDfw=;
	b=CdioLWCfIWsW2XuLAsVjrwc57m8F6m4H/OFORjBgOYgvOtgxuqMoAxfcTIYH617XnjKR
	 cVNV3o77C4iA1aUIIGZDgcUgZSF0zJsQt5+BA0l5pISJ+11AV1/8ag77Qyu5NiwKlr3WZ
	 Jx3dZ16+gwlu8ZXyK9KtvYc3pHiXYPFCfSAUkx5tkLzVxhJkn8/TtOyF+ymXXsFMjgfOc
	 mr64S/Vdgif8kh7V5wWAMNgjH+rI66dyZ4UI+qrTo5SrOgeLUQsMcLK/kZd8nXVB5TIQq
	 PfMUvkqmO6sl2vO5Z6LBZamJouex86lNTG8SxgYBp9DWYcPjvM8cYQuwBKeTJOTG/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fJRf74gL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q57J9hjg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDF2606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fJRf74gL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q57J9hjg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7btZ0088305
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AORHH9mPWse+afNEzuJ1uqF7Byl+wtlW+r6SWYcnDfw=; b=fJRf74gLRnqb/ww/
	ECpg/CYiw8oDL2vX5MMcz/iXm2QCY7NmNrcgyJCEje4C9qZZCazDFGQaVTVOQY/L
	2BWEO0peEERQya1NHol839RwcoQLiyfTt4py/zIlpMv78k64dLadJc+J6/8MhoIF
	jIA1YSI430tgu2Es0bMJ3pJUGhGrSdMMZAcRH2izyXPZJ+uVsWWjH5BOeXKIw1z/
	2bQsULJDYd+gyejzveIwW99MlpIE5aKBVsoPdSHAYeJyUxq15kV6e5w5M7AWtb9v
	Kc+MqWI9v4nXw8atiM4mejwuWXa7PkbhIC+H5tDGxlFe0FZOYoZQoSA30XBqoFQ2
	3ictwQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjgv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:19 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb53f8aab8so51048a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407419; x=1798012219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AORHH9mPWse+afNEzuJ1uqF7Byl+wtlW+r6SWYcnDfw=;
        b=Q57J9hjggDxoBVrrjhODtxWOLc2nMvtvKJ4Zyti1MaRkSXy5U2RkusvyOZKhESEMXO
         8erx4YVPhOvPAs6MT1DOaVet1Y71tmzbWGKegrXV8tnsYWW4V768FN5AM4zhOrSAdG1W
         5Io1q4oXoPx1f+t8LvQjV6HPHguoxvF22DIKrPqkAdQmiHQBsIuXQp462mZoFgq5lGMj
         V3J5H1PhDuP40oIQEd9u+wbVaexQynbqNVyjXbW5H8BHSCxfXCZDDaCApBxkhQ3CuW0x
         W7IKSKLp8pTtLcvOf2v1+UEhD8PC/6mq6D4yXx6cgJXYRBnf0xu2SqADcsynvmsIuxjJ
         IS9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407419; x=1798012219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AORHH9mPWse+afNEzuJ1uqF7Byl+wtlW+r6SWYcnDfw=;
        b=HY9HlSptH0J+Z00hKdmEgdyh5uIamGBGCVdzE2bR+qkULZuE5T4U3RWu0MxRTb/EPs
         /zOB+COKYlDLki1QzY1N0K4vgwHTNi5477yOQGGbMnDwUeYjYCezB19SXFWM6wlnsHSI
         9QBHqyXGWFZ2ivmCwMUIbQIct0rj1g4chZtoR0VJr0nyibRKjtEPKTjCfUQ7fqrVDh1Y
         ly3oBIv04Ah0NgCISkPln/jSPP9xq9idLbSkrU90RiZOOxbEomyDfJI8Hes69mxHhX0q
         GDFafe2NvwMQXy6FBqh9u4TGfLl/ph4j3ypho0vvokrntLLMfQp/RZ+nQaIJMcSm9JQT
         0XHA==
X-Forwarded-Encrypted: i=1; AL+hErHGH4d5NgnY61Ocu6edcZX8K0gkJZGtKoD6MbYWYhzgOBlFqGJjgc6cjxnSaQ0ISibCCgLiem+M6BulOOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd1wIYsG2D3iTDsQUDAG3LI9FoXXoeVEJv4QPdCxYWoDyhIyai
	qmo+xG1P7srb6i3YlbnRdRacH3Di5rwbv3lrM+yeeP/b5BG1dwu8AfPLMIXx4JTfSgQS06AqAAy
	T58SB1dzTZ5ChCVM0gMBGnmMEz4rXuZ7WZ1o/fDMsqvQuYkmQSUF51V5jvQl4D2zDemI=
X-Gm-Gg: AZFdTZdfr7+PX3Nd30koDAHcH3Kcy5g8jaVVwC/GY1v3A7XkkGVaa415Diw0eCPdDQT
	BKnVjTNVuXywK9BWhQDS8wFIH5MVIoVC6q/JY4d2XvPiccXbA5tIkQOW4i8zVcGV5BmWCs6i9er
	bHky/SoOxafsvo/ctaEKewKSEF7grlfaKpRo6AxhuNPixU+D5jhii1fUEM8g/tUsqMVW417IkV5
	phnUkOKAtU+qjUOAbdQtAiXE4Q4yAJkCjZE1zT7f0H0+0luL9IyeXW2xPibYZHZ+XJtG7VV1mqU
	D6s+AZRY5nw3i+aX/93uPizBRiNPGa6Qo77oER3M3GH/syYoOSbmVWnVNcbP3p4uJ8InhCdhqTt
	OwRbVTKMNJiaw5tDd2wMKbUhnP7E3Sc0fQqnaWJCiY4yt8yJR6/Wr5f/Eq0NXxe6BhFEbHkA9EN
	4HIUXcvSgIeEHgZAt/gGgDoaU494oY1BCZD3kKCN3/BoJpKXqs0vP/ttoiy3D24XFbtTamBtt4B
	Jo6fg==
X-Received: by 2002:a05:6a00:6b83:20b0:8bc:52de:d208 with SMTP id d2e1a72fcca58-8f0871b5df9mr1957383b3a.0.1797407418413;
        Tue, 15 Dec 2026 23:50:18 -0800 (PST)
X-Received: by 2002:a05:6a00:6b83:20b0:8bc:52de:d208 with SMTP id d2e1a72fcca58-8f0871b5df9mr1957339b3a.0.1797407417599;
        Tue, 15 Dec 2026 23:50:17 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:17 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 4/7] arm64: dts: qcom: monaco: Move pinctrl states into monaco-embedded.dtsi
Date: Wed, 16 Dec 2026 13:19:51 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-4-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXw6jUVWW9fnPF
 p7HUtkuxGw1GXjxiEDHpj/2zxn9iJSN0fO6/Ha+mOWWFl7qhI/C+bBPjU1fJE//ZRQlbSCvKWXN
 gqrGVAMCJweyp3rwhtkhPS9CZnzk5lY=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2242bc cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=u9IGHC0XG1qQpCLD5ZwA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: w6URzMJpLyNoHmOjTX0LZLCMvFynET--
X-Proofpoint-GUID: w6URzMJpLyNoHmOjTX0LZLCMvFynET--
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/KMc9IN7MFJ0
 EEEDszypQ5JqFGKmBteKI0d7sgToSotKEO9peTMOasOOJyL39LoVQ8JE6ZDXF7qmf0mIm+J7qb+
 MSwN5fSdfRTL2l3W4Kso179TvwVEnsGzUdNSS1bdjpbQslo0dkeYtvMqisP2VwyLvwfMN2RcpVc
 YL10DZZF9z4+wtLSqlFYBS/uyB/pc3QfcGKjTw4XZjSfdHOo2eRKj1uTXz+yp/GcLizcJUkN0IU
 H09e2/DdcAc0RTZAB4jN1FFN9Msw4WHwfDOlKHxlQ46qSLtEkC887JxedCFkLKBGjPhzOyNYztp
 4WbQFB165OvJdQhenol5V2VQj3Ktbd5YK46nwbinXGZ5BXNGosa7Shz+TWuaLcVtIq8QLCaldUs
 OGUzUp87mPRFY5uNCXZ4fGv/yHn5JylOMWPxPkIwIXfcz0ygbU5JQrDrKQuOs1SA9DbGrQgES0G
 T08FbIUd1sbXl3KTX3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

monaco.dtsi is going to be the base device tree shared by both Monaco
variants. Move the pinctrl states into monaco-embedded.dtsi, as only the
Embedded variant uses them.

No functional change.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 990 ++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi          | 986 -------------------------
 2 files changed, 990 insertions(+), 986 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
index c2bb55cb9583..2eb37f8b81ca 100644
--- a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
@@ -4,3 +4,993 @@
  */
 
 #include "monaco.dtsi"
+
+&lpass_tlmm {
+	quad_mclk_active: quad-mclk-state {
+		clk-pins {
+			pins = "gpio5";
+			function = "ext_mclk1_c";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	quad_mi2s_active: quad-active-state {
+		data-pins {
+			pins = "gpio2", "gpio3";
+			function = "qua_mi2s_data";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		sclk-pins {
+			pins = "gpio0";
+			function = "qua_mi2s_sclk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		ws-pins {
+			pins = "gpio1";
+			function = "qua_mi2s_ws";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	lpi_i2s4_active: lpi-i2s4-active-state {
+		data0-pins {
+			pins = "gpio17";
+			function = "i2s4_data";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		clk-pins {
+			pins = "gpio12";
+			function = "i2s4_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		ws-pins {
+			pins = "gpio13";
+			function = "i2s4_ws";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+};
+
+&tlmm {
+	cam0_default: cam0-default-state {
+		pins = "gpio67";
+		function = "cam_mclk";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam1_default: cam1-default-state {
+		pins = "gpio68";
+		function = "cam_mclk";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam2_default: cam2-default-state {
+		pins = "gpio69";
+		function = "cam_mclk";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cci0_0_default: cci0-0-default-state {
+		sda-pins {
+			pins = "gpio57";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio58";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci0_0_sleep: cci0-0-sleep-state {
+		sda-pins {
+			pins = "gpio57";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio58";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	cci0_1_default: cci0-1-default-state {
+		sda-pins {
+			pins = "gpio29";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio30";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci0_1_sleep: cci0-1-sleep-state {
+		sda-pins {
+			pins = "gpio29";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio30";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	cci1_0_default: cci1-0-default-state {
+		sda-pins {
+			pins = "gpio59";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio60";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci1_0_sleep: cci1-0-sleep-state {
+		sda-pins {
+			pins = "gpio59";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio60";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	cci1_1_default: cci1-1-default-state {
+		sda-pins {
+			pins = "gpio31";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio32";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci1_1_sleep: cci1-1-sleep-state {
+		sda-pins {
+			pins = "gpio31";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio32";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	cci2_0_default: cci2-0-default-state {
+		sda-pins {
+			pins = "gpio61";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio62";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci2_0_sleep: cci2-0-sleep-state {
+		sda-pins {
+			pins = "gpio61";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio62";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	cci2_1_default: cci2-1-default-state {
+		sda-pins {
+			pins = "gpio54";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+
+		scl-pins {
+			pins = "gpio55";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-up = <2200>;
+		};
+	};
+
+	cci2_1_sleep: cci2-1-sleep-state {
+		sda-pins {
+			pins = "gpio54";
+			function = "cci_i2c_sda";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		scl-pins {
+			pins = "gpio55";
+			function = "cci_i2c_scl";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	dp_hot_plug_det: dp-hot-plug-det-state {
+		pins = "gpio94";
+		function = "edp0_hot";
+		bias-disable;
+	};
+
+	hs0_mi2s_active: hs0-mi2s-active-state {
+		pins = "gpio106", "gpio107", "gpio108", "gpio109";
+		function = "hs0_mi2s";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	mi2s1_active: mi2s1-active-state {
+		data0-pins {
+			pins = "gpio100";
+			function = "mi2s1_data0";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		data1-pins {
+			pins = "gpio101";
+			function = "mi2s1_data1";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		sclk-pins {
+			pins = "gpio98";
+			function = "mi2s1_sck";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		ws-pins {
+			pins = "gpio99";
+			function = "mi2s1_ws";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	qup_i2c0_data_clk: qup-i2c0-data-clk-state {
+		pins = "gpio17", "gpio18";
+		function = "qup0_se0";
+	};
+
+	qup_i2c1_data_clk: qup-i2c1-data-clk-state {
+		pins = "gpio19", "gpio20";
+		function = "qup0_se1";
+	};
+
+	qup_i2c2_data_clk: qup-i2c2-data-clk-state {
+		pins = "gpio33", "gpio34";
+		function = "qup0_se2";
+	};
+
+	qup_i2c3_data_clk: qup-i2c3-data-clk-state {
+		pins = "gpio25", "gpio26";
+		function = "qup0_se3";
+	};
+
+	qup_i2c4_data_clk: qup-i2c4-data-clk-state {
+		pins = "gpio29", "gpio30";
+		function = "qup0_se4";
+	};
+
+	qup_i2c5_data_clk: qup-i2c5-data-clk-state {
+		pins = "gpio21", "gpio22";
+		function = "qup0_se5";
+	};
+
+	qup_i2c6_data_clk: qup-i2c6-data-clk-state {
+		pins = "gpio80", "gpio81";
+		function = "qup0_se6";
+	};
+
+	qup_i2c8_data_clk: qup-i2c8-data-clk-state {
+		pins = "gpio37", "gpio38";
+		function = "qup1_se0";
+	};
+
+	qup_i2c9_data_clk: qup-i2c9-data-clk-state {
+		pins = "gpio39", "gpio40";
+		function = "qup1_se1";
+	};
+
+	qup_i2c10_data_clk: qup-i2c10-data-clk-state {
+		pins = "gpio84", "gpio85";
+		function = "qup1_se2";
+	};
+
+	qup_i2c11_data_clk: qup-i2c11-data-clk-state {
+		pins = "gpio41", "gpio42";
+		function = "qup1_se3";
+	};
+
+	qup_i2c12_data_clk: qup-i2c12-data-clk-state {
+		pins = "gpio45", "gpio46";
+		function = "qup1_se4";
+	};
+
+	qup_i2c13_data_clk: qup-i2c13-data-clk-state {
+		pins = "gpio49", "gpio50";
+		function = "qup1_se5";
+	};
+
+	qup_i2c14_data_clk: qup-i2c14-data-clk-state {
+		pins = "gpio89", "gpio90";
+		function = "qup1_se6";
+	};
+
+	qup_i2c15_data_clk: qup-i2c15-data-clk-state {
+		pins = "gpio91", "gpio92";
+		function = "qup1_se7";
+	};
+
+	qup_i2c16_data_clk: qup-i2c16-data-clk-state {
+		pins = "gpio10", "gpio11";
+		function = "qup2_se0";
+	};
+
+	qup_spi0_data_clk: qup-spi0-data-clk-state {
+		pins = "gpio17", "gpio18", "gpio19";
+		function = "qup0_se0";
+	};
+
+	qup_spi0_cs: qup-spi0-cs-state {
+		pins = "gpio20";
+		function = "qup0_se0";
+	};
+
+	qup_spi0_cs_gpio: qup-spi0-cs-gpio-state {
+		pins = "gpio20";
+		function = "gpio";
+	};
+
+	qup_spi1_data_clk: qup-spi1-data-clk-state {
+		pins = "gpio19", "gpio20", "gpio17";
+		function = "qup0_se1";
+	};
+
+	qup_spi1_cs: qup-spi1-cs-state {
+		pins = "gpio18";
+		function = "qup0_se1";
+	};
+
+	qup_spi1_cs_gpio: qup-spi1-cs-gpio-state {
+		pins = "gpio18";
+		function = "gpio";
+	};
+
+	qup_spi2_data_clk: qup-spi2-data-clk-state {
+		pins = "gpio33", "gpio34", "gpio35";
+		function = "qup0_se2";
+	};
+
+	qup_spi2_cs: qup-spi2-cs-state {
+		pins = "gpio36";
+		function = "qup0_se2";
+	};
+
+	qup_spi2_cs_gpio: qup-spi2-cs-gpio-state {
+		pins = "gpio36";
+		function = "gpio";
+	};
+
+	qup_spi3_data_clk: qup-spi3-data-clk-state {
+		pins = "gpio25", "gpio26", "gpio27";
+		function = "qup0_se3";
+	};
+
+	qup_spi3_cs: qup-spi3-cs-state {
+		pins = "gpio28";
+		function = "qup0_se3";
+	};
+
+	qup_spi3_cs_gpio: qup-spi3-cs-gpio-state {
+		pins = "gpio28";
+		function = "gpio";
+	};
+
+	qup_spi4_data_clk: qup-spi4-data-clk-state {
+		pins = "gpio29", "gpio30", "gpio31";
+		function = "qup0_se4";
+	};
+
+	qup_spi4_cs: qup-spi4-cs-state {
+		pins = "gpio32";
+		function = "qup0_se4";
+	};
+
+	qup_spi4_cs_gpio: qup-spi4-cs-gpio-state {
+		pins = "gpio32";
+		function = "gpio";
+	};
+
+	qup_spi5_data_clk: qup-spi5-data-clk-state {
+		pins = "gpio21", "gpio22", "gpio23";
+		function = "qup0_se5";
+	};
+
+	qup_spi5_cs: qup-spi5-cs-state {
+		pins = "gpio24";
+		function = "qup0_se5";
+	};
+
+	qup_spi5_cs_gpio: qup-spi5-cs-gpio-state {
+		pins = "gpio24";
+		function = "gpio";
+	};
+
+	qup_spi6_data_clk: qup-spi6-data-clk-state {
+		pins = "gpio80", "gpio81", "gpio82";
+		function = "qup0_se6";
+	};
+
+	qup_spi6_cs: qup-spi6-cs-state {
+		pins = "gpio83";
+		function = "qup0_se6";
+	};
+
+	qup_spi6_cs_gpio: qup-spi6-cs-gpio-state {
+		pins = "gpio83";
+		function = "gpio";
+	};
+
+	qup_spi8_data_clk: qup-spi8-data-clk-state {
+		pins = "gpio37", "gpio38", "gpio39";
+		function = "qup1_se0";
+	};
+
+	qup_spi8_cs: qup-spi8-cs-state {
+		pins = "gpio40";
+		function = "qup1_se0";
+	};
+
+	qup_spi8_cs_gpio: qup-spi8-cs-gpio-state {
+		pins = "gpio40";
+		function = "gpio";
+	};
+
+	qup_spi9_data_clk: qup-spi9-data-clk-state {
+		pins = "gpio39", "gpio40", "gpio37";
+		function = "qup1_se1";
+	};
+
+	qup_spi9_cs: qup-spi9-cs-state {
+		pins = "gpio38";
+		function = "qup1_se1";
+	};
+
+	qup_spi9_cs_gpio: qup-spi9-cs-gpio-state {
+		pins = "gpio38";
+		function = "gpio";
+	};
+
+	qup_spi10_data_clk: qup-spi10-data-clk-state {
+		pins = "gpio84", "gpio85", "gpio86";
+		function = "qup1_se2";
+	};
+
+	qup_spi10_cs: qup-spi10-cs-state {
+		pins = "gpio87";
+		function = "qup1_se2";
+	};
+
+	qup_spi10_cs_gpio: qup-spi10-cs-gpio-state {
+		pins = "gpio87";
+		function = "gpio";
+	};
+
+	qup_spi12_data_clk: qup-spi12-data-clk-state {
+		pins = "gpio45", "gpio46", "gpio47";
+		function = "qup1_se4";
+	};
+
+	qup_spi12_cs: qup-spi12-cs-state {
+		pins = "gpio48";
+		function = "qup1_se4";
+	};
+
+	qup_spi12_cs_gpio: qup-spi12-cs-gpio-state {
+		pins = "gpio48";
+		function = "gpio";
+	};
+
+	qup_spi13_data_clk: qup-spi13-data-clk-state {
+		pins = "gpio49", "gpio50", "gpio51";
+		function = "qup1_se5";
+	};
+
+	qup_spi13_cs: qup-spi13-cs-state {
+		pins = "gpio52";
+		function = "qup1_se5";
+	};
+
+	qup_spi13_cs_gpio: qup-spi13-cs-gpio-state {
+		pins = "gpio52";
+		function = "gpio";
+	};
+
+	qup_spi14_data_clk: qup-spi14-data-clk-state {
+		pins = "gpio89", "gpio90", "gpio91";
+		function = "qup1_se6";
+	};
+
+	qup_spi14_cs: qup-spi14-cs-state {
+		pins = "gpio92";
+		function = "qup1_se6";
+	};
+
+	qup_spi14_cs_gpio: qup-spi14-cs-gpio-state {
+		pins = "gpio92";
+		function = "gpio";
+	};
+
+	qup_spi15_data_clk: qup-spi15-data-clk-state {
+		pins = "gpio91", "gpio92", "gpio89";
+		function = "qup1_se7";
+	};
+
+	qup_spi15_cs: qup-spi15-cs-state {
+		pins = "gpio90";
+		function = "qup1_se7";
+	};
+
+	qup_spi15_cs_gpio: qup-spi15-cs-gpio-state {
+		pins = "gpio90";
+		function = "gpio";
+	};
+
+	qup_spi16_data_clk: qup-spi16-data-clk-state {
+		pins = "gpio10", "gpio11", "gpio12";
+		function = "qup2_se0";
+	};
+
+	qup_spi16_cs: qup-spi16-cs-state {
+		pins = "gpio13";
+		function = "qup2_se0";
+	};
+
+	qup_spi16_cs_gpio: qup-spi16-cs-gpio-state {
+		pins = "gpio13";
+		function = "gpio";
+	};
+
+	qup_uart0_cts: qup-uart0-cts-state {
+		pins = "gpio17";
+		function = "qup0_se0";
+	};
+
+	qup_uart0_rts: qup-uart0-rts-state {
+		pins = "gpio18";
+		function = "qup0_se0";
+	};
+
+	qup_uart0_tx: qup-uart0-tx-state {
+		pins = "gpio19";
+		function = "qup0_se0";
+	};
+
+	qup_uart0_rx: qup-uart0-rx-state {
+		pins = "gpio20";
+		function = "qup0_se0";
+	};
+
+	qup_uart1_cts: qup-uart1-cts-state {
+		pins = "gpio19";
+		function = "qup0_se1";
+	};
+
+	qup_uart1_rts: qup-uart1-rts-state {
+		pins = "gpio20";
+		function = "qup0_se1";
+	};
+
+	qup_uart1_tx: qup-uart1-tx-state {
+		pins = "gpio17";
+		function = "qup0_se1";
+	};
+
+	qup_uart1_rx: qup-uart1-rx-state {
+		pins = "gpio18";
+		function = "qup0_se1";
+	};
+
+	qup_uart2_cts: qup-uart2-cts-state {
+		pins = "gpio33";
+		function = "qup0_se2";
+	};
+
+	qup_uart2_rts: qup-uart2-rts-state {
+		pins = "gpio34";
+		function = "qup0_se2";
+	};
+
+	qup_uart2_tx: qup-uart2-tx-state {
+		pins = "gpio35";
+		function = "qup0_se2";
+	};
+
+	qup_uart2_rx: qup-uart2-rx-state {
+		pins = "gpio36";
+		function = "qup0_se2";
+	};
+
+	qup_uart3_cts: qup-uart3-cts-state {
+		pins = "gpio25";
+		function = "qup0_se3";
+	};
+
+	qup_uart3_rts: qup-uart3-rts-state {
+		pins = "gpio26";
+		function = "qup0_se3";
+	};
+
+	qup_uart3_tx: qup-uart3-tx-state {
+		pins = "gpio27";
+		function = "qup0_se3";
+	};
+
+	qup_uart3_rx: qup-uart3-rx-state {
+		pins = "gpio28";
+		function = "qup0_se3";
+	};
+
+	qup_uart4_cts: qup-uart4-cts-state {
+		pins = "gpio29";
+		function = "qup0_se4";
+	};
+
+	qup_uart4_rts: qup-uart4-rts-state {
+		pins = "gpio30";
+		function = "qup0_se4";
+	};
+
+	qup_uart4_tx: qup-uart4-tx-state {
+		pins = "gpio31";
+		function = "qup0_se4";
+	};
+
+	qup_uart4_rx: qup-uart4-rx-state {
+		pins = "gpio32";
+		function = "qup0_se4";
+	};
+
+	qup_uart5_cts: qup-uart5-cts-state {
+		pins = "gpio21";
+		function = "qup0_se5";
+	};
+
+	qup_uart5_rts: qup-uart5-rts-state {
+		pins = "gpio22";
+		function = "qup0_se5";
+	};
+
+	qup_uart5_tx: qup-uart5-tx-state {
+		pins = "gpio23";
+		function = "qup0_se5";
+	};
+
+	qup_uart5_rx: qup-uart5-rx-state {
+		pins = "gpio23";
+		function = "qup0_se5";
+	};
+
+	qup_uart6_cts: qup-uart6-cts-state {
+		pins = "gpio80";
+		function = "qup0_se6";
+	};
+
+	qup_uart6_rts: qup-uart6-rts-state {
+		pins = "gpio81";
+		function = "qup0_se6";
+	};
+
+	qup_uart6_tx: qup-uart6-tx-state {
+		pins = "gpio82";
+		function = "qup0_se6";
+	};
+
+	qup_uart6_rx: qup-uart6-rx-state {
+		pins = "gpio83";
+		function = "qup0_se6";
+	};
+
+	qup_uart7_tx: qup-uart7-tx-state {
+		pins = "gpio43";
+		function = "qup0_se7";
+	};
+
+	qup_uart7_rx: qup-uart7-rx-state {
+		pins = "gpio44";
+		function = "qup0_se7";
+	};
+
+	qup_uart8_cts: qup-uart8-cts-state {
+		pins = "gpio37";
+		function = "qup1_se0";
+	};
+
+	qup_uart8_rts: qup-uart8-rts-state {
+		pins = "gpio38";
+		function = "qup1_se0";
+	};
+
+	qup_uart8_tx: qup-uart8-tx-state {
+		pins = "gpio39";
+		function = "qup1_se0";
+	};
+
+	qup_uart8_rx: qup-uart8-rx-state {
+		pins = "gpio40";
+		function = "qup1_se0";
+	};
+
+	qup_uart9_cts: qup-uart9-cts-state {
+		pins = "gpio39";
+		function = "qup1_se1";
+	};
+
+	qup_uart9_rts: qup-uart9-rts-state {
+		pins = "gpio40";
+		function = "qup1_se1";
+	};
+
+	qup_uart9_tx: qup-uart9-tx-state {
+		pins = "gpio37";
+		function = "qup1_se1";
+	};
+
+	qup_uart9_rx: qup-uart9-rx-state {
+		pins = "gpio38";
+		function = "qup1_se1";
+	};
+
+	qup_uart10_cts: qup-uart10-cts-state {
+		pins = "gpio84";
+		function = "qup1_se2";
+	};
+
+	qup_uart10_rts: qup-uart10-rts-state {
+		pins = "gpio85";
+		function = "qup1_se2";
+	};
+
+	qup_uart10_tx: qup-uart10-tx-state {
+		pins = "gpio86";
+		function = "qup1_se2";
+	};
+
+	qup_uart10_rx: qup-uart10-rx-state {
+		pins = "gpio87";
+		function = "qup1_se2";
+	};
+
+	qup_uart11_tx: qup-uart11-tx-state {
+		pins = "gpio41";
+		function = "qup1_se3";
+	};
+
+	qup_uart11_rx: qup-uart11-rx-state {
+		pins = "gpio42";
+		function = "qup1_se3";
+	};
+
+	qup_uart12_cts: qup-uart12-cts-state {
+		pins = "gpio45";
+		function = "qup1_se4";
+	};
+
+	qup_uart12_rts: qup-uart12-rts-state {
+		pins = "gpio46";
+		function = "qup1_se4";
+	};
+
+	qup_uart12_tx: qup-uart12-tx-state {
+		pins = "gpio47";
+		function = "qup1_se4";
+	};
+
+	qup_uart12_rx: qup-uart12-rx-state {
+		pins = "gpio48";
+		function = "qup1_se4";
+	};
+
+	qup_uart13_cts: qup-uart13-cts-state {
+		pins = "gpio49";
+		function = "qup1_se5";
+	};
+
+	qup_uart13_rts: qup-uart13-rts-state {
+		pins = "gpio50";
+		function = "qup1_se5";
+	};
+
+	qup_uart13_tx: qup-uart13-tx-state {
+		pins = "gpio51";
+		function = "qup1_se5";
+	};
+
+	qup_uart13_rx: qup-uart13-rx-state {
+		pins = "gpio52";
+		function = "qup1_se5";
+	};
+
+	qup_uart14_cts: qup-uart14-cts-state {
+		pins = "gpio89";
+		function = "qup1_se6";
+	};
+
+	qup_uart14_rts: qup-uart14-rts-state {
+		pins = "gpio90";
+		function = "qup1_se6";
+	};
+
+	qup_uart14_tx: qup-uart14-tx-state {
+		pins = "gpio91";
+		function = "qup1_se6";
+	};
+
+	qup_uart14_rx: qup-uart14-rx-state {
+		pins = "gpio92";
+		function = "qup1_se6";
+	};
+
+	qup_uart15_cts: qup-uart15-cts-state {
+		pins = "gpio91";
+		function = "qup1_se7";
+	};
+
+	qup_uart15_rts: qup-uart15-rts-state {
+		pins = "gpio92";
+		function = "qup1_se7";
+	};
+
+	qup_uart15_tx: qup-uart15-tx-state {
+		pins = "gpio89";
+		function = "qup1_se7";
+	};
+
+	qup_uart15_rx: qup-uart15-rx-state {
+		pins = "gpio90";
+		function = "qup1_se7";
+	};
+
+	qup_uart16_cts: qup-uart16-cts-state {
+		pins = "gpio10";
+		function = "qup2_se0";
+	};
+
+	qup_uart16_rts: qup-uart16-rts-state {
+		pins = "gpio11";
+		function = "qup2_se0";
+	};
+
+	qup_uart16_tx: qup-uart16-tx-state {
+		pins = "gpio12";
+		function = "qup2_se0";
+	};
+
+	qup_uart16_rx: qup-uart16-rx-state {
+		pins = "gpio13";
+		function = "qup2_se0";
+	};
+
+	sdc1_state_on: sdc1-on-state {
+		clk-pins {
+			pins = "sdc1_clk";
+			drive-strength = <16>;
+			bias-disable;
+		};
+
+		cmd-pins {
+			pins = "sdc1_cmd";
+			drive-strength = <10>;
+			bias-pull-up;
+		};
+
+		data-pins {
+			pins = "sdc1_data";
+			drive-strength = <10>;
+			bias-pull-up;
+		};
+
+		rclk-pins {
+			pins = "sdc1_rclk";
+			bias-pull-down;
+		};
+	};
+
+	sdc1_state_off: sdc1-off-state {
+		clk-pins {
+			pins = "sdc1_clk";
+			drive-strength = <2>;
+			bias-bus-hold;
+		};
+
+		cmd-pins {
+			pins = "sdc1_cmd";
+			drive-strength = <2>;
+			bias-bus-hold;
+		};
+
+		data-pins {
+			pins = "sdc1_data";
+			drive-strength = <2>;
+			bias-bus-hold;
+		};
+
+		rclk-pins {
+			pins = "sdc1_rclk";
+			bias-bus-hold;
+		};
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..38feb10580a5 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2932,61 +2932,6 @@ lpass_tlmm: pinctrl@3440000 {
 			gpio-controller;
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
-
-			quad_mclk_active: quad-mclk-state {
-				clk-pins {
-					pins = "gpio5";
-					function = "ext_mclk1_c";
-					drive-strength = <8>;
-					bias-disable;
-				};
-			};
-
-			quad_mi2s_active: quad-active-state {
-				data-pins {
-					pins = "gpio2", "gpio3";
-					function = "qua_mi2s_data";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				sclk-pins {
-					pins = "gpio0";
-					function = "qua_mi2s_sclk";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				ws-pins {
-					pins = "gpio1";
-					function = "qua_mi2s_ws";
-					drive-strength = <8>;
-					bias-disable;
-				};
-			};
-
-			lpi_i2s4_active: lpi-i2s4-active-state {
-				data0-pins {
-					pins = "gpio17";
-					function = "i2s4_data";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				clk-pins {
-					pins = "gpio12";
-					function = "i2s4_clk";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				ws-pins {
-					pins = "gpio13";
-					function = "i2s4_ws";
-					drive-strength = <8>;
-					bias-disable;
-				};
-			};
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {
@@ -6293,937 +6238,6 @@ tlmm: pinctrl@f100000 {
 			interrupt-controller;
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
-
-			cam0_default: cam0-default-state {
-				pins = "gpio67";
-				function = "cam_mclk";
-				drive-strength = <2>;
-				bias-disable;
-			};
-
-			cam1_default: cam1-default-state {
-				pins = "gpio68";
-				function = "cam_mclk";
-				drive-strength = <2>;
-				bias-disable;
-			};
-
-			cam2_default: cam2-default-state {
-				pins = "gpio69";
-				function = "cam_mclk";
-				drive-strength = <2>;
-				bias-disable;
-			};
-
-			cci0_0_default: cci0-0-default-state {
-				sda-pins {
-					pins = "gpio57";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio58";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci0_0_sleep: cci0-0-sleep-state {
-				sda-pins {
-					pins = "gpio57";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio58";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			cci0_1_default: cci0-1-default-state {
-				sda-pins {
-					pins = "gpio29";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio30";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci0_1_sleep: cci0-1-sleep-state {
-				sda-pins {
-					pins = "gpio29";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio30";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			cci1_0_default: cci1-0-default-state {
-				sda-pins {
-					pins = "gpio59";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio60";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci1_0_sleep: cci1-0-sleep-state {
-				sda-pins {
-					pins = "gpio59";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio60";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			cci1_1_default: cci1-1-default-state {
-				sda-pins {
-					pins = "gpio31";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio32";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci1_1_sleep: cci1-1-sleep-state {
-				sda-pins {
-					pins = "gpio31";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio32";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			cci2_0_default: cci2-0-default-state {
-				sda-pins {
-					pins = "gpio61";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio62";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci2_0_sleep: cci2-0-sleep-state {
-				sda-pins {
-					pins = "gpio61";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio62";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			cci2_1_default: cci2-1-default-state {
-				sda-pins {
-					pins = "gpio54";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-
-				scl-pins {
-					pins = "gpio55";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-up = <2200>;
-				};
-			};
-
-			cci2_1_sleep: cci2-1-sleep-state {
-				sda-pins {
-					pins = "gpio54";
-					function = "cci_i2c_sda";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-
-				scl-pins {
-					pins = "gpio55";
-					function = "cci_i2c_scl";
-					drive-strength = <2>;
-					bias-pull-down;
-				};
-			};
-
-			dp_hot_plug_det: dp-hot-plug-det-state {
-				pins = "gpio94";
-				function = "edp0_hot";
-				bias-disable;
-			};
-
-			hs0_mi2s_active: hs0-mi2s-active-state {
-				pins = "gpio106", "gpio107", "gpio108", "gpio109";
-				function = "hs0_mi2s";
-				drive-strength = <8>;
-				bias-disable;
-			};
-
-			mi2s1_active: mi2s1-active-state {
-				data0-pins {
-					pins = "gpio100";
-					function = "mi2s1_data0";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				data1-pins {
-					pins = "gpio101";
-					function = "mi2s1_data1";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				sclk-pins {
-					pins = "gpio98";
-					function = "mi2s1_sck";
-					drive-strength = <8>;
-					bias-disable;
-				};
-
-				ws-pins {
-					pins = "gpio99";
-					function = "mi2s1_ws";
-					drive-strength = <8>;
-					bias-disable;
-				};
-			};
-
-			qup_i2c0_data_clk: qup-i2c0-data-clk-state {
-				pins = "gpio17", "gpio18";
-				function = "qup0_se0";
-			};
-
-			qup_i2c1_data_clk: qup-i2c1-data-clk-state {
-				pins = "gpio19", "gpio20";
-				function = "qup0_se1";
-			};
-
-			qup_i2c2_data_clk: qup-i2c2-data-clk-state {
-				pins = "gpio33", "gpio34";
-				function = "qup0_se2";
-			};
-
-			qup_i2c3_data_clk: qup-i2c3-data-clk-state {
-				pins = "gpio25", "gpio26";
-				function = "qup0_se3";
-			};
-
-			qup_i2c4_data_clk: qup-i2c4-data-clk-state {
-				pins = "gpio29", "gpio30";
-				function = "qup0_se4";
-			};
-
-			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
-				pins = "gpio21", "gpio22";
-				function = "qup0_se5";
-			};
-
-			qup_i2c6_data_clk: qup-i2c6-data-clk-state {
-				pins = "gpio80", "gpio81";
-				function = "qup0_se6";
-			};
-
-			qup_i2c8_data_clk: qup-i2c8-data-clk-state {
-				pins = "gpio37", "gpio38";
-				function = "qup1_se0";
-			};
-
-			qup_i2c9_data_clk: qup-i2c9-data-clk-state {
-				pins = "gpio39", "gpio40";
-				function = "qup1_se1";
-			};
-
-			qup_i2c10_data_clk: qup-i2c10-data-clk-state {
-				pins = "gpio84", "gpio85";
-				function = "qup1_se2";
-			};
-
-			qup_i2c11_data_clk: qup-i2c11-data-clk-state {
-				pins = "gpio41", "gpio42";
-				function = "qup1_se3";
-			};
-
-			qup_i2c12_data_clk: qup-i2c12-data-clk-state {
-				pins = "gpio45", "gpio46";
-				function = "qup1_se4";
-			};
-
-			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
-				pins = "gpio49", "gpio50";
-				function = "qup1_se5";
-			};
-
-			qup_i2c14_data_clk: qup-i2c14-data-clk-state {
-				pins = "gpio89", "gpio90";
-				function = "qup1_se6";
-			};
-
-			qup_i2c15_data_clk: qup-i2c15-data-clk-state {
-				pins = "gpio91", "gpio92";
-				function = "qup1_se7";
-			};
-
-			qup_i2c16_data_clk: qup-i2c16-data-clk-state {
-				pins = "gpio10", "gpio11";
-				function = "qup2_se0";
-			};
-
-			qup_spi0_data_clk: qup-spi0-data-clk-state {
-				pins = "gpio17", "gpio18", "gpio19";
-				function = "qup0_se0";
-			};
-
-			qup_spi0_cs: qup-spi0-cs-state {
-				pins = "gpio20";
-				function = "qup0_se0";
-			};
-
-			qup_spi0_cs_gpio: qup-spi0-cs-gpio-state {
-				pins = "gpio20";
-				function = "gpio";
-			};
-
-			qup_spi1_data_clk: qup-spi1-data-clk-state {
-				pins = "gpio19", "gpio20", "gpio17";
-				function = "qup0_se1";
-			};
-
-			qup_spi1_cs: qup-spi1-cs-state {
-				pins = "gpio18";
-				function = "qup0_se1";
-			};
-
-			qup_spi1_cs_gpio: qup-spi1-cs-gpio-state {
-				pins = "gpio18";
-				function = "gpio";
-			};
-
-			qup_spi2_data_clk: qup-spi2-data-clk-state {
-				pins = "gpio33", "gpio34", "gpio35";
-				function = "qup0_se2";
-			};
-
-			qup_spi2_cs: qup-spi2-cs-state {
-				pins = "gpio36";
-				function = "qup0_se2";
-			};
-
-			qup_spi2_cs_gpio: qup-spi2-cs-gpio-state {
-				pins = "gpio36";
-				function = "gpio";
-			};
-
-			qup_spi3_data_clk: qup-spi3-data-clk-state {
-				pins = "gpio25", "gpio26", "gpio27";
-				function = "qup0_se3";
-			};
-
-			qup_spi3_cs: qup-spi3-cs-state {
-				pins = "gpio28";
-				function = "qup0_se3";
-			};
-
-			qup_spi3_cs_gpio: qup-spi3-cs-gpio-state {
-				pins = "gpio28";
-				function = "gpio";
-			};
-
-			qup_spi4_data_clk: qup-spi4-data-clk-state {
-				pins = "gpio29", "gpio30", "gpio31";
-				function = "qup0_se4";
-			};
-
-			qup_spi4_cs: qup-spi4-cs-state {
-				pins = "gpio32";
-				function = "qup0_se4";
-			};
-
-			qup_spi4_cs_gpio: qup-spi4-cs-gpio-state {
-				pins = "gpio32";
-				function = "gpio";
-			};
-
-			qup_spi5_data_clk: qup-spi5-data-clk-state {
-				pins = "gpio21", "gpio22", "gpio23";
-				function = "qup0_se5";
-			};
-
-			qup_spi5_cs: qup-spi5-cs-state {
-				pins = "gpio24";
-				function = "qup0_se5";
-			};
-
-			qup_spi5_cs_gpio: qup-spi5-cs-gpio-state {
-				pins = "gpio24";
-				function = "gpio";
-			};
-
-			qup_spi6_data_clk: qup-spi6-data-clk-state {
-				pins = "gpio80", "gpio81", "gpio82";
-				function = "qup0_se6";
-			};
-
-			qup_spi6_cs: qup-spi6-cs-state {
-				pins = "gpio83";
-				function = "qup0_se6";
-			};
-
-			qup_spi6_cs_gpio: qup-spi6-cs-gpio-state {
-				pins = "gpio83";
-				function = "gpio";
-			};
-
-			qup_spi8_data_clk: qup-spi8-data-clk-state {
-				pins = "gpio37", "gpio38", "gpio39";
-				function = "qup1_se0";
-			};
-
-			qup_spi8_cs: qup-spi8-cs-state {
-				pins = "gpio40";
-				function = "qup1_se0";
-			};
-
-			qup_spi8_cs_gpio: qup-spi8-cs-gpio-state {
-				pins = "gpio40";
-				function = "gpio";
-			};
-
-			qup_spi9_data_clk: qup-spi9-data-clk-state {
-				pins = "gpio39", "gpio40", "gpio37";
-				function = "qup1_se1";
-			};
-
-			qup_spi9_cs: qup-spi9-cs-state {
-				pins = "gpio38";
-				function = "qup1_se1";
-			};
-
-			qup_spi9_cs_gpio: qup-spi9-cs-gpio-state {
-				pins = "gpio38";
-				function = "gpio";
-			};
-
-			qup_spi10_data_clk: qup-spi10-data-clk-state {
-				pins = "gpio84", "gpio85", "gpio86";
-				function = "qup1_se2";
-			};
-
-			qup_spi10_cs: qup-spi10-cs-state {
-				pins = "gpio87";
-				function = "qup1_se2";
-			};
-
-			qup_spi10_cs_gpio: qup-spi10-cs-gpio-state {
-				pins = "gpio87";
-				function = "gpio";
-			};
-
-			qup_spi12_data_clk: qup-spi12-data-clk-state {
-				pins = "gpio45", "gpio46", "gpio47";
-				function = "qup1_se4";
-			};
-
-			qup_spi12_cs: qup-spi12-cs-state {
-				pins = "gpio48";
-				function = "qup1_se4";
-			};
-
-			qup_spi12_cs_gpio: qup-spi12-cs-gpio-state {
-				pins = "gpio48";
-				function = "gpio";
-			};
-
-			qup_spi13_data_clk: qup-spi13-data-clk-state {
-				pins = "gpio49", "gpio50", "gpio51";
-				function = "qup1_se5";
-			};
-
-			qup_spi13_cs: qup-spi13-cs-state {
-				pins = "gpio52";
-				function = "qup1_se5";
-			};
-
-			qup_spi13_cs_gpio: qup-spi13-cs-gpio-state {
-				pins = "gpio52";
-				function = "gpio";
-			};
-
-			qup_spi14_data_clk: qup-spi14-data-clk-state {
-				pins = "gpio89", "gpio90", "gpio91";
-				function = "qup1_se6";
-			};
-
-			qup_spi14_cs: qup-spi14-cs-state {
-				pins = "gpio92";
-				function = "qup1_se6";
-			};
-
-			qup_spi14_cs_gpio: qup-spi14-cs-gpio-state {
-				pins = "gpio92";
-				function = "gpio";
-			};
-
-			qup_spi15_data_clk: qup-spi15-data-clk-state {
-				pins = "gpio91", "gpio92", "gpio89";
-				function = "qup1_se7";
-			};
-
-			qup_spi15_cs: qup-spi15-cs-state {
-				pins = "gpio90";
-				function = "qup1_se7";
-			};
-
-			qup_spi15_cs_gpio: qup-spi15-cs-gpio-state {
-				pins = "gpio90";
-				function = "gpio";
-			};
-
-			qup_spi16_data_clk: qup-spi16-data-clk-state {
-				pins = "gpio10", "gpio11", "gpio12";
-				function = "qup2_se0";
-			};
-
-			qup_spi16_cs: qup-spi16-cs-state {
-				pins = "gpio13";
-				function = "qup2_se0";
-			};
-
-			qup_spi16_cs_gpio: qup-spi16-cs-gpio-state {
-				pins = "gpio13";
-				function = "gpio";
-			};
-
-			qup_uart0_cts: qup-uart0-cts-state {
-				pins = "gpio17";
-				function = "qup0_se0";
-			};
-
-			qup_uart0_rts: qup-uart0-rts-state {
-				pins = "gpio18";
-				function = "qup0_se0";
-			};
-
-			qup_uart0_tx: qup-uart0-tx-state {
-				pins = "gpio19";
-				function = "qup0_se0";
-			};
-
-			qup_uart0_rx: qup-uart0-rx-state {
-				pins = "gpio20";
-				function = "qup0_se0";
-			};
-
-			qup_uart1_cts: qup-uart1-cts-state {
-				pins = "gpio19";
-				function = "qup0_se1";
-			};
-
-			qup_uart1_rts: qup-uart1-rts-state {
-				pins = "gpio20";
-				function = "qup0_se1";
-			};
-
-			qup_uart1_tx: qup-uart1-tx-state {
-				pins = "gpio17";
-				function = "qup0_se1";
-			};
-
-			qup_uart1_rx: qup-uart1-rx-state {
-				pins = "gpio18";
-				function = "qup0_se1";
-			};
-
-			qup_uart2_cts: qup-uart2-cts-state {
-				pins = "gpio33";
-				function = "qup0_se2";
-			};
-
-			qup_uart2_rts: qup-uart2-rts-state {
-				pins = "gpio34";
-				function = "qup0_se2";
-			};
-
-			qup_uart2_tx: qup-uart2-tx-state {
-				pins = "gpio35";
-				function = "qup0_se2";
-			};
-
-			qup_uart2_rx: qup-uart2-rx-state {
-				pins = "gpio36";
-				function = "qup0_se2";
-			};
-
-			qup_uart3_cts: qup-uart3-cts-state {
-				pins = "gpio25";
-				function = "qup0_se3";
-			};
-
-			qup_uart3_rts: qup-uart3-rts-state {
-				pins = "gpio26";
-				function = "qup0_se3";
-			};
-
-			qup_uart3_tx: qup-uart3-tx-state {
-				pins = "gpio27";
-				function = "qup0_se3";
-			};
-
-			qup_uart3_rx: qup-uart3-rx-state {
-				pins = "gpio28";
-				function = "qup0_se3";
-			};
-
-			qup_uart4_cts: qup-uart4-cts-state {
-				pins = "gpio29";
-				function = "qup0_se4";
-			};
-
-			qup_uart4_rts: qup-uart4-rts-state {
-				pins = "gpio30";
-				function = "qup0_se4";
-			};
-
-			qup_uart4_tx: qup-uart4-tx-state {
-				pins = "gpio31";
-				function = "qup0_se4";
-			};
-
-			qup_uart4_rx: qup-uart4-rx-state {
-				pins = "gpio32";
-				function = "qup0_se4";
-			};
-
-			qup_uart5_cts: qup-uart5-cts-state {
-				pins = "gpio21";
-				function = "qup0_se5";
-			};
-
-			qup_uart5_rts: qup-uart5-rts-state {
-				pins = "gpio22";
-				function = "qup0_se5";
-			};
-
-			qup_uart5_tx: qup-uart5-tx-state {
-				pins = "gpio23";
-				function = "qup0_se5";
-			};
-
-			qup_uart5_rx: qup-uart5-rx-state {
-				pins = "gpio23";
-				function = "qup0_se5";
-			};
-
-			qup_uart6_cts: qup-uart6-cts-state {
-				pins = "gpio80";
-				function = "qup0_se6";
-			};
-
-			qup_uart6_rts: qup-uart6-rts-state {
-				pins = "gpio81";
-				function = "qup0_se6";
-			};
-
-			qup_uart6_tx: qup-uart6-tx-state {
-				pins = "gpio82";
-				function = "qup0_se6";
-			};
-
-			qup_uart6_rx: qup-uart6-rx-state {
-				pins = "gpio83";
-				function = "qup0_se6";
-			};
-
-			qup_uart7_tx: qup-uart7-tx-state {
-				pins = "gpio43";
-				function = "qup0_se7";
-			};
-
-			qup_uart7_rx: qup-uart7-rx-state {
-				pins = "gpio44";
-				function = "qup0_se7";
-			};
-
-			qup_uart8_cts: qup-uart8-cts-state {
-				pins = "gpio37";
-				function = "qup1_se0";
-			};
-
-			qup_uart8_rts: qup-uart8-rts-state {
-				pins = "gpio38";
-				function = "qup1_se0";
-			};
-
-			qup_uart8_tx: qup-uart8-tx-state {
-				pins = "gpio39";
-				function = "qup1_se0";
-			};
-
-			qup_uart8_rx: qup-uart8-rx-state {
-				pins = "gpio40";
-				function = "qup1_se0";
-			};
-
-			qup_uart9_cts: qup-uart9-cts-state {
-				pins = "gpio39";
-				function = "qup1_se1";
-			};
-
-			qup_uart9_rts: qup-uart9-rts-state {
-				pins = "gpio40";
-				function = "qup1_se1";
-			};
-
-			qup_uart9_tx: qup-uart9-tx-state {
-				pins = "gpio37";
-				function = "qup1_se1";
-			};
-
-			qup_uart9_rx: qup-uart9-rx-state {
-				pins = "gpio38";
-				function = "qup1_se1";
-			};
-
-			qup_uart10_cts: qup-uart10-cts-state {
-				pins = "gpio84";
-				function = "qup1_se2";
-			};
-
-			qup_uart10_rts: qup-uart10-rts-state {
-				pins = "gpio85";
-				function = "qup1_se2";
-			};
-
-			qup_uart10_tx: qup-uart10-tx-state {
-				pins = "gpio86";
-				function = "qup1_se2";
-			};
-
-			qup_uart10_rx: qup-uart10-rx-state {
-				pins = "gpio87";
-				function = "qup1_se2";
-			};
-
-			qup_uart11_tx: qup-uart11-tx-state {
-				pins = "gpio41";
-				function = "qup1_se3";
-			};
-
-			qup_uart11_rx: qup-uart11-rx-state {
-				pins = "gpio42";
-				function = "qup1_se3";
-			};
-
-			qup_uart12_cts: qup-uart12-cts-state {
-				pins = "gpio45";
-				function = "qup1_se4";
-			};
-
-			qup_uart12_rts: qup-uart12-rts-state {
-				pins = "gpio46";
-				function = "qup1_se4";
-			};
-
-			qup_uart12_tx: qup-uart12-tx-state {
-				pins = "gpio47";
-				function = "qup1_se4";
-			};
-
-			qup_uart12_rx: qup-uart12-rx-state {
-				pins = "gpio48";
-				function = "qup1_se4";
-			};
-
-			qup_uart13_cts: qup-uart13-cts-state {
-				pins = "gpio49";
-				function = "qup1_se5";
-			};
-
-			qup_uart13_rts: qup-uart13-rts-state {
-				pins = "gpio50";
-				function = "qup1_se5";
-			};
-
-			qup_uart13_tx: qup-uart13-tx-state {
-				pins = "gpio51";
-				function = "qup1_se5";
-			};
-
-			qup_uart13_rx: qup-uart13-rx-state {
-				pins = "gpio52";
-				function = "qup1_se5";
-			};
-
-			qup_uart14_cts: qup-uart14-cts-state {
-				pins = "gpio89";
-				function = "qup1_se6";
-			};
-
-			qup_uart14_rts: qup-uart14-rts-state {
-				pins = "gpio90";
-				function = "qup1_se6";
-			};
-
-			qup_uart14_tx: qup-uart14-tx-state {
-				pins = "gpio91";
-				function = "qup1_se6";
-			};
-
-			qup_uart14_rx: qup-uart14-rx-state {
-				pins = "gpio92";
-				function = "qup1_se6";
-			};
-
-			qup_uart15_cts: qup-uart15-cts-state {
-				pins = "gpio91";
-				function = "qup1_se7";
-			};
-
-			qup_uart15_rts: qup-uart15-rts-state {
-				pins = "gpio92";
-				function = "qup1_se7";
-			};
-
-			qup_uart15_tx: qup-uart15-tx-state {
-				pins = "gpio89";
-				function = "qup1_se7";
-			};
-
-			qup_uart15_rx: qup-uart15-rx-state {
-				pins = "gpio90";
-				function = "qup1_se7";
-			};
-
-			qup_uart16_cts: qup-uart16-cts-state {
-				pins = "gpio10";
-				function = "qup2_se0";
-			};
-
-			qup_uart16_rts: qup-uart16-rts-state {
-				pins = "gpio11";
-				function = "qup2_se0";
-			};
-
-			qup_uart16_tx: qup-uart16-tx-state {
-				pins = "gpio12";
-				function = "qup2_se0";
-			};
-
-			qup_uart16_rx: qup-uart16-rx-state {
-				pins = "gpio13";
-				function = "qup2_se0";
-			};
-
-			sdc1_state_on: sdc1-on-state {
-				clk-pins {
-					pins = "sdc1_clk";
-					drive-strength = <16>;
-					bias-disable;
-				};
-
-				cmd-pins {
-					pins = "sdc1_cmd";
-					drive-strength = <10>;
-					bias-pull-up;
-				};
-
-				data-pins {
-					pins = "sdc1_data";
-					drive-strength = <10>;
-					bias-pull-up;
-				};
-
-				rclk-pins {
-					pins = "sdc1_rclk";
-					bias-pull-down;
-				};
-			};
-
-			sdc1_state_off: sdc1-off-state {
-				clk-pins {
-					pins = "sdc1_clk";
-					drive-strength = <2>;
-					bias-bus-hold;
-				};
-
-				cmd-pins {
-					pins = "sdc1_cmd";
-					drive-strength = <2>;
-					bias-bus-hold;
-				};
-
-				data-pins {
-					pins = "sdc1_data";
-					drive-strength = <2>;
-					bias-bus-hold;
-				};
-
-				rclk-pins {
-					pins = "sdc1_rclk";
-					bias-bus-hold;
-				};
-			};
 		};
 
 		sram: sram@146d8000 {

-- 
2.34.1

