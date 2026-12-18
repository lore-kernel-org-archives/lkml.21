Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594279;
	b=cyRpXBpXBKMsk6qiYitYDRjzwqWQ+IIo6JFICwIaqngb6H+jpW/9WUbsRExk5dYVFjPF
	 I7mlfb7adUgYdej6KxbW7Q2zh/SCDyS+5RSwpn8Mlos0zhm74aDg2h1fTCSFIfHULRSCf
	 2WBWfR2iCCL/9O2QBxwTTgRfWARkioQNUP4HDtECYOyVzWKzZ/lhclkqmrK1WXnxUFYow
	 Vww7niKYFulKHSlT30VuXq5FwwrL12XFsc+Q/bl/Wde7bMwkGQGWoI9+wejCofXLKYjQm
	 vljzGwqFbzZUKf3mVczLXjcuEAMrBoZpem5SJNagpbfqBxmzaj/JVVt8WcB+2BgyyaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=NN8LiEQUfy4TKZJjLCaLUc9TvwktgSC4YWCvTCflHX0RFMY1JnjGk1OyyRg2X5eE0O1G
	 8om4lIgww6vzwQJ3lWj8iWI19ls/+IuGC+WnA17nUH65d/JfWuhHawuuq4rdHuO1021eP
	 3NASKosipYswnnxe+p/taE7ZyvRYT4KeQKpLKXYX2/leK+c9PllW14qxo1UReTYzzIIe3
	 AHHcN6UyZ45LKOyKygM0vXPAy3qm9em2HanzAnYkW2bO4trYQo17+/WiKAhY2kUef9Pkj
	 MTOrf81oBwBKjHLwg1/tRGd17KMtJKJ8xHc1O+eajq09HgCW9g+tVKIu9hbg1aJTnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbic2501;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCLOFTvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9F9606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9F9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbic2501;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCLOFTvG
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfeV2471326
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=fbic2501/7/HfVHu
	ZHX1pIn0g1bh/bVAJPoq2ntqanqH6dczsrqH4gFNv2ixUj546xyCcfcgDmT70agC
	6lxn6WNecvb19SnCw4oyJj9q08cNVp9bRqL2aYGYnD0KPDyPQ3BFBaLcditDH2SE
	vVRMwZIFWtXe4A6XeJvqOd4nDR4uhzy97RHcO4PqkZyXbBiehN2zfuEbDr5+4Px0
	c7L+4bNy5KAA81w1GM9bCbFyLyO1ZtVHpZn/5jD6ye8GaOAbeROXyAebPg8APQ5n
	F5qCmTaQSYJYzv+eu9QRXrG5Zy32iH0vXAzcTx8xba2IaDwTuUbKGkr50udqoxtO
	FViB3g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9rab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso1846225a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594278; x=1798199078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=iCLOFTvGltTJ4LzXeRbWpfQ/soBd20N2IuPiA5XTGtOwK9Ezx4vK0wT7nE7O8j06Nn
         xej6KuE7XwyNxIkCs+h5BlD79N+PqsiO8yuGwxQm1zVgwmBNVVpkMsSlusMjr0NrXUgc
         BbPtSTD7AmaUp8whDJyGg7TU12lmNkVbUESfM6Z4qnN8AmyycCrPcED9PCAhA/RAGsnY
         +axBtXjCE4DFPRcQN0CFc2hem2HfRutEKkpg1r+R+0iddc+JsifvInIMFLH3HWiSm1FI
         JPCFZAiYeHWxnO7KryqI2omnX1b1+WDK2lgHQUZjFCijM0jZjSQ93uDW3NLO7eL8ShMu
         nzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594278; x=1798199078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=KbQfrZCfgeeQCZGuQXiKbK9fy5axXpjqJuPq7emCq/Po7w8HYrKi5u0TFv+mQrpfhb
         aGBXMP68l5do64VhDYQQECAe619lh0/yP26o909hqO2SZHU1kRqjOWVOJDO4bidUheKj
         b/xm6Nil3BOibKOWKBCrH48ZTlTMuCgmpRARHN/IsmtoUs1iv9vG9tY79HrfoUIYOaXk
         ZzhByPE/3UuHjQ8q/PL0Qj3F4Gkw+yPvTEYN9dgK5Ck2AKHFfSzIUiy4sF5tE+QAMJGd
         NEV8beKVNYF7kpaDkdJcfJgnB5YxEJLT7WsYH3CYFATF7JF/HzGxPosV0QtM6fHSWnjc
         aL9w==
