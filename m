Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343175;
	b=jiZsc/MCi5IdR7ehFO0DHWMkfTcyElhELGnwgzfhOiZhFdeMJdv5nLnVQJzC0BDo29GO
	 7WNLCoAEQsBjSAuTy3YBetfhZFwrIVp59wQU+4tg0E1gcQO09bn4wG17d+RrDF2Amsz+R
	 Zfj4lWbl6WeQYuHFWZ/FwQLotUTsHUBGHbVCxLZ2jNUp3ETL/sx1UsL6d8LD8fiNtGIZu
	 Z4UUDdliaVyDZMp+wC88SJ1FmFl6vexv+EgWPxz4iA/DY3k8QC+rWQwnf21DIrqOxTlHu
	 zkWVZ6m4TWBQC5Qeo1IPXfChMKcIuzZaNhTmlc0INR1+CR29V6i9R9S30wRKlsJaHGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=QFO+3IfFl0WaJwuFyRF8HvBYi8P286VMTX3S/Qxm4VhZluouRCGTPGOvX11fhOCkVYSC
	 5TOOwYdN45plHVMvgOyXXXIOy7PsN4bICm72Ub7ZfQn0Xvz9Lb+qi4V8pacVbghi4fj7F
	 vHVuRHQ1GCxG9XNc7dYXKC5n8J86DEG7DGdZZQQIwHWpysSK/He8zykO/MmDlgksfs2rd
	 Lgr8cxf9Fdq6OYf46FA52OaLgpjdqHb50hbEaeQ7h3dmiDnKStkjowZolD8rvrgLt7Eqq
	 NxceOOsVyn5bb0qt8zAsxDz4cRgCtpUHSUagaL8eTMuRDZlnFkuYaOYrgGuxn9V0Bkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dgDI/6Yi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvCoXCv7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A7F606A693
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A7F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgDI/6Yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvCoXCv7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Vkl351414
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=dgDI/6Yip5UXHVtd
	yjp/0RaqpmlANrvrVcOFUiIxrTdv/AcdZd9wrcRUCXsMtgn6JqAyh61orvh/kURj
	nYC7XJJ2OcRH9xVsgvejSH1iV+rMV837MtBp13yLhkNVmP6IDlbh2BXlStrH9dIu
	6htEjDb1C8C14iO3sj5nCOBSUDgbpK42fmotOuySJJMbp74PLirYHa4ahsIX37lt
	LdMluJkvBqmPuEbAiuJ851bDQ9G71m+W0ekPWqhHIVTGhUV7AvhjRiJKv8YEabUS
	NHMdB0TijyGtyr06+YGCnhhAySA5Q3lZsGBsXHRhP1mGEJDIczw2zDCksrr6HJSJ
	VCE+eg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gupp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so821371a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343174; x=1797947974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=hvCoXCv7Y64dGwC+6We0V5HclRr6uy+Z76hZ77kMPBAULf5IUPWrvFu2iySjyiSWmx
         ezIaBQy/phL0xTGMLUS9HoJ8biY7Z4nKpu9Lcv3SJlaEUo+KDr1PjbA0F+ybC75B15pC
         /OpNq3zOJL04XF1lXbdZtdBka5iMPDng+CtNKbRBP5EZmIvBbAAqIJ7L06V5AT7KdFSn
         ojtkAM6aOWSO6C72jp6bJn/qpuMoipmPtOFh931S/JDh0FNbaA4zB3q13ap8JUYL7Ik6
         1m0iAyNpoYxJ9mNESdGfuMvLhc6s5lxJSU4BfkaUBftd9KqDA+yOEQiloBFv69uZkRqJ
         FHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343174; x=1797947974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=FqpWUsux3mAjPOgvRakN7zgOHPlmiSdG9Biw0rv82V2LV0Wp/RyAEhTs1HxB3nM8tV
         Tn0kMryOFlc2+bYEYIixX9vJgk6EkCu+dIpin4ab6KuQSzYU/S0RvtUOtlA1zGB2pYBK
         dBzkQQy0seOqGUt30uh3rVCMVGDI+tr1B/qrg+qeSpNDr1FkhFRxPvStqRAHdFTkbNDn
         F5qxOVfyqNJBZP1O45nijfExasfW41DU2VsCp56WDD8DNeSX3kbbXDJ8Epbh+UepYAKM
         FuRpr9bRykwDjSHIRNzUFgXt+LEAIcrL1p8APIhTohgVYmeE1t+bqi2PDQstE+qw9f22
         6GLw==
