Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725499;
	b=OPWm6xr5DWlqNjq+ERDP/ZhqnnxcUOMOAKsQl07dO40wJxarMpAUKndLruph8LqAc2jj
	 gPJ64VOuDGhXJsNFvezbpTHJfKJtn9BvStu6XCEzfdiBPb+qmz871d1zTV9yp2FFMunrN
	 w+g81WYjW4sheLIr/PgCs7stBObAvfINuo+toU6sL3Dx9tLyjaJZ2GQOYWg4T1Mt8KLUW
	 bAM9FrPNBT3KlaPbAhCRpFdNCGcQGEAFqPnv5K2dH7i4b1Y1YXPjRHaR2JKUW9B6C4cEo
	 jfS5WtY2r3qFvzjsVu6RjGxRaY0nFwp4D647vH74wbus6KZAMjnrSSj1vF8deLgf70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DGMy4QvdcN1BjYUENDdLhNaCNaKiYpwCf/9rz9seIeA=;
	b=q1DFacY8Ma3Kkw97/FMWpCY0aN2HvZOJSUkfWXX5EuYbqVlw5o5NtLESDShJURXiCkk8
	 78vakGuql+PqDMnlADgJg2sKnqa/a59h0U1IlLQvp+VxxZZEAIMVXIB/TvW4okt17xuQs
	 1EzU+FnEO45ex6Os1/4YZO/Y7bIJT6N+bRtOKUcKe3MzjHV2uWHPvhn1pUyNEnK3IQbtO
	 lQ/0/R1k7Xop+yVKwF/A61wgNDIiQQLerHqf9i2qlL2SDPE6sfaiYl6E2jxWsfxomOPkQ
	 BW31KT+lqJSs3vo9FDPot+HnyagAMb1d5FqlB9krQfXZe67SohE7pSaUamZ7b74a3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3PrOjGg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U73JRJlM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC374606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC374606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3PrOjGg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U73JRJlM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ODKB1432270
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DGMy4QvdcN1BjYUENDdLhNaCNaKiYpwCf/9rz9seIeA=; b=Q3PrOjGgg139e1eC
	PNbf1mBoAVpy9NKLr2myaWZx3N10I9kkDaGoDGFBONYbRJuDR/aQGM6EeyF2W4+x
	QCp3zwkM82fzPHNOCzaWBGO+RAWBefa5iyPP7fcF7h8P+80MdTgIRP5yukqXuPQn
	iPle6N9EdgxdKIh2nT7VdMF9gfOwxdCQD6jRt7kNihMKEWRRAFbR7BHn3OUmZMhy
	CEa0WYH0OAceFJR2XR3AuYt3qo/LCb6AIWoNwqdn+U+Nn3vh9wJrbQhJdnykvO+Q
	cmjn92ks8lx4oCXiGH+f6SEHQeo8OQv+nD8NqYScYUXiK6VzC8Ofue/RK2tV4C96
	PE9Uig==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8nfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e5b2b411cso36088801cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725497; x=1797330297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGMy4QvdcN1BjYUENDdLhNaCNaKiYpwCf/9rz9seIeA=;
        b=U73JRJlMF1VvVL7xewVkBLK75FAApMGDGYKhsapiHhNIaclgG4KNQu53GiDB6Ilos3
         YipWvGr9a1j7RGoSCNnfd6tH7/j+dZEm1Yntw9G40+cCqUR4NGFnLYWY9WxAqR/pQyxT
         QdgqN+iU6W+3SiB71iK+I/BXNohfu3ShLhX247QZGdfDVXeuNFoM8NjgyDQAgUf4xD7m
         9D4ogT21x2AJS0qTch4lT69Wl02DseWl0ZvrtE9JnqmOeY5lTVe1xcQRC7q/KCBngt5j
         Txar72lcbwpVICh+U/+z8Um3of6MwMYEQjJG0oGwiwdGqG5iT7MEbdD5NN36za6Ob0Pl
         zHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725497; x=1797330297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGMy4QvdcN1BjYUENDdLhNaCNaKiYpwCf/9rz9seIeA=;
        b=N1r30MHfLL195e+9ZitVLUzJnT6IcxsmziDyZVVQ3kkxjgKyq+BOwguFoCceCc8r16
         GSNxNiW5PFCwYM/gpyIpXu+w414Cg32pztdnGwkRFON1dSuak1a6/kNOlFsl/8b9+A1f
         JhOg3dYU1yQrTeMwwBTRp6OgDypLoBTbtxVRdmSiV1jbdb4TMybqyzmv3fNHOfVBllIZ
         qBD09162jTs77Nyu3Y8xTlx9X/Y3BUzEUBvRFC0l0/9u1e4kkkwECowSywqP3PzogTtv
         F9IXMM8Ww3LI5jS8o2DiiSZJ3VQJ19juNJ2Rx1BBQ7amq54guHvR9ESwjSXtdacjOLWp
         0YsQ==
