Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576069;
	b=2d+iFppbIVYVlsFDqUaq81+e70lC/Bny4w27MWltlhLoUiVMfFZkVesw0OAihZLJjxg2
	 rH4Wc30ZoEjKmwhkmGLEwxEvN1blT6G82C8Jb+py2fXr9ctVNGEOHuvkSlUe7C9i3JZvo
	 8F+0mQVVqRigVIqz/1AtWbrw0Kvl46UMD3Np5bf3PmpU+Dy0I+FULESIyVYlGvWQdjJoY
	 OsE6z/2Gp2QZyZyOdUsE7V16NKRPlDbF8byLMGaFdvEuIgNbKVQ+wNmI4vOe2WIOml7jt
	 VW/98N247RAp/irOHRDowSC10cKwZJY5xXRzaQqAWlkZU44NN83nBzBmDUreGERHmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
	b=wZT952QS5fb6uLjkqYxeFRNXe5+r21l9YPji+lgki756rQaXzWsteJmXm2Vp4ksT1v+b
	 /1CB2waxXa9mt+VwHGdAIB+r3aqnkD9094cyC1Uz6UT9XWDqkS3US7MMbrYkwBmjYuYpR
	 qIuHfcF4Z/QFfNW+Aqb0RCCdQuPd2eo+jZmmVe+5nyaqnsQxoBvdsKRI4LaDiG3jcwTfd
	 UC/taYZOSO3Nxh9kRBtqlcRl0ckOMJH4FdwtigLMiREx7yyau+gJndzQaZyVj1EO10fm8
	 wMVdFPyHW9RrRV6IsHm8S/rysMUudhxRnmrzfJHOZDvfFpK9qTOWwcYvMf2JO0BIC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V+8/n54q";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9F2606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+8/n54q
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KDxa1692319
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=fhA1SAR77bM2zjNh
	iYSV5FteLreha5oaCNUvH7uNKmht70qBSAM3I1XoIgECQsCPuJZ/TCZnZTnf9FMD
	MRIds+YLsLptRyCsCcOghptV8NN79NUyj4Db8+V+wEkw06r7MnZ89lFISNsJH+n/
	nXMZ57opnqv2XmzsxNKVcKGYzqkuLBAE5l2HXnuHjxprgcs02I0B0Oqw3vE5F3z+
	zQ23XmrAbP3CdfWNrdD4/86jnny6adHuf4CR6QX3FVMSgAwYzRsJQF4MIKChGGRW
	SFYc0aaFc6e2Q5Tqx6zaX1efvfQ10JWVg6gMqay5FJR1mHM6SN1xTiBD4OwnpNGm
	ZrRVZw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp02cb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1638164a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576067; x=1798180867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=V+8/n54qAzCGWXdeJ+58uHfTpCotfyKutVcCldvvHW1a8fIk1jYH+9OtgeIV76HR4h
         a7sJaJZj+6OK3iCCpTRhW89Vwc/7uvhmvT1aVjepKvBL93olvujQzGxA1IMejfzs/k9G
         WVoHPdBHST6N7FNudJWGhaYHQRQYgQ+orMGgbjXaaH/3gNCqz+dUBgweGiwYYDkzi8qp
         SQLyvU46iX8zKnx7q1tCtO/eSDA3lP3j+jNFBmovF+JQVb2W6MZcBS0Ai6ZnHNAiZi3J
         ZqI+buWiyYTqTCQz/uTHaNVQuCjjruDBm0qijyhyPNZFFTSnsuyQchyemzoUd1iP5FKE
         s4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576067; x=1798180867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=bzffW7WoDWK49aoNCnu1JHV04/ZtaBdwGeIF3FE9ij2UIQ3xxuTkY4PYHuwl+/oGNw
         1gypu6HbP81WuAGnuALLN9KFAEtJjXuWtd0BXnm5CQEDbSZM0ra0a56/eujYe2+2Hwzn
         pbk3dmw7CZ9Uqw34ECicQM6SRHtP3nJRK6dFJghFTzWlPMIhixReSXrqCpqBJEz3tWL7
         8QOAB8Z9BF4v4hYFuWxYuTMjgn2tHmijTrH6YtuMsXTtw67rTRpJGXzlKFsesf82VmHN
         E8ho382gtefPGwLFPlBk27BmsF5I8mFE7Fl9pTQpAnrVfwXJA7iFMDsAQoQ5uJw9I9Gd
         TJDw==
