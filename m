Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343170;
	b=DOjgTjhtiD4boS24kyaeBnoLaiHr1pXglQ5ePlGfY4rA616I0Craa3jj6hqAmk7qYBe9
	 sSe+98DiblhQzgaw9Aj9XhKsN003DO60aH5Ar/xygVBp1p/2XTBu3u0KlhC9g6KFv8ewF
	 YRnwRTl7nlR8Fi0rPLIv6Q9Dd4CvraENHCyNFnTylyRpKAjoX8IEUye2FY3J+T/wMiQ8w
	 9Ak1K5INY5lCvQLK88fgY5d91w6Xi2jIcrnVxeH7Xy11aG/hE1bm/InwNPZKwK3+esHr5
	 ZPTqtJ1FpXhQTQR5yFe6+waoVec8eG8+OaqF4u0TFgIUG4zFrYrGy9LjmUa5/rIGPAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=EOt9NHMLGPcl5NOzi+ElTz9NrrhqZnrCGKJpkngvI3izvhzrBPzzTbMFlM1Vy0KFlL4L
	 Ssl041i4Yq3/WmNUO5hdnYWoLMYslXdYQ8R2cVXkPboD2i9I7Ge4fdwfCtAPbpLrJHE+l
	 G5s6SET9q+quglgqPLvvl98ji4ZDAzFtVIouv1XLHkRauIQXIHtuqp+C6pjhd78JJOn/n
	 UVj6SMrUaCtfnJgmk++I/xvcvR0YdLInXknM1YDbaCchVhix0IMf0d59cRPevKTfXAN8g
	 8A7EDKoionYXEP0HzMJ97POs3HcnR/iEcVhWDc8po795NWq3M/doPuf/1Gj3Qtjkz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqZIQ7Aj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TRATiAkZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C82E606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C82E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jqZIQ7Aj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TRATiAkZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27fY2573159
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=jqZIQ7AjOQLaone5
	gHoyR+tSej/NC07FoHgw5h6PxahVtEAabj7pY2SggHMb0lTET23DIAFEazP4km6y
	9Zndhxk0PAqndGLH37ISHbLc8ancD/1Zyox4fDdnxLIVEwgJhMU9yLPjuw+5oNHB
	UqIicMedWppauna+XNIDKFLSRLsm/S8u6ctsT3V9g51Q6RtMe+2DYlEFz6wu4jZL
	oDlt6T7C1WWac7SPwNe2V8AzynsxNWEbhKhRAyf3ZP9LWJ21RI0bBQrPgnJhdiLz
	HapJBvQcrCVYfGxUWiH+3M8Bi+iNPl9B9qCmU+pZIl3ieIgOsgjrQzn+B0qzKaOq
	Bg/S1Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4285t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so671282a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343169; x=1797947969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=TRATiAkZMKl5E7E5w2pwaRSUBzF4fx/I+Qwe3f4Loi9NBRabpL7cI4WNpnr+U2q7jU
         UWy3o++AnREP7O191pLlQ6MXy1NyvR2f083o3pbF/n696Uo7GeJqB4GWX4fKarK8xDtv
         BQ68zOe4RzbNS0/APGyVFAUlTbNIpobys6CGl2z3N9fMElw8MLs+AqGNL+eeLkphqhjB
         NQyfKuZbXYJUgibGODyXqNERX3OnN8J04M/yMTxi33iYCa5FgHVXvrzqWkeSvrHCwdIA
         Jcqoju8FpJ4Fs4Q553lL3fcDCTih7aZb3t38AfzdYCDZBC9KYq2+zxm/XKSo5PJZG8Sh
         AmTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343169; x=1797947969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=hun6Jc2Ft+9cVWr0x4I1n5RWx8MA9VTJaEEriHZhR1S5BMlz/cBtyT9dl2A5jTISek
         dB3ZPUgivafo02glvDH6PzqqMHolI1fWXvJPdiPuLcGBfX2sFbEQzjqfdIMKD7kc+YsR
         coM3rk/ggOx+ry0dS9iblGts/dNXe3pqIfSaVy/HFKa4yVm4qOUjpcnm86zRgzzjlvNA
         aCIuBc/3y9JUk/pkI5V1gMAk4lPgzkZ+yTl4+SMBCzM8B8mRqNoxF/46BA6OHs3UT/Zt
         CTTJxYnVegKOAB1mRmCj2KJMzcGT8m5SLt7H4ygxcVi5Gq5J89f6lKqNsOf7ZIoQXCja
         xl1g==
