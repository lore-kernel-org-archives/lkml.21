Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502166;
	b=ctfzHrrFURisN4myCx1kpowo/BDyIvKqa/OZ/4WAxfLYzl71qKWJm6nUGTZox10o5yQR
	 Lvvamjiw+riMilF8wnnOe3/74Aeid5kWyJydMiCmSYgUb+/+WpkRaaBnvPW8kUoKHUz/u
	 PdDQShYnO+5KKjJYQo2hzCVQi2i+osua46Cv0LlEslDtKrjXcVhxuUuOnpOGnQ4INNH8m
	 EQccX+llf4RIaes+F3Q4ei7E+Zsa1P7CUyMMlozKMyrgLUASgiXeu0qfrYRkFhjImz+QU
	 N0KzNfyxaomq1fss00Rcn5e2EXt+wjotov2rZVyOKhX67hp88ZYVI4FaEiSgMZvHiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
	b=wmd12p8EYEQG0J8xSO8KtdPhpu2RE8059hs9Y3EuapPWLB9PxEZUyMvbowL7kMhVSR6f
	 WdSer3lw6ew+znzoUgMlqskdWCV+bFP7COPwrsGYFFVVijF7IQB2N2d5RfvSrmxzxi9Cj
	 lKLD0opSoIv5QnSxXnr88aY/ub8Rxec6ZpL6KygAdT6tvG/ReArzlI86qDAVDHRUvi1/d
	 dC6zZ3P0yfspJLtn5jnP4AnaFjYELfYDfdcERpocSf6Qnj1STOFgyhn0oF8UCrXUAY1yw
	 o3q/iITaGDKXafLarMHpapNyC+6FXv1LLfOl+zxXVshFicCrVDBkpgTO6kCkW1rPgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mu3BHdkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZUebtJ0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885FC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mu3BHdkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XZUebtJ0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bhnQ2773847
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=; b=mu3BHdkgaeO6sxWY
	AhS4qQiDJwapY1FDWijN5ok7h14KrNQtNB2RlY7Cm3p/NTRpXth8iPeTMAXx0X9O
	TA6av59XfBCPVx/AaWaaZRCG4SY6es+y2JeFp/XZb7gPdYYwEeg++Nn5ZbIdXyS4
	WbG0th7jbS5MsqzZ7iTVisxBzxH2duSfGm6eL0a1hZLpKjILvG6fcvtAhw1fFotV
	sJg/hASgWOIND4a3n5aQV83k+RkBMN8dx1aGXfoVFXBIYKKLNLFfgFzRRPnEs1yS
	MxJpDVDzCd84JD6PVEHYKKRqv7iA5xDFRW63GaeSEsfrzTEkp3r3nX+e+md1iPxM
	ZUM4Kg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygpeu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso94508985a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502165; x=1798106965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=XZUebtJ0jlRJkSj/5iqfq//Ie8aNmn5+brZzvoG2mx7Zlp43CHENdU6nZ7UoVEWxpd
         UitpXVWx7YL9QEKm9BUc35U36TYXZTsMGkci+QA+QvUGPqpxvWbNU2NwrQbyOSQ9oT/T
         fvt2Z45gNZzEsT4R7MtYC2+HzebppuRhLRVoYE/yhQKD7GzMeGRYRmu5UYyWS5J70r7A
         ZXur3yCvs01xKczEmMHP1AZyMsadnBEbN5i9VRn6/iS1C8Rj5y2aa7VTcksqaP8UIxA9
         G/5C8ktNPHmLz+4MZFnFKFtmyu750iIu4wcAv54MGEWVdKkX/SPcK97xLrHBaMKqayZA
         ZxPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502165; x=1798106965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP6+9As3KF7H0/ZTyyJvvgDUg+UxVgjQXQgXEgOXukM=;
        b=h/iotDvisxmmEIe6F/7mwVwbcS9uSTFSr6zgRb0m3iYerUrlizMfhSXjFChQBTUBjE
         qTJTr2dXHkNnM25PCmtqsdTCTqKaGMPeyFw1XGkc5ZByqYPzeSYcDshMrzVfUy/gzO4V
         e1B9PqjodxlXXLVvL0xWP4sFx8FP1WwWBIX9XtGYaxsZafQ542Ww/txYM/qrW+vIxzaR
         dMwh5PH2t+6s7+gkSlx3mkjioP7aLY1Ru3KZQdsY+eDCx8/Pm7ipwVY+/BuXYs7vZUKL
         474EV6pUTSBJOb3fAgjgYSOsUJkzlEwEhOegdT5BEwhpKxOoAa+EzQz7hfQLSxg87+fI
         XhcA==