X-Forwarded-Encrypted: i=1; AL+hErERRiSz+snnsFnK1HMMdYqm0ZzH1T7UcXNHvEgCTKcixQctMLLwpVLdGatrpAYg8Dput1IHb299AQvLiaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAOQECTfp4H4xersPTZRBwB3p3kbcHWdjBE1lA1C3I/op6Kyq6
	luzXRsqPjKvebR00DtP+paEn47XJHEB5gOQg2flzOD3lBEwiHbPGORJybsBeA+YILDV6fNH5ZB1
	tKw6XvLrL0G3ytQIeY/NeUq1bgbTF0sypRPsREenrr67xsv3XOLiaH/7U3Gv8EEN6AWhmjC5lJe
	Y=
X-Gm-Gg: AZFdTZeFVbMCHFk9hyXALC7ml0hidp4GDaB5kSSp38K0kjhhEblASRdIofM0sgNBXUe
	bYsfw0g1g4sl+7klaYw5puEmJMt+s4u1DcByKUR9RKej1P8Tg8/3kLHt0InDXjwM8RmQWTvnJuc
	oCxoIuozha2yIHvDqDBNOvp9GOc9hiKYAb9jU6OpuBJ7HyE/BOSIr9ZRmQN245d+5ufDwR2mBhh
	YFEoY+YFW3z88eNFjKyD8hGHbXu9N1C3vOM0fJXGTNVcAKuXMy9SoEY2TIJCdu/utkUwXHQc9e7
	5PWe0CSyVfVn03KX9rUwzVMOjThnlTXRVQ9XDfSgvig+TGgd6kwK+UBIXmAM2hNqeXqGrw5WXbh
	tnq3g6ckFWuihyKETsqZmiZl9Jj5WxvCmY3+Q1BFX2ZQGdupZPkhZL46dd7mvsoNuE+3BcMRPXZ
	lPKxCmJcx3w5xu6A==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3901294a91.58.1797594277969;
        Fri, 18 Dec 2026 03:44:37 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr3901250a91.58.1797594277154;
        Fri, 18 Dec 2026 03:44:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:36 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:04 +0530
Subject: [PATCH v9 5/7] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261218-pm8010_i2c_support-v9-5-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=8VLsl8tmo1NT2W1VDCha9RCLNGrhOXevbDRPZNFXyBIr0D1ObyXz+zZaR3fwryjBAdk38ESZf
 i9IXWY8vJ8gA8mfZ+JPU2bT7/D/hoTmXTQVbg18TtuTcgS6/RTETWx3
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9eXNJ1ZNBkoL
 TOUGhKB+R/BlZ0/RGGSSxFQtk4PJMT+gO1vjCZ2MJGdbRNmrkf2sb+DTUAxAg9pPXaO70VNWL0a
 mQP9Aj6/OmFfK1Y0SFnUXg9jtny0rWQ=
X-Proofpoint-GUID: IGqhEni1es6qpAaM_LGZvjyj2yxhlFn0
X-Proofpoint-ORIG-GUID: IGqhEni1es6qpAaM_LGZvjyj2yxhlFn0
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251ca6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2InAFvS2QFto
 Ovnb/ACk1Y74NdPgmkO01hZxpxiosA6P7wL/YVF7NXXHOEdNnwtR4WrV2LBpEphZZh/rF1TNZdi
 ysy4QFkgVBmvHacDeAQVmXEbc5eP1vov366yxVD/I4GI+wlsOLG3W216IR3YOfvgd0KNxQIJb2H
 JfPXhno00qx1ATq7BoIuOM655UzR8FyFlUEV6HifEI9BwWFMGyEGiU5DeTiLuzbKDJ039n7IFtV
 SoxEik+6gcfMPYHk4NOJcrjacLXY7KFN4Vi9gNYWc9XGlGcHI98UGJ0J0PzBUCtpsqXUiw0Komv
 Hj3u/XthDEZYHv/4lpw+af+YT8ATAizEV3753lOuIvIpv+4Yy3mRcBSRB8BsJ4OWqJufCm74CDS
 OWng8YYf7lcKbcfcFbTINKZxb8ur9UNq4ftg3C9aK2Cezba4osmwLe9yZeDsLvxNJcKEiX10sBz
 +sPlLLovStR2vPmJkWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