X-Forwarded-Encrypted: i=1; AL+hErHfU4oSAbpKknCOTOkUbqO/eTGFGfQzWtPqxltdBCLL4wu0AIJWRLVsQ6k5ZZVt248sf5t31h4+vMhrUdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF89+LYw+ULw6s1ATXVwSey0Litc8mwiwhqZWkAFnWItNUoHCqL
	u8aHa+Lj9g7xPzFUB6EfG4MVf+y9mVIUp2YTI4oNkBNRotEcTRR32GJyYfGNd06aS3ucbJGJNLL
	4S7kVk8nmamV16Zrnv+/8Dcrmr/8RHmWHuU7cN70P0fh3pwgSOwCmCx6+TpWS2mTo7GY=
X-Gm-Gg: AZFdTZferzZC03S3l11l6cxnWGd074AizxXLlQhFUmAlDIrz8sZj4lBww6d7PKnXf3g
	JoOhJvdp+kgCuZ2mlaoQQQXCwUqXR4ylZUadDygrvBrl6seOj1RxfA1X0pX0LKdSo6aeoTKdtef
	k+mIlCVDs8upcnbspoUpAjoEr8Sg7IH2VOP60m9H4OJ2Wv4GheJV2BAN88VfAGtXanK64tmxsDJ
	opc8Y5ZPnnNKLGb4BVk59HCZPP2wF+CquqNzh0ve+jhFY1aO1l4ez+JjR+4RjMELwcmUBxCe36M
	osksZObv/7N9ANdKYJjBrzapI3EE0OkvFcfqFYh3c7RfL6eRh1PgA86/AICq5FURgMr6tgnIF7k
	zs2B1rNBZg9hUTi+GjxBrupcixeXB+W/zYlmrF2r31S8jupoDGQoAPbnyFxJ/m8hEydhqFQI3+H
	8ZSGJK8OCK57P8
X-Received: by 2002:a17:90b:5788:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ea012c01mr8513498a91.57.1797343173873;
        Tue, 15 Dec 2026 05:59:33 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ea012c01mr8513461a91.57.1797343173271;
        Tue, 15 Dec 2026 05:59:33 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:32 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:46 +0530
Subject: [PATCH v7 5/7] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261215-pm8010_i2c_support-v7-5-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=/bnTQwXBq5cABE3S1itSfw7LxytnnpeleADXDrjTJssszR/FHbuKsh/vC9f1IFiwWIrk5c/N9
 BceuqBCcYbiCK+7Thu7W4CtaJIxGjVsf9d4norkOD3vqGZJLcb21U9K
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3T1tWFeZw6tG
 ZATGnCkHtHCcE5gv7RFAI6LF831kGn7plU5QeAngnJNaBZH/aez+xpybGDxp7StzG3XiFBW4ouL
 A1d6GSuTYacB8XMM7SY4ShIpJahfAn0=
X-Proofpoint-ORIG-GUID: YXvvLVBZw6cEYaEXTcCVAAypS7EyGhrk
X-Proofpoint-GUID: YXvvLVBZw6cEYaEXTcCVAAypS7EyGhrk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXyTLK3Z6GLGt6
 T65OAsVTBZF1qhqJBeEK7Wd7+Kq3JZIMpguZfiNH+SMRqYDiFST2D8IbE/E+dflEb+rNnF6Vr/O
 OU05UOciF8yYRRsxld7/2K4/7C29YN4RcDqUURNLTbBHmGeWkFz4brfdY4vdpMVb781FP4Ebzo1
 j3Xt/ohI4MTEHzIRNG2TopSeihCyYw6YTIPkcuozdrc5wWc+jgoCgmQW05d7QoyFoUjYBvjQec4
 4wTgxER7b4JsBHFm9LioPZEfKa7PHB55DV6RHdfa/8Jz6xwTmF4ptGjjuBMJsYWmIjlzpkR0ZAv
 sQjw6FDns6MPlJpVQLahKo6y1UdGeO9erSJ9T7Qdlj3RJrd3nL8IvX9LAOlcXrTQUPNoSyd72Gv
 rxmMG6ODdYX/y5QYqXTYABqr1l7qs8R00oG0OyoqeJctkL1rGrqXELTZOt2xIqM9T7oJZFA907o
 Q7GVyDnRseT+jDPHCjw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2147c6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008. The device is
generally designed to serve the exact same function - power camera
sensors and the associated supporting hardware.

