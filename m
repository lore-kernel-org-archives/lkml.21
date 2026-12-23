Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018708;
	b=icv07UHtYZBF6q7e2KrWOIq5tnV6pmqQ6ZCEqSVLsIfTCOz8wGxC6evmPzcPU8jI3hKp
	 +yqK/zRKZo4npwUgaP+lCyEokcJQgZIE7ffWeU5Ckm2TAb6hAvuxvDDAVXsMDB/kE52LA
	 xKvM0I+TC0PxlTPNY5kIckCAw0lmh+Z0vOjGSoPnbIY1brv0ZKT0q31sVR5hmVAS7s4hk
	 4iIn1X1asBnvGUoAxzCnRh7hkvKZj8FDVgXAO9khSs0/6fAQZfRDfMexyEB/NOiIGDiif
	 f8fxItYp3dyX5OpLwg6Nd7BbQkkznApBdweIDk4W9cfKMmPV/CQKkb/xbZRaReR+P7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
	b=JZA7z4IrAAV8vCjsH2iZg0hK3ls/42cJdF5VrMAru3IOgIoFgxM3jLDZi/uq1QMTH5r9
	 FQxp3fIdC2fkEQZY17mfO/qPyZh4b3Bwd8DKCkktQ3SqaWtoI92G/FT+aIJiL7uHkyqmi
	 os1i28gpeD+OigCtwH04xT3BX/X6NJr+fx/2qR+r22Umg+XBZN4AzEOIDXRKS5WRDnOc/
	 C3lCfFF+5lzSGiPpjrKGBLPkCV1kJADMIGJZLmXGNlPpdodHwgp9D5iy83vUGgvi40aJh
	 I/Sl2MbyaxGyU+gbPfII5ftmPq1fS2BNqeTQcySbgd7tuKXjjhedx2WxGhjIuqh4xig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77509606A686
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77509606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN92qow1792596
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s1B3QZ8rWEN
	Eg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=; b=G9LfV3TSA/YauItw67zl54I6LNV
	x6kVYzk7ZUBgZPVC4Cwv/oQk10dZ7g2u3hwUMpee13uDBXsOp5btKs3yZf51kMFZ
	DyBherJEUO76oqfO2Tq+5TXaJm2z3R9DR5xM+sKZVpaGjj12DuqYGDSmATZg+sj5
	pprysW3TSHKXhGA36uI4RQ/ebQzg4TZs1W/QztC+bqOxFFcVYpvXKeQb0EZvYe9V
	C/A/wtGqm9uWiug56vdgNPrdqVGoKlGi2jpwGbgZaKSsMOMREpFQeM746Jcfhk/C
	uI0jW5kAtYW9o1kUCXWZT5djeLOgH727ZZIxxFCFqynUbjmT0fVXFVtLycw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax8473-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so2720630eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018705; x=1798623505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=NyDlj+n2/fcEHMb310PPCgW2atAZG+7ri89AqVIx7phpRrWVev+DNM19Gqgp2nvvip
         yeyYoahaiJBY1p+YiygQq/FN4MLepdcNKg9wFtWIbFO9lOkTCWW7iUuE/6dB8cWeFL0l
         vcf4tlsYjl7fGDI69EDEpMMgNBrM/68ApNLwXzIvZkRz62GBNPHZuaqpgbopNjU+QlDn
         CwYorecrOljYzHWs54u4Hh0yZqtHTQp1gntG0CJW11G4rKbgzmvkxCtLxqqbPj1946j2
         iR65qY3qcctYcNtaOuB3eas/4A+ODLqCtI401FVYtsSubm2kaKCr5ctfzAnro3NJ4W8f
         g3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018705; x=1798623505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=g2XPU7rzGkblVxLIuuBPmr0EItbrdvqbDcnXVAxiCzOMk5w6blDlopDMFxRINwf6yz
         ENWLaQqBWsU0HfEYIdyVFf44lqHni8HuqzJ/wbMgF+pK7yeZH3DbBwQ6UzExWj7H5aE/
         jP9o9v9Z2zdctaUZwNO9pKbgtk9mr31i4R97gbUW8BlrS8aILkH4F0Sw564ipVCZVYP9
         asMm8aNBPucU9V8ZYNW177i8s1usPT1kL+oG3pRZz/xpL05mTOpdQxGVFu4vzyP+VTKw
         6VM1mZstiLMppeqmOsPOA1g3TuChc7L1SSE6tENLEnMC0z7oEAMBXCCNWGiE7YXrPlbK
         RYdA==
