Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222555;
	b=MhKMDZwUi297MG0UG9k07KWbh1YUVHZqMtHrQVtPA9IamHubOxIiwm/iyVJ7RTX4jj16
	 JtJ9zURQMQ72/p08HHzLiALSBgvu1nQKk0NHQRwOuNxzc8i8bigZ0RcbK0E+VY9/rZzJN
	 5zoN3KUx5aJnQYiLJeXmJtiWFl5fWGECz/yU5LIdKLeVZqJBtvuvw2FvAsbQxuTnCQ+Qu
	 fM8y08KqlEHaBdyHBXxioXGNjHWl87Sc30QaISPv6iXhpqiU6rR3AcJiViI/1a2qLvWS6
	 KUvxwxIB3XN6lZilJ+q5G9hOIINbKP7FM5CjuOjbCYl4RP3Fm3yZr+weCsY3wH1g5rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
	b=FJSuRJJG6vygvASDVuf1pRBI0lIAsJ3xv3GXqcPIoKNqHA5OG67TBLWbP9DE/3EhSX/C
	 xoNI91evF3Yf6YmyYa9ySDtcA51W7PvaikgESWTBVupFxNRN67zi2TXKDRA60qR0OIJpG
	 GuvZfGQ+tTNC3xEjgsh72vMAttl7zpqiF0U75cbXp+d1Q3vPUC2P6qbHEjDCoFqpgE+lI
	 dNYP/Z6BsOVDuBCgn4r0tRsdgEt5O3k8Y5plSJXd4Z7vc4T68t8B3E7+L7qMpYNC2wH0H
	 0hoyztX2b6yEBKejUuKEFtw68JnMYwyL4jeAR9EtB1CbBVAF8WYu+A5apLYuPR7y3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzlIsd1b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVFCwmEN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF57606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF57606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzlIsd1b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVFCwmEN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIr41054645
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=; b=lzlIsd1bjuqmHvE8
	yqy67oC7SuTgMDhzDT1xqU1ji8N4kNUBXn31wuqLJRtPFk/Yk/8yCgIbG908Etty
	BddonmpVMz1y5LW7vFVoRxa96A0cUjBsxBEIHmWhcbBi/7aSsKHFAJRW1K2k+Aj5
	2hpHqmbxEhybJ8qlF8TQ3kKcOqm4qt6WI2k+amilrdU00MJaFhkwUC0Nz0BLOhrZ
	LmTaqKjfPqaCHwKwlebPfYJh/czb7O1J6kZhLo+b/jpESUdxk7Juom8emS9wAZk3
	QiKv7n4t0EfkJZi5lkMmGpoL5O50QLlJebjpZ/bixVQJ7J3eIFfMCQas1BUX2w9z
	s8ONnw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyr9qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so2105923eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222553; x=1796827353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
        b=GVFCwmENZa6VJpgkqCWQX9Md+je+WXWHk2/Cp7TTb/oR/FvBntdOk2QJ/gObAcPV0D
         PDMFPmrgz/2NfPzTDJd6+lmArTH/ygaOn0nIIRujhzxsPbCq7VN50eX6fsE6waj/49Pj
         IKClse3i6k0B98hAnA+Yutl4tY2j68sZcEt3JLBxVk54CdN0M0Lnbn7Pm0lfYNQM2WKA
         mW0EClPFLS5emQrbROcXjEPmW3kY0s3tLAZWqoIHjq6aVHN3i2nTnwmQVZA+4nuhoNws
         M+xYjdTPQqCSJszTTD5f53eiR85j0Y8S10dGYu2h+jqRAR7m2TfFSaYuJcEli41xEdum
         UflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222553; x=1796827353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
        b=0+Iw7pFcC7AeCoe73ONDkEZwgPyKPsDsvI4D39z5YEZIOGVXK5rwAIqWjbsUr7OSEA
         X3QPsR/Wn6tWqILszkwI0MqV8482CrqI/foynfRPVCkT9a9x4S5XG3OnEjqG61j5zdfQ
         IXIqZVSxxMW9q1zzC67H+Qp/2NnQ7feTOlwLOdO4652LXaLAzP3f66/0V65YB97N0ORR
         +4OgTNk3Ndky971/gDMU6ZskhqU87LTP28R7S2CUGOdeqesSyHNVykB3OY6xq4UaNvjw
         GmRS9EXZI9HBvSV/urT+YOJjMkWougWjZMvBp7kZXGrQmadAweUdIrBy+rIvFzV7xlBx
         SJDg==
X-Forwarded-Encrypted: i=1; AL+hErE+fqcRHSSMn6bKJDl/JQeoM4aEWFh7rCiL8H+8yIGTsM+YTcfkBbxUDLaSTPJHObSyjcvnN8zyjrqtB5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dS30UicPWeU4Ha3OW3OwmMiBQW1CNt66lsm8/jMeCjbb+PUZz
	OaQKx/t5ytXvRy0c3KnLR2u+UVOYAAj04YhNnxrlqXRLdTlQTkHBCtyToAcS2eMaWJJ/WTLoqAi
	spW4jp4cOYo58Acm+jSpJD8HIzMQhnGjuPyGaseTSarZvcNMhG0IMNRVLfOAm2hQhHc8=
