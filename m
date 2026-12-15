Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345510;
	b=GuU/koV6rsvcXw/qFDWoY89hUxa5LNPYCuqs30PjuHUWaGEU4vkQ8nBdpoUH5bX0K4EQ
	 IJnvafo2ephQq5HFo2MmGSOUKAx2hVSmBYxIAAqrEpsgOoFtqIjDaBi1HIrQm3ZvAJZwd
	 bYAUrZmiw+P2r5eBpyNYpPquV2fZ+4HwCnhUQQDK1lMHLNccD6J5/39Tl3rFPSuAOvdmq
	 uSJxRPW5a2NAEhitzG2fbjrBBd/6EKRJJqoVKLDYLj6yp2d0DJqkMXLxKvPa+OCqCatPo
	 cp0L8cIH/gXGcv37LKaV2N/VAZ6A+3CSZpiUJgysCSNROQZJx2oEtMAzir9zSGpS2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=ReVYssBoCx4soLq9dnyFmrGzEbr1jSz1ApHNQkLuwhzqzLePNo76IEExnfYf7+5vZ/je
	 V9vTJIt94ntYX+zHHHRY1nvpffl6iMH/j0qtEG9VGVpYFOfgDVegTrAQAP68x/2ZvRIJK
	 ag1xgqRx/s4b4fcnCEp/lvSEedytVG86e1lzpL8UXCzPmUT5y7Jzoc40AlM4FbJViMFlg
	 u7egsKmVr703ocsSba4W1mg2JIdU58E4II6DuXb8q/QXF1AkhZ9DgC7yNATpS3JGbGtv4
	 3YT5mZFyYHxKYYJ7DUdu9kerr7fSb4/qRduc2htDwDeTyPbfSYtniRzGHiEsNAiiEvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jJQ/R3KU";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2386606A687
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2386606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kc95d8sv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJQ/R3KU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1f2Q4091060
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=Kc95d8svGvK74pzV
	hE5/SUpvEC3SJQQDWjBkL4nOLktnSxGsbOAFhLSrBgKLwIkI0nVIRo2mMytV8rCz
	dNT2lPVRkSDETS5PzHg7EAgfkj+dRVupMco6CnVSKGX0uqVZ7OAEdzCt4I//qKPy
	83nZdMKYfwxydDlBCJIbKlbYp+07OYl9+aUoJRFsDogGy+UHT0peVVrw+avVZH4q
	K0x1J1KzZPBJuRAWwCK02a3FCiXBIIVWCaWkV7xz0tuA7RVEO20HJ3+iATMCQAx9
	4XuzcLzYMd6xEZSe8kirCsgdmq1qPTW0QL++sWyhRvYHQgrmlYmGYYTDj/W2PcEp
	Lmj3Yg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbusm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:25 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f04417d2a9so29955b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345504; x=1797950304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=jJQ/R3KUHw/D8et9BlQKEd7t9t57UlOXoPYu+vT8n0XDs5TvMUGUzy5IY6QKiBBNcF
         gE3uHx/zdnFveeh6rhPriYVDqjqTV4qEkZG3huCpqEAInqr/0li36n1NHQYxNneMOZYw
         nCS9vstYAhU6IWM1TiQh5XxHPk+AqPYf7ewhGz7qM617cnYGSk3YsRzJ369YNDcSKA7Y
         Dp0K5VfwbkuLHzh7LD5Q2s504d8v5cvCi73/y1esYCk8YVizIfP1i1uSx4RNGtg5f9Av
         60bAGd9ymYaaypfJr20YljtFpFaeXr2nMX/qDVy3E1vWnWgqCK8CMHoYu6YFStwOF+RX
         fp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345504; x=1797950304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=JnTeCBEK0S80L3q2UUt0chQHzV5cf3TQwX08B+/77xT5cN1Xdk14vz9oiTuJ32XUHQ
         t0YeFijA/d2kXMyyYMoSEVk7Wf75b1ABMopzqZZnHXsxSgmr2U4nLvEtrwJuvnYbbHZr
         9GF0esbArWBlXJMzwiRz96oOd9jXH7+ygPYb/XbGXn/c5vO+77o3TFPfMxfVofmrV78k
         1+MVV1TRzinAnOniTWw3z64XHHIMlehOb96dVnJw2iInwYD7um7TZ/aLUNmZI75t6RFI
         2yz0ncQ6obn4+J3OhaGNWTlew2p7rq+C/i+zKX0bJC8qM80A2GTJHIuLD2076UXUaZC8
         TBIA==
