Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363452;
	b=2SOitQ3Caa8GKJ3PWxPasfdUw7Zm2EEWkPX67wRjZZEYKDgd4N+wl57+eHHIznKwdzSC
	 Lc+dNTzgPK6rwcMpAWVFmZUhOJt8yF/ehv5QGma3nbwAQ13uedgrABYO361sZ+rDq7fo7
	 Wb41CCiu/fb7N1ftkucBVBEg433P4eUPFMRK1N/r7brIsDdnL9ToQ7cQZ/DsFDE7CrLWs
	 PY3PZTI25T+r0UU9Ij0PivTl5r3f6ImNcuDNWHzETIn2wuAOns/wFHumzos4coINtV7vJ
	 B8k+6THqBqjlkp+AVVHOT9N3SzN4vKLVo1JEkIjkjhcAnM+KnKBFAhB8ABz2GDKFUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+qZCltAcqejct8szYhfiVnTIvGI66yxeSULXoBe8sM=;
	b=0I+FKNWu2awIn59Rzrs8QpEOqm65NumnvtkIWQCBf55MGuqHRh899MXbD4ixudtbaTOY
	 FUy4w4MnNIHfznbicVJNz9hQ3IMowuRzecbjQ4fKAm/YN7Qkcsz9kUEZDEEGwGMimGcD2
	 hILqHMg/4EbFZupIU+gTA9U/5XoiMzLCf1QA5JNtfomHaeDKpHYHBfxWNwVKpuMRnAcnm
	 3cYkLd1pK+OoISE0y4B68gPhhbduXw0Pd8vCTC8jl+jvDK19OwO5zk4fAzfuRCA1e1r9V
	 vup3eyKtExRNs83KibUffKej8KkNEEDzGyGyh7Cj8vY+UL0MIbXnbBOAAAxI1w0b5Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPOnzqzl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9nOrlNK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7423A606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7423A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPOnzqzl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9nOrlNK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45LPeO2087419
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:50:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+qZCltAcqejct8szYhfiVnTIvGI66yxeSULXoBe8sM=; b=GPOnzqzlACKYUCTD
	iQ/hLVlovgZS9lhQ7XDyx8p6QFflrnClgOF/dNWL3lB/8p7fuISQjm3+JuOEKs2Q
	rjDFzxf0VhN94802GWEdg579zs/jJkhdDUtZFNVjJ9Scevl0I9uL8FL7Ulu3qBPO
	hrlFGn2CKXPC/160dYT/wuzFu8IiRK9dX2ntZ2PxxCVJ9qVj+rxmzNLU8dwit/1P
	MNxR2n7zz8THaX5btIZoJhkTD9js5/x8/bU3esi9/IBPPpZx76HImU/DbhvMpdRy
	Xv5pxA65HT8Cmx2a7AllRnNtxwihmt55YG1HvIer0Ru+QzIT2Yx3sVt5V1XhZZMW
	d6hiXg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qg43r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso561240a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363449; x=1796968249; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+qZCltAcqejct8szYhfiVnTIvGI66yxeSULXoBe8sM=;
        b=F9nOrlNKha8sugir/55K69ZR7zvrdYx/V3fD0wL97e+KfaDtoBFlSQKZO0F4js+7TT
         BTAvvpGQHZLg2R2sVFBw1gRVcshbHOyfc02ZLbABFaeZKz+HE2sYTlJmjNOvmx61Oylj
         Tv/kGbJzkpbi37LGnW5m/xUIhdPVlowO1fHMUjiT2gc/E16378oLW+v/NC/JB0T5aIbu
         gMAsPyVwwW7AKqHyOa4I0nnjwITmwvgKD+zBQfw63BCE/0akOsrNqpq/b69VT0JarTev
         uHHioFPf1OxVM8LP9TBWEvKcr9Oj5U7lFAVUj9XpfyixzBkAzXiYH3HJ8NHGYXZgyIkv
         FIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363449; x=1796968249;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+qZCltAcqejct8szYhfiVnTIvGI66yxeSULXoBe8sM=;
        b=Pbz3ZP7dlMisMuzyxuYfS1oM68Noag0zpWsgk/p+Kxt2gusovczPF+4VGydcxir02u
         m9QJl5vhMcSJXz3irZ4YVsC32aOOTHGR6fMonESKRpwjU2PxR1xvn704RB/Xj0msX24V
         Up9lRZNVBr0WMEINh0X4xzVEOsjdha7hfgvyY4+eIC9ccYDcm9oFi5VPm0vMsSOsPVmc
         LOvAUdgC9eSMQW/TNuUWOAaUq0voo7ucb8BYBA5YPW9WKLlTsfVZsKHqV6DVAoy4gqEO
         /N0RbRZ0ORxCkHgqZgtc0PHb0P3uU3n34R97s0+QUknfRCjY3cZuQP1MPB9CE47FUXXv
         rfiQ==
