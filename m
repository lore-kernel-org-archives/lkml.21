Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655149;
	b=XVggdZ6s8eIdN304CrST+n92X0iK2B4tnEfN5hLy1MqPcAklZTYYVKkBUDtYPumhkUVg
	 EU2WFDFUtRLrtJxxJgt8ONiFSIFxt6yDCSzAk22AE1hoRSUEbvDU83v0WDYGxVR0iIhh7
	 9iodeHgsCYK2C0AoQQi+cMzlR04O++P9zm+78dBk9MNy29ADQeehPteQzFuDJR8k10Eah
	 CNmKMMFKSORdbtUxAVXd3cHZYzWwGY9VUgCIseBTTzey+QhJXipE1u18Q/GKHVHMwlHfn
	 aEGEGDnjJkd5ygvjTXAAWBLYKHXdpfm9kE1JeNNByr+IrEFEw88Y2U/1KKJeyk8UBzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
	b=giMiaoPBIFHWjJkcSTn+zAqJ/AmRlVDn+eHc8y7VU+4USaM2OXmG0sYSWYJksEHyD7KO
	 HSI+mbaoZQU9JlFPgsZluVrJFwsdcaoeoPAZEzHYxtqFMQ20ooCPPa5Sp+c3aqOeAkdHI
	 wzn+C4mFKeuN23su4sBXLYlsgNwgurYm30Z5xjIWzcGLJsiBkqeCFL6nDZoNNehy2+DMu
	 pTMDxFLW+eKtn4t67C2GBNw+dcgoGW+OoiWcBXD7NiYGNA8cyAeAvg/h9i9WH8+UhiOZw
	 d7pssNAvtPr3d2QV2y3cBcW2S3sSlpahMa1nfXQz2RipEEoHSU3BcaFxwIEGEVGqeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6428F606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6428F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVK+jFR0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ivCbBlX6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3k1Z93228756
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=; b=GVK+jFR0XRHLuS0E
	uJPYXDH9gmXpn6un96mHukoY+76des823oDTPCHEwktssUeSsLhFkzlIwAV6GGDk
	snMQsL9CGbA6n3R1V0jF8N4v4U+DbSAsnMVY/fJAYv6ZWeNdC0yGNxSJNsGTTVbb
	RdElMQbtS4lPRfSr3zmvees41atDgj0hlVXdmx48konPsEaSD6jp4a0FmpzN8eYa
	d7KXnZiyDZaG139CJyCO9vssKc+5JUIRjTo5aAXihC9jo2arOk6jtRbnighez9pz
	tAoeA4v4XoeWUSsBPAYM3I4vsGQiyGdvJs6OuZl0lxUPqlHtvBAvwrQ30pUZ/3UZ
	Iesvjw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g32g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso3306512eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655147; x=1798259947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=ivCbBlX65aLyZvXxlIeUSlEdlbdtVTZ8yFsUdNBrS23RtX2MGfShthpWjfZlII3Uu+
         Ugl+NFf/oKIWiYjKJX1JiWDi1yKkkM1R/Im0LZnWH5ckjTkjY+XFZnipZXQvAYxQUpXR
         VDTesS4AQHLz0coMKShLUBZrkiZ9GDw5OmBGrh/bvMSk7i6hAofn+fWpmX4KVH1e9Kz1
         NArOe4TqnhmmB0uQTrkw6YmBUP6l837VoAp/W1AkBkbgguaQsRj+OUyXPV1t3Bi1q13U
         XvF0y04zm0nKgSSLZMHDvNI4BQde0WuuCDBAJq0MEwbQWDEHcXMpo4rE+tAXzBlvoiRW
         eVPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655147; x=1798259947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP4ioBXMGdtkZAaqtunLGjwt4RVgXRlzcXvauAM0Bmg=;
        b=Yejj9WYzu6kcn6VmERznRx5b+bv5tuqkLylQ5rFoI4ihcJT3lLo7SkPK0zCzi72j+6
         yYFO/J+Nc88iAxwXJez5DnTiW0J/sg8ExpEeS8OGPGWm6QLnkBs21fApHOdcaC0+JUFX
         Bp+HscuG8Xe6D/9dKFb7Kg9I9HNkKRelP5ESrXDy3Mv9+EKZzgP8bYPLeyPAUzO71glJ
         4HkXd/IkQrjvdXvJAH9Tsv5ARrlWR8MqiSlBwQeJlAJHNgHEcEqId7ZqwwQ9/1e/xfZh
         /yjwv7LxuWhsViBR6fFxnILj8R6HfEaeVCVxdc2MIbgCKApxpo1TwDdDmX7aHuxXqSc6
         bBvA==
X-Forwarded-Encrypted: i=1; AL+hErFyZ6VyyoKph3hO4BZzM+w4X8trTwuIvzN2sDE9eQ7z26qWeQwCqQ8AOBU1elHzyMDdq/kdsvPelskqspo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH6nxCSMQlr7nMH3sfVsMpMDYxRo9vDCJezj3axbs467ypVK7k
	I24ee7LyjdXCjuEVWoA1jytFWAWvTVGr/antg50wzMB4k4LYIAQ58TfWQCgC7q5RYUVfUJy7oGg
	EW1DWfGp9nvKGIEeIjiM+un+b0py8EJN9GifzKb6Ww8tVpk4uRcI9k2aG6iEg3alVGfnjvr4MNJ
	I=