X-Forwarded-Encrypted: i=1; AL+hErHmrxCawQeEGZ7wzSUntE2Bbt8QVmmGJA0GvLKEYHR9LsP2iUfmL1fPDeGAD7YsNFgpaahukgZGKtwSyjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsVEduK8v+gztblWamC1YCSQfjCKM5QZEMvoIxt2n+aeTjIG5Y
	cPF4ka7v1G6ZDAjtexpnmtQ9uwRUCL2AHr+95sjcHL2W0OLL6Cb1Az45ZdslxDy7l+s3HO+YFuQ
	gFYO5gc2E+w9VH5wX6w4mgy14E0PeG7RysZBLPKDnOmsKjANYKbMmh/VpOqVnITsd0z8=
X-Gm-Gg: AZFdTZfwEsF5IZHoEZ7Rvjn1GjrdsYlckTH8Z6vbJFRf1vvbg6bYNfJwiwK96rWE0tk
	mW64vB4hDG5keEurHPfQEhOQy/xTemayXs46hlAVTqbxifh7fXgLkgaE6WgeXVRybHakjc07v30
	6qgp7R+i6rtQlhNM3PdYvaD1FfE+c9OwIeabJON1URlawJ7eHe4wZy3RAry/xCwnY/pBnhROkyI
	lWfXIcJKZ45pnobC/I6FkIqyN23fEqnMJaZ1M7BdtFXvbX04jFbjc6Io+u0UgIMuomJltHja5WQ
	z8aCseeDBHjQlDWGUb07Vc/IRCMdOW6xNq1wJcU0IKGT3V2l0VbbLV0DOaeo8dpi1Wo+hskJMeI
	J0YUINNYGLvR/lr2kfM/8ncXFH62V1AY/1rZcGl5jdOFAVWerOZkXOLflRctb6NkObjZiL1NrDj
	B8Itf3WwZ4yar3zA==
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640137a91.10.1797345504398;
        Tue, 15 Dec 2026 06:38:24 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8e9fe1aecmr8640094a91.10.1797345503833;
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:23 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:52 +0530
Subject: [PATCH v8 4/7] regulator: pm8008: Add mode voting support for
 PM8010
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
Message-Id: <20261215-pm8010_i2c_support-v8-4-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=vjWKsFPxqIxjn6aHbEKPFsX3qws7i30vLVwUwrLICE7v34A2Rsn0QSjdEugz9bgPdOOUp0GzO
 xg1LlWzOd84Ahde7aMWQqd2sUWps+ypJpCTo8lDc8ejr2/Ha98dEQn7
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX79CI7Ax9sSWa
 5qUSQSQL7Cx77vz8lcv+tNXAs3BRS6XiClxi21/MlXNwY/DmzlomFbFsyYmID3sxsmXbbn0MFPc
 QthfyzKDEbLv3NZzSBdZ8Rv+8BzvILc=
X-Proofpoint-GUID: Wr4rg1OynFv_DDwxcSKw2-J6nFhvBrWC
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150e1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: Wr4rg1OynFv_DDwxcSKw2-J6nFhvBrWC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXwdOqRFmX0SbR
 9U10klE69U67a+PtrNaPjyeu4e9A6/pUepEHWXqFDD8HNH7zH9ykZCZJcgFnLyXuN5+OGvOEyE2
 7ug1qXfgcd+DcfDdxidw/XLmbUp05/SipNqoWagElu8+NZwdipRfIUwlun9f0LHVmnpEliNlaqI
 nxaoQkf8AlSYbmAjg0ppbCtAmJWJkCRxsec/HuoeuAeFWdSn9IgAdc7MnRCWktlWp86HgL6k8TC
 mBrAf7WsbXg2vk9DLBHlaIb0n2ygIdLNpN5UhnOwmQyrahRvWmUQ1UmIsKDk5es9fwahwBbu/bZ
 DSnqe++xv10xSNg9lzvWoqlisplAvxt6HW+teL8Qn2hgdYGVRNA6O5zG+nmM5Yd7f+7thV8hrmv
 gOeP6FE9Tj+D0zCk3mj9sqwlsC17f99FqTE5r/R7sdF92hMbbtEoJYYLpiMU12yxxflgpGDc7PA
 lohLL7xvrrPabLNMpEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
using the mode control register (LDO_MODE_CTL1_REG) to allow clients
to vote for LDO modes. Mode voting is supported for L1 and L2 alone of
PM8010 LDOs and not supported for any of the PM8008 LDOs.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 105 ++++++++++++++++++++++++++++--
 1 file changed, 101 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index 0ea4ac016dc2..027d8dad5c06 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -17,6 +17,8 @@
 
 #include <asm/byteorder.h>
 
+#include <dt-bindings/regulator/qcom,pm8008-regulator.h>
+
 #define DEFAULT_VOLTAGE_STEPPER_RATE	38400
 
 #define LDO_STEPPER_CTL_REG		0x3b
@@ -24,6 +26,13 @@
 
 #define LDO_VSET_LB_REG			0x40
 
