Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594275;
	b=uF8wyQiOqds2CZRQsK8b6Jjy/VesmSi8NjYAQS0X1abq0QbLIUX2LFewQZqkTDPpxpbb
	 n+joZvWpIZgZV4nBpJUjObVIxLD4I+qpUOhl4NNRkQZOXNek9U1MuQhszxTOa8Ob3hdZ3
	 dsf5v6lIWgd3ChtgdpAAGQseItIr5qVgoVUgOpN6SofWg5xVbC59+HNSjKAXIKwpKbfi8
	 8LHRpTZrWqlHzp5AfnioNSHiVTOSbtIKBket982rrD3NZD0FhuavSh5oBHDpY+PcGL5jS
	 kutoB+EOpxlivIuLE7V8hpj3xNTx/fmjzSpsV9/j9mLsP+G+LZ3VZtDKLUQQPE4LKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=dMKBXfEHojITVHR8JJVA7ahyI9pYP0RQEwQ8ASCbzg4jiRZnXaKKHm8CoHqjlaz/kSN+
	 +pUmenkjW5g8IKI5nR7OcyVatD0hS53/eunsiW0vyAEpzd3AbXoyM9XvGi6+AtO7IXymI
	 1Az5ZwPaL0nmG8ft1wSROyUyq6NSOHeHQPhrayCMDfZp+xbVdKbA0fkl0PPxHkC25tOMj
	 qbMMg+Mgv6xs3Mro30nXLYO8myXNbiFKrEXZqBdNBdQtFdA4+Ct8Ncaz/PTuwEfOKomhE
	 IiHklOMWrRIfAa4k6Im1PwwtcPf497wExW34pWWUnD0aU/BpiPucOtH1m3y65CFnUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo+smHbU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0FA606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ClHEpQUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo+smHbU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2HE173421
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=ClHEpQUpFLb5vqXN
	ZrTpZlQ5CgaiS8n361SCH0M0n41kqZVHcJ+TXVJCmBYOeiZphhFdOG3LFDRdrXPr
	s7mIIYmcHm+KGgeSKgbJoEnxZAZ41Hq5bIADGn8UWetvqZD5isWzoF+RLj8yr1jW
	s3Pvb1kZENQkOStvJtL/IOLpJ4R2UhP4tE2Uh5m8sO1zxtzlC9Xb/AnvV1p/bt+S
	frSjTJUxyObeHJ8bVFz7rXsa+s461p3ychcuCYU/fgiyW2UHQFrDuYD0M0ZYYt7w
	bakurnVYzCDdDV4vF54ClumVI1Hit1uKgxYJg5CDjMTKN1anYoFjp6qyJu+sSpuz
	cgekLg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vjk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1520637a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594273; x=1798199073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=Oo+smHbUk/CJKexnqZFBdiEJ5WLW09EfwtqlIiS3RaprUdYlxUdhK37YaPYAXuxJAe
         NB2gbyIzdzXx+KdqYayR1rOKG7WRS8AY8fzoKESwhdjKbXRo24zVZbxUJBO7JE3MEjEl
         UZGXQaAAzosRBpHLSmaEg+MSZW3FSuctBryb/fDotkanZ5Jg8cCGtWxhW1edf2zx+iHX
         BppfsFhTPtKQmEpysRu5LuHYRsJtqWSBS/Nb4lKoOS5NGFoN22kHq3y4KEHQsyNvzqyG
         FetoO29UZKC+Pi3cYNkFKd4ACiRZIZ66Kp2KkvQKpSZ6tn9DiOftnXrkY37vOLscTWM9
         3W3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594273; x=1798199073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=VN2P2sgq5fhVI8bHuw4bsZ+5KCiRpyxEFmxXjsuqUXKgeiKIhmKgAeCFjIRLmFh278
         rIKR9PvVjTH6eUoxTVLzy1ZTmccUPd0JgJd401dx8OGIgHxQgZDumwsuXMxf9pgRrFQq
         OAaB/Tn+LDfw1TwaibRt8yYR+gj7tqHXfPBCMmChcMBmlDatLVsqUsqFp3+l8KD+sDDa
         0gAv8+ySUA1gaAjQ+9zDiaUhhLcDOwSxE+9huQ5D6oOVWixhjwtLDLKlt94Vor8xFjG/
         aCbEFlvBc4uPlsRe9OPMQyG47LGDhI92s0VEj/ovseGNJOVUPg7nC/HSAtl7dwP783qS
         eO5A==
