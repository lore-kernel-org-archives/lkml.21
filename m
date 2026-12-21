Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833750;
	b=4Jgny1540aNetzXOQjjvjW1uVapfJbzCXHnTk40SjMqd8Kjw8qe0OZfsl2R8Oy8UvHiA
	 w7ZLOtg68+LsjYxkVw7yPy7eKq2Iqh5FUCgrrF5yI2VHZy1NsO1FvFyhzizbAKdoWsqqn
	 M+tmzrrfu5r1ojNyQfTx0aDtGL4STUUM+2BnGRGUrXxb3Cv2nLT0aO35j9IKUvfPo9ztm
	 zBY0thpVDPdBOgDtdSH/mXZqNl3cNXVM9gXB1XOJdSgWKdicpqi5pl0+9wY2CgrnbS0ia
	 RhAyKOu7WU/h8TJHPBwjn3d9O4ap+XM5aMtXuWm+Vj2P14jqdjELPV/NDxVEFbmFAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
	b=4yPXUId6WDZojPwyikxYat8VX/7192L/mPz0S5voegK9QbRzpM6UC2rE4M/Z/EZML9S1
	 ujkCdLB4mcI1NwQC/2YAZepWMcjHV3fdCXfusaaB+QaG/ZRLx5z18PKXu7kFOSH8E33r0
	 ZeOuXHcvUQfPi+PRtswe93K7SceuopZujFCMyFMPihBJ6PRG1cAOdYaJ3nXY8DICWX+X3
	 2VmoiT0jpil5AzqQpXHD8XrOvrxUO3Uzw4R2Szt0u1ZG1Rd8xYVt+Rcv7baqtUl37AAZx
	 O2/DX6g3JD6MA3Z7RvxnHif/80aKFqTSFrQKo5IX/zn4rcwJo7mM6d8VygMN9akBp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267DB606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267DB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afkm3602946
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=; b=dhuU8ai76ediYUuF
	TBPCtdVa0ARgoQfPZZDc1GAGJsVMN2Ddc0natEtRap2l1wFXUuLKzxbp4NTiExR1
	o5+cqikVVUp0Oddk8TKRjuE7n8GP8Wt1h8B2G0W56f3M8sPYTu9mxWbA82oBcQQ4
	HRqResQd72Ew/m+bi1F6vSxEJ8m8OUbwmTOJkATc6xrt9hVipCT9NQixTcPAJGgq
	5Yfayhkhr9WCEKCZMMvwWkgmf0vIHkHwKiRAekAFlLnY060VJ4DeXsv3ZYpSD3Lq
	0O5DnG5fEO2unOkNCBssIOUesJ/9XVLcyDCEUIr8BOm61vdgYFXNHL+jwWY3Edxl
	iv19/w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rtn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so66225365ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833749; x=1798438549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=WVlcBCQUX3uWIwr3GI2tJ5fZ8levFTJiinQ/wVL6BOjoO/ci6XI880J6JAlWJ2o2ot
         FoU+J2RVRUY49/kTg7/BpIYddPyQ3dBU6xwCl3yUY9wkGo63nxUJQsg7aG18T86kHhpe
         YYx9vETKgy/jFvf+PLiDlSQRJrJF3hxs85rhnbIz19ewIEnoiT/ZQN3BoY5vdSzj41NF
         rAGrj/s5vQKWA55j3YOFLTmF6lGGKSaL+ZvZr3TlnXW8HF5U4fogD2KlxdGfz8cwRQAs
         pvnpvBh1o0OQ7hI2Tu0TpHzZr/7n4S07r74fkCKw2hJ9c75u4z9YYsKp2epxLoiQ99Nn
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833749; x=1798438549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=kGyyY0lU9l0Fjm2aVt1teifu2tCB98rE8Fme14CzhPL81HXFiAYuCxQU0L9PaA85lq
         Z4UP/EalkifMJ8nOg8wQ7vIWhRES4u3UDi3IYGm9eDwvwOGH7sDF7ME4AbxXUchatPA6
         n47bsPHSX/BC0TxaD9vsLp7Pxnw3wSCxvo3w8wMbNyT1EJ07qgfE7J20znQM+vmeiG25
         QtTvrpb6avEgjP+O0AbqjfOtu/hmfGaCcfjLcr5XNJLXqJOoVmZd+ZFMNiAoJ/AU+Wdg
         etY6qOKRxbY96v1/9GFxCS4dvkF7905LSRyNeva9ZreNzaPBvBIF9N2v7IQ3PaarU841
         o9Mw==
X-Forwarded-Encrypted: i=1; AL+hErE52bMxecIDPKAVj3TVfCFQdop1tu4HMDbc82pza/xJc5Ir0X0BBsqr72lH41BEswSfaNjjeQNWBlQkdtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx02O9KkLVDYkHbnjquP2d3skgE+6UwNuuWZL0BYB+Q6nnM/yl
	FaisTWE4HSwTVJ+uOceNZLdOcfTon9QSen70dSk6L9JqlumS9t+ShHD7TY5V++oZAKdWrXWfkhl
	x7ppmAbDOuyOVIaTls+xKLlw8fTRXp2bUyy2C5PGXw0McSuEhCZvYlDJAa4xArcqCScY=
