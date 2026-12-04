Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363463;
	b=pLMJyMiuNlXmNbRpyhkqkA5mww3D8XU/JHouXBtX3vvyFWyRurtoQT+yi2PdWK40LExT
	 Y9r54hYL5Qh+EM8lHKqd6NOYxaxjdmpFPTSVy6avVBXNAQPKZj5LQgXRiq1YLW+2JE9sO
	 RNJI+lCusd0po3ETIxZAt480arXDm0rNnBvAA1U2vZWel/U9X5jBbVgo6Or1B9cCJBzgf
	 4o4ekPIO8DDyKTyVT3LVUQIYhhr9XIUXwW0lnGEuP/Nw4wxH1nv4L5Nj8PKGob6m44f79
	 bImEdmah+POPluYv1DJ6G42QEtnfq7ZSk2rnZYxqaUz/TCeZFGQGgBizeGzYkBHJnSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
	b=GZtvNNw8cIhmJpNzfQzhaPtlqvHULu7f0BKqM1DF5NCRj5sxGp63oQ5ti2Wry7Jw/VzM
	 inl8psX+ptOS3JojFcOPlZ8IGy1BM5lmAiikAASx3GcLJTWi6/wWwnjWuerwX5OTeuGt+
	 erc7KiPs5uaJV9m3yyqFTx+1ZKpZWeAE8ILOzhwV2xCTxt4rBxfgz0Gk4c5nAnjKEdoSg
	 L7NbY6X2gl5NYvzFTZTR18xxTV+zEznG2kOik3P9aluLt2VQO5M7uJd4Ev69Zivv9fzNr
	 5FkHb+XZify6cL/IcIJR64DOJQUdZGIbQuLFv9AGtNJn/PuytS6u2mWyLVAUO3BU5Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8tc8kFD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnxGvHdJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0CC606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0CC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8tc8kFD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnxGvHdJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ian91542231
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=; b=T8tc8kFDpjX1rE6e
	8SvZfrAke77ok1nZIXdKBtsLm1tEj0oaLyjv3iSVQa0XNjArmy6kiXGduCqnnooz
	E2VBh3QQY4pNyO3t78ckICNETgcEXpCpHV+MQxQOLvjPogTFRv00HG3JRvHEq0oW
	aTgh6rYCT7W2jEwuBf7Clfps21PyhZsS59Jp9PoqH37mWDc5c3Qsu01JNMQUAkEO
	Vr6rYLohvL04WG/DLLMi3JCqpsT9WnN5v2jKUqrZnIzz4Su7GF3mUwaAykH51NTc
	2YaX0E1/B1pdrbp7tHycRdhLxUF0KVueIHnPNYUJ6ZAjhu2s+TjccBpFMfnxWo7j
	+Dd8Pw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng3mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:51:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso556404a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363461; x=1796968261; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
        b=DnxGvHdJPiZVG0MoVc5GJ53TrrxaND/YJY1zW4cCvV2vg2yjbqcUHghQQmegr36PLE
         SQlGGaudjBCm1nT5QFCT+amI2BKiG7fq4HFNsPzWcr4Wr2+/aJBMQrGjAnJ22sry6M85
         1Q3clU2adrrTLIsYy+lR/bug183qv1eMhaPeZv+Q6ikIyu1ERpdrnZMsroA0FSq8JkHM
         524lg3hjAL4237AGfUyXhiaOB7tRBSh6agfM+98VAACK0urzFIQjXtSbteVO0Uso3mWi
         gJOT7iQa0+MzFAN/zDU3aAymZIE2MeuzvA+QaZxhH4qKtfENFhY4sbBl2QEXeHP0InP/
         L57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363461; x=1796968261;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EzQsAzCskEEeKeUVGuteFTF+aKk5PXVdk+8qwZvX/fM=;
        b=xAK4rzZinKE9skOgUox/QG9vcAKlN9YkS685a2OdjRfXbqCpVWjKndgKEV0h46l6L1
         CD8fid1iQs2R8XOXwwbe0QFbEPHzS+LtlM9L1vfSAzuWmcwnPYhUjr3MBN6zwwj0RC7e
         ibiRzCRbF9Cdp3q/8e+lzLBKL3mstVQub20QtjWg5N+nDxCj4l86kxDUMRPAc8RA9GNT
         fJOqxyPFn8/v64XYXtKyk18D6Dg1iYD4j4UQRi4wHE8iJVmo877akK+km+OlAVGBiCON
         kGM5hMOjMdtP945ZkpNTjpofVJ4V8SnTFXjyOVIIXRjQGfCYtc6GPLoopgd5OHIi4QkH
         /lvw==
