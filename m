Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343162;
	b=WlQKjBnSA41aE4as+B8+t1cA9xtEGTPiH8mCVJtYfLzvVcnuMX2+kFlUaNIvTJGIy5Eu
	 PcMBKoT//FWrPw00Vhc+DgacJsI4uvonmUeRfhNtrQI9vs9BsEtvPkqg99La/rH8/u+SY
	 c8FyI/W9daWZ55Jov+x9zfLKE+d3VzIfd8QUSv9ykyGvtb36gR+Vw2mMUJAHskji/PDds
	 R1jittYWHl73B589AXSHWO/jzEC9qsGUrD2yNw4G0TXfkDDpnQXB69I9q/wWJxbZz5OqN
	 DIpLojp67hg1wZyagCRTqVVslfz1UwVlVsK2ZxKJWO8Q71KoR4zrJOGwkeNKeaqqjJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
	b=syeWmpE6XQvFja/8Q6O24mgTSAet51wycuc3VN7fbOmCC1I7MVuH2a18MO50ZKNgaFMs
	 o5Q6jo0dhNhyAtgpVcBIzuDvMAmPCk46Ydnrv/zHVHQKpoSY1f/bufWya6h1aXtxhmfZb
	 v3VsK6t9bzV+FwWoddcoYTZ/DbRsthL7suVznlwYzWzA9LRm/6HRqCGzD3PpDdRUCDcUK
	 xh0dbbTuaP4+20NH0tysBlDojJywIwr85tfcoC8y8d+jpJ5BHrf6NDvqVnepbuTiFb1yc
	 iuKmfP48QAPn0zmZWI/Yg2tetu04hZJ9+F3VpLPpWRUDlEN6hHOHFxvpVSMlVlVhBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctd5lem9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJ+FuTsL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64F3606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctd5lem9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJ+FuTsL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18pp1238285
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=; b=ctd5lem9F2thZZry
	exhjn7URL2AZsZiE/kRb/I4B0UwcCkCshDV3NJFSqq85L0sbiARir5xZLh3nIj8n
	YtVXCJbjXzBGGJ7DId3JTJHaRaKXcm+Y4CWno+CnZlZirtjC6RMjJcoSAMlvToIe
	vR+J3oHvYsxxB1Zq/c0YbNYeKLmw9iS3e/rqonh/mLN9qRnA5ZCS0emiCn1qfvvL
	pi8iYmDpMGoBe4vLDvRaMti8Vidu6nroODIXKTPSCtyG1WSZoT9MsXyMMw/Rn2SJ
	OpV0CziPQfan4hiSyocuS3zbglr+VJlc34ryhU+oc9zqf7tnPf0rMvSCTHlrMfCB
	xvvC+Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj7yf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso486184a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343160; x=1797947960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=eJ+FuTsLD46UvZq+5NMG6tuTzc9pTEakIPpYhAkQOhMlHsj8vkhVL1VC3NlCZklrOU
         1qH5f1jNju6+vGV5ZwU+iR9NQx/pEYnNfjBGF2qZmcO9XDHldn4UHEJecTHqMNxLJfiP
         gLVInN8aSWMsO3DxdMwPDRV1XNzazjaY1jQIjlMZzvBBn6ztOIZmkfIeHCC9ue9mHio4
         tBYv1LyuvMfwI/x8hS9cBmXbOsnWEhS0ooUv4qXNDrsLq8vfbJa68aLATVKT7UqkQaZl
         BJhJkQBEpyAK+2rTVvYBkHk5P2mw9ES2FLyEX7P4PmH/PKFj5Hn+JHEIbxH4PxVMnlf1
         C2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343160; x=1797947960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=TnJkpacisBHfTk83MBIB5AnH5H0kujLUqO9o5A90K6G+sdmxk8SxOdvQnDA8X4tnZR
         wsU2o9hQI/UB4R0bTAZ0fQRyo54+9uKuc0kKrMayYBaD8rw4hWFQcAMqvG4kFae9CO27
         UScfBkuErfgCeW8oqCsUgIXJWTEDS5u6ItQ8dW4B7eE7I9SLTpGFuDRSsnjNKSwi9Spn
         ILqzZElNPQACB/A4c57113IbNV7wJj0nRuINBMJOf7B6qEeJkKmXl1BX8oEVyRPA14l3
         DkORiXryGniUkTHaVXIMZkQKOZtHnVDKjJiv0gYxJu9rO0fr0gNXuP/UGkhHvtBOsfzH
         YEyg==
