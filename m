Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424005;
	b=amruSBgFSUBh7x4qAH0bnnFK2SvGTO6KIH2fXvXkNG1zYm3rtUcoC0DGZr9OnAMgh0nz
	 jFRqYtUKFD1tEFg02pl+xtZZZFpWvRc+wnsZf2hI7MEPciTG729VXMGMuJL/8SR3sO8BF
	 e7/IpGjWOc8zHimLDBjfYjzI64l9E6L6VQ4l9gb/1V/a2dDWDo9nNieNkDEIHmEAt8w3A
	 L6mXPCmodSG2z7+v128cxOE7A16yzMbWuXGA6WoL/ccOgOaLDxpKBKDDq0jtbE3vZzPYP
	 CAGV6Ly4k7zjMsOGwLLajROyv5aly7Ueqi65cjaNAezcpzpDUYOf3NbXyUHW72i41TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
	b=Ba/9+n6Qe3ES1y4ov94QA62khDwNmFz90ITcfisT/vq2I0kfsQtUO5cuk2qyog3WBDm/
	 aEz+Ryc1hZ8uIe7ZAbRulz4Ug2MbtAfF3j6dWWxHqQlQ1ICjaWTv/tKEL4BuljmDLg0XZ
	 zCvwvnFOUXg8DNlGVdw8AywBjAiO9aFX4uq7v8QzdkPCPAYv1ABsaGD3Yl+z2w5U4572e
	 0KA5dyo4DGkL/DutX4mZ3rIlR2OmF8Jt3sGbFGwYx5YR406wsovi+lJHoNu4RUcnrTjbi
	 gLHSlKvNFBEDL52tHsV2f5GlSQ4plM9JXSBSOz2t11B2EUnsNoHiEIfiLzvzwPUJtFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCF6606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavFL102031
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=; b=WF8q1RhpbbaRKRaP
	BbC+3+86W5dgydmuvP93//f77cXY/Q6EBDwD88cuqyrWm02RkDBQ0Cvy44D6XVhg
	saCzjKp2NtnI8Zo6OXohzxXSJH5FdiixUpydmSUKkViNtxWuGaum97ZFz6PVEiOy
	fcYRZuPavKskf+yIJYNwXg+TRp19nHxAYMey/hi1bg0CkTzaCYMDhwVAjI+PY+oZ
	dUEbie2DQCwdbZjXl2JQkHyh/ZiATS+hmujtDWAodYI2nbWb1vPjZSPaphSuYK9P
	fC/vsgUjBz2isPUbgEjBT9OPRyQdWl4QU1a1zmJMjg5DS94TbYPx/b2UuMOMrkza
	td5khg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrba2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1549006a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424003; x=1798028803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=ZSX3Ui+3sn0EkRIL1qmc71PkQSip/Nl240PkO+ETVUxY5j/y9ODYhyU+xXvJ/rG3G+
         1ifOGEEHQXWtv7oUi+CJvtHTYjkQw2WC+z+arsa9ZXt7q1g+W9zidnCJV12VtNFd3J17
         dg+oLiS0eg60WWoHMXtW9yrOkt4i8UVOk+fciWfNdR4uoW8j7yEDmalz/eVvnzy8pAzj
         trsmwrmvU/bKEHOAAveGhiA59AP4SzeMN+8TrGgbAXK7m4JUHHqaraF6vAM4cAKTeWob
         lqS2GfkFlo75X8cLc+OEfZtoVc9lIAa4L6e0c22vEdLWkBprgYvP9/hHlw68JijvR2wF
         ZQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424003; x=1798028803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=umGIj+8wX2laButzXBUzXZ/SwdoDz1rYeLqBPmqGTHQEiXaHyN7Nr9jFimaQR4Fxoq
         rZmsIDSqI+VfxthTh30a8SZdkjlcUAo4KGgcAXzGPFRrkgBW7dZypQ7qc94wX6wbgga5
         La9Mhmqm2d9pjWpZIwfmvkUv2A0qpqVsLAEMtl73QUfx7yMGQ5+yNuXOk01Kk0fDywFN
         YDvHDrOY4xqPyICT85gRCKKDluvVHGnlqAgGkgxTyQXIg5FLmv3V4f2yKyW7bpt68pQ6
         FLr/el0dWEVi9MJiDzuThP3oZodX7rYsyGcK9Vssg1mGobVFg8BFSOIhocqmm6jxPsHn
         6xrA==
