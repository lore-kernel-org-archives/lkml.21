Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336554;
	b=f4JwaroVs1qPJreoZNMcMjOwHFgnm4Yz+Am+qic8wTdgZrE11yI90jkuSskd/4GJYkY3
	 tMP08qwQlIANg5CAqozgHi63ms+XaYZkmjFMg5ZZDtDNpfdE/yh3hpzpzyJMxIrXbuPL5
	 u7C60CrnEj4RBF1b4PrnBbkRD/BIv2E/iFTOmEj6OTkilewvl5FMqEUfOsac0OQ/Oit5Q
	 tn+QfGKSDXI+roQVxBoA+CCABIXZPs27ZYz/15wnpkNqBe5xUxtUHo64Z+R5ZbVSOoKCv
	 pKohW3plF9AS9R+J/p/j/IXH/V/ng3jAxJkPKtynrJRnZhLOdOC0Fc7dcEAJ78T4uKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
	b=1xJa/5xLgpyb82ju+fyBR8k7ZzV6N5Ymn0dUGoF0+Al3XVTicNPUS59gJiA3BVMRDvW2
	 WbaVdzxt/GT7dVRfhyqxSt+09Pkh8qVA9xdcqnJr55szJDIjVIRnpN6OLX8C9umGrJelO
	 Wk1Enf4lP5iE+Bur86/pM/7R7Cbz5vCr0NwTkjx5WuWDbDZgpT2vMJ1AHqxcbn++049jV
	 S2WyansP8qGeg9PRENINrnyQ/FByyLwgGFXTpjKetU2sJ5LJQZnC9dBBbwQBMQSbMDiOO
	 7p8HZVdP21ABPxam3TZfZiHkZWldGFmz/nPetu//t5yuImI2hLqbC6fX2xXhbMjr+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkep6eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3XhUxIS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC3F606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC3F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkep6eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3XhUxIS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Iu2433778
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=; b=LZkep6eW5ETFXgIJ
	oJT/jZcqo2FAtdEqg6HWDpYHtmFFXguyL7rMyX+3zmwqDfjQftHAlUO5ZDAu8enG
	hcnlYFAtJdKO1Esaj6rlF/Pd+ooYQhc8lwABVV/77b5AjaAuhJkF8JElLrCLcG+w
	4+L1bvMtnJd3yyOdu/O0ahaFtokAeDovvGBhf00Ejve+wtX7fiTi/3HnS7GV2sDT
	gzurImHbfE3s0qwlYqmCKA7El/4unIA6/3MHhCUu5he99mE9Bu9s/kpMYWKFHR2e
	oKjTnzNkevtnJGQ2r4QUfUPeQ4ozmicuFOIR2HqRBjcTlPdc7AuHRL5BZyZnP7j0
	dRgo8A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e18t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so693222a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336553; x=1797941353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
        b=R3XhUxIStap1T6nf4GlTnS5b/tfsvBhBdemFcJcQin+KnnuqC2wJzen7+T0yBb9gZC
         h7VkKYKflQzliRHG5PDCJ/MvzdACg4a8x/WZd+86NenAQeaEOqW3lyT5tr3OjKmPrdAN
         LAy/Z3f0vXgfRqUepwyR1JJeprIvz8mt4ZZLtvLwRfVSVI9UA5T8oukw0Bns7/gjUku+
         NobniZzC17D5PFb1yys1JHTUrtmWE1sCT6gPrd/DgvVNeJsDJzaQWVdjaz+T92hRaV0z
         FQNBt9tdL9sXlqnAYq+drj8x1ZCfua8eZmvgZ07BofHUOjhcG7wdiCQh8WnV52JtCHRC
         MK9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336553; x=1797941353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UONVhkmsci5hqw3cGuto7GJIxkF/MUaPz58C0ux9JVw=;
        b=z3hGL1DHNbYWiFyxUcXghmI5kU5W5blLgAh7xKrYC2nwQxuUX7s9jFT9u5b/oxBuBD
         jqxdPcxRGbzvsLvxdGjxm+CEQ3NlbArx89wAQrKnj7U5eLU2ciMatgs+sNA5RojDnFlp
         8gCbT8bumyROdUtdp+KHE/qHKU4a8+r/7+UMCJIYWr1jj3I6X8l+7nFi9wo6cfJ2LCrT
         RlD7Qlyx6TO++4wAybh9ukMTwTwDEB19W3d+DzbVGUvdA4yR55/fSpky4yjvNLJGnIZ3
         RuSjcW2gStraNzni6LUsK9B6SO7tzZV8wHgMIYftRZFhvjA5FAjFo8Gf4OkPFRQ6wF8u
         rJFA==