X-Forwarded-Encrypted: i=1; AL+hErHH/RuO2zTc8LNf6GiZ2P3tvhEzfdToii09CpjbWR70vIOsWVSMPER8lgQFiIgj2PO+ixt80hvJO9rvgKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbEO+YpgtrjmzQiSeR548R5acnU+km1g0Q23YbVxyq0tRgdN+9
	k1WJdFsyTgL15aUeBuTx0Lg1Y61Qbdgk0Ag3PYngWWu+4u8w0kWwNUDdX1O9XRWWJj+pYzA0kzs
	yDu7f3i/x0KSa0b99EAaI9iieOkBR38+/mXXoIMSYU6LAtZqPiD8Kl4zsJcvhWsSnrvg=
X-Gm-Gg: AZFdTZese/aUcq1qLAuCqdmEk2DHqh1X8zRSu+3F5ywiuctPQzkDrjooRs6Nu6L5VBX
	P3yxCFIjqzhYAVNvk4pEdv0us0pzFGlISDpmVoPZQUDjWIxj9PZSB9ZNXx4O8WXD0JJNOociRbK
	+/+OPoftmpDu0E3E4qdLIBa182uFXbZdj95GZFiQBpGTSDo5Dg+7MdbCykkQBLonNlujSJOgE66
	8R9mzIU5aS2swEKh9XR8I+ecm5J9U8H4S8k8fZPTfaq2PHyfU5INDZpUqdOcJoDoF1QiEcp2MyT
	R6hOXLv11Oc1/WzLPm1Hg+GmQt77q6SBO2C7jbpFY/MYKTatmCbBvmqBLnIoO6vmtzqjNXSmMji
	VXtl+Lxm/e04mu3htEC6w1hBzmthrizbmzwvx5L7jnLfRz3r28o6dTQuweAhOnOmhmsArz6v2JP
	x+BkAfltXSruCr
X-Received: by 2002:a17:90b:3fcc:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b931ceca98mr1601416a91.24.1797343159630;
        Tue, 15 Dec 2026 05:59:19 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b931ceca98mr1601383a91.24.1797343159054;
        Tue, 15 Dec 2026 05:59:19 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:43 +0530
Subject: [PATCH v7 2/7] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261215-pm8010_i2c_support-v7-2-928aeadb71e7@oss.qualcomm.com>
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
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=8101;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=2tMtfvnoldG3MpXcya1mO1NaH/l5IB60r9kY9/b1RJg=;
 b=HXF3AN8B/VNNAi1Kj9ntqtX1/kjzsq0UlZxJppzppwNe7X+3D0oew0xTxkJpx0Iu1rhQqVJyN
 ixBTEKURfXBDEEQ0uhu1rnElOSBbz2ewHLzqVoKOTKxHXjFVsCpEkda
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: _354SpJyRYKU-QcHdEJHe1f9PNfsJkGm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+cyeScR35PFc
 6xYpKSSerghWeitFP9+KYVp2NE4J+puIRywPxPSjcGa+pwERc6JPTCqsZF3twnVbW5ZhzAPYN4b
 NzXYJ1Ev+8AOxV9waF7oSS5t0nFAE1SgtPPfAMJFAfnYIhpC93S4pqhFK2y8/PCFtYM7kKCZSaD
 4naE2FhdbMJ7k/tx5f5S7hWfpdi2IFFMbq3r4w4j2aGgeqvbtagK3dwf1lnxKd6+JcP9y6bYnjF
 6Idijb1wZNoTPO0ZhYRdHziGXAZCnM0XlsSYXU4VKynepci6DumJ2mGPBV3jJesBcn2rggSs7Do
 sSWEToh55ltlI5p6RF75Y28ypQUSLK7iWit1O8H2yBGvEDlrW1tg+gbG6ad1nWKP3MhREo/X0Rt
 p+eIajlXKIsvsaW+Cf12z/NKyV4KvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6TzF+qSWiDIR
 sQjHIxqCc2T5YtX4vZJzwvmooJLFRaV1cZfUVl6me6JqwxUf2ckl4lIZ8SOVrTCHC9QQk4Lz+OY
 +lyEiEnk8UyunnOoOa3pMcVlFll+LLk=
X-Proofpoint-ORIG-GUID: _354SpJyRYKU-QcHdEJHe1f9PNfsJkGm
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2147b8 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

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
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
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