X-Forwarded-Encrypted: i=1; AL+hErE4HKzFTuH4TtjY46x6mgXqRANC2GzMD1ZN0J0AvhXFSqwJL3OboqXmMmgrhzqkrYfJ0tss72sv55UsCYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXLjQ9OvbVzvqghC/Sv6XTR8ebjHA4sC7kka1kY6ii8/YFREbn
	rDVK2Hh0iRVGcqYXmYdc1Xaj//ONIwqwBM9QAaeXT7L8ACtka2fyyWxnn8/7CM8SxflDl4j9fJE
	jBYisVplRszypw9EIDdp9+nNnqw9IVJiy4XgyIchDEAtCZMQdAaTH1sD83egHZuwukZU=
X-Gm-Gg: AZFdTZeWxPy9STskGz/WgrzU7qMrERLKDwZ19ey1vz4UaGLjOjK9s+eYLq+eor7G+Bp
	n6qOO/kRwgEVgnAfeGWwqDGnJE5dfYq0jcuHRpUle3FnOa5t+pz1+PDQospUFL0aKtwZqmcq5b4
	/Njyz71flpr3bSarVKwcBEG0YDuijFhnAI6vJrhJp1ytnOfaUKF26Oc9DB+PTlTejEvAFWNyD94
	dtvOSX4ZNxUWImy/5nOJYcjJ1Si4AyrgoqbL1VPJrC6r70sXUu0ERjjgSiEhc0kA4fxWhH0Y3FQ
	l9GYddSzY6qzUXFSr4vBdokiWozSwhuv4n7JohGsla3G0ZSzVL+kvBHu0xNDvYQHrelKejRxY7A
	bEwU3gCDEv9mfZJEGxALUYiayHPSC794ODdPhZZrGdbBBce1aaMk+yn3s6LYlTARgioPB7jie6g
	Xldi7srq2yKMj5yw7qilGzUayCq/4h6TmIlngaPb0sd8MRBgKx7rGIB2zulwZJrCQobQBSOztt
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id af79cd13be357-94f0e97920amr192242485a.11.1797502164805;
        Thu, 17 Dec 2026 02:09:24 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:b159:dd37 with SMTP id af79cd13be357-94f0e97920amr192236885a.11.1797502164159;
        Thu, 17 Dec 2026 02:09:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:03 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm8150-hdk: add display card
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
Message-Id: <20261217-sm8150-display-card-v3-7-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3993;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=muyrWJ44XGp7lNJ8sCDHllkxvGFgAU5l8SziSTODqKE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TEKAnFNo5IIOnqxrp2+xCBWPIx5iZS33LzO
 hk4GN1FE+GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0xAAKCRCLPIo+Aiko
 1RJvB/46l7j/nBh7Y3VioOb2nWhyCCW6PDBOdcg41Ob8RUCZ4DZVdk4EbhcoGtrtxEopW4Z9jND
 Di9MYNCG+WcuU9t5x2GgWqY9LCIcs66uAjFfvv1T8IfOf3ZzE+yCLUwMVrBEl2o3IQinJ/niUFK
 ni/SN/ZQgw/JMMIvs9v4Nz1ja822Eu76OdAaeNAMip1sUikjgtw4axatlXIxFqwPnL1VVdx49wu
 B3hCGwD4hPHO4YLoZow2i9YWZ7hooAqpOLgkpyhxhMVOd8xHFnQR41T3vU7Cpyztj+SmHOT3zLD
 jLxReloVhvMNKKr5fKmB3KXakPwkn6L7H8m0kUscbOmPzMik
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b4d5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=k5xu95HCNwnmwRhsQXIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7UFVM/8Pke1Y
 k8G6tDik8NQ2rxjioHPUNA69wSfDhOuwnY4vhrA0/IRSO9Z4wBHYUqOLoZRhriBnA9EqtB3gaav
 Hf9wmEzqIWjRp9KpqrfRy+71zJr6W0Q=