X-Forwarded-Encrypted: i=1; AL+hErFQTY9wHYKI/KDZhAP3To4P+JtRp30V/qw0VNhL5Hsisx7NPL2My/aX4ngBBeLgntSzGWrX735GuVDxdIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd3R1Ja8JeWQUOZtk+CDMO35gGojrl66mYKmEt9/8AqlK2kc/g
	Z+hCyQUgUXtKJ0i3qrUbpDrmA+PDSyzXXfRWwj6lwa5E6OOOZULjgRr3g+MVBNVJR1t47X6HC52
	3E0bh/OkqLjeFNaUwDLRsycCRu74XvLZOITNPnCCcps1dma3eFqcvN9y0SIajF/UMJdrPgcoSy6
	g=
X-Gm-Gg: AZFdTZd6ReAM8DezbnE4oFGnYQOG9JEKpoiLMTLzrv5MLIpp4bcK5Uv8Lf397Lds96J
	mi5hIszk3pDuyjRDrAGnBVJbA6klqnwasXSrtvI+rppP/1KhTGQqZQ6kki8Hf0N+FxKiCRfDyyJ
	8czXFNStp+5zsE9GW1tul5GVmOSOo5g6pPBr5NI24xFh6zQEU3PxWWlTSoo4QPsa8ArUf/xnstZ
	VJZAV6R7QSnK3Uj7+MHVhPE7yY1A/XJLKcUEBx4rBwZlINqMliRLYLL2vF8NboDpGQaHA+YoiNf
	UIzY3C+JOLk7fUkeCspHBlBZOMQpNslE5c0OqMJKkxRb48zfOYKeYwCzYOVOoFdn6bQM/CU7Xpc
	C+NQKNWCsziGqU1yRXsvKt6X1Zv/rRuVeGyy2xWMG5Gx+16Mw+FuOj7WsbXu/quhLIYsoCT4PSK
	CHNDg=
X-Received: by 2002:a17:90b:2604:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b931af362fmr1697520a91.15.1797336552788;
        Tue, 15 Dec 2026 04:09:12 -0800 (PST)
X-Received: by 2002:a17:90b:2604:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b931af362fmr1697493a91.15.1797336552288;
        Tue, 15 Dec 2026 04:09:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:11 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:49 +0530
Subject: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for Hawi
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=5693;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=FxBS6Ot3gcBcYGyHl7KSq901RmJl5wuv0715XadS3hA=;
 b=dAl73M8I46H2WVMpHwY0hv47vN3oH94wQzQg7ZPZzh4XAjZ8Y9D1WLfy0KxGIMotgwhvxybTK
 /qSGxXDpnVgB/uAT0On0raDFRZW0u/Z8w16KXzJhND1ZOmt7aRbqrLT
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX/q9Ur1J3ms6Q
 36h1o6kAcqOGyq9IJAeH64/rNWv2e0GY6ZB5x9RnZC/gOMK0tKe46ghYVY4Ih8Ln0uxJEC8v4yf
 lvHHeniEtFbhR58zBaVsMJJnSHSfy4k=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212de9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_x33Re5nU87VE3pbHPcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: AeqhxQaoBJLWWEeImSmVTe8C42CPhiGq