X-Forwarded-Encrypted: i=1; AL+hErEjvpql97Lh8Be5+h3JqosOnLxEH7R+RtBF8xRUlvzSaz54SsCe0GpFnhjHxtVCX03xxSG+LILWV6JWB60=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGNvDlkJTkspdaJkI242IhkblWnoFOBkAQXJX0M87fLOHtPm6h
	Nkb4yW6FU9iC/Dtp5obWLAA3Z2FHgItjgReXDV2bKxI27EtfTIgBRLpu6my9mFAtvfBq19Eid3r
	cHUH2SqLv/DaB/HZNn4UqiBsoENljiaFYwyaN8l06f6RhmwXgVhPLjnMGUXep21c40As=
X-Gm-Gg: AZFdTZePJNt/47+8WcudhJfI2Z/TOh8B9fzM9Ls0qr4H4za400qSbyvp2FyeJZ3P4xQ
	V8SEAjFHHnvl3kOreN2wdA8R5xM3Oa3LeUhERnb8KfQfqtEcLLsFO7aWUCmH5uLYwaaIJ4Zi1Cj
	uI+j0izBrkEApNnBTtm5Nn8FjlrcQOYf2dQ1tfBUosu56gfMa59VQlRqKD37jZfRwd7IxlCH+GE
	WSZigFlbTKtKS7SB55u7ObXRmkcNRBt1DwGFeEzKvcq4z9HMxLYUKVp6aKmFO6wVssdQLl7bURh
	oSC4kiKZC+1QReH7X7J5LGML/y4d+VB1zvyVbfsnIgGWhR4F2RSLXX0lCTwXVEMzsZ1q8++duEn
	w9YEQwrG0TpO0NuYHf2DhvHx4frmCwWUZIJYKN6ZMJt1+Tk7331ICUXO5CML4r8ZtPks7Dv6jaG
	KQrZdAaF19bpTukQ==
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582034a91.38.1797594272720;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr4582012a91.38.1797594272167;
        Fri, 18 Dec 2026 03:44:32 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:31 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:03 +0530
Subject: [PATCH v9 4/7] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261218-pm8010_i2c_support-v9-4-d2559081e265@oss.qualcomm.com>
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
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=3fNsjh9E7uvUBH+Gy+s+WYttM8y8WnvU80yMnxFB1F74HtvMm59bZOwsyiPb1zvmtiuSNpqIS
 fKzxMoac99xBKI9oQOjeiXtSaYxOFbVkRWqJq+X6+IVVKpytBv+0tiH
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-ORIG-GUID: U0VMDQ9pVybSx2YpWX0oCHWMOSo-ZC0X
X-Proofpoint-GUID: U0VMDQ9pVybSx2YpWX0oCHWMOSo-ZC0X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5nKH7quv4BGN
 57vZTB00U66TFiYaHaDWe9WKm+g3S1ktpsp9jMoO5rsnGSNB3PoyjWHyuShjZjGbhRGvHovdeyz
 /8eBLYB9VoXqNjw8P67vMQXFHzbmu+TCiRMfAxolnQeOo1VA1zcshgmbGk6y235L0RdSKmjCnOh
 PmseeFTvfgm+pb6v5H3wr9E7NxrL/+JTfxCLZnKjeapJbK7Ez+MIE7a54grOX2rtIEPQhsC74Eb
 MAPLIMhNjugzrcvAvfngX0orRHNfN7BdbAvrYWwSAzbKRXd/rgyTe4UUSW2T7j4kPstm2hWOSHC
 44+HxU9Je5omsAvzhvJqfZu+FWx8S5OBls0+ga1mRdG/Hb7B+3yozEHMs0G6qd1Az72Q+wy67G9
 HJGiHqzFVgE0qHdB+KHRWWnCyt8NQ4ByWsxprroBMKkEI5Y5BRPN/bW9LMwCJ8STlek4huuXHwy
 WVE9vmTPl2y9E1NSrjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/2IuYkPJoZvL
 Pyp2Z7XcifZv6ZpuHYnVr0e8CuLMruJ/hx4dB6Vn4MeT9G4N6yyY0hrIn+EEpet+bGHM6eFftrP
 p57UobEErV4eMyS6Q/lt0R9AoQSZUD8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251ca1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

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

