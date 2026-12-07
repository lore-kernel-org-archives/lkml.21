Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624014;
	b=Vz2A6+vlCfK2CYxpIVm9iAJO41+IFICMQrvyjbKVJK3bAaWMI/wzH5qAipst9+Ip/w4C
	 K9k0gEcph/BQI1uz/AYPfxidTKZpVEIVwQqd/NDhc2eoseCkv49TbuBFb/9IVfFc0otI3
	 r5xVj73zpPwaVjaqmlgDtqiWKM9r6AU5D6qRkuk31lBO4KNmKp2eNYKCA3QAgSFOwdqvK
	 nVYf8iHHA8sxW/M3OhwQaZOeVpA6lpsBXkXeZoFg2obbL6/ZBvOAElQg6ucdf8aMyYroT
	 1mn1QJg4thiHB+opH4BS3BKrVD2cCpOL9Oe66Mma/VDWK2S6P9hDCfb/LlkMubEMZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t0UMvEd1HM7Wi4xpNGB1C/3gXclmxu+5YfeMSN2PU5o=;
	b=qDp+sLx0APp+h+ylfVU+GbS6BszQzDgO9miSuMWhtvcdiUXYN39/Zs20RCmNODG8to2l
	 bzwxp3GqBw9YY2bCSlmwmhknEbHkh45g0dyVbm82coxpIn2TAPh14UA3wBvYHyH+8NW4E
	 8Lz3bAizOjiE50JBGmHpm6v6uL0UKWqJmgZWceDi/NU1mxvwC3ABOtYZu4bl0YSCCaHI9
	 hlCDjIXvssjjXsN61tqB5dR+HqWvo73xfPKLtjLaa9038cWcn803FgdE3h+5T/xKhj+KL
	 0kZo4g+A+80Slt1rxbQORcUD0teA65CILJuKWRrqC5jr7z3Tp6mSWXER4+/8ep04FaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVZOuM9z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9477A606A31F;
	Mon,  7 Dec 2026 06:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9477A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eVZOuM9z
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746UH33297356;
	Mon, 7 Dec 2026 06:13:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=t0UMvEd1HM7Wi4xpNGB1C/3gXclmxu+5Yfe
	MSN2PU5o=; b=eVZOuM9zivfYYvzm/2NEH03j4Bh99NA0At8anbz1kALbYI3nB1k
	OT9m0hPzdMBeqAl0WDL6YSxvqmTWKUHpl6xg8BeYYwBk15VMLdmQZr81pnmJOqhO
	JCpG9NxxnrtSGr3Ra06WbqGPmlPxHoqlPbRo/DAIUTwIq+A1XkHeWTn2y8bV16eO
	Wt3yUrOBqwvrMLc25nsAZ5jidS0aTvanWNN0gAfVVFgXrrgisUkJ0YiAJnvSuR/E
	KlLOoztI0U9ZB9YyoHdWZp2u5lG+AasY+qcPH3e919tiH6gH50yuVMZdInG2PZy1
	Pxvr/JiU0mY9tJ46zt7MhFRsFuSnwq1fmbA==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwwwbv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:13:30 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76Ahkc3018766;
	Mon, 7 Dec 2026 06:10:43 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pussin-hyd.qualcomm.com [10.147.247.182])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B76Agpm3018757
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:10:42 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4706513)
	id B5F10655; Mon,  7 Dec 2026 11:40:42 +0530 (+0530)
From: Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
To: krzk@kernel.org
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
Subject: [PATCH v5] devfreq: qcom: bwmon: Reduce zone1 threshold count to 3
Date: Mon,  7 Dec 2026 11:40:41 +0530
Message-Id: <20261207061041.2195621-1-pushpendra.singh@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: 7g_Lk5ywwgHlwvFrL0Vi_kgO7bP5HkRw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX+SYfIJkfbAvC
 ea+Lv3XCcl8tTr2PYuvvJ5uXPfTIfrB1AOgMw09LDzpC4cUUvRXL6D0fHEzuMydueoRck6KhcJp
 R5iB2QZydfOgDIDUokVLIqljpbHpK3c=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b164e8a cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8
 a=4sdLLlmQ8mJc9YImkEQA:9 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX1srNpDZT1M0d
 1ENDvkZOHZSqebCCQwnWlCpwYJfswr8QqtHljh4eUnCcmRd0e37e1PZFEIR8SSMCxSHrpno3aar
 2AO/O2XYj0ns0LnpxA3xR6hMBIKrT5DUzIaugNt37ba8IKQ+jp1BtgG9KmhxocYRlRZHhfxasza
 rbNLLwnDGj6eoR7VZ70sLL+LkLMBnvZEYU0TTDUfGfM/sdUQKRn1MGksekW+8X9PDqIg8ljjoLv
 ZE6BKl+O8bdQT7ZHCZA8GqE4q7B9hzvaVFFF/ZdQ/fsNlabefaXcIrD4n8Liw4XiTSR8/Du+lTp
 bf/0bDIGgdTu744rKHHqBB8p5PND3aXrmIPBK1uplFTU4BdJVkj+GR9+RACm8WqhVijiF1/xq3Z
 mZ/H4ixNfvkK/n6tIbBWXwMg1JfSMThusEg9Fad5XJVHMxC1RS1pQymFQ6vOpmbl5qOMwrvM9gx
 xsbzOR7D6yFq4zzl92Q==
