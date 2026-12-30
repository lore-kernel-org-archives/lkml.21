Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621829;
	b=hMV7Et0sSDs7beug6VyhaTh24IHkz83D57qanGAs2KzQ8Gjg7CXeI2qC2gZjLBvZuZkI
	 LxQ9+Y/jsHG1LA92KeU/9fhyMJp7wyybldjrIhlQph4RIYpNBZTih5lljBx9FxcgJ0bU2
	 q1n3nSfd6Xw40w5t69ImqdN3Wuc/d0UkEb4rFjpXYENYFbguILGn0Nj7oUeE804h3Ft+T
	 CpEJiyNH4oEvojaeRymchEGwFjxFuxtde+m898N50SKdDxKL+ZgWWWPrzRgVGDQhF59SR
	 1J6t5zl5eKfLJ+3H59lHpqP36bRmpZMjshNVxWdiRr9WOCpUs7yqBrMtpolFr+ALEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=JQYnt980ivdX0DA7Uh5S71pCF6Y3wZ08nBIodaOVYiIGWPFcKEVEZis4JiUsVHTWzJRa
	 jw38yaOII18Yj70fpxRUavPp+2VIRMgLfHgIbWwiY7kxm6NjBW29LJETr3rnCxZmBZJ+B
	 HheOhbmc7vhTemOqf/CDtca2Sok6/eMLIg6KtdxTZbD0zAUpvODbfuCtjMRsGarPWypIF
	 Ogke/hn49nvR+OhqeUtPeV4UCIoODFumMsxV40GpgOJAGZCJP36+SzXYVrxSBCXVWGmWV
	 H76Ir5msYKluxR30IndeKMuXHFts/rtZE+BQr/aP95vGvef9LfKdvVPDJ6mHxWIoGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5K23vKw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C21606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C21606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWXJhHpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5K23vKw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6awaR2544344
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=UWXJhHpuITfXaXMg
	6WJQXdsjMhvRj6vgSEkZxviWa6WL6qY0zvwC/y6Eat5gTZcggms7z3cw6ublgeRw
	oVLB37fCxd5X/Dcx/SMtHqOTiu1Ernn/kiNawovCQAk9T0yoSYSPNJodJjVaSj0e
	I9uMBEAgbvR3KGhtpnxVaqWFfRVawzsM5jrcHSTXM0zDdDezBE/2Q1fT30UyDvIb
	QHCD2Lx2Dj5mV/cIDoVsKVPNrVSFL4lSnpUUCHn+u+GqpdHW1FsnfbJfTLNHpg6i
	c8UgFD3bv9R5JZv6c1LrXgiSy+fpcv078RuCNNB0oht9JwviMzkK+hal9j97dL9N
	WZ4N5Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xb0a1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7e7a760e0so24916125ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621826; x=1799226626; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=E5K23vKwKVzv7urjBmbMYMiXsqIJwMZ++4UeUB7K58+L795wocB7J97dmqNXPfyKGk
         APOKKpAkdo9ovWs7ZnDsAaZe+xWWIuTEw3cNg45pGhrNYm3F56EBpsPPfFW6ktPV9AZh
         GtxG+wivpwh+MAcoQ5YSDth2SdY0WA64qXMaJQ3b75L6QbV/DdL6wYxutSc79PCiUjsS
         HDvQMhvakiqh55QqYf0XTdlHtjx81yLLwtFddWSoBBnh9Sd0bvopjOxWm1iE09PQihzj
         E92Ab4yknWa1AxWam9NJdRNQ8LFMzI8AEPDi9um1hDWvOz//UoaW5svhDMWIc/J6T6zO
         VCUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621826; x=1799226626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=nfI964+M31UAMt91eoumqPgOCTXN+3UyguKMWwh5GguvFjf08YyuNwdzbLAltyVu6i
         XZVOsACWQVywrRtScUWAyXIYaTLvst33fviOX91J4JXI9TO9tMFs/WAH2ozZWJBnexkh
         vThgodb9dlJII5mFoPHBz9qKMTiZYPjWXzI4wysodU+I6ovGobQ1y8Y3O3wpyZbP6Amp
         jDBiBDOYUhM/Pimi8HAr//Y2BTzKhhYaSj9lfxWnuUFVs4WPZ2UT7ci+t5vh4k00zH82
         W2rStg2C/pK0+tPQEfikNrai5uQvNlBvM13aLQIz7UG/RfMmMMqvQ98JsP7UZNTKKMGx
         0OTw==
