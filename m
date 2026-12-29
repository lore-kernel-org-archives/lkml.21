Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548121;
	b=zX7E5LOXb46DiZPTQjNGqQY5N/2Wax3zegaX+JALKCWNH26j6Gze99ji1rM6Psfree8u
	 2wZu5zi8zMXmkr9eHPVY7fOk7q5OPjcUb4Li1dCgFkk35uxaRrBQA44wxOtrKVDySIOTR
	 fY3YwFWCYiGS2d/MFKDAx4rfSxhXflf0Ye9z2WhbocvMxtYnmp/zZ8ubiqyArirsrqTeU
	 bqjioFcRG8diNxrlcZz/A8dYqqQNPC8cNPQJrGKa1Q+thnzOazu/8mZYhI6NPnB0jsirC
	 38OlSmh0rKseIu082kLTAcAxWdAqJg28cD1hwPb8FHlx+7Y+cusVl1cyzMwwJcDbGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
	b=5mK7VATnEfui+6s2fScW3+E2UAAddyXt8MemNpwPZJZHoJTWSu72hemecD88bSEOZvG8
	 B+bS2kxPq1fcSShAAlHvmR6PgzkfqSrQVcvC+I87KGOEYz/mQe+7//78jHTF+dj7HA0Tu
	 WUzwDhh1km65boL6NCOi3xNKh8Z8YFtVhWdzeU5jrMXt/9vRtUX6CgDAEFN52oQUKC8Ez
	 INk3VI2IAoP4Tf+21UvQkbgWwjcJoc54Z98Ud9iHCpR1c1+CsCvrABUVoeZdLRcKhDZkf
	 7VCt72RRYqGbqWMgAEkdXX1URR0I+GupasSy2R516oK4G2r3GFyy0heVxsMjyHHcKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OcUzA/4L";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CfXxedtY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB15606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB15606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OcUzA/4L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CfXxedtY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBl5As4019198
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=; b=OcUzA/4LjS9EtMzu
	cLyLHb7vYWyzQZVNZq7IvcQn8fKZ+/FPy6fEPWxBpRYtWGpvPVB9sbvL/jIMzo0L
	bd3NoI5v7+32IbB+GsAG/XubCxSBky/cyN0tFcThHBlm3EE4aWXpUH8kmiSY9qFr
	pDFkd3g0k2782V6Gu5mAwjE5fFVQ5GmrDxWQPg/UC6BlgPufJOEZBqan+EH7BNZZ
	QKxsRplR2Gvyo5oDbPzHUe66J6ihKdcuKdpxQfLEFLCUMu0JYLhoXdTRzbihMfXt
	Eqq1jN3d/qC1l7WwiUdv0BvLSaHETTzYj1dAV3hpD4l6/hb7UvggCFDorbi4tgce
	IlfrMQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrbaav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso8314088a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548119; x=1799152919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=CfXxedtYYXMc+Bw/h8/8PYZzL79X89iS82qZ943WBDIeLCfE6ODndPBpfMSiyHC8al
         sRYdPozoUsmH+Iov4iePMInz4Y3nYXxtm3yzhFhRNA03sInqcEU9tv5kGIsiYrbeWNz/
         3xksjqDr5bt5KBiK80xXtC96BHamp01qqtm8zXcEWr/xlmXEgUdlbzIiVJO4Jlh8udzu
         86/g00gcUuY0ToX7+apr4bkHR8F1ra4UHJ6Lvu+PrEAb6ACA3rl4A0Gx3NXuuO/kQoiu
         CVmgk2uNltt0ZTGuUj9g1dhU5OVr8vniQTnSlgT+twyp9iEFStqMKz1Fv/nfM0Za1Jr+
         UyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548119; x=1799152919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laKJ6aa4XmzdyIq6PjlVu67HSXWflOvfQSYcaUjuBUw=;
        b=aGa9k5tqruzFYq2qMf8S8gtXmN+DfiZgAwznEMpWNygWb9108Mcpo4mgUOwvXqohx+
         qdyZyDxbW3Py63MEEkAapaZQ5Unl/sEOVlUSB4Ul6M6tBJVYdBJjnVWpoG4IPYzEOvp9
         u8MgAmxBAIUwFNwMbMUAHAe//1gjY0dU4AM2O6pVRx/UejV+N3S45Ijvayxk/Tgp9C1S
         8aW5jOizDR4OBkp72EHMMvS9gSGMgz+A9USWJOO4TBEhUfjqY+90jzNsVe4SRp9XvntE
         /IVecHMszRKv8LQfTaD7uOJ+voTU8q8QleDZk4UiwCs46QiVCc4RtSh8JroRd/hy09KI
         cQfQ==