X-Gm-Gg: AZFdTZcwS+c7pB3VJReQpPi9nQ+fMp3vI25UQKPmY/+0uxOrWGk7oG4ccOfb52awahf
	PT5aCqnJtHk3I4AJUlYGRLM6Rg0Si4H8AbJs2CIyyEByjBrlyr1eDP22OnTokT6qqr3yvhg0k0b
	Yrjy+p+BWS6vTdxsqb/BsDCUKt1UvC8erSBE//oqyKjEExj2caWxHF7oBTnh2/Z64EBpVkoAVZ8
	kDkyepYmZQo75vB3NLXfLH5ZWSJ7yRjmMoiTdYrc2xjO4GnW2DpFwbGKrUXfzQpbWngLnBWZYgf
	nX5peFbFEoGegsITurq8fyE5Q2CUqRBvWjSKp3jz5ABLIbz2C0DEtmfHOH1p1Wp3oPMWDWl15HM
	K4I8jEYb4m20vx+hvTgeHBBEef/jxDifUbWQsAeCGN/Oi1SMEBATRY5uyFOiONbastf9tbCqDjW
	ZG+KZOeCS+yhTUQzGkd9AQlJUZAduvKsGyIjOfHDHubBBNjwFDwbpGw/ZLFm/oWjN44r6blwpJV
	r8lWoRlEbnHquLy
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990851eec.23.1797655147269;
        Fri, 18 Dec 2026 20:39:07 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr990818eec.23.1797655146739;
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:06 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:19 +0530
Subject: [PATCH v10 09/12] arm64: dts: qcom: ipq5210: Enable the PWM block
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
Message-Id: <20261219-08-dts-v10-9-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: scfYZEM2VoQfcQ_Pb9BMhwfhrqAAsKqn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX1CQ5dV1w52BI
 Gjt0D7rB7xbWHF+G/52kc3VEJvBfXSQ+uWANXZkXV4wIYw4iE+p0e3MhYlAm4M5u0D3jhFr6hN8
 6+R6xiOjuHFQTF/kn56gEbI9eCnWcao=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a6c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Z1SsOzVGKYioKmY9djYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: scfYZEM2VoQfcQ_Pb9BMhwfhrqAAsKqn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXysFkHkGpWRNn
 xZCh5/D6g5xXSxoup1fhS2Eik0iJ8cwVNuBZWyGc10iG63a4kIdBspTZHNQO8qMTtMCvLoPsxyi
 TxyJ/QxHkqYDlEq7+XTQqYgyuDchideICuSZhno9c04fLIdEWeXgfUU2rbNftXRt80hlI0sRlMD
 sa9tLyYXWHpdMbk+UXkujR6rgjX7gFgeZn038+LGBh0PXIjP1QQMnS2ANJA/J35y46N/xVew9B+
 TMQuSGQotQdroJEzVL/XUJ9Bpw0tIWkIIOHAOOa1MWIkm0hdzXOWTXK0yFr5CP2cw2JAug4hDsk
 mD38DNhwv/nhukXAdMXr64YBCXpUFJrs3PaGobEqZBg1+LuITNoL42NOM02n99YTTJhGRQTSak0
 G5SnuYYdIpQfjVEC2Wwo8QKSfcpauAqaG8H6355SAC5EQ7KmWhWII77f9y9JP2V0/3HqKibj+Og
 G9ZUTa7FM1pJTtkk9BA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Describe and enable the PWM block on IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi |  7 +++++++
 arch/arm64/boot/dts/qcom/ipq5210.dtsi               | 16 ++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index 72db2886b3fa..3d2bf6eda158 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -95,6 +95,13 @@ &pcie1_port0 {
 	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
 };
 
+&pwm {
+	pinctrl-0 = <&pwm_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
 &qpic_nand {
 	pinctrl-0 = <&qpic_snand_default_state>;
 	pinctrl-names = "default";
diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 2be33ffc93d9..5fb63d543d7a 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -396,6 +396,13 @@ tlmm: pinctrl@1000000 {
 			gpio-ranges = <&tlmm 0 0 54>;
 			interrupt-controller;
 			#interrupt-cells = <2>;
+
+			pwm_default_state: pwm-default-state {
+				pins = "gpio11";
+				function = "pwm0";
+				drive-strength = <6>;
+				bias-pull-down;
+			};
 		};
 
 		gcc: clock-controller@1800000 {
@@ -423,6 +430,15 @@ tcsr: syscon@1937000 {
 			reg = <0x0 0x01937000 0x0 0x2b000>;
 		};
 
+		pwm: pwm@1941010 {
+			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
+			reg = <0x0 0x01941010 0x0 0x20>;
+			clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
+			assigned-clock-rates = <100000000>;
+			#pwm-cells = <3>;
+		};
+
 		qupv3: geniqup@1ac0000 {
 			compatible = "qcom,geni-se-qup";
 			reg = <0x0 0x01ac0000 0x0 0x2000>;

-- 
2.34.1