+#define LDO_MODE_CTL1_REG		0x45
+#define MODE_PRIMARY_MASK		GENMASK(2, 0)
+#define LDO_MODE_NPM			7
+#define LDO_MODE_LPM			4
+
+#define MODE_CHANGE_UNSUPPORTED		0
+
 #define LDO_ENABLE_REG			0x46
 #define ENABLE_BIT			BIT(7)
 
@@ -31,6 +40,7 @@ struct pm8008_regulator {
 	struct regmap		*regmap;
 	struct regulator_desc	desc;
 	unsigned int		base;
+	int			hpm_min_load_uA;
 };
 
 struct pm8008_regulator_data {
@@ -40,6 +50,7 @@ struct pm8008_regulator_data {
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
 	int				n_linear_ranges;
+	int				hpm_min_load_uA;
 };
 
 struct pm8008_match_data {
@@ -71,8 +82,12 @@ static const struct linear_range pm8010_pldo_lv_ranges[] = {
 	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
 };
 
-#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
-	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), \
+	  MODE_CHANGE_UNSUPPORTED }
+
+#define PM8010_REGULATOR(_name, _supply, _base, _dropout, _range, _min_load)    \
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range), _min_load }
 
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
@@ -84,9 +99,10 @@ static const struct pm8008_regulator_data pm8008_reg_data[] = {
 	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
 };
 
+/* LPM setting is supported for only N-type LDOs of PM8010 (L1 and L2) */
 static const struct pm8008_regulator_data pm8010_reg_data[] = {
-	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
-	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8010_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges, 30000),
+	PM8010_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges, 30000),
 	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
 	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
@@ -134,6 +150,70 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 	return regulator_map_voltage_linear_range(rdev, uV, INT_MAX);
 }
 
+static int pm8010_regulator_set_mode(struct regulator_dev *rdev, unsigned int mode)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+
+	switch (mode) {
+	case REGULATOR_MODE_NORMAL:
+		val = LDO_MODE_NPM;
+		break;
+	case REGULATOR_MODE_IDLE:
+		val = LDO_MODE_LPM;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(preg->regmap, preg->base + LDO_MODE_CTL1_REG,
+				   MODE_PRIMARY_MASK, val);
+}
+
+static unsigned int pm8010_regulator_get_mode(struct regulator_dev *rdev)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(preg->regmap, preg->base + LDO_MODE_CTL1_REG, &val);
+	if (ret < 0)
+		return REGULATOR_MODE_INVALID;
+
+	switch (val & MODE_PRIMARY_MASK) {
+	case LDO_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case LDO_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
+static unsigned int pm8010_regulator_get_optimum_mode(struct regulator_dev *rdev,
+						      int input_uV, int output_uV,
+						      int load_uA)
+{
+	struct pm8008_regulator *preg = rdev_get_drvdata(rdev);
+
+	if (load_uA >= preg->hpm_min_load_uA)
+		return REGULATOR_MODE_NORMAL;
+	else
+		return REGULATOR_MODE_IDLE;
+}
+
+static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
+{
+	switch (mode) {
+	case PM8010_REGULATOR_MODE_NPM:
+		return REGULATOR_MODE_NORMAL;
+	case PM8010_REGULATOR_MODE_LPM:
+		return REGULATOR_MODE_IDLE;
+	default:
+		return REGULATOR_MODE_INVALID;
+	}
+}
+
 static const struct regulator_ops pm8008_regulator_ops = {
 	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
@@ -143,6 +223,18 @@ static const struct regulator_ops pm8008_regulator_ops = {
 	.is_enabled		= regulator_is_enabled_regmap,
 };
 
+static const struct regulator_ops pm8010_regulator_mode_set_ops = {
+	.list_voltage		= regulator_list_voltage_linear_range,
+	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
+	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
+	.enable			= regulator_enable_regmap,
+	.disable		= regulator_disable_regmap,
+	.is_enabled		= regulator_is_enabled_regmap,
+	.set_mode		= pm8010_regulator_set_mode,
+	.get_mode		= pm8010_regulator_get_mode,
+	.get_optimum_mode	= pm8010_regulator_get_optimum_mode,
+};
+
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
 	const struct pm8008_match_data *match_data;
@@ -186,6 +278,11 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->of_match = data->name;
 		desc->regulators_node = of_match_ptr("regulators");
 		desc->ops = &pm8008_regulator_ops;
+		if (data->hpm_min_load_uA) {
+			desc->of_map_mode = pm8010_regulator_of_map_mode;
+			preg->hpm_min_load_uA = data->hpm_min_load_uA;
+			desc->ops = &pm8010_regulator_mode_set_ops;
+		}
 		desc->type = REGULATOR_VOLTAGE;
 		desc->owner = THIS_MODULE;
 

-- 
2.43.0