X-Forwarded-Encrypted: i=1; AL+hErHxY+O+NTsaS+rUm9OQDG/w3LA5InTPuUn/lJNRvu4Ekj2I/TbbpfKBWe1W+K9b6NX5Fgjy9rFgki/omAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLc0Mea9uGX4dj1g0dl4sBCr4q587a1hU4iDBuuioTRb/f0T7t
	1noE0iQiqqNcTGityO7vUNjudtagnODA0COLFk/T2qT4/rIbSf55WCO8na3NfXMnRtzZq4Xt7K1
	z+/lLY+8nJJs/g2MKhWMQjrPy0D0kfvW5nYxrpmA5uGl1Myis/8VBE5iKUnsDqPGVvYI=
X-Gm-Gg: AZFdTZepWtj29utUXx5+5aqB54qJKY/cYf8t+CQ/fSq30wbboCzAd5Onuz3iqWmw8T2
	a/IQgf02Dw39hpRG8A+3kWw84V7eFBTWvK1Q+AXsNeTo3Gej2tqG8uJ68q1UrKVMJjIVTIiFt2h
	C2hSQp4ujZETyfAnh+cZzQ9bP0oPpU5QcN+5NMr4l41kIY3PQL9yd/lAUoS2sKV2u4k1j/Ry031
	W/q3qtvM9Zaontw39hsFBBHrD7NCm6xWCoTtxDtyTPZ+TiEBiJfMmb6yNE17r35waJ6YcWAGzg5
	ZGc9nt9zm15ZWqi5SpQBE67ojOukbWLt2YRY1aImdpdks65N2d313S0IlPLXc6GCIv/j33NZ0d7
	O/DvcaQpeORPyMQQd7Lfl8LGj6tvZDIY45V9MYpnK+mb4ILqgXBMnNdiQBzgsI1L6E5LU6D2EFU
	eDSMcA7AHSfzlrJQ==
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr19872260a91.5.1798548118362;
        Tue, 29 Dec 2026 04:41:58 -0800 (PST)
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr19872241a91.5.1798548117881;
        Tue, 29 Dec 2026 04:41:57 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:57 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:28 +0530
Subject: [PATCH v10 4/8] regulator: pm8008: Add mode voting support for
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
Message-Id: <20261229-pm8010_i2c_support-v10-4-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=6726;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=SMniNFimxAsKvnn7/y7haIDCh6vkcbMd9IGiKZYuJrw=;
 b=xawxcwv2YodHSPP5aioTEEoBRsT5vASb3vypcMoQdKkNLLEKx+DDcCLZDEzqMGACZUph2Nejd
 YUUJ0QP8XrpDOWc/Wt53bpFadEb0M4I3wf1nq3nlJ3uxkh1EO04K1i4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXyryLXkXHRka+
 ryyrLjVcIkoElCO+I4NE5pLINmGY4hgtMm+IwkrT0hm8YIO4FGJn+KO+DhkIUHOSgnzIqqA1JIB
 MIUBuvrRc2R7BEjkJ3KDCgMpI9KMs9o=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33aa97 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hgPl9QUGtXEYX2-Y5igA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: ggO-LaSuLk83wpmDXo2qLw5F4H9OlbfR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX3M4G7YOLVw4f
 SM6x2vNq3avubefdscIgC/II12rML8VQEXLgIs0agQgOLSukWBS1glE77MdxQAotxSNrTzgLnOC
 oq8ysrZ3QAxkP53HFhQrPamasNp52N52hamCAREatF/rkxocsJtrzpso5xNprmcPgFYz6L0kt4E
 rlEK9IUx9nIGJHTBGw5ySjSldfiITnTEK7+Jiqj0J2GawqL2CcXq9IoPGiE9g9JNYAoWX7mY1gN
 AAO2nnpOH43d1Rgi+gZXkvWbOyteSnG7JZwdZzOTikKGsmmufHsuEkjl+4QKncPA269DyC1lYuU
 uFPvEUn4UmpBZ+03ERZnsDv7sCG9TDypXV6cPd+kpfbQ61bjyROYXkPdt7lSolYh+GGJyGZ3K6z
 Hnv+z/f+TxRXlMPxKhmv99g9PK2L8CUQhKHJys0vzAG7ZFUPhYIZSx9maVLhXFiCbbs7HhB+pUX
 YT9Uch6oaj17gpS6V6g==
X-Proofpoint-GUID: ggO-LaSuLk83wpmDXo2qLw5F4H9OlbfR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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