X-Forwarded-Encrypted: i=1; AL+hErHhZNMK8VJ75C+YWGhzHOTR1uP47cYq2lu5GtUAZ4onNMMocKGSFcyWV80IXQCjmXvIQhwku7F8Ho4CD4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIYCxUVk6eQvCwHY6sZiTikDffWYsPV2ePPcBHHQ7dWL/9vWbV
	9zGRL07mAunBWEnBfUsabBgRGlyTcfuoSfpqyZNdkT/R1JEQk7KcwAgO76LFEoYWh33n95lzJfc
	o0lYZIxzIc/qFrExxDys5CBA/PkoCvKy2KwXY4D3tnIxpOrm92NX4LYTMZf0wAm+1llw=
X-Gm-Gg: AZFdTZcBJWRJ8xv+mPwG3U0Pr8tzrkSnjQkmbbr6Zs9UAhqOdNCOSekTvD5V66OcfTA
	CEFqDzK1vOM/bIJZnrkBW4mWnwJu2ctkFOKOvK4dOhtwot7ZJnvWBzKmIJM3qq+4t879VH7IR16
	5wQwCXuxr1YluvV4n9XfIPKp1uFDkx93PmMfk65UbXIqVS82YQoTK15zsXiZmBc81HFNMZDsIwx
	icQ95NcBpPbEz64+UFFtF4cQeBbMxHEMxWd/HJVM9d6AUyk7wQRB6RfsHPN3s3eDv0qHjJXcZNs
	rTofJ+/Yt858q2sUO7YCSs7x44fgK9m4L7uYwvdJdkgjSxtWGRgOtUiO6NOCe6Z06rMIJkJPVd/
	i2dKCUp1dynbYF5tcCkNDVdqYdUcJ6UOxicYx+TXM+vMTdHImK8S+3bpuHJ4uzJmDo4VVMhyTkS
	lWYpmC3h0bv8ixrpQ=
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293228a91.19.1797576066375;
        Thu, 17 Dec 2026 22:41:06 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293193a91.19.1797576065815;
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:32 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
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
Message-Id: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=3749;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=SLTRyX6XsCazuCD36jNK5HJl0dltfLXwApfJCGb254g=;
 b=J1J3wNnlb/Z5qUdV4zfJCBnvWRhICHCP+US3mhJGPRRFg7QwME5+Gnt+kwBdIK83Tdd9uHssx
 k1ycs047QD1C43e8z8tGR4UQve7KwAxdqEfxSZWWxPopKxl3l6M9Xr+
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: KGL8Six0IaXsGNdP2cZ9FNuuln67GsXl
X-Proofpoint-ORIG-GUID: KGL8Six0IaXsGNdP2cZ9FNuuln67GsXl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXz48tUyVZ7+R1
 7GR5Vu2tYylTvwz3V/b/dAuGzEzvljKgqb9epBQAZM10YbBh+3XVxvLt+cNWUG6SsuZpsggSmLb
 /LBbnHREc89jDeUUO8upN8hRQVxJ5bBf6b+/dIqM4pNhqZV2fY3pa+xv8hs+XBIdpHADH0y3SiK
 VhYY3k/syhGtiVBG8luEsp1EHkpWYYkNWxJxlU4krJMdGMqqMkwVOZrbYroyT6J3aZkZiYLruJq
 /lPTSjJLaYRWRyVpyr7MO9UjsgOLkqRjTKuzmD2kdcBImBngkMH4AYF3ah1qf7cibwCmDXblBRU
 VaP5DJh50RgjBF3tzGE6BHG1ccDRESnHhMDQtJNOoPC5OUb3dX98c0SJLtDsuSOQgPsCijKFn6c
 CMWTvXdfh1xXZGyqEDN4Xeqk9wjBrDr43ACLCTXgMUCKfRhw9oPdK86pjHofcz7p0WgQGqFZJfL
 iZ1JRQOz8ObQgxVIGDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXzbXYleIdi8qi
 Ew+t1D7qTbmUdUjpV6ZvGN48KhL5aCTeezNJ0/rLD/bdzucWDlCRuqmcjcwPOYHrRz+ROoC0VOW
 1R5s8rhfwgGMFTDG5MDnJxDZPYUpijE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d583 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..36f3235649f745dd7e3eb48e5afd1982a4fb7378
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

