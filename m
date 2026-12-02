Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205786;
	b=wKu2NGchDaaMN4cdSo21w7/Y+OxraiP5hlxcs+xAyJ1RVXaDYcsbX+ck2kf6zxY7fuaC
	 ssdjlhgBRSx7N8d2RHUBi9f2TH38ItN9Khty0hCUVgiAZxDTj6LXRcKE8vj6LTULBUOnl
	 hwddhM/bZW2P1ye5iHDrNHTiXJOjtepk2DkOY3Yegg7cbzwSV1StChVh4cJPFIYLe2jxV
	 Wb0dqrGR2Oon0EwxyRAoZywforn0E7WlI+acaSQTRYZhIKfyUCkXjGJUxHCnqxrPV2ebL
	 fmff9tt35KnsJ9rJqJiaCNA396ojZse8olIzzaPUTKpz5lVGHGm5PgIv5ba+zHbYH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=;
	b=VvdCn5DlwmuZvby2lZhk+L7oCsJnNmOvWmfFh+4Mny/KgA5PLvTz64d80dMiUkHndu5p
	 1DNIIQ20MjIUbSBwll1A7/IXPi84F/x3xIrBH4icMpXhcb+W/G3+7ZCoe8LhygL8mBM5O
	 7I3WkVco2/iKs8QsIxis58y3c8W4z41s/dPPy3VktbovAspVhHIeodlVjQFpg/9KMtzHs
	 rNtBWewX7W9t9u6JvlVllVYDDp4QctG48AGh4+8m6XvYz40p4S7U98rMhB+SGSxKQ/lI/
	 XfW0SK+BArhSVSngDIHv+EnDiTLwmB0FLiHD2HPq5K/yoHsT0IIu3Am8rXfSen3PJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0xifhuA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J1Tygnxg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4F0606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4F0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0xifhuA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J1Tygnxg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pG4H3829937
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=; b=b0xifhuA2W7QWTfv
	spLUEDdc4KX7fllIGQfKIGyIlTjyF4X+/jsjuM5Z8duSGbndDtEogiyQNj2ypXxu
	eSGEVBT63a4J22ywZbc5/bnzCyQm7bFpeyGSWME1K0/MKkzuid9f1wzeTuSIb1PX
	oKdfZWe/utg4+vC2AlKY6KvYp4v/2QFKuuiilqnm94k7qzxJ3T315t1e3q4lSEJy
	VhLjezz+xOzbBiSQpGNESAJ5l5T8KO5egjbk1hjDxR+h6lm9x99Lgup8dh1aLdQp
	mCS10GNooXKRr2zLG6gLZVTOYcYZO5AiirRYKDh0jfTHUMUhPIfSi5k4jr7t0qgJ
	+AJ44w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jxhh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:03:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210a12765eso230447456d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205784; x=1796810584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=;
        b=J1Tygnxgx2vORkspDu9YuhoKQj5i+0VX9TGrsI1Qnvb4hrk02A0ibu7ru+GtiorIMM
         d1ImQ5cQ7bysDIXuJ4Hc+85OQTwx5+wKtY33Y99IL0RuP0TBAt7AfamszidZP3YhXOFr
         GD6MjZ5gB+U6wwI+l8VYyPagWJa3JoPyNRFfAYBmBVtt5b+Tq8M+b+Tel/dP2hp5fpcx
         Z4TknAfsD1PJvV/DdTU1zpqXX5lCBmHz1Bdmxnvz1xgJFt9NELyft26n0RqZ7zJDr9mM
         vQnRYrpP+tl1bqCt1QM+uj6wU7FHr3xfMw+sE7gpLguBV7Of6xKKXo2LgL8kxqrWVLKM
         qPGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205784; x=1796810584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXCUXNOm9w0SX0nUwvucCMVxWe62WtXCs9j4sNVCfUM=;
        b=xCAKZFWMJTMNatowko+6tlcDP3p4FQRzy0nv/43HbK9StPxEW53lfzDAg5EAjQzuNo
         3RSm2x+xmnw9E2A3lg6FQ56tfQcFxs7opf2LfpWT6JVyQflJ0AtaUiAIqM44NBEFZrB8
         N8sL0jzE/yoJIvNIBb+9gbEj4wTRd54XQ7JshvLsCEqZdwfEf0/sEJboX6RjQumghzAW
         CmD7QFyMhvMBGT1A+C4Ruuj+TyRg+us4zYU3Y+Fv+5a3c+T6ouZaDGth/EfeLSCSHfYS
         S0VD2BaHhUz1iItXNiSUNehD/DMRieXsqmJtt/0PeegXKaDSitGt4CxLucNzwEzGbgR2
         xg2w==