X-Gm-Gg: AZFdTZesprEz/2uPdSs1R/w71E2eNoy/3dNvY1YGXZzMgjZOTYq0+4BPSFB0Du9UfNL
	2clVqdWtFzYshD7o90IqpI1yMp2HKUCFEkz7b/dw70r6JQB6OjlnsE4RqI46T2k/GUEwxQfX0Fe
	GRR3jFyUAMD08QN+ffaIAZL7rUXnI1N4GVKZ56Av9szeuGvUnvfEzIZxY+FdC+HwpJbrM8RPJxL
	pJfnOIxs2Vz3Jab/VQTzWgiGqRi+leI2Km0VhLss20rbfHRepGtj/3ExL7NCmjxNoudCxtpIQ9G
	UjstFX+9iTymDtQ8fParffQT7F8SFWveuJv0EQwYrfS+5yXYWV2+59U0Dn+K2YhiJXOaJUxgS9i
	DCyVoUsqSoFRLyKqCI48e+gwMDvphAyrm8CyRKBwoAK/hrOLOtfwSd+onEFdmnYZwYtSaHdEsn/
	LKUTPXix0Y
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217305ad.40.1797833748690;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217025ad.40.1797833748227;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:04 +0530
Subject: [PATCH v4 06/14] arm64: dts: qcom: sa8775p: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-6-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwgr1NAG98FTn
 Nithkk3wvDLuVqecMCGdGo+MkWjCE19Cdqi0U/eodU0dzW33t3sYLLXF+/mANNXcKsaX3w+lmJx
 xu/nbgqDO8xHb8qig2zAC0GeE43NMhE=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c415 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qaJfFEnBwp12TzHMd1oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: HY65VUE6-frzkeW4ldXSOvzZQItC8-H7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX895kyXiOVqG3
 fYoacTVAHlLuml8TgvkKX08pkJA1YMfZEFGhDIi+zTCzo0SO5d2iFdxkjtoLl0fLuwoyjiMfV7l
 rpKOkyQvv9WvQvh3cOqMY3edKwL6ayZwQ5QBNJLjMQzP8jM0oKq67EdwRcSV2ZiHT3q34IP/Tz5
 qAIWqAip3bKgd1uKJH0J4LtDhBgoAmknl+haYeeLWMWVHFI9sUL511NGTM78wsvVFwFTj51QxPH
 uikGx5jZDwa5wkqKlOchowk0Epp/T6MriuKxiuxqtZGxBv2HavHNTwNIBA5pj2Xg8jii6uEJ5Xi
 /GGLz+dVJunTGDjdjgi5tUAs+4ZToHAqb2wWNXiOZwNSPYoARMpfjT/xiCmIxPG4lHwWrDBL1kw
 Q3mZCGceMfWvd42UeIW71XvGQt5G8rtIPb9i1YbOakqGvnbitMq/kTawU4T/WovxUqI7py1jijS
 8sVjBBcPAqrZuCUoI8g==
X-Proofpoint-GUID: HY65VUE6-frzkeW4ldXSOvzZQItC8-H7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SA8775P.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio35.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e1cdbb7d67a992172861a5a10a05a..4bba23df8a95d306867e22c49981dd8c22d4a6e4 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1849,6 +1849,20 @@ lpass_ag_noc: interconnect@3c40000 {
 		qcom,bcm-voters = <&apps_bcm_voter>;
 	};
 
+	gp_mn: clock-controller@88d3000 {
+		compatible = "qcom,sa8775p-gp-mnd", "qcom,sc7280-gp-mnd";
+		reg = <0x0 0x088d3000 0x0 0x1000>;
+		clocks = <&gcc GCC_PDM_XO4_CLK>,
+			 <&gcc GCC_PDM_AHB_CLK>;
+		clock-names = "pdm", "ahb";
+		#clock-cells = <0>;
+		pinctrl-0 = <&gp_mn_active>;
+		pinctrl-names = "default";
+		assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+		assigned-clock-rates = <4800000>;
+		status = "disabled";
+	};
+
 	usb_0_hsphy: phy@88e4000 {
 		compatible = "qcom,sa8775p-usb-hs-phy",
 			     "qcom,usb-snps-hs-5nm-phy";
@@ -2515,6 +2529,13 @@ dp1_hot_plug_det: dp1-hot-plug-det-state {
 		bias-disable;
 	};
 
+	gp_mn_active: gp-mn-active-state {
+		pins = "gpio35";
+		function = "gp_mn";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	hs0_mi2s_active: hs0-mi2s-active-state {
 		pins = "gpio114", "gpio115", "gpio116", "gpio117";
 		function = "hs0_mi2s";

-- 
2.34.1

