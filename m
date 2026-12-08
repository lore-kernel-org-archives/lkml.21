Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720601;
	b=kxccDid977JD7Pes+BW0pHa2awEHuI/hnnynZWLw+pacbAH2rtO6tOzyAFxSLfpmY7Sh
	 UkAf8ZlS3wlkUvuQ/EmnM3qL2+wyyAJEWvPqxYk/4Sduhusvv/DQPaC876Vg+cXr+pXSh
	 7aEU2lts3u21U01GJG/PVVMIHwjwfRnyd1sS5aIE8H3vyQz4oF2qHk4Jw8XapFZ+f/1LM
	 lm+RI2vMXw1qM7voId5srNW3xLELmQRs+9GPQBHwiQf6WhekpjHtbf0H5A13W84jzlGWy
	 /aLKSwmQwQAbODtb9ZnMEOvW6gAdPHemqQq74NljMU71f4+5Yp47lhjOrbxyRPpWCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W+WduOe0OYH7xNH5pkNcsv9bi0JWy1AVj+6jofzFOzs=;
	b=Bt6t9QeTSfQ4A+mCnh2dzAPygJTYRIHpVUDaxewkYo67KhiyMRPe9Cmm1HmmyFdMV0nU
	 SA8Bd6m0cNtz3EvlLTsAVRQW6KUL/XXuAeiJVHm3B7f+vipSKekkkm769Nbh0nagl7c8t
	 YEFSKHi6n1eMpMWihcLmgXQ7DWdxiCIhAbvf/BooDWZQ71wfyyqX3SYBGk55YkzHBy1ML
	 hldSpTznqgg8kA+7RgPkxynerMr+roxjzan3XR1lY+KM88Dct6sSuJ4Sz43y/rYqA1L/w
	 7EtNy2ek7gm14+EjFovtxAmRmxY2/Bl6X3n7w+vOU9WnqxJK7ISTjOr55GbjRE7edLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtIYYFtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfvFboLL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED31606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED31606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtIYYFtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfvFboLL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rB01745627
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:03:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W+WduOe0OYH7xNH5pkNcsv9bi0JWy1AVj+6jofzFOzs=; b=dtIYYFtVSz7Fdt16
	vpqrNgcJJft827Q+25vuPI8tRjxnVaWSgaNxYhengCpoEuRjbO8kyF8PV292yLjT
	ukbMRY07aunTvZsk2I5a6l212egUy0guNVvY5m417A2OUoSmqfsKPF/eM1ipnoB+
	39VzvXO8DC3Lb+WTP1ZNHn0fYy587lG2iEctWcCNyqgpdSqrotMR6P6StjCVVYWM
	JyHvMIc4o3GsU5bsz236AgANDv0nNuY8wRJO4/ip2HBKzZGdCrIHY0Xw/F6IZWRB
	ThfeRp68Nq2k7kxnVN5tvAkPkO1g2vJkw8wPhwNDxKsozdDW0+H7ctOKQZSfSHYX
	uMk5fA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er70v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:03:19 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so410840a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720598; x=1797325398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+WduOe0OYH7xNH5pkNcsv9bi0JWy1AVj+6jofzFOzs=;
        b=ZfvFboLLQhxMjaz4PpnJCJCJEbAWlVMyJl1JjENn4dG22Ndc+MDzaXaIzH/iXw1KxH
         GidsYSMGdHTuEdUn7PqHOH1Xr0kLWTxvcqxDFXTt5FhPe5hZIVVlET3DpQOPN2E4LHTj
         lG5JGAmtYiUp5+XslUJg7Ck4pHtfJ/rLt5Oi2+J9WDeb0Pv9Su4x3O2DJvFnr+/xZymI
         WxhyzJa1tDyBm650+C0sbF7tIdgUskm6MMcHDyFnI1O3Oubhn7ggspy62H2f3rhINjpC
         3gk8ZHx4mroNbEpAcVaq5zq5MGHMpCBgTJFZMpoUQon5uqQjpmJBROm/JNU3iflXDL4X
         Lvzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720598; x=1797325398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+WduOe0OYH7xNH5pkNcsv9bi0JWy1AVj+6jofzFOzs=;
        b=ZtSiSaSGQCeBWhtaT/XTiQZ07Gu/7Dl1jp/I8q5ho7gp6RiTatAOQiXtTpRdNP+oK6
         g/BCSvKGsqOiHV3HE5N08llekCFMwddWyKdVI24y6YvX26mPxE/M+okNMs6dA/ixdaQS
         Q4MFZADstAQKYA2NTHazx0KZjQPcFUl0DP/boxuj9uTWidIU8o6gJH+5n0togCYX4AF0
         W5NKwwAdqjVm69N63M6Yk5q2ef0h8RN79hGfQdzqTVn0Y8aDhtMTV6IbB9Mnh/dk9UZu
         EDR1jHb5TSYxCkVgP3KL6WriiUbjSoAZ7huUD2LY+7oiROzJZ8Pz/T+h5V5XKUEAtCvF
         MPtA==