X-Forwarded-Encrypted: i=1; AL+hErH6vZJx9fzcf+lZLDFc7k9DoHi2S4Q9KOtfA9mJtJ642c+Fmg6M0TLAmECmWcq7xJ0+2XYEbUUoG/oQu+0=@vger.kernel.org
X-Gm-Message-State: APuU4Z93JvhR/zSQnkLU1TSSHwc4GL8DLmGSFClr9Hx2/Lp8XbAk5RoG
	QzxiS54udzp5BrI0gL4YiIRu58EGJ8nBguq6+QD4hIK4SmcjWw55zaM7R8kuJCWvfbu4079SEit
	GR5HUW61AOU4sFt3NznRX3O64MybTGZeQCoeBJSN/JoK4/CQBEOi/SjCt9/M0cnTLK/0=
X-Gm-Gg: AZFdTZd1dfcqRtWDYS5Sgr+bfRv6qMN4uVaP8B9r8luy6QHOTrRwX1TLmpnM5ySYnhR
	e97z7kAUdBbw8qPxrrHIORzlFeAJxTQviVzXlL50si/Olug/5Ue/5VvOweMT49/hccMPvQtphYu
	JNdiBP8L/glmDnpQbkTl9u7KU3CwcuxqdktO9XSGVAjJccMnIC49Xli6pE02sgM9DeZZ90/bIAk
	/9GBmR/WfJjrvSGMPWblJIhRSSZvl6k2eKcgKIUnxsqbVwb69eaEVGEcKIJu240P7GyNRLtRVAj
	Mc4blII+K6jH0TcuwEEkpphhI/uGgjm2sWhS8p2ZrrcFZTMnL5AFUhkzoelxQ1pFNjbRbDDHkxe
	DeBItIZW/LA9b5u8yzcWBPF1ATYAO0Z/TKAtDNBq0ONoATMR0CordCcsrcu+DIVkztGvlg6TFzd
	pkJns74nQDqXE9RHrOBO3dwYtuHq122rTpJY8716tJSw==
X-Received: by 2002:ac8:5749:0:b0:55d:99e:822f with SMTP id d75a77b69052e-55e38d63095mr207883341cf.46.1796725497199;
        Tue, 08 Dec 2026 02:24:57 -0800 (PST)
X-Received: by 2002:ac8:5749:0:b0:55d:99e:822f with SMTP id d75a77b69052e-55e38d63095mr207883051cf.46.1796725496706;
        Tue, 08 Dec 2026 02:24:56 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:56 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:59 +0800
Subject: [PATCH v4 09/10] arm64: dts: qcom: purwa-iot-evk-camera-og0va1b:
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
Message-Id: <20261208-hamoa_evk-v4-9-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3853;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=PQdyWCg012owK9eXIvVkbBV+SlT+pjMhikEikRs3MJk=;
 b=lcpXkC0nPHEwJs3+a3qYRAI/qMaCtIYvvZq6Nql1jUj8lJirs8BRpWt/6hOBgNEUZ0irHmIpZ
 xc94ZNca3fSBOG8H1g6nFB/xSF710H+kGjjwxHGEVo4SbndWw1A50N4
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8LEWeMNpKLdI
 h+RbUaBfR7V0glkRzxOgcfN/PbL1xaknz/hdSTtmTQ3VRgdojBNIyy606HskiQjmDOuR3sz09Pq
 YOgXGWIe5CQdXrm39+ndZCB68kWiCdM=
