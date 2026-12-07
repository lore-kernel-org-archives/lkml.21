Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636331;
	b=JEu5WBcoKYPJBxehQqoscNxgfnpddbWMBcGTLLSSr/5aB+mJqY3rJW72av83DzBFKgWR
	 dZJT/tjAUWyNjNrWenU6EjE/9mcw6143zOLbC6+CK2p+iQeyQJrPyyQqDAAIJlik9L59E
	 MBLCKPKWxIf3Brfkt1ZPQTjaRZFmmL4iooBBxWklDzmX8KQ+psZBqb7tbXVXjeREMho6j
	 rXgRgTOfMXpNYZ1vaOBEw210h0bncta84yF5qO+pPg/zlxpFkcy8x+4JLNFlPv9OQhLLk
	 3zWOmfOoMmtcQDE7ktBRjprRzmGsWxBZavpgWUdIn8wV0UiC5s+iYzGeT2f7hNhsECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZJrt/l6KcYOoH9DUHgbILdJh+sZrnHI/5EKDNNd6V5s=;
	b=mIwTBxNfW0HCblShZXd8fP8A+l7tFnwMBrBGu23J0u39bwKZ29cpvgwgw5mIoTyV6GkP
	 j1sBHjwxd9jObu75SAArgWZEY4olNtWPv+V5VmTxd4TxEwXAswgWe7pcbuAD5rRFiq4lr
	 t5SvPgM40To+OuPZHYZaA2LKT6RhYvoJ4NFFfr1blHyALoRF79jIdNX2H4UdbKKAXBPzG
	 HmbPWQaQtr9I/CC1NFkVJPqxqQyzw25z+R5Lr7NiKfClBBvVxuxm1xwuktNyWGy/chNHo
	 R05LewTgXPFR6PdaUm41m7bszzFgt9PRtsZ3wjgzEoN5Zdna4JHhWNEf+rq5isfObZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q+pSnKSS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33E7606A31D;
	Mon,  7 Dec 2026 09:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q+pSnKSS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0h1904282;
	Mon, 7 Dec 2026 09:38:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ZJrt/l6KcYOoH9DUHgbILdJh+sZrnHI/5EK
	DNNd6V5s=; b=Q+pSnKSSz4E6bfhO9d1GoUOqSCHwl/nP/Ln4lKZyYimRs+x7wZP
	4uQWUeP99lqQCF3FL+J2rNecv4L/r20+biy1Ap3o2jvLT3WiKno+UfqaYvXhl2ro
	Fbjf/ga2usHpbGg0/lIBXvBS7TO1WhYuCh9N6gI/61ZhwXKrHK/2s1lVt39gFlOy
	djqDY8S0A7RTBVqosVlcF2JEFECr2uwzz8lxRt67ZZf1LCPLThkt7utgbeoOWOvR
	sGCl5zLxH9tzEoovUsEstaVHArSiFzVA5c8vNPb8B5LrUUXVCgSrMlx9C9Mwzr9T
	YSmJaWtuT6YgYV9ID2lfc4Orv47qAVjqhUA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxubq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:38:47 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B79Xo1Z670931;
	Mon, 7 Dec 2026 09:33:50 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pussin-hyd.qualcomm.com [10.147.247.182])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B79Xnbj670925
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:33:50 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4706513)
	id D73DF655; Mon,  7 Dec 2026 15:03:49 +0530 (+0530)
From: Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
To: krzk@kernel.org
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>
Subject: [PATCH v6] devfreq: qcom: bwmon: Reduce zone1 threshold count to 3
Date: Mon,  7 Dec 2026 15:03:48 +0530
Message-Id: <20261207093348.2764152-1-pushpendra.singh@oss.qualcomm.com>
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
X-Proofpoint-GUID: 6O3XkntUVqS2uZr4qDtvBk-mvisJyGXG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXwaTJ/HTUzjOD
 oz+42uCT1RFHAXGLd4js4RfamH0N/7f1baryth4A80Q/rxiti1MpEZU26MM+Py1uI69Xmw4Rbo/
 Hoy8zIFXKqfcGVn3Uig4em8zu6oqOy534huDOuiUF3poP4OmE8TD5x6KZsCXIjwbQbhFIk+GLMh
 Cs8F6Jccor4mp+b/1VfUf3Ts89B4H1rC4zl8P/eaW8omPh+DkwGKe/vNDdJTN4MksBGqGCV0Lsu
 j47upPAwFsJajHi3H9azWbp4i7S/LUgkV9t1+f0fS2B/JjigTZTB/FfV+7ZUjC5v4kC6E0RKXX/
 GY5jXovFBuFhg6jTlz+3cmZEQtotFxNtEPCr/whte6EwiBAWB6Sf8iWkUNVQAq6eKQ7KBbFaGKE
 MM9y7b1ckkJizsvaZp4azPiwQyN7vWomqNjOzgJgGTnC4/klG897kw/Ji1I8HLLn691uOifvexT
 /ITzotWqQQs9Xnfxzmg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b167ea7 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8
 a=4sdLLlmQ8mJc9YImkEQA:9 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 6O3XkntUVqS2uZr4qDtvBk-mvisJyGXG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX77u5jgVx3uoH
 XsY5Dc8McLRLDlelt2l+e/FdUEzRppkxfd7BwXymakV/wFNOzxeOvOuh3/YstGBQltAMUICdsmU
 eEaUtKCWiWQLHg5VNy+A30XLduE/v9I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070028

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
---

Changes in v6:
- Added the missing changelog separator
- Link to v5:
  https://lore.kernel.org/lkml/99c3b96a-e7f5-43a7-a682-49c16459a957@kernel.org/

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