X-Forwarded-Encrypted: i=1; AL+hErFSBaCjTHuA9G+LWUt2kaxqSgz9/k+vklnHDlPNdG3iykEHSPWu0S+dbG9pFnnt/5mlSBTJl4PiX1Qw3X8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aq6PIbtvrEfeXaHxQwnRHt56uDQ0B3rpWy/GmJEwvycFJNq/q
	cPiBTtPXRDN5gHs78jhEFTmbu/XcLe2utmcn9il5/RJ3Q7V0iSd2btbnDU3FiiZr5J6/U9egzks
	u2U2WmIAJ55lUor3C0NiPkpuDug6sNpCTwQFZ1qNylWZkItESp8JB86G2k5eQysOEw5U=
X-Gm-Gg: AZFdTZe96N0lzqTQGlo1v7uEKSvULzKkYKp9+rftOSb42EAmhYpkYY4M7cS0Z6Pi6el
	bJe46Yapu1hQ32V8ymZpzgJgOOe1Mzo16zASw6sL3a5HO72bT4C9laJSGBxxJhP5fiynFyUNcOE
	7LToknrybgUECpmdfazH4IKU9GBJjOhiyfhzbkgRprCE8NETOOSo3tPAPrGfCGcW4DszD0xrQmK
	mIeFrpnwnTZRJTBQdk2EujpuWZMENMHL7/s98MAE0KWcu8of5Toqy5exADc5bWXbYhj6JU9o5op
	922+Lynj8XeYRL2Ek8dg+GOs2jfL0c1K73KufYFdHL1IyeafjS6TxRR7KR+O48qegNhSiu0KBJD
	obo0Ikt3vfF0kl0z9fR7v2oiPyoO+TAlI1EXphWgTdAQZft49MlHv/BuxC3p7rsW3zj3L28nfx9
	eM2KNM
X-Received: by 2002:a05:6a00:498a:b0:8e0:2018:1480 with SMTP id d2e1a72fcca58-8e020181fe8mr5168956b3a.42.1796720598109;
        Tue, 08 Dec 2026 01:03:18 -0800 (PST)
X-Received: by 2002:a05:6a00:498a:b0:8e0:2018:1480 with SMTP id d2e1a72fcca58-8e020181fe8mr5168928b3a.42.1796720597625;
        Tue, 08 Dec 2026 01:03:17 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:17 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:00 +0530
Subject: [PATCH v3 2/6] arm64: dts: qcom: glymur: Add CCI definitions for
 Glymur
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
Message-Id: <20261208-glymur_camss_dts-v3-2-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=5473;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=Sa5qt1cX1RjiHsWtSl9ucpy2/wVeeKZEtsOTnjCRxjs=;
 b=2tl+buDhuBZatY08zbxsdfGxHcCjqWK0quhZ+tAI7z67cdrMfIchsKrjum99qE2bw2yLORGR/
 CCc3B3ZlXxuDN8oRT1KCIEZUU9qa/a7bmcSvOIA9vxSwyqZmcsR7VNP
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: xItd0WV5fjSiJzh35PEDvmIbQO3IzBNw
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c7d7 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=IhPOVdJj7MU1JEBa9wsA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6Tyeg3YHRsTn
 PUN8VhTJCEcjTYVyiQ9pdnkv12FxFGotGpG3CwDVPDfvVN0CaZfcBQtSetB1U7w2fIBytX5Joad
 E9GsK4W1JBHLOHf42U50Q+DjpYXd9/Q=