PM8010 supports both I2C and SPMI communications. The latter case is
already handled, since it reuses the same peripherals as other PMICs.
The I2C front-end is more less the same to the one of PM8008.

Plumb in the necessary changes to support it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 76 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..e127b6fce849 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -34,6 +34,11 @@ enum {
 	PM8008_NUM_PERIPHS,
 };
 
+enum pm8008_chip_type {
+	TYPE_PM8008 = 1,
+	TYPE_PM8010,
+};
+
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
 
@@ -47,6 +52,9 @@ enum {
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
 
+#define PM8010_IRQ_MISC_MBG_FAULT	0
+#define PM8010_IRQ_MISC_LDO_OCP		4
+
 enum {
 	SET_TYPE_INDEX,
 	POLARITY_HI_INDEX,
@@ -78,6 +86,12 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
+static const struct regmap_irq pm8010_irqs[] = {
+	_IRQ(PM8010_IRQ_MISC_MBG_FAULT, PM8008_MISC, BIT(0), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8010_IRQ_MISC_LDO_OCP, PM8008_MISC, BIT(4), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8008_IRQ_TEMP_ALARM, PM8008_TEMP_ALARM, BIT(0), IRQ_TYPE_SENSE_MASK),
+};
+
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
@@ -146,6 +160,25 @@ static const struct regmap_irq_chip pm8008_irq_chip = {
 	.get_irq_reg		= pm8008_get_irq_reg,
 };
 
+static const struct regmap_irq_chip pm8010_irq_chip = {
+	.name			= "pm8010",
+	.main_status		= I2C_INTR_STATUS_BASE,
+	.num_main_regs		= 1,
+	.irqs			= pm8010_irqs,
+	.num_irqs		= ARRAY_SIZE(pm8010_irqs),
+	.num_regs		= PM8008_NUM_PERIPHS,
+	.status_base		= INT_LATCHED_STS_OFFSET,
+	.mask_base		= INT_EN_CLR_OFFSET,
+	.unmask_base		= INT_EN_SET_OFFSET,
+	.mask_unmask_non_inverted = true,
+	.ack_base		= INT_LATCHED_CLR_OFFSET,
+	.config_base		= pm8008_config_regs,
+	.num_config_bases	= ARRAY_SIZE(pm8008_config_regs),
+	.num_config_regs	= PM8008_NUM_PERIPHS,
+	.set_type_config	= pm8008_set_type_config,
+	.get_irq_reg		= pm8008_get_irq_reg,
+};
+
 static const struct regmap_config qcom_mfd_regmap_cfg = {
 	.name		= "primary",
 	.reg_bits	= 16,
@@ -170,6 +203,11 @@ static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8010_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -180,14 +218,43 @@ static void devm_irq_domain_fwnode_release(void *data)
 static int pm8008_probe(struct i2c_client *client)
 {
 	struct regmap_irq_chip_data *irq_data;
+	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
+	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
 	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
+	unsigned long pmic_type;
+	const void *match_data;
+	int num_mfd_cells;
 	char *name;
 	int ret;
 
+	match_data = of_device_get_match_data(dev);
+	if (!match_data) {
+		dev_err(dev, "Failed to get driver match data\n");
+		return -EINVAL;
+	}
+
+	pmic_type = (unsigned long)match_data;
+
+	switch (pmic_type) {
+	case TYPE_PM8008:
+		irq_chip_desc = &pm8008_irq_chip;
+		mfd_cells = pm8008_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8008_cells);
+		break;
+	case TYPE_PM8010:
+		irq_chip_desc = &pm8010_irq_chip;
+		mfd_cells = pm8010_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8010_cells);
+		break;
+	default:
+		dev_err(dev, "Unknown device type: %lu\n", pmic_type);
+		return -EINVAL;
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -233,19 +300,20 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 
 	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, &pm8008_irq_chip, &irq_data);
+				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
 	if (ret) {
 		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
 		return ret;
 	}
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
-				ARRAY_SIZE(pm8008_cells), NULL, 0,
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,
+				num_mfd_cells, NULL, 0,
 				regmap_irq_get_domain(irq_data));
 }
 
 static const struct of_device_id pm8008_match[] = {
-	{ .compatible = "qcom,pm8008" },
+	{ .compatible = "qcom,pm8008", .data = (void *)TYPE_PM8008 },
+	{ .compatible = "qcom,pm8010-i2c", .data = (void *)TYPE_PM8010 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pm8008_match);

-- 
2.43.0

