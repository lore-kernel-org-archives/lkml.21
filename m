Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918745;
	b=iAPs1dV//fs430JZzVgVJZE2r7rDfFOZD2zC3r5osYnOuv3ocEujm4+yz0i9Ycgzfq4x
	 ydlcx+sjVAEQZmcCk0nhyGJZQ5vSObohL9cxLmhjnRCyV/hDzjw65WfohqDFxsXInYl2G
	 bgjunfWcBnRn0LT6ukT953xQJPKBURoUuQg42vbkIV3iRoZucNKZXoSB9TqULCl/cORra
	 FrFz7QCpMInf/VXjHi1akuXUI5khZG9QPYAKVUTfbe1kv9pOg0BxOEHgaPCyjVsPZQuoU
	 lG0g5YDRBdLSnSQW1/iD2nv4t3R3lGT0nm7/jf+bPWCOHS4DVkExs1vO+Bb+7VFgRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918745;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=nmsSrrbr3/yHSgYtLN+eeqh+Sr9SSyUgQoepM+DzrIM=;
	b=YdSnDrx+zYB+srwSs9eDj9NljPNzP1u/N9MAwdC+2n5LiJlp0bXzJce9gwJu4su9iMLY
	 157+GG19p5y/T7MBMJW4o7X6q1tLyIj3OuNQ22W+Esjjz/cVkI1k1dFfVs23VsiDT/QkE
	 ricMt5dwrtrjyfsOcIP7qQUgQoDVfgm3NnkJd4NWd8ARYWsDNQ81UjbvCQJXLMUp3hMp4
	 jhGvpGtrEPQu5mOb1P0SnYJ4VzJ2Ve67kTRim3Bksol54efdJ0OmwLz4icatzoqoS4eu1
	 LTChr3s6ODJ+saqbWVun4rJxGitbubI/W2X6sRQPlcvWx+1TiK12VPfIgXzBbQwxmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FAE606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FAE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918734t4958453b
X-QQ-Originating-IP: bhd3lu7SmDk99SCXmaK1KSiAtPMXZPBUcqEkuYmeIrQ=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:32 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8552557344845321366
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:13 +0800
Subject: [PATCH v2 07/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-7-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3047; i=sophon@radxa.com;
 h=from:subject:message-id; bh=oWchjB6JGSbxfLuhavGyo0ofi4sXtMS89bSzNT76BO4=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3fpS23t03l8yOs5u0RFebKiaG3F1fLpE8S5bsf0G
 i/3cJDpKGVhEONikBVTZFGIZ5jLXpl77alYqR7MHFYmkCEMXJwCMJGwSkaG6ac7RfXqLNS+3V7n
 0nx3UtgWtgc7r/3eJd52d6e9B8++QkaGV0JPT1jIpImsPrzFsPPXxOdzmcrVHRo/+EtJxRxJlWL
 gBQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OaUS/vBL36Pc17Q3naQ/JFukEAcN+AJrcVySiPUWUMIiTw62i8g/uUog
	Z2kPvtqPpn5C1aHqLLRhd2KurA68VOP3hnNAiFuT+2nmoAKow7ZIo08mggsN8/gE5zhepIS
	z8NvvuUXQQCmFde9bx9WhYzTztKFbP2l9dLDnCx0HaTHAMBx0QFwL9DcrEOJyVLeaWVBa+m
	VwPxRtB/rEZ1L0mjaktfFVqXHcakTXEBIPxs18V32ONU/iyPCoKhH9tVk4NT0FrfWctqjlX
	x24nGmT8RphK6kNKWw9HxdLhKGcP4j9WTyXE+OjlaIlQEUtVTTwzcncfzasDcRp2ed7LZxc
	zdfJpZt8deW9XRAvMQH7GU9GDyuSZbcmz8zHoHXWw/DJl5yYXnbnW/fkSvbzGMAZMGx6TNA
	p9+xVxJA0W3wTDkVOmfZ0vHgyL2/AmaqKh9is9/qMlg0FKwGq7PNkQKLJclE+ouUmizSc+M
	ZuTvufqNm+fGIjfNGRsaJp5GhAHxPvIyN21b+FxQO7WvonB86Ps4rQkNe+AQXjFkhWKUJ85
	8wNUSlYwcFXiFu8u+aWTHJLXVzI0x8stlNX+Xv8notPOTCzy62SOb15/MGbytlqryKtNA0Z
	CNIPjTKYeO9h1to/NXnGxNF81y68hjF+ZfS++5KHNMHRd/6pCZs09rBziPvAMOErlttBKDW
	gjU39Qot0s/JY/SLow3tMn1yWjWJgWpf53ZFLU1jbFe/lV+rHwhpeACQKW3m8L340/c/lSp
	c5IxSiMgb9sADmT8MNHCnsLDrpwz4aHnR/SzhEeOkY7Zl05ZAHwnxy98TQ74Uy2wTILM05O
	puU8k26Vbuadky+uUUoqxmR1FnDJQXpxb1+Nu6DSHks2anDCobOj0KToG8MroTiFdOKf2pb
	yfyVCsn2EOpxbWuB89zLeIfpNuqWb+6Vrmqhl9Ndlq8q5WpfQ0ki1o2u3k61Kw8ps2rhCqM
	INuk957vrhQtOus4E8vtdWluI9yDHSSxEOGqkkiiGhjCI5B1W37odE+wen2TyPnWAt5MbCh
	pMzuw405OADW7gMgOHGrg1FzlNOssk+/8R5kn1muKSt/Q7cgEi
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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
index efb14702ad5e..a31daac54c6a 100644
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

