Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155391;
	b=NTWme+qMW0uu0K31sbMGexiMjGCJCtAosl4OmZLEQLmLT2rRXFBYQq2dogOlMI1zNBDb
	 jchHHEs0Y3J1wGhcT07OUpmjU6N5MmkQyr68dWUdkI5/fcsebrhAwMhlHtd0u/Zu9fNsh
	 SHbBS8i8cipHlv8i9nFFp4szIA8+OZaDzv9AIRP3t+OAnGheT37WmqMYGQ0gs3U0eEluT
	 tiCH6CCYo+uGqg4y1e8uFNx28pfVfYJdvWFMpnNrqgbL6Bje+I1FVRTcMR9tdCt0PcKuB
	 W6KJHXFoMRsR3h8PCHQWs9uL7Q38BL4HtbW3jNeQgYoJ6887fdJXiP7A2hU4m3BjAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155391;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=CNPTBuQJqDiYNaHN45xnEihZyqWYygmm3gDsKGXovMo=;
	b=1hsPZrFPWzzNkVYGBMQnuZp+sgUVSGCDlchOXbpqGORqz2E7dUtQEaetXSymCnPmDThT
	 lHIxoNorBs7fb5uGH7e3LfMlHE68d5lY6uxxaOnLB2oqkn/y6Z+q7YfXKQBq3C8anBiwc
	 JcAEsEOy6WUMh52epQ+TxC5TKqAqo/z0ad35v1OaQd54kDKxFnBWLLZgTdcMICRTEKQjA
	 0sKrE/hNpJc2oY1NWI04rVTCiK020eFdc7mZ6I0cRmmZwnCctsrn7yHN53dWmz+gYf9GH
	 pQTsNzqr2fvty9swa9FE50jGxdR/oPrOQK/aRhsWtB7LOkkx30MtVIm7KLs870dc8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DE8606A329;
	Sun, 13 Dec 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155382tc10b3b53