X-Forwarded-Encrypted: i=1; AL+hErFKspD+TDAIaJvYFPSloU3B4ctc4pqXYsRORBx9+83B25D9qp9lH9yylISEeqkCIZhzZLv2os1jnij2RxE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x9dfD1e+71CoksisIoFcRfBrMVQQs/emfZyPHAKi6OAZeSWRi
	+yO1CBCHxdh90cvqO7CUOs6/dzezW6h0S5DmnCFrTOn7ukFsBf7lk+Veyd405FRD1ivhdBvXPt1
	vREC+qzm3o307BWKWHYfo2otLstufupodlLSwIpby1SZ5tXToPORwViZBeLYa4C6wv4Q=
X-Gm-Gg: AZFdTZdo1//FfAz9GdQRzlZnz4w8yb4YcUwvvLxo/45GuTuPtshrBE+Umj2OkQPr561
	FotpmJNyvyIQ01K6cHa94z8u43sjzI6g+jvytt/lzSZFwqlhly3CFNby5Z86R4QsJqOXgZuFNKs
	GK/DVsIsKes0kT7OJL4x2EcsSwWxcaXz342ZUGODmXql/uMB60/pVityTow//wTmXFSwsXAy2tP
	FFNU2IdBQ2RrZo7mVHlfjqLtYY4yuocIdzLO487i2r74Dj3H31lk2nUDepoztIV82CRL3UZstjY
	bLWzjSiij7c6s1Y/as1m+YfoYdfFs8QI/K0m5LtKozeqM3b1LseG8OfXAWzi/2pMno15Y/FWWbv
	FMt+jaJzPyt/+x0B+I0Oh9D1UoMDBV2fwDIzV6Bsm9phjdpi5+DwEzm4q3Uc/+0QTkCXO
X-Received: by 2002:a17:90b:498c:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b5e0699789mr841590a91.45.1796363449290;
        Thu, 03 Dec 2026 21:50:49 -0800 (PST)
X-Received: by 2002:a17:90b:498c:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b5e0699789mr841550a91.45.1796363448705;
        Thu, 03 Dec 2026 21:50:48 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:48 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:03 +0530
Subject: [PATCH v6 2/8] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261204-pm8010_i2c_support-v6-2-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=8040;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=n8bkGIBO1JRh1eN1vpkRI+zsQxSGMuSSAZwbhRTOncI=;
 b=RMFFn44HVSLpqQQGuBp4RefmY03l2kGr3XqQDNdxlPEDwf23JzRhKQbS7mvHYk5itpYbZzI0c
 TP00lX0i0SWBgjyUBi94LkAki1kYaVGq8M+58rmt4XrK8FTmjqcFI5y
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1254ba cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX5QfEcJ7GuaNM
 sre7n7YjzIpaJyS7ZvCHKnN/5H21lJHbXBCNrMfqTtzlrCfiDRUPKK4uMC9KXNqPBqRK0JRSe8V
 1P9/Z+a3660YWp+slPR2he8HhLjVVuc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX8/HWk0Oy0Bzk
 JvCGsinTsSYbwkEMUcUaGLId+KghehGlISO/PhK786UvYIrpQKeVBCGWBnIN5MXTGSUdWpoa7vp
 X4bo05ugvXQ3SnnZy0MHvO1sIs2jiDvvLYYFUA0cGrhcrfL751DqfXvVxfWytJYEXTtQhQWjWMJ
 MtvQruJjIl2r/E/zwOuiA/GdmSJS83z+gjHiBXrrnoun6YUnPln6kOpccenzTXZta/MTBUS6xLt
 Ysuea3693d6tcHEitep4ps+Zp4/GZavO+1qZO2qNs362CfzjYoPMXFU0b0klMvuykmA267Kpj7I
 AV24i7Kv8aCTOIg2ENYVjJC69rgriBtC3rPy7xYp0wOLYbLHX9luboxbGFSpPnso/hPYhn+SQb3
 K9hS+JRIxoRZoEfWX1BRv7GFPttV+OYP4akz+VjgXZscL4SsMrIITbjO9Sosq9pJ8VzzfDaQB1k
 Mlyz8fYMnZxbzUyyKJA==
X-Proofpoint-GUID: j1qZmdsUZcDQkiu_fjDlPPG71hPxD16E
X-Proofpoint-ORIG-GUID: j1qZmdsUZcDQkiu_fjDlPPG71hPxD16E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040022

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008.

Like PM8008, PM8010 also has 7 LDOs under it which are used to power
camera sensors. The PM8010 LDO are of different types from the PM8008
ones and have different voltage dropout values. PM8010 LDOs do not have
a voltage step rate configuration register.

Add the necessary changes to support PM8010 LDOs.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Oleg Keri <okerixx@gmail.com> # Lenovo Yoga Slim 7x Gen 11 (Glymur)
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 109 +++++++++++++++++++++++-------
 1 file changed, 85 insertions(+), 24 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index c1ebe5a0b500..0ea4ac016dc2 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -39,24 +39,59 @@ struct pm8008_regulator_data {
 	unsigned int			base;
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
+	int				n_linear_ranges;
 };
 