X-Forwarded-Encrypted: i=1; AL+hErFvY1vNXKU8NMNJZ1VqqbMMLbqH+BeJIulDTPdvjjkUT9Rgrt8LbzAEI2HiMt0VR1CXzxnwLptEJYkRjmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE13hWrNjWm4UvGU/8vBjhmXddJz7mIqHqkXwffjsopK8cOQGGX
	HbQaXj7IL17mR9kT3RYOzhq/xdcw3FkHvnNJbwZ8urMpdRJ6qE4O/icX1TTAkblgd3KSQhWsWwg
	SkMa3iCBwLNMfLhCMSADEq1EpCrB9mJrgabLIg2+JRksGwp/Bjb2AJZKPAyQzA6s4nI37fmQNyT
	w=
X-Gm-Gg: AZFdTZfK+Uf0LldW1CLc1aFec4EU2o/89tcPriO/aL57PA4S6fMOs1uQl1YXPlW56EI
	dr2j71nJR4msqRYi+Ifm3CstruOl3UqpEwDCj3unUZe4qoFWCaThxjDDEXMossNXZuWbEJdeKWX
	OQVI7T2vIgcbY6BXhWBThkKJ/u6Lfj74Zi1xbmTMSrM9oeJIIISuGVpDb/LLs0F6doYMvCX5jab
	4tMWo/LKcFbW78OiyVl0jJCTU+MMXUwniSRsJeOZCu8WWCMNoBZ1ASkaIl0y7fTCVG5IdVl+30C
	5w/bFmTFgkBfn7gO8ZSvs/DOymWB+uYXvaye99VDeE+DeP3maaWoGNXG1j7dCZ7//x+LRxqRfAG
	5/DFHaI6eeT9rUVcFMSk86fkTTsfmAsh3m2dTwNVq8jOF/Cfo5OTN1kFQDgkrbNsOCVT8hKd1Km
	OZ0VBeGfbf+Erh
X-Received: by 2002:a17:90b:1a8b:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b93147a244mr2258329a91.21.1797343168723;
        Tue, 15 Dec 2026 05:59:28 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b93147a244mr2258307a91.21.1797343168212;
        Tue, 15 Dec 2026 05:59:28 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:27 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:45 +0530
Subject: [PATCH v7 4/7] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261215-pm8010_i2c_support-v7-4-928aeadb71e7@oss.qualcomm.com>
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
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=r+UI/CHI61ddFwqJVQKDJToz931k9+748KWx0OloDrSUVLe+dRTzk2tSceYfznhOCVXUUl7bo
 H5mdDmQxm9GBC2ZfenRgNWOmPM6+i2rUbMgymP4FODT8gLUq2GSVwLI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2147c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: j1DwxrgAvoj_ESHh-eePArQVWtiCOH6l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1+xPYNH8PhmW
 Co+CE64fBQYOukICPFZrvutqD2WKc87wh9G3iVQkX8JdYAJxeXUTAuYb3iAksEobznum8zJ0pJa
 IwVf4tPNJTvV3C4yLGDDRVALXRyhu5KcLjKZBeQN/22VZKcsaxVK0HmR/unnAAqyYxBQN4oTNAG
 /bGjGV6aIM+7c+HnsWpp3hMwGroTLFLwMDo7ic7nhQurgkKvZTMuTfjuS/OaFGTJH2ekFi4NdvD
 2O9OTSu4eAXKYQtopdpvFALFkYMxGJo5fId2g2demRqr/AJWtlNYFwmoVCXuqdXzcaBo78dv/XL
 v3+n6ruD+emaYKAKe6fEvKfVoDzH7gmI14+Cbjns7RdNklhlh5LuqJdVf75MFLEEY4UUvFaMtzt
 dxeG9n1SFVHesXRPXIElRMg30S7B4OpZAOqZC+1qUQybTuGqePtN4v299ydz1Vd22Ou4KeUVYcO
 8fFzKTDjgrLwovKUMHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6TjDOjAWmZKX
 WnP8h/usrN7mSxxyo3HwJ/CjtOJX8TAjQNk78guMDsKXBmoZ4MxlbeaKo57jwJt1ZCUzzbkYbjS
 uVvoGO+/8amGuYCUugEbx0sxi8macDI=
X-Proofpoint-GUID: j1DwxrgAvoj_ESHh-eePArQVWtiCOH6l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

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