X-QQ-Originating-IP: ejupi/eYrasCf0mjXKC78OcLTS7KA4uYAiOJ6vF9evI=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10672242028153945804
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:05 +0800
Subject: [PATCH v3 07/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop
 QSPI node and reserve its pins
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
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-7-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shigeaki Asai <asai.6265@gmail.com>, Kel Modderman <kelvmod@gmail.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3047; i=sophon@radxa.com;
 h=from:subject:message-id; bh=KFylNlgq6BuScVjg0GxIx+n1qy++TGqjcgeDLnu/ohI=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWYq1hvxs2wpiNvn1r9rQZrzYqi11Ribr047L9ww7P
 B37Tm7uKGVhEONikBVTZFGIZ5jLXpl77alYqR7MHFYmkCEMXJwCMJF3Lxj+B8cmO13ek/pEnP2Q
 X2OqY2Sdyi72Y1MtOG3tt1ltiPpUxciwZNbNN/dzJNZ+zryZGhXvYGrmu99yzs32r8q1GtXPJ2o
 yAAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Oetrc8rcdWtPtdK9+iZOHKCsV1sHM2Cg+5+1r6SXibLv81lLoiSoxlMJ
	yoUVFqhZ6u85pA0MNts3YBHOdzI65SAlTOvTTEfTkRvmTwHv9GacCgYVVpxPo+ZcezZY5uv
	YJ2Kg1oZaj3ZJamzrvR1iYUay9wRKxa0VmD7Tsw42PSn1lhbQ0FlA/+HPtpWKnS+Hk1cdle
	/LL4sSxu9BIthgSxpGrR05Iy7Ln53gzkavxaZaLZDYlYp5L3oBr2N8p90BYpErBmKjW4JSB
	WAnVD2osK84na7G3ZPz8Apc8+nbVn3xlOhecTi0PNymsm4g6XASZRwt8eHO2nVMzqWNEEPC
	PUAer5z37tgFiulZCISB1Hy5dTaizjqz2u57TohkG3CKNvGcrnUAKofftFuYwWV1VyEOpO8
	yQKEd8V+4CikCYHwGfENUMU2B5aHx1oQv9eYrIpUwv+FxLMHfNZd+C6moHhTQscxApChR+3
	CA1gzN4BOUlv2Fo8cQVmU9+JVJyLBjqZ3o/2RXRC9hj5VXaJqrnaDo+O6vQXehfRcT8Jevg
	XEn6NCJ89VRgyFtMWr0x91CUkzKoWb7wYUokwjeIZ+iWTv6LkGiyEWri3uWBMVS1Gv/d9L7
	65vVf+wy2CeLce3PjzaL5yIKPwle3hQNCkyTjD9Lz6FhZh7B0ZVNRdFs5+y5BtmXOzYOn1P
	r2htgNFEdyooQCi7EjEUqPngc3rmpl5VND30C6oM3PJoC788y5M5yO/RiNYPRErOnZj2lWF
	yD9A/Q+0O5i0uXcAK+VZdL4DvMWiwIRBX8nNO93QUryQ7Vhv8Nr5yj/dFyDwr3QkxLsUbvc
	V3FuXwXubetT7tAIOmllSRkZllv/eXse1+5EUUcWL762j+J5s8WqjCknhc8rqQ5zlAI8hp7
	TD57Jsk8qsw0b/37ABZEW81eDWjDjMKcIxCt+t0wxHOda/g3mhOeaOQ83OlOJcCzhZHMFsG
	Ba8FCumKjg169P+QiCb4iZDE6j62RmAGxR7rsTKtOlVGv1vJU4bK/xidemcenqQG6rPvtqJ
	PX7TZdJubucIBIKk0Aa2dC4krR1MtKfyN9rZIgN412VUSxAcZcfHKLbC1gxOk+caWtepi9F
	Q==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

The latest official boot firmware configures TrustZone to restrict
direct access to the QSPI controller. Any attempt to access it from
the non-secure world causes an immediate board reset. This is the
firmware Radxa ships and supports for this board going forward, so the
restriction is permanent.

Remove the QSPI flash node and its associated pinctrl states, mark
GPIOs 12-17 as reserved, and protect the QSPI clocks in the GCC
node to prevent the kernel from touching this hardware.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 60 +++-------------------
 1 file changed, 7 insertions(+), 53 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index b0c07cb4d7dd..44334348bbc1 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -522,6 +522,9 @@ &gcc {
 			   <GCC_MSS_Q6SS_BOOT_CLK_SRC>,
 			   <GCC_MSS_Q6_MEMNOC_AXI_CLK>,
 			   <GCC_MSS_SNOC_AXI_CLK>,
+			   <GCC_QSPI_CNOC_PERIPH_AHB_CLK>,
+			   <GCC_QSPI_CORE_CLK>,
+			   <GCC_QSPI_CORE_CLK_SRC>,
 			   <GCC_SEC_CTRL_CLK_SRC>,
 			   <GCC_WPSS_AHB_BDG_MST_CLK>,
 			   <GCC_WPSS_AHB_CLK>,
@@ -760,28 +763,6 @@ &pon_pwrkey {
 	status = "okay";
 };
 
-&qspi {
-	/* It's not possible to use QSPI with iommu */
-	/* due to an error in qcom_smmu_write_s2cr */
-	/delete-property/ iommus;
-
-	pinctrl-0 = <&qspi_clk>, <&qspi_cs0>, <&qspi_data0>,
-				<&qspi_data1>, <&qspi_data23>;
-	pinctrl-1 = <&qspi_sleep>;
-	pinctrl-names = "default", "sleep";
-
-	status = "okay";
-
-	spi_flash: flash@0 {
-		compatible = "winbond,w25q256", "jedec,spi-nor";
-		reg = <0>;
-
-		spi-max-frequency = <104000000>;
-		spi-tx-bus-width = <4>;
-		spi-rx-bus-width = <4>;
-	};
-};
-
 &qupv3_id_0 {
 	firmware-name = "qcom/qcm6490/qupv3fw.elf";
 	status = "okay";
@@ -921,6 +902,10 @@ wcd_tx: codec@0,3 {
 };
 
 &tlmm {
+	/*
+	 * 12-17: reserved for QSPI flash
+	 */
+	gpio-reserved-ranges = <12 6>;
 	gpio-line-names =
 		/* GPIO_0 ~ GPIO_3 */
 		"PIN_13", "PIN_15", "", "",
@@ -1039,12 +1024,6 @@ pcie1_wake_n: pcie1-wake-n-state {
 		bias-pull-up;
 	};
 
-	qspi_sleep: qspi-sleep-state {
-		pins = "gpio12", "gpio13", "gpio14", "gpio15", "gpio16", "gpio17";
-		function = "gpio";
-		output-disable;
-	};
-
 	sd_cd: sd-cd-state {
 		pins = "gpio91";
 		function = "gpio";
@@ -1224,31 +1203,6 @@ &pcie1_clkreq_n {
 	drive-strength = <2>;
 };
 
-&qspi_clk {
-	bias-disable;
-	drive-strength = <16>;
-};
-
-&qspi_cs0 {
-	bias-disable;
-	drive-strength = <8>;
-};
-
-&qspi_data0 {
-	bias-disable;
-	drive-strength = <8>;
-};
-
-&qspi_data1 {
-	bias-disable;
-	drive-strength = <8>;
-};
-
-&qspi_data23 {
-	bias-disable;
-	drive-strength = <8>;
-};
-
 &sdc1_clk {
 	bias-disable;
 	drive-strength = <16>;

-- 
2.56.1