X-Gm-Gg: AZFdTZcfTAeUFlpSXULjLoMONeq4KUpwxKGV0gbYXd+EmS9eueU5xYjx/f2J6CczSfk
	Zn2LEYnVMgP+HRJHNrUaiNE47OTPQRr+3MTOcbHGsZumNdyfmE2ZODFPQ13Q8E7fV2XdarpQlLi
	DxNIPPNuojkB+MESdjmTikb9eEkmuvzSV7X5RXmYvZjXa01Qf5P1cLb9LG62zaGfLLz09fBd2pN
	a4ytAkqW3MUCmnLekT2h/OcfydF5Udn6rygmj2a/mG2AA8CEMZWclWfDJ0YGLhC/DDDtWrNg92d
	ESGzGdMwOvq2nN338CHP/0ubGddZDV04ebufkErQkB5VCg8hZx53nhF4QC4AX1WSxZlXOVfGh8W
	ss5e6p5jtfonnLENmGyqN6ViUcsvDr5igck+sJSAaTcfSNgLK3crGRs3XQiGqzqvuxSfI9rGV1+
	3C4tzJiZddmpzQWHQlifeALj5yGUBnZUpgqvdTaZxorhTYCv9D1IU/QRti668=
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr33287912eec.37.1796222552474;
        Wed, 02 Dec 2026 06:42:32 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr33287878eec.37.1796222551715;
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:25 -0800
Subject: [PATCH v26 4/4] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add
 DT overlay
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
Message-Id: <20261202-kaanapali-camss-v26-4-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-GUID: LlIgfvTPOfSLdTdodOyHMPKCqHAeYLUL
X-Proofpoint-ORIG-GUID: LlIgfvTPOfSLdTdodOyHMPKCqHAeYLUL
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102e59 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=azXR8Rw6a_W_3m1MFLIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX8Mol6Vww1gZo
 86cpckSjTQUZNXcbaW+tOT64hSfEhslghh33iJH68aNWGbrQNcfyK/CptwOLd9hUMxx4/wnYDQV
 jfNpU0a27NH9VZJRl7U6IWQedwoxyK8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX+1S4mq0lDF+V
 47vXP0CYhqp9PjpelNsmXG91Q6rvmrYqcqK31JQJMPqSniow01HRBMppWIyoZq8Y+TaBIFIRgGv
 +Xwj7Mcb9ysWTP/G22CfunDKywImD3o+fLLTAbxlEpmv3zLieyqjY4UUK9s2WMmYXS7k4oQFHzb
 2oFkN8X78nDPCKYUG1ubyLoftJRHimXeljt1hj2OqXUqlZvA0lozdn3ydr6iWn5wGXYdqPg6mA/
 WM/vyLdgTUGXIiBv2S0NKWB4ywd0iLmk5pbXmQ6iY8VVQ+NjcD0HrSEMx+w1GZReZYppSfdL1qa
 ljhTYXOra0KDoHGPtDZuVrEy8Dyw2SSb/VtXJy5OXVXQU8uil+hC+MQPsWdJSlpyAnsUIs7PSoO
 HCGv+0jL4fZ8yEQHOaGDln+sJYTwk2BqZxxgy5syr6P70Ug/l+865NfDNKF+t0Y1LRwCK4A6tNP
 Z0SNH5/ueSlHdgc2sxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Enable the S5KJN5 image sensor via CCI on Kaanapali MTP board.

The Kaanapali MTP board connect S5KJN5 with QUP I2C bus by default. This
DTBO enables S5KJN5 on CCI-0 interface connected to the CSIPHY2 in four
lane mode on a rework camera module.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  5 ++
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         |  7 ++
 3 files changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..07cdea5a74cf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -61,6 +61,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp449.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp453.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp454.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9650-rdp488.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp-camera-s5kjn5.dtbo
+
+kaanapali-mtp-camera-s5kjn5-dtbs	:= kaanapali-mtp.dtb kaanapali-mtp-camera-s5kjn5.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp-camera-s5kjn5.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
new file mode 100644
index 000000000000..d0e39855e0e6
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
+#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vdda-supply = <&vreg_l4m_2p2>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+		afvdd-supply = <&vreg_l7m_2p8>;
+
+		port {
+			s5kjn5_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <1248000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l3d_0p8>;
+	vdda-1p2-supply = <&vreg_l1d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
index 9eb02fd09dab..c70cd39bcb75 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
@@ -1243,6 +1243,13 @@ &tlmm {
 			       <119 2>, /* SoCCP */
 			       <144 4>; /* CXM UART */
 
+	cam_reset2_default: cam-reset2-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	wlan_en: wlan-en-state {
 		pins = "gpio16";
 		function = "gpio";

-- 
2.34.1