X-Forwarded-Encrypted: i=1; AL+hErHj2dbK8wclLf4IkLa75kLp8NEeDmtscESgxlna6PQqDbcjN2rBsQKQCZJqNB7UYX4JFFgCqz7hWFTpw4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8X4QBCg+JIiSCSgLpF65zE0CC2e1GIFhleMWxLOO2KX1kC3p
	Z8rnDaaf/BjRFMkGeha4RJY/cH9irw+77oNPEEQss0z249efJrEhYSiP7yhroIl3qicPhTXGyup
	vNNyglkMrX7gjiFCvSx7hl5YX67ceRJublTaHNKMiVUO1J7DVAF8OJwXksu8ERaxXZFE=
X-Gm-Gg: AZFdTZf4rdgMy8VFf590Zg5pR1742/7h11GP5nkmWhLZ3gW5eYCpxv/uqLwdPlPqdp8
	2Qy3k0G3xNiUkXRJA6baE+mB0RdJEKcaiHozeDhcJqPt6Nt8L880VEVYyYYse9Ywa0eq9mPf9qu
	gj2I5mRzp+U8woOQ/HU2orSf6/jWsuQ0piZuSpwF1Yx7ipAbxgiRQqB9nmI+BicsETkmmNlK2Lr
	KAZIQ8qK8V4EiGYWHk+EuAwZtENr7mZUCB0Ww6mUSDxYdSDfjDSNjaOxBTfqHbVqXIP8/kC6eHj
	qVCA4mjbKJDcKl9uDoWqQbflY/8TQH4bqrq0neSKf2H7413fIhuJwZIafGTxtbgLNsoWXK+0BJI
	qQ4EXSa/sDBxSjuxgqVcxkHkh0n4H+L9qiieNp9fpzloHAF8CrPP0tINCTQ01hKxlslhhv5VWx9
	oRnbezZtWxGxtS4w==
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274905ad.33.1798621826451;
        Wed, 30 Dec 2026 01:10:26 -0800 (PST)
X-Received: by 2002:a17:902:dac5:b0:2f5:5728:e1aa with SMTP id d9443c01a7336-2f772128cc2mr188274725ad.33.1798621825918;
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:25 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:47 +0530
Subject: [PATCH v11 5/8] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261230-pm8010_i2c_support-v11-5-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=rKrMu7j2oRwBeB5YmArFzIc0mFr+Rc4NqKPPCrNxG/35mYTXzV65o3tW0KnVGyWFZp+CxSylv
 NVY2zVeQbkvBUuoDyQk+yIkHGNKz0+qk9VN0SQ/koyhqdXmFNJjPUCT
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: qgd513hMuAmCeyLUSXvgdCvTD-caiEW2
X-Proofpoint-ORIG-GUID: qgd513hMuAmCeyLUSXvgdCvTD-caiEW2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwYt5eVyjY5t8
 XRwy6Q5WX7VrVh2qPof/FjQgF8swt1WwO8fABPAJmoZEILLuvMD7BKOzqlLm+DsgOhTyMkODS/7
 O2ZZ/cwfdbMksjk9PYpaE2I2i6Pf2bASbq5zZDEmm+feG46WkfJlJq+cUDxchkpA5L2pHOH4F/z
 FmvIPryqEf108MZ09o2Vx8gf2Wy0VwNFL6IbNK/ZKUGM+U8G1mYEIuWA/k7GsLECLIzK+aRLaY0
 /dD/N8cZeAaL8ujv/3ihbPVXj0S/s4xQMls4cCZ3daU7ZGYfKYVUEinrtZk/6wqR3t8pIoZJVnu
 kd//LTkd4lp+VNuA6u9J16dX6O1f9npL+H0QXwlcsBraD+0dZtxymaE1GbI+6HsvB9c/Rq20je/
 zEq0lyt8ML6ygWsTUdo59XfXBkxVL2+udHy8mrpT06HXWi9lBB2V6h1S3OQfGsFCdN51YiCv7+w
 3ha5ZDPSBFKzNmEHt9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX9tLQrxZOa1Wh
 lxbw4J6GidvXZVJUNyv+jXb2My+OVIhOqPIc3CwOFvI28ksGmE6JlbNp6hkTPlL4Bj2Auiymc3y
 Aav6TVEGOwqyZISM2jT3A4TYMJAGVTY=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34ca83 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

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