X-Proofpoint-ORIG-GUID: 7g_Lk5ywwgHlwvFrL0Vi_kgO7bP5HkRw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070014

Reduce zone1_thres_count from 16 to 3 to allow BWMON to lower the bus
vote after three sampling windows instead of waiting for 16. With the
current sampling interval, 16 windows correspond to roughly 64 ms,
which delays downscaling and keeps the bus at a higher vote longer than
necessary for workloads with rapidly changing bandwidth requirements.

Power and performance were evaluated on SC8480XP (Glymur) using a
v7.3-rc5 based kernel, comparing zone1_thres_count values of 16 and 3.
with the following results::

Usecase                         zone1_cnt=16    zone1_cnt=3       Delta
YouTube streaming (power)       4126.49 mW      3991.30 mW      -3.28%
Google Meet audio (power)       3058.79 mW      2929.73 mW      -4.22%
Speedometer 3.1(perf)           25.8            26.5            +2.7%
Geekbench 6.5 ST(perf)          3907            3905            -0.1%
Geekbench 6.5 MT(perf)          18636           18680           +0.2%

The reduced threshold therefore allows BWMON to react sooner to falling
bandwidth demand, providing measurable power savings in the tested
workloads without a meaningful performance regression.

Signed-off-by: Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>

Changes in v5:
- Update the commit message to specify the target used for validation.
- Link to v4:
  https://lore.kernel.org/all/4edb20e7-d0fe-4963-a20a-e5acbaf13f63@oss.qualcomm.com/

Changes in v4:
- Rework the commit message to clarify why reducing zone1_thres_count
  improves BWMON downscaling responsiveness.
- Clarify the empirical selection of 3 compared with lower and higher
  threshold values.
- Add power and performance measurements comparing zone1_thres_count=16
  and zone1_thres_count=3.
- Link to V3 :
  https://lore.kernel.org/lkml/14d9e262-c3e6-41b4-a408-3d12185b0d48@oss.qualcomm.com/

Chages in v3:
- Update commit message
- Link to v2:
  https://lore.kernel.org/lkml/d72182bc-f8d4-4314-b2f1-c9242618eb67@quicinc.com/

Changes in v2:
- Update commit message
- Link to v1:
  https://lore.kernel.org/lkml/463eb7c8-00fc-4441-91d1-6e48f6b052c8@quicinc.com
---
 drivers/soc/qcom/icc-bwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/icc-bwmon.c b/drivers/soc/qcom/icc-bwmon.c
index 1ee9f5ce35cd..4cf1bf30d6d2 100644
--- a/drivers/soc/qcom/icc-bwmon.c
+++ b/drivers/soc/qcom/icc-bwmon.c
@@ -830,7 +830,7 @@ static const struct icc_bwmon_data msm8998_bwmon_data = {
 static const struct icc_bwmon_data sdm845_cpu_bwmon_data = {
 	.sample_ms = 4,
 	.count_unit_kb = 64,
-	.zone1_thres_count = 16,
+	.zone1_thres_count = 3,
 	.zone3_thres_count = 1,
 	.quirks = BWMON_HAS_GLOBAL_IRQ,
 	.regmap_fields = sdm845_cpu_bwmon_reg_fields,
@@ -849,7 +849,7 @@ static const struct icc_bwmon_data sdm845_llcc_bwmon_data = {
 static const struct icc_bwmon_data sc7280_llcc_bwmon_data = {
 	.sample_ms = 4,
 	.count_unit_kb = 64,
-	.zone1_thres_count = 16,
+	.zone1_thres_count = 3,
 	.zone3_thres_count = 1,
 	.quirks = BWMON_NEEDS_FORCE_CLEAR,
 	.regmap_fields = sdm845_llcc_bwmon_reg_fields,
-- 
2.34.1

