Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533437;
	b=5Pa1jquQwPLK+pA1e2tkJX8K9ez2aRX6ehVrGW1Kwf2+93TG/axz47Yr892s51vbUh20
	 lSwEVHSvd1h0dIX78iSKhscYanmlyVrorbdiuF/dzbPTS/bTQ5lyrilCikPjMcsr1ae/e
	 Cyd7HWx4EK2jWvdZc3pxI2iH16P/NhAolpFkhLKFlycCfqGQ+UQ59H/MIp4MJCIZnhmwc
	 jXp6W8T5o+QwjN9UsnRCtzmO+rSUfQILGnwBzmb8W75XtDOMJXK2Uq+hzuvxqwDpfOkv/
	 zbMXsd9RsZ3iFyk+vsHkRmw4PkjAUA2H5IDrgy3bohnhYUfZcPyIdKLiix8wUieqL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
	b=hQj4vg+FC2nkJrKn7kwQdirX05NcwFZ20wObzZisXzuvsVq2UuOqSS60GNiHXW6Tuh1J
	 qyNtSutnmE9mwrwif0MC25cXDIxwgThThe/J35Q8zaBv+WvlCFndbwJcMCvbeKaRskjVK
	 JxdxgaPieLOLydBLqYPuSo9xakJCAS2oSXS0ICt96lk33Iy9zhc1poAPdQYPiCxnBfczU
	 ApUIcJW95l5MLJU6HTCtUymcI5IfmJxGdi4n8UrH7zhiQZxu5B3oKp7FS7a1RUsLlJgNp
	 NEl9AqMmita8NSLshREYjDL9XbLm7JFj1srRwPgumYeeAK/DPlWVv1z4aqWAY+plo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A0B606C97A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A0B606C97A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHME2Y1264202
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=XZQ/pFlOoz4
	1H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=; b=HcgkGKtWNdasPH9eaVnZAEvvkjI
	aI50B1DJvkVFcRU6E/D193mQaNfvUmneFWJzRdaKeBbr0iZUHpWlcnx0ek+ViPSy
	FCYmmK8V7nmG01eGWijgCG/+WELcAYfwLhAx1y1hPtvfAK2zXbzOxk7OAGDN7oEM
	qyVX2HzWbAYTVkCzDtMqLvV3ksW8R8vIGiUVKNDSsw0DGUeTB+I3HgxIjT2FpYCE
	ksnUWAqI2NEpY8gXhwVJpplPMT4SdeBXYNiKBA3lttC9u8bI1MmgtwQdwFtRHV+S
	/ZHCG5kBrGlHZWw9cXzc0a72vZs46NwWYc6pPmVg9lgP8J0dteoyxImS05Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310ctr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f531930252so14181415ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533435; x=1798138235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=hg99nWFLX5gBq17kJt4YeWYwcMg792IFb+r2cGCNh7vNVosyfJoBNlKunFP5Z3mEAu
         nuT3hyfJQ/XbL6Rk+fvxXeVTK+DVW3hQ3UNWhLJlHmRpI/2t+nQ5S82TyYL22yZI2lcQ
         GcDj7bcP+UMGkcKZUaiM5V4g+9PKJfOVVDGnlKeudt/wIqaCIUrFXoA2mGug5MM5pRqa
         xjwXS47ZpojqvyuMXYfCL5VY6Ad986WG1Dh12lW6o7IlMKM93oYvCEGB6JzL3TGpJ52E
         vP7LDC7xvzTscACVJX4ltkzOgOFNt0/5i10/0P+pq9wuYbiWVc+OcMtPHLB36NBdyX31
         yeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533435; x=1798138235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=ZxLqySHiD9OxSgShf54Ax2fJWGSs0H4dZR2N7CMAJzwXeZKahVGmUz2etBUtzYiO/X
         ybLk+oITQagcNg9VUMYTDG4pL0PmTp8ned0SWcJNCzW9pgbuaR+db1VFlZ6jF4yp9LKM
         dPxv1nUqBzakVF18JCHcmY56mpiGbl28U6NBEcRFUuDxk2MzpBHXmGzBZF4uF3e4drSG
         UshD4PvmhCJCpBsLj4JDd8qzq0G7cA5AtjAfbpYgvkXuDyrVnvzvRFBQMTTet7g4hHja
         mH7GM90ibsxLbQ9PusswhsXKp5NhIQtIhUjkqbozaFcrqn40t9wxYVfOkf/9TLsdLBY7
         LVxw==
