Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502160;
	b=ALXuyiyzOeIczVGcEugVkK6C59PQEyHhLrgNxeicW4WiGDVry6iV/xyP1Zv2bDHOCH/4
	 28idFIdvuiv5XWm19VuKXniIoBGG8uB/rZhhMoIJyum3woBxz+fQl8MyPCOHFCLP/cFw6
	 /jcMvj1Xlq87p7u15LUZzweNfAVMjYBlL0AGneDMXQ4KeES/Up9dCMMy2uyz8TnNwdfC2
	 TiHrG3C8TpzYjgB/EhhKjspvTiK0RBhnBRB0XBQDPkXiYrIF0a7fcoST93BamXuKhDa22
	 OpY9Gte90RZ1uM9z28+/+sD6gV4mhleXFxnIQU/Cd8IDuINhUIO8Ue0Nn+XgI8APbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=JM3/PS8HhM3r5I9iy2Vybj9FGaQzgpg9gJJmuLvClrQgqbKGcaSCrj533c1zrjVRE1jM
	 kGC7bDJbbv6GrzppRY1WToJLNP+cDkxMd34orGgFhJj2pDKvZvyEjlRxcElxOphDgsLfw
	 hBi/9e7GN44fjQ3PTBTCEmeQOunJT7r0ZxWp/tgMvNS3D93ryUZ3TPoyUsyTuzdAB/8J1
	 CTmljXRww+l3NATaTftxoJs58rXaDUVHasdTJw+LzeFTJyMGMhXHb8GXDx6jECaOD+izY
	 0liYGke2Vs86iyP9gWxzSVJKXdu3Se258QK9d8Y00zu1jjmW1lzD+xK75/jU1we94Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9650C606A684
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9650C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6L0XuUa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blBI1859706
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
	UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
	uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
	JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
	x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
	8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
	O1KnSg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso88026385a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=H6L0XuUaGTIX8WgbfUAvFaVZXE9TQn4yQsXFzsABbY78WpEJzpKXJbfpC8XzcbRWvt
         Dojpr7xpaYXFChjui83QjB3MXllsfJTVwvIWmcojVnlGa2vLyXe6MvzAqkv/nAdFlxul
         K4r/V7LJXz0DjmJP9KH6J95aO3qDgLK6E/YzQK5T0djxq3G/YYx4ktqJvNFZWs1WvOqx
         k80KYyrmW7VrKl69jkZ6dT4rGibfKm7QpB5hcvv/KZmsyRC53fhWMOKSw5Q04Rt3NSvt
         y6X80HEtVF6zgUv6RvmvH49hLnlKBlA1r4fYpAVdR77cNgkQ4RRqbz0UsdkAE0KaqQ5d
         vRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502158; x=1798106958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=ZVpZyAFWi9SGgASh3U4omrslpGoHyk54ucsxSP34vxZ5exhkVkjEaXMtxaydh2XeqW
         ZHRFBShm06M2cs4tzvjOPPqofX5Z0I6Ml3CRKG6a437zqvKg7Scp//hntX8nrxV9vr8y
         3VRlj680po4SBwVLh1/DxKotxwGr+TRj7BV5jexE/tscZid4O+ZIgge1Yz5PnceIU6s9
         r/R2Hxa5ZAphgjruuxewhFW89XglYVdaQiMRk3U/IysX7r/ylFcTgEO9ctCWNDPuC5AD
         NuNegt4jelv1jTJ3NhAV+fkQL55xZ7lSxU/9jjMpkre+oikFQxR7/sySuL/FfjY+vFnm
         u2Rw==
X-Forwarded-Encrypted: i=1; AL+hErGo7hvqm76QD9BEftyaYySb3l0Mqi3JOpST5pVvF+FDEjfYfW1NPSdzBGVUxJVZ4KPJmjtw1CqsEtFHI0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGOnsaiW8LbhK0nL8arJw8Kw4QUo3reLMxpNhWPRlXGe3+rlBQ
	XVwLhcuAhk30FrMnbkNTkW8YF5qei1ScpfTi0PHzomZL7WtXcM0Xqo0AKQQCHPdJyrgC/H2GGtP
	Uaz8C7xNIYP6oJVx8H8BqED/bBQA8JrNn3PUhi2HXjhzpxrx4pQAnFk0LVvtV/SL9uu4=
X-Gm-Gg: AZFdTZcIhE7g0xey2ZlddG/BjoTLzo6FjaBEaoIXoc+YDD2DKpdKVjNxah5nXkQG7ph
	h6PoeLsbYzFyAukOi4V20OeJavuLb5/ivb0jCNyPCNdg4SttoBp7d7tVrirSKeprOVyG60tzG7g
	HMk6hCAuoAIpSZHqyiLXtanERNtkjSg7VBSjItsO/usam4kgk/XNB0Yz6vNrGCRfJUIptxfCV2C
	JRgp2HwhniuJUbHcPuSECeTAH8K3A7A+DGM2ww2gI9jgArP8tIwGQAnlgPI2g5US1iypEzWMrAV
	FoZH52+rA2xzf4fFOSqcK5eK8sdn/TOCwo4/o2MXGcYb1IfdiIHh3BcWNrH1rdriYMEcnxNja55
	wwktjKcl6L0OMTz5Qn+wyvXkjyYd20xbwyl7BOIyXNOFytxRH1xC2Zia1WlT43De7vJ7T9aGSWV
	XK0oOT699wdSjCROmsSqfy0v1oUmm4IqLt70Sk2Rq+5RhwEV8h0w49SvfX+OI5nBzVI+Wfkjup
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183620785a.71.1797502157891;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id af79cd13be357-94f12ba497fmr183616385a.71.1797502157263;
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1LEAQxPBv8xW
 QZx1sBndc5DF++hgVO7fXnCOKbZEx4uaZm/XKrVHPY1n9dusq345Y6fxM+zhZ5UQ3DuJLJTFsPC
 eNDrD97uFiXF5Z10qIhpj61fB//UUpg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX03yVtXgVdjFp
 dmXzRHRsxxEjy5Q/XqBeFoAZbAj/0hRwghsL79qtIguZqKDA3DdDYJuTVFiiVMg/vaQFFO723Ct
 wzaYQs5UGJf2DQrtXmlDMmt6zxXj1XzHumFr9HMBYeg87BwdbQeDR+Pnn0qlsJk7fK0H6Rk8f9S
 uzjbmFM/tQMY/m/+xCmxaoq9TOMUR4MU5Jxf8zgAyAeoiwk1GzpSVdo4N+cmHSKb3C2hsEiblNN
 RRqmV4ANzzs6Ci6BJUMo6FME7zIc91VdaoKJzz/180WbSRJpGfUmTqGvfsfZ6GE/pJ9qF5mTeSU
 gtfpWX6nSBcJmXFSs0u2MB7j6SZ5ke6xmin/IuJZv+9WIj5vZWRkX9QoIvfad05C/LgoUKCVS1o
 XYz6qPT90gdiluEmdRHILSCs9l0DiKDjtqAgbR+ah0sh/oNvmaG4g+C5cv5SJpfvDQ4nVGviwYo
 YzSn0hWkG1FhXAP5Rew==
X-Proofpoint-ORIG-GUID: UtAw3LBHVFIrdXxEHhJ7dPW12XqVpN1Y
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4ce cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: UtAw3LBHVFIrdXxEHhJ7dPW12XqVpN1Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