X-Proofpoint-ORIG-GUID: exjWcxwGQERqkRjPPN7FJ290A48MZ_WA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX/AYeZmra3NGI
 dAWfescyLckyuRHDD851SLfEdVCKD7NnFgsLGrmrSnw0dIfYOOb7wi0SUhSMgJtPbvzgC/3JTeO
 BrLp3m+2Vxbl4s6avO997lK563H6KKecuu2sPyuqKntfhG5exCHsi61DS/sa+ARR/JXtZ7q4fV3
 gb/oCspnEtHANJ2A7vcvM2IDyiEToLLpPljOtYzf4RlfjAV68rCN7wHSKmBMrkxBNP6rDdx/OVf
 6KWjpndCZe0pKpvGW1oF8QdX/kbLIv2uRxVEmfr84fwX9+n+iEeyehiW8wlF/Y689BBl1rrlnbw
 LdzrtpXRXdPF0ZOOr8auxHTQEzeTpYmGSq9sENRlE8j8GjCecEJV1sd3x+/MzZ9zyPO4HtIM4Fx
 J0A8xtq3S2SKgOi9jV6LptSUciqOONIruRYUlLshW3hthkNpjHUIfwNSynmXIcF1EMq2ug1QiJj
 1OCWGGxN/YbMDyynGhA==
X-Proofpoint-GUID: exjWcxwGQERqkRjPPN7FJ290A48MZ_WA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The SM8150 HDK can be fitted with a display card carrying a Truly
NT36850 WQHD dual-DSI panel. It uses the PM8150L WLED for the backlight
and LCDB for the bias rails, and it is mutually exclusive with the
on-board LT9611 HDMI bridge.

Only two of the three WLED strings are connected on the card: the
backlight stays dark and the boost runs into the overvoltage limit if
only the third string is driven.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..c7cd71b526dc 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -465,6 +465,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
+
+sm8150-hdk-display-card-dtbs	:= sm8150-hdk.dtb sm8150-hdk-display-card.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk-display-card.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-sony-xperia-kumano-bahamut.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
new file mode 100644
index 000000000000..bd57459f9c86
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Display Card kit overlay.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/dts-v1/;
+/plugin/;
+
+/* Disable HDMI bridge related nodes (mutually exclusive with the display card) */
+&lt9611_codec {
+	status = "disabled";
+};
+
+&mdss_dsi0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	panel@0 {
+		compatible = "truly,wqhd60-nt36850";
+		reg = <0>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		vddio-supply = <&vreg_l14a_1p8>;
+		avdd-supply = <&pm8150l_lcdb_ldo>;
+		avee-supply = <&pm8150l_lcdb_ncp>;
+
+		backlight = <&pm8150l_wled>;
+
+		pinctrl-0 = <&disp0_reset_n_active>, <&mdp_vsync>;
+		pinctrl-1 = <&disp0_reset_n_suspend>, <&mdp_vsync>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel0_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel1_in: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&panel0_in>;
+};
+
+&mdss_dsi1_out {
+	remote-endpoint = <&panel1_in>;
+};
+
+&pm8150l_lcdb {
+	status = "okay";
+};
+
+&pm8150l_lcdb_ldo {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_lcdb_ncp {
+	regulator-min-microvolt = <5500000>;
+	regulator-max-microvolt = <5500000>;
+};
+
+&pm8150l_wled {
+	qcom,num-strings = <2>;
+
+	status = "okay";
+};
+
+&tlmm {
+	disp0_reset_n_active: disp0-reset-n-active-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	disp0_reset_n_suspend: disp0-reset-n-suspend-state {
+		pins = "gpio6";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	mdp_vsync: mdp-vsync-state {
+		pins = "gpio8";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};

-- 
2.47.3