X-Forwarded-Encrypted: i=1; AL+hErFZRwz2wpksd+NM7tpcuXSMHlwNIJjYWnpH+91lPnfQBg7B1IfCuZAJcE3SOl+iIAd4Znn3h0W9EFdDeqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBYzTVHq6cl0PGdr2QWMY3EEteHILzrjfr5Qat95s0SADn7ZP3
	8ZTtrxDdteiwh2MlRvqBm57L2wAOjqXy4RDrDP6VrGRV2e/LaeQLX3l47zFfn7yk1P3mle88X2K
	i9sJua2mS36dUpczYmIdHVIPK6VDARrF8itXSa5XXIvyQny2YBVtCJl1iuGmL44JYYQI=
X-Gm-Gg: AZFdTZdJYX54l/hEIvCfIOXtIqDwH3IsuaHycBaKwgWRZYaaSU/5AjGEVo8h9h8IoGN
	EnEOYiJRUh1sEPEq5Jz5C2RazjANx+UqPjivn8o/35BHqUjUNRmyUZU1EWNF8BYfL+ZnZjvc2sd
	fiN6aBJ8Yq8CrSSlZYe4mbhbl/3fxDvuBZm2I9zeTlInDJuG+7acqLzO+Ew+HPSjPRPQw3fsO01
	R5hrFFiOzUeJMnSJ6t+s3hjfeAReL3QKWZaHkuBPNMboU78InIWt6+PV3cmSDu21WNlSfwXTMtn
	wYwkdALkGEb5RrvlQPI3n6hyBdt921D6/n8tdYkD/wo7huQmFGdNHeZtyibFyvMheYDQOjJj90G
	Jydo6MhMAvzfkaAAka5b3Jn3uMNsaQE7lNGbcB7Gb8poqTIehMkBnyWgWKW0MX0s7qe1iI9pv1j
	oPe2bLBK+/pD/z
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953835ad.18.1797533435134;
        Thu, 17 Dec 2026 10:50:35 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953595ad.18.1797533434665;
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:23 +0530
Message-ID: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX4gKEIzo41wcl
 zVU7TVcMEruWezckibsZtimGeeuoMbuPaI1Z2bAeQZWL1aO/16b9z2GGH93ersVcZEw5PACINug
 RaKBoT+blWk66spLXagCayZEuKw44bg=
X-Proofpoint-GUID: jdOUWmp6p-j8oNCA115n12o8-eEBEyMk
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242efc cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=XTR4Y7c5WuGyXsA2Id4A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+vlCNfG4WIhp
 W8iCP0akJ10t82AMMCWfiiYjJ+Zz4XW7DP8tItrpneL92CS8FRLUZBNix/suJWh3PcDOG9I5+xk
 gnqkTZ998apMo63j9mJwNhs1JsUBCaCmn6j6usmvB17mI2Ct/e5tn54VvjRIF/xpXN9lDigurQG
 niv/VuVbIN6p4leEACsVzwvohWe9OAJ+xadLiCorMk51N9lbNYAyRpftkwZs/tA5e7YDusrfUl4
 KAyg4lJx1PqRjp3/dvh5LpIR40bstdQMM6hiR0lyR5mgkmZROyTWEkbVKhzbdIrzN9edN+l9cqd
 3xMs3wP2QfceJ1hOwcPHluxYnrlAfob2a6pR0C34Hw5CcrqbKceTN4IB1SV+V7l0uyyQMn5M5Vm
 m5Mk8/pev+cwBNkTugj2LHQ+HwU6NzAXdgoQ5WmjMluQIJeT5koBPtc7ZJP9ivvYcv5t8ipe8S1
 6VfacGUWDiGP9uVCwjg==
X-Proofpoint-ORIG-GUID: jdOUWmp6p-j8oNCA115n12o8-eEBEyMk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..7f15774f05c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
 	};
 };
 
+&av1e {
+	firmware-name = "qcom/vpu/qcav1e8480.mbn";
+
+	status = "okay";
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
-- 
2.43.0