X-Forwarded-Encrypted: i=1; AL+hErHkSkCo6AbtzZ0psHTfGEuvl7zClQeo12EVRawCfrM9MtxuvU7XxBGvyuHAWNW4sr0TyZXlpbDiUJB6wOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e42Iituzg6PATHXelNwMsctbnEuHzDhxxq5DDs6jwmgrna/7E
	Q72pnUITyxTLVoKeDXzyobYRMQx4scSuSiNt81Jwod7/CBAGB2mW1DVZaUlKflwSJqgaOkCoW9D
	EiOxe8DaVg08hK/llArmDM3CWV7xcjVmcXiEPya/Y+bbXUQbtH+4vHugar6aiD7a8ZH8=
X-Gm-Gg: AZFdTZckg0ReZpA8UpNFtQAosQ/DIp47gEpCNaunWx9JnUUHjZanCdKptc+gez908jB
	k1e/5hbCjLoXiQOqzAV3xooveOHbkzSSPm2Ypt31XNcXfb2RemQxQvR2A25naEDU0yvRyCcQb6s
	qD0WT+YujsvaX0pJn1SW/d6CN56RV5gtEzhTPz620IZCixzSF7dEWbBtYRmgADQjvN4lKizNsfG
	UGufPCugVue/aNFMD/21LuMVNeYi+Z+fTQLlBaOvV31URC07tpmDh+QuGTMIixo0Du74hl6/rqG
	JaC/RX2rHHn6dMOTPopNjR5V8BzApxp8sjn0rP3WNMdRe1jECVpPFsBSES6dVWdFLKD7YhpdJTV
	zXRshXq0K3qzjetyRvUfKfFE45WIA6zlybk7G5xLr4T5omhfMzSw0vNlJsP8uxhfRUxJ6
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b5e0688960mr743838a91.45.1796363460695;
        Thu, 03 Dec 2026 21:51:00 -0800 (PST)
X-Received: by 2002:a17:90b:4b8a:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b5e0688960mr743815a91.45.1796363460159;
        Thu, 03 Dec 2026 21:51:00 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:59 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:05 +0530
Subject: [PATCH v6 4/8] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261204-pm8010_i2c_support-v6-4-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=6657;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=ZjpZrzVFwAPUF8PJ/LfMjRBlOvfyWorSnWzYxCBz4sw=;
 b=X2twX7ufL6nCthyZT3FiTWDMnqrZGMPS8cYubZH4umZQMPHR5zHnTlY7E/s5Dfl04GNuG6GKy
 k07b+FMFFVjAmKuesn0lX4SMawKbc7jtpRi60aVv85CSISBzmdWBKBx
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: h97MmbQg7-B0QpkidXuD3O57y7WUq4_h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX+pYSBWM163YX
 B+fuvCEsKsmBJLSjbwiedlIOyh6kEBVp+aFBXYxaY3n+e9wnHlrsMgo3GQTid4ksfFFRW2grk5O
 fBv1zqpncePEAsuIAFenPiP/azBdDY0=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1254c5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX8dMgqMrH+M2I
 qtp01QmEudAQ8ncM8zScrIkJ28Cdq/E6PJqAHU0cVfJbf+162tcPQEksrCybG9KQPrsaL+uP6Le
 W6I1nVEAwOL+/D62rqux/JjulbwZ2ZpB98kV7POYMjiiWeQ3wUuFeXlouSBV33dE67CA0LKEfDy
 gg8gB78D1pmEhmavM9hRe5W0eWAZaddYmEsjHJNjpjH5aiZ3jQzJBHQ9D7lXFpxs6urrm8F71iJ
 xv/bh+DjaXs7c8hCP3PJ8um7Yw4qFw63aVbn0oWt07iXJQaA7+5JJB58Rggtyv0hrJHXwxqZaZO
 5817T8DzYHrWnUNsxQEQPwPCc1rzp5skOKDm3AClTgVAHQiNeFyISFrpnGhf61Kc/9+sFD+g4J/
 Ur1GC79mXDNHSNgjORg3Qso84e2aQqigr5TwccHgX51SHZFV0qOtIbLIrF0wvNuFUkZ4bKW5yiX
 XSN0LtQQIdppCzS9oQw==
X-Proofpoint-GUID: h97MmbQg7-B0QpkidXuD3O57y7WUq4_h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Dhruvin Rajpura <drajpura@qti.qualcomm.com>

Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
using the mode control and status registers to allow clients to vote
for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
LDOs and not supported for any of the PM8008 LDOs.

Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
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