X-Proofpoint-ORIG-GUID: xItd0WV5fjSiJzh35PEDvmIbQO3IzBNw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1vQ8puPHHJVG
 X8h11kdV8AK7E2pg8o3gpewBY2HQBCb0HYthUVeBqK8QesGjVyfxSnX8fMxZJPxwfcEVUTQowUq
 s9CwxwKO4ITSSaNA6EqRrmQ8rHguktWoZYICQCNEVzZCLOt/LvcnimI/Exm3sLe/xnKVKNTnksw
 XDZemn/VZMsFrD7s9rrcGSPAvlZ03C/QAlm0da27zu9qAybhkAO/sVSEk8FwCnsg+4l91hX0vM+
 QtFGpVXwEhRltK5KgEUDluFCsTpzEE5J0T86WJXBmDxPCOq3kQN/dOqcUMIQIK5Y66YacA4Wda+
 Ypn2O2cuFWLOoJtYnBCw5WGWb5FwVoPtjfZOQhXd9Ec5YICv23eSGvajuyNl8HqE7VnePrU8CMG
 jB1E39kOBuHb82lVPex/eKk1yqYQ2XrD4HGLyJ76RZg46XZr1jZAxNPUf6ZdKmJCuoW1MeQ7igg
 BcLsTZlUAvMJYm/O1Eg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Qualcomm Glymur SoC has two Camera Control Interface (CCI)
controllers. Each controller contains two I2C hosts.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 202 +++++++++++++++++++++++++++++++++++
 1 file changed, 202 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 47c3edce4b813ccd83fc53a9bb6562d59a7e2024..d6284ac778460aaac837c89db22f366b93a4aa9d 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -5626,6 +5626,80 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			status = "disabled";
 		};
 
+		cci0: cci@ac15000 {
+			compatible = "qcom,glymur-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac15000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 456 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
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
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac16000 {
+			compatible = "qcom,glymur-cci", "qcom,msm8996-cci";
+			reg = <0x0 0x0ac16000 0x0 0x1000>;
+
+			interrupts = <GIC_SPI 859 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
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
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <400000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		camss: isp@acb6000 {
 			compatible = "qcom,glymur-camss";
 
@@ -7293,6 +7367,134 @@ rx-pins {
 				};
 			};
 
+			cci0_0_default: cci0-0-default-state {
+				sda-pins {
+					pins = "gpio101";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				scl-pins {
+					pins = "gpio102";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_0_sleep: cci0-0-sleep-state {
+				sda-pins {
+					pins = "gpio101";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio102";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci0_1_default: cci0-1-default-state {
+				sda-pins {
+					pins = "gpio103";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				scl-pins {
+					pins = "gpio104";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_1_sleep: cci0-1-sleep-state {
+				sda-pins {
+					pins = "gpio103";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio104";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_0_default: cci1-0-default-state {
+				sda-pins {
+					pins = "gpio105";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				scl-pins {
+					pins = "gpio106";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_0_sleep: cci1-0-sleep-state {
+				sda-pins {
+					pins = "gpio105";
+					function = "cci_i2c_sda";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio106";
+					function = "cci_i2c_scl";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
+			cci1_1_default: cci1-1-default-state {
+				sda-pins {
+					pins = "gpio235";
+					function = "asc_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				scl-pins {
+					pins = "gpio236";
+					function = "asc_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_1_sleep: cci1-1-sleep-state {
+				sda-pins {
+					pins = "gpio235";
+					function = "asc_cci";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				scl-pins {
+					pins = "gpio236";
+					function = "asc_cci";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+			};
+
 			sdc2_default_state: sdc2-default-state {
 				clk-pins {
 					pins = "sdc2_clk";

-- 
2.34.1