-static const struct linear_range nldo_ranges[] = {
+struct pm8008_match_data {
+	const bool has_stepper_ctl_reg;
+	const struct pm8008_regulator_data *regulator_data;
+	const int num_regulators;
+};
+
+static const struct linear_range pm8008_nldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(528000, 0, 122, 8000),
 };
 
-static const struct linear_range pldo_ranges[] = {
+static const struct linear_range pm8008_pldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(1504000, 0, 237, 8000),
 };
 
+static const struct linear_range pm8010_nldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(528000, 0, 127, 8000),
+};
+
+static const struct linear_range pm8010_pldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1504000, 0, 255, 8000),
+};
+
+static const struct linear_range pm8010_pldo_lv_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1800000, 0,  2,  200000),
+	REGULATOR_LINEAR_RANGE(2608000, 3,  28, 16000),
+	REGULATOR_LINEAR_RANGE(3104000, 29, 30, 96000),
+	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
+};
+
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
-	{ "ldo1", "vdd-l1-l2", 0x4000, 225000, nldo_ranges, },
-	{ "ldo2", "vdd-l1-l2", 0x4100, 225000, nldo_ranges, },
-	{ "ldo3", "vdd-l3-l4", 0x4200, 300000, pldo_ranges, },
-	{ "ldo4", "vdd-l3-l4", 0x4300, 300000, pldo_ranges, },
-	{ "ldo5", "vdd-l5",    0x4400, 200000, pldo_ranges, },
-	{ "ldo6", "vdd-l6",    0x4500, 200000, pldo_ranges, },
-	{ "ldo7", "vdd-l7",    0x4600, 200000, pldo_ranges, },
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
+};
+
+static const struct pm8008_regulator_data pm8010_reg_data[] = {
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 296000, pm8010_pldo_ranges),
 };
 
 static int pm8008_regulator_set_voltage_sel(struct regulator_dev *rdev, unsigned int sel)
@@ -100,7 +135,7 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 }
 
 static const struct regulator_ops pm8008_regulator_ops = {
-	.list_voltage		= regulator_list_voltage_linear,
+	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
 	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
 	.enable			= regulator_enable_regmap,
@@ -110,8 +145,10 @@ static const struct regulator_ops pm8008_regulator_ops = {
 
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
+	const struct pm8008_match_data *match_data;
 	const struct pm8008_regulator_data *data;
 	struct regulator_config config = {};
+	const struct platform_device_id *id;
 	struct device *dev = &pdev->dev;
 	struct pm8008_regulator *preg;
 	struct regulator_desc *desc;
@@ -120,12 +157,20 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	unsigned int val;
 	int ret, i;
 
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return dev_err_probe(dev, -ENODEV, "Missing platform device id\n");
+
+	match_data = (const struct pm8008_match_data *)id->driver_data;
+	if (!match_data)
+		return dev_err_probe(dev, -ENODATA, "Missing driver match data\n");
+
 	regmap = dev_get_regmap(dev->parent, "secondary");
 	if (!regmap)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(pm8008_reg_data); i++) {
-		data = &pm8008_reg_data[i];
+	for (i = 0; i < match_data->num_regulators; i++) {
+		data = &match_data->regulator_data[i];
 
 		preg = devm_kzalloc_obj(dev, *preg);
 		if (!preg)
@@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->owner = THIS_MODULE;
 
 		desc->linear_ranges = data->voltage_range;
-		desc->n_linear_ranges = 1;
-		desc->uV_step = desc->linear_ranges[0].step;
-		desc->min_uV = desc->linear_ranges[0].min;
-		desc->n_voltages = linear_range_values_in_range(&desc->linear_ranges[0]);
-
-		ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
-		if (ret < 0) {
-			dev_err(dev, "failed to read step rate: %d\n", ret);
-			return ret;
+		desc->n_linear_ranges = data->n_linear_ranges;
+		desc->n_voltages = linear_range_values_in_range_array(desc->linear_ranges,
+								      desc->n_linear_ranges);
+
+		if (match_data->has_stepper_ctl_reg) {
+			ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
+			if (ret < 0) {
+				dev_err(dev, "failed to read step rate: %d\n", ret);
+				return ret;
+			}
+			val &= STEP_RATE_MASK;
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
+		} else {
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE;
 		}
-		val &= STEP_RATE_MASK;
-		desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
 
 		desc->min_dropout_uV = data->min_dropout_uV;
 
@@ -179,8 +227,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct pm8008_match_data pm8008_data = {
+	.has_stepper_ctl_reg = true,
+	.regulator_data = pm8008_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8008_reg_data),
+};
+
+static const struct pm8008_match_data pm8010_data = {
+	.has_stepper_ctl_reg = false,
+	.regulator_data = pm8010_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8010_reg_data),
+};
+
 static const struct platform_device_id pm8008_regulator_id_table[] = {
-	{ .name = "pm8008-regulator" },
+	{ .name = "pm8008-regulator", .driver_data = (kernel_ulong_t)&pm8008_data },
+	{ .name = "pm8010-regulator", .driver_data = (kernel_ulong_t)&pm8010_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, pm8008_regulator_id_table);

-- 
2.43.0