X-Forwarded-Encrypted: i=1; AL+hErFi6tC54AklRJJ3d6Qa19lwLTsKEbwZOlOnQ/QphHQUxK319/dnY2aJ3LqP8SI37cI/KwYsCOo9dA7+Nts=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqLCVZAhZGkfpANlN3n/MDMUq4FlQ5bA7r/0FNWrW1GFMAeIAn
	uX91V4rl8oh09l6CmsARlxvY28s5n7Y+Tm7Pn6V/69Lc+P4gxmCq5M5aTFccIrlxydCkjXwDRc/
	mmdYlR6tp9toi0U8/pn1LK9X7Q1XU/PXtY2syRnviTA4lTNhr9BtydV9usWLDhiez5kc=
X-Gm-Gg: AZFdTZcyMJA3/xl/ceeqbhLYrE3M33KHQyAy+h+JxQRsliQtg/eCrLhibCRhzZLia91
	6T8/Rrum+PxWmPbYWg7U66g5dhOMgV2flWXYqUl2KigaK41M5AElKnQ4fP047yo3tKEps9ykTCO
	TB/5qysuVVBqwurt9bTqEfHYe9UUxPFNUc9asbkSo1ST7O1mnFv5r3f4m3dSHJbKmOL3uUqWU9G
	BknhR1vtu/VBO6t+pxY7JtftjbdEPZ2plNW0Yg4621KBJFMJ7VGzyPeSTYsmxxofxz4Uw/6bWhu
	23EMPuK6SQm2ZFbSs1TImnZAxUyE7iZa5n2gZ71wHYmd7ivQ/m2hEQO3XYTfjDT+2vs+2hDQEZ8
	vt/sTD8igkmH2ggmiR35EV8aVL4lRaweGVX5g8558ggDpaIbYFeETih+pLZ6tIQ4YM5lClCz9qt
	8BiPgf4PV/ZDAT+xf26JlmmYHC5TUJAHv7YebJqNayMX4=
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868308eec.9.1798018704878;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868270eec.9.1798018704240;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-rrd: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:42 +0800
Message-ID: <20261223093742.1029267-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: WtW_tYbizslgbQjE8iCf8LTMJp-J6icL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX27l+P1GacB3F
 X+SbOiRsZHhu62xGw9MM6z9jCiboOu/QS6+JwJRqtSgOgwL+ijH0Insocb3R/yUkPzEZ2Ho9qva
 OdwrHLX6lAo4bx+vtu9NY7Cyp/IUvuo=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b9692 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=gIG512RHl6OACX9OBTEA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: WtW_tYbizslgbQjE8iCf8LTMJp-J6icL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX27xG7NTEgWmP
 t1xDi8eQZ/+cxi85SRfb96l3rFZWj0PbuUNMTR/JhZdfMj4VJAviQuyCW+0z/gudyaPrtmSZhDj
 4GZNUCm5fAQDidie8FJ4JQPgMFxg0tPENZE2O+skM3UPFWHQBGQkxA6dsekv6rQGBQrSkcYHXA7
 GuMaoQEW308ovPU4KdbMVg6mF7E/XgDdfJ49RU822xOqIHLM40xZ2+LSzgE3A1ZeY/Z9d0/CSP/
 jGpC0wouMSAFySn/vOAQIQPygFGHYdv+OWxt7nLLrKOFYRwUZYraYmoVfEcsrbnm+foeolPQ3TI
 cBo6YVR9ZoOVdYq+Rl/TsvIDiKb4Y1BhjRW8CIieQ3AJUrmI1WxS3wtTcdUKi8t2jnwGcdyjJCw
 9y1PzDE2O4eTmEa/lHd96/AQnP1vdlZd2/PylhnO3b+3Ubaq1Ms7zEETOn5XaQvl2hxmUCT+sN5
 /CjtjUixN4YeuJfdwIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>

Enable both Ethernet ports on the Nord RRD board, each connected over
USXGMII to an Aquantia AQR113C PHY managed through the controller's MDIO
bus.

Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..57e2f51a0f9b 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,56 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&ethernet0 {
+	pinctrl-0 = <&ethernet0_default>, <&ethernet0_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy0>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_e_gpios 5 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy0: ethernet-phy@0 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x0>;
+			interrupts-extended = <&tlmm 141 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
+&ethernet1 {
+	pinctrl-0 = <&ethernet1_default>, <&ethernet1_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy1>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_f_gpios 7 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy1: ethernet-phy@8 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x8>;
+			interrupts-extended = <&tlmm 55 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 
@@ -830,10 +880,40 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &spi16 {
 	status = "okay";
 };
 
+&tlmm {
+	ethernet0_phy_int: ethernet0-phy-int-state {
+		pins = "gpio141";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	ethernet1_phy_int: ethernet1-phy-int-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+};
+
 &uart4 {
 	status = "okay";
 };
-- 
2.43.0