X-Proofpoint-GUID: OBX0Lq50Q3i38zYSe27i3NgQOfEgb5RQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8GBtTC/7fDX3
 ZqvFo4H1S/tvI9lg9p5vWjJ1X2ph9Q8Djz9FBy6rDdWNo/lXPC+Lc4fWWBuMM8etlYLal7/e3Jt
 xljWkWZgMMlX+W104WKkaicdFDghII86fpSf2cBKRudS7QFyArhSrVqDsX/ie7tJ9awBEx/xDug
 dYF+VrFDVKLFcVUsv1gUbEDJBIntTRxc6BVSq9nS0yx1UlwYlR6dPtTJU/d1eQlYnJ38cTWKKaR
 pCMLtasYH909Lxqqqz30EvzvVlJn6fyxxwbnorxFsf7bzbzoEn7qm4FjjwYqWeB2f9qyZBgQ/LC
 rjfU5Ov24d/6yVDHjgxI3rynh20AAqjSzLnwrZf8pXtyB5m23M3udFA/nLdZ0hhnnEUb0s/fXHx
 IPZ8z1oHJHGPyrGMHKs0FGO4ergHO56jDKutMF5BuiJHcsmXQryTZrmXaV1V3SeqAM2Qv105GbR
 XDUZQIPnwmbsJP6pvPQ==
X-Proofpoint-ORIG-GUID: OBX0Lq50Q3i38zYSe27i3NgQOfEgb5RQ
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17dafa cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uiy82_YRydbR65prXQIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable the OmniVision OG0VA1B monochrome sensor via CCI on the
Purwa IoT EVK.

The sensor is connected to CCI0 bus 0 at I2C address 0x60, and
streams over a single D-PHY data lane on CSIPHY0. MCLK0 (GPIO96)
provides the 19.2MHz clock and GPIO109 drives the reset line.
AVDD and DOVDD are supplied from PM8010 L7M and L4M.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../dts/qcom/purwa-iot-evk-camera-og0va1b.dtso     | 76 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |  7 ++
 3 files changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index d2ca8e9ecd5d834b0d37a6585783e18205b5736e..18afd23376c23cbd8ada1053d64b11ac392fce49 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -215,6 +215,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
+purwa-iot-evk-camera-og0va1b-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-camera-og0va1b.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk-camera-og0va1b.dtb
+
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-evk-camera-og0va1b.dtso b/arch/arm64/boot/dts/qcom/purwa-iot-evk-camera-og0va1b.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..5b995a86b270db67533330cc5917be3693a47682
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-evk-camera-og0va1b.dtso
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy0_in_port {
+	camss_csiphy0_ep: endpoint {
+		data-lanes = <1>;
+		remote-endpoint = <&csiphy0_out_ep>;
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
+	camera@60 {
+		compatible = "ovti,og0va1b";
+		reg = <0x60>;
+
+		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk0_default>, <&cam_reset0_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		avdd-supply = <&vreg_l7m_2p9>;
+		dovdd-supply = <&vreg_l4m_1p8>;
+
+		port {
+			og0va1b_ep: endpoint {
+				data-lanes = <1>;
+				link-frequencies = /bits/ 64 <480000000>;
+				remote-endpoint = <&csiphy0_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy0 {
+	vdda-0p9-supply = <&vreg_l2c_0p8>;
+	vdda-1p2-supply = <&vreg_l1c_1p2>;
+
+	status = "okay";
+};
+
+&csiphy0_in_port {
+	csiphy0_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1>;
+		remote-endpoint = <&og0va1b_ep>;
+	};
+};
+
+&csiphy0_out_port {
+	csiphy0_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy0_ep>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
index 2465d35f1b1764ae6d262a42e7c2b98021451600..6c33fbdd8aa18103b9a9ac0e475a5be165e71033 100644
--- a/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-evk.dts
@@ -1269,6 +1269,13 @@ trip-point0 {
 };
 
 &tlmm {
+	cam_reset0_default: cam-reset0-default-state {
+		pins = "gpio109";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	eusb3_reset_n: eusb3-reset-n-state {
 		pins = "gpio6";
 		function = "gpio";

-- 
2.34.1