X-Forwarded-Encrypted: i=1; AL+hErGFtwvjV73OyhhzSA7wpCe3k/D1iRsMDX84oGaXGYFtJCRFUs2wt9LlbcRymlxKbyII7/UKf3UQR5gz4nk=@vger.kernel.org
X-Gm-Message-State: APuU4Z//fzYysypDotYR1044ZpWrWmTLwoePgXQBG5NC8m68WrJDoxRp
	Vmft38nnWAkO1ZziAyCqpKyjBKyD4r1nvuZA6w4XmUCIQcBtD6nDk4KEVQNutNdUAh7zYQHUYvX
	BNPxVbWshZn/PILER8kqJT3SY7GSaIm4iYUmHeVFKUEyinDa4W6jWk7gQ3q6/hSSRLcA=
X-Gm-Gg: AZFdTZdvAiJMyYUaFOTTb1us21nOqj0+I8gR316fUHoFZYVKMfpyU4KPqDQPg3vHPem
	UkGjoUiHI7F+vFV7dDX79oJhlerODr0cSy0qTIaAraBHYCU+s9HbsBlrMx2nmwWxAc3Pi1KQoeo
	ZhXCY8zZOY/dVf3zc/tpmTEPPRys0W1/yL2VtrywcU0tAcoytNj/Zm50POWs47JoX00E9v57m+X
	ds4D8146uu8BH8nph8wab+frWyNGBh4PM9ydUqnNo+XBkj9Ey3ywdF2XjL7d+rEshSSzaq4I6F3
	1vgz+0vf24nv2aF19bIn/d98cQyljwe1t6D6VAEfNxasElKdIOBtUVIjBCehKt7SmD7SuMoemWD
	bAeWtXER8UZZ+C9ZGKvgrd4YnIKNwCdcz3EIwPaNoFAa4Hue8C+IcA2irItMPYzHguArzRVM17j
	LamVoVWEoEZvlZAyCijgTSeQYbeuV/O17Vr5QvRr0mPw==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771816076d6.5.1796205783974;
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771815396d6.5.1796205783496;
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:03:03 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:55 +0800
Subject: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add DT
 overlay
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=3621;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=jn9zmweJaJ3sH9YSksxNfftROEVXbMTUE0cBudJiE4Y=;
 b=IbfVUiROCU6OGIfPs2iDUOv2dwahH2tYcSIMQGWMy7AnNHT+gPDQWpC1bIi9cJEEtzZf0xBRg
 endkHhOxTGrBPx7MTLZLjjPjBhHk29U+L+jIXXBMcYeDkzbZaE3u0ZW
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: uChBe-ptP7jglYXH6zWGwuwQhdtEKkl6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX7Zis/pLogBbn
 Ku1zbFTV+KCHMumeDTkyzp0TC1P5euQOhAEgSN+u2JplRZ01UONjvwxqPMAWZbGxNIFhp0zGjRE
 tRO6oqhGEoX+rNUTZ5Ak/c6Gu7fBGPU=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fecd8 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=QD1j_kazhySykC6hTlIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: uChBe-ptP7jglYXH6zWGwuwQhdtEKkl6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3Vor22alTMjt
 cbhPjRE2j3azuK4k26BhFZcDKePyMeUh5S4w7WeXQwfVAXCHDhqw2I0OFUlCK64GkfBCMALJLSr
 36jJvZhdfigHE08rBKSEWG66guT3Yk/Ni3x8lGRZ4c8GsKzuMnApIlfiqZbjhqZPCabrN59b4p7
 VzaZEMs4b2O+L2BYNg68FM22e2TJvtX3Oh7AVNMyOvPFm4enbrVEHP9sMIE5Su17D8fggwrC/h/
 qGmoZnNX69JiWbvk+i7Ek36OEOEVy/o+q/JfNPXn0dVihM7E8PmeNE60eh72WUu8iB5WpQzrDXx
 dajDPH7MpIZBtnoL8AjzXXtXENnFg2UtjeBudIPD7/vLXkeNCENaT6ZDhfR1+naHGCNE7iIJGJ6
 ZCNSIcz3TV+eML+9DrJ9llwAEJVZE9s0zSsCnS9mf9XlZTqrrpPWn4CzI9WwoAUIw+shrjQDZud
 JX1fBWYf93ce7rZfoLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
The overlay enables CAMSS, CSIPHY0 and CCI0.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
+eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
+eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy0_in_port {
+	camss_csiphy0_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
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
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		dovdd-supply = <&vreg_l7b>;
+
+		port {
+			imx577_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <600000000>;
+				remote-endpoint = <&csiphy0_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy0 {
+	vdda-0p9-supply = <&vreg_l2b>;
+	vdda-1p2-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&csiphy0_in_port {
+	csiphy0_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&imx577_out_ep>;
+	};
+};
+
+&csiphy0_out_port {
+	csiphy0_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy0_in_ep>;
+	};
+};
+
+&tlmm {
+	cam0_reset_default: cam0-reset-default-state {
+		pins = "gpio8";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.34.1