X-Proofpoint-GUID: AeqhxQaoBJLWWEeImSmVTe8C42CPhiGq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX+H6m/HeM5MWv
 TlS36BUKLkvvj8zCM82QwuXYJ/x/AHguX+JJFCAns258OgwkbQWJtAihlc6sSxbh6R0COJGKmfi
 0W9W8vlH137MYD7iy3c4NC77N493qVqrwHPiXPKdpH6nsbFoQkN6VxsEtRMOa8T85G1FvdwsX9X
 mceI6MfWblOKK4EGgpVBdKlqpZ0maOs7t9GHmUgk6uMru3sl5Y4oX3WdoTay6evkYCUijUzmd/l
 2Ofs15wnIemcqO73S2cOYuwB2NJ7ardfU1URwFlRGCh0OLEuERNEJs6rO0l7CbxJ8XrZeVdK6fP
 nxpRRVJWkJRksKmdWabazb+7f+/WO0yLdZDPjk5X1Tvs+9+vf2efaCNFRYpSkw/NdSwpKNVceOE
 zmrKW54/ixZ0dxiuehWiCX+JOJfTxfZvr7NsxO2WiyYCuMfPZIw7ZhpUtZFVwPflUMCwOs0mlbG
 4UHIEpcehWd8rjXMGOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Qualcomm Hawi SoC has three Camera Control Interface (CCI). Each
controller contains two I2C hosts.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 194 +++++++++++++++++++++++++++++++++++++
 1 file changed, 194 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 7f7b9dd513ba7ee13650a0e1683aa30679a2a5c2..e5ab183316a5c037236a29d0a8cd6f40b9ee978a 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -4051,6 +4051,116 @@ camss_csiphy5_in_port: port@5 {
 			};
 		};
 
+		cci0: cci@941b000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941b000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 490 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_0_default>, <&cci0_1_default>;
+			pinctrl-1 = <&cci0_0_sleep>, <&cci0_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@941c000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941c000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 491 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_0_default>, <&cci1_1_default>;
+			pinctrl-1 = <&cci1_0_sleep>, <&cci1_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci2: cci@941d000 {
+			compatible = "qcom,hawi-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0941d000 0x0 0x1000>;
+
+			interrupts = <GIC_ESPI 492 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAM_TOP_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_2_CLK>;
+			clock-names = "ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci2_0_default>, <&cci2_1_default>;
+			pinctrl-1 = <&cci2_0_sleep>, <&cci2_1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci2_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci2_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		csiphy0: phy@9523000 {
 			compatible = "qcom,hawi-csi2-phy";
 			reg = <0x0 0x09523000 0x0 0x2000>;
@@ -5306,6 +5416,90 @@ qup_uart0_default: qup-uart0-default-state {
 				bias-pull-up;
 			};
 
+			cci0_0_default: cci0-0-default-state {
+				pins = "gpio109", "gpio110";
+				function = "cci_i2c0";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				pins = "gpio109", "gpio110";
+				function = "cci_i2c0";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				pins = "gpio111", "gpio112";
+				function = "cci_i2c1";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				pins = "gpio111", "gpio112";
+				function = "cci_i2c1";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				pins = "gpio113", "gpio114";
+				function = "cci_i2c2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				pins = "gpio113", "gpio114";
+				function = "cci_i2c2";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				pins = "gpio107", "gpio160";
+				function = "cci_i2c3";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				pins = "gpio107", "gpio160";
+				function = "cci_i2c3";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci2_0_default: cci2-0-default-state {
+				pins = "gpio108", "gpio149";
+				function = "cci_i2c4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci2_0_sleep: cci2-0-sleep-state {
+				pins = "gpio108", "gpio149";
+				function = "cci_i2c4";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
+			cci2_1_default: cci2-1-default-state {
+				pins = "gpio115", "gpio116";
+				function = "cci_i2c5";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cci2_1_sleep: cci2-1-sleep-state {
+				pins = "gpio115", "gpio116";
+				function = "cci_i2c5";
+				drive-strength = <2>;
+				bias-pull-down;
+			};
+
 			qup_i2c22_data_clk: qup-i2c22-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio121", "gpio84";

-- 
2.34.1