X-Forwarded-Encrypted: i=1; AL+hErGxV6JP7uwIgNQ6PKFbIgWZCjjaZe64V2eISDoVgp3afyTt2S5W3/Z9VBiA95vRnFSuJNq36iOfWufaoMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uExJ8f83proTjr7ecyCF/9SHEHf5EZrYOukplNDzHy5uH22/KEQ
	FfO91duSjtzTEJxh88aMAJJXXRJtoLGA3AbJhhgnqfpvCi50iZNPROPzCM3A6uX/iFQI3iRMwYT
	1xVo/WWjTV8Q8c7HOwgwky9UWRK/xIuPcTvaqk5KLNJtoqWHWVfbLK5JbwjZm8+FFiEjeVeQcTe
	s=
X-Gm-Gg: AZFdTZf1CvJT8mq4NPkQe8TvEeEM9fpJ0J3eUVitA274KsIIwKkfyesPuDgjxrnjzLS
	WLMWPgViVS31ry8C3t5LBxGirO0k/c8hZ0A75vJWLep8ighsCLut5rWrh4kCR2Z+giipJJWC/pg
	TUAmJeRJdUK0aHDDRujcT+7llbvHwSueWEJDIB2Ehwr+mdi+UCU3uHmQZ1lJgVJo6oXMWViLeJI
	jWovE19sxJP3zls00w50rxUIbXxvi0Jm5vtq4IVC5gVYvXfVOuF5W6Okr22RNjLCMRvBGria5oh
	kfMxaBNu2qc/DnZToV88NAyeFO+27R5WOXjSJJv/bqr9RPt1QzE9O1qLcvcxGbrrVVLdsm4EA+n
	ufQJFvnBppjm2qUpUSm2FCR24iZ2GM12jLXkkOnzM5+ZBungOxCs3panq1SjBeY3uB5t617r4bt
	aZxQDa7fU+C0zu0VM=
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638845a91.14.1797424003331;
        Wed, 16 Dec 2026 04:26:43 -0800 (PST)
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638834a91.14.1797424002876;
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:44 +0530
Subject: [PATCH v3 09/10] arm64: dts: qcom: shikra: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-9-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b228384 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=gfsEk818mMD8xhq9cSEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: IV7BqlcU8J7YTAM5-3ghy40QEcdtiDMV
X-Proofpoint-ORIG-GUID: IV7BqlcU8J7YTAM5-3ghy40QEcdtiDMV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyAr9jIdbh+2v
 VarSShiy6K3O+tgIrTo9mAHykeQgKhMHY5v19SrnQj71Fi3e87GnQL/LrVWsGsW0IYW57Tc90Uh
 4yxo3GONWfejaLhpiq72ySFj7RVL9oqszVWJoMUfueTrhFpoKnnZTMtqfprxqsIFckWNvM200Cn
 GDQqA1Axy6aNxLMssg9KH4ZI/zQdwnbvtCBOoFKQye9f44pxOBWv0K5WA4LtRBJz/rr1z/6bQCy
 TlcdZ/G92j+0orodye4mayT1tELQT6AIr7mAOZHbrGM4ep0qLDW0xVY2TGVSq80EpYUxOg1Wbq0
 mpBjBAKviuSkYzvysf50FCM56aAu78bZA2VORExccFEhaXTMgaIXjiABL5Qmtves1BS8KO04JNV
 yRXnb/1q4l8VdJSYptVn2rSpczuJ0Snxh+womzGC9KZVbLXXs4J8DdZNOgIUvd8It7C2WWH5IRU
 scMAXIQ7WoTt4FPOazQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0BAMb4PmON5y
 i2DKooNb0oEItSn2VRL/l1xrDJgyue5+9nW+pwkcIF3C3LkLJv1jfQt2wlpAok/bj3H2OSJgGPP
 UJ0jaKJx7xqXG3JpSf+C1FPf5e787KQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Shikra
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..11c594ddb604 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2488,6 +2488,19 @@ compute-cb@6 {
 			};
 		};
 
+		ptp@4b00000 {
+			compatible = "qcom,shikra-tscss", "qcom,nord-tscss";
+			reg = <0x0 0x04b00000 0x0 0x2000>,
+			      <0x0 0x04b10000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_CNTR_CLK>;
+			assigned-clock-rates = <250000000>;
+		};
+
 		usb_2: usb@4c00000 {
 			compatible = "qcom,shikra-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x04c00000 0x0 0xfc100>;

-- 
2.34.1

