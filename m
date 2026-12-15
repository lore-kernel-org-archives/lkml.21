Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330307;
	b=Nz/+MTa/0qH62HHB1QqVZJaNCHsaWAaTvSKd/BMCX8+P1gLiEMZn8VY+wOKB/bnSlA4Y
	 PVBxoSweglJe0CvmO9R2C5QnFWLQeUyd2vbEUYF6C/foOkPLZiZpHr5SLefliFdGTJ12F
	 8PqZZz+RBJ1JQ4zERpARV3HNd++XRoSh5vsW7oxana+HGyOyLhNuCSUnXUdr3mi+GbMJP
	 uuYdkch87tKi2ZKvI3GBKJkniPZwG6duZhI4+2i5yu85EGhpi00DoaRQZvrJt64dYuptL
	 NG4ns8VZv6CDYvWlj40X8LDli8nZF+NrUHpE/HYdOiAT6Pwt4dywgj+qDqv90r5aY3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
	b=GNByGYoC7d10h/naSJAGuNIMrYdE67iJUhbEjBAvjx6AbeudRZD9nmqM0R7m6wwxcOIi
	 TpDLlxzf6iVZqFwVAsXykh95X0rRKlekcTZJkJ/U0RFOC3fF0dWR1ME4euc6lAwf/EuWo
	 DmPWw+W0fXaqaNL9oNISSyg1C7ILZKjptXgNQlsvFzQDlarauDmLSh7oBuztBNZMn8C4D
	 Zuj+JEuAP63IrBLT9f+tzzLb9rdK3FfgcMK1L8vEUh8phFiXZxGtt6z4Aldp6JNwwDHUX
	 Z2RkZozwPxrCKO8uTrIwTKFhIAwwsPBbql3gifFwg/rKtmNhzjSrBVdqsgM3GUFl85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6EB606A6B6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6EB606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF95Efx2762996
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=; b=KVDXrd+qWfKdNKR7
	wfuBpiiL8F9623e7hkRwYuJjwsp4f9XTdv4wacW/dt6ULCJIQrbCX7REPVHWaEm3
	CC4bd0sWCdePwR+08DNapS7eYxd3EMC6cDBhIjnedyZiH6ojBiluAgc/h9HsGpLQ
	7/hOnty4T1YYoi64lmO4W7Fkbqg2595o3lZX39QHOUqpPk5i/HMRuCIlG8C6P9lY
	5ahdY/KmMUb7KP9UushUIBLjAzEM4bp9I6EuXeSJPN/yAuWdJddiEkkHhZqif9Yp
	Tz+YVBTWvL/iZnIN3yTvhwM8GK0B0iGw6h/LsDbPrKdDzui7GPdxwB8d+9bP+qXi
	+rTCJw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sasne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so11021051cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330306; x=1797935106; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=CmsSe91om7M63NAPQsqcDF5Y4+9oGA6zYCxnRFYvdN0ye7GDkt81jjAY4Vlv+pQCRN
         63E52ch0q60Oi1S1DtF3UvphSHrBMBDCJzsiXYmtgnWssiQuGzyztQOMfYP/RxdnVPHP
         o0I3vZoppY0KvB4nBwVSMu5VfDUm29XbgueoDk64Z4T33wO7kQ0u25pOCKSTWEUJt3oL
         o/IikljyRWsrLMrC55HdiHZA30yskrS0YgjTWixTAMLsWzCFynWUdR1dgrm6EKBxBJhg
         kkbvtSr/G8N23zD9VvlDDQ8VjHSyWmnSoVSH3hBPpvB111i1Q6nHlpKV8lVe2I6fXMUD
         TodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330306; x=1797935106;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=QiJCqFKq5YoowpZTnxU0KNEfwu289wdpayTgC3rJzUADm5KxThjriTgPyFYUsv+YpQ
         6Fhw7/Ok2Z7vVPxNQ7yXUZayjLl0hXGX/wtevb6m5o6YpWCELO0zf9pPr5WRpltkuaMd
         hIqSn4XJyxbSX1hlaD1pbfte9ZDFxxkWd8tA7zJ+grHgh6A0xjZRwdmcAqDtUtcmQM0u
         bHvmQZlTfYWITcj+jtv4GJQxkjBlKOSI6iiDOJjUCK1BehgS9oV8bLgqaUBe1E7qg9kg
         WT5Vkx+vkF32dbzo42iKM7cdzjLU2JFJF8mf57jCCrq5fE1nFND+W0sInuLxe5Z4PBOe
         q+bw==
X-Forwarded-Encrypted: i=1; AL+hErGlw3TcAqgVgqylQBprXMLz9YBQXplqsbHAtXgpggPg4WUK+HNivjL1S0gEZuvntbBhFGHrjMEnDEG5noE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FToC69KFMujv4p/H2U6oqVQUy1wsAX9QC01LznUgZBCajmmLu
	alJGl4UZdV17HMr6NH/Drt1Sur6d01kEtCjJAM4WWaSruK0hNnZSSOQCw7QemwZyGtgrL5G3NQD
	y1xegjGJbLzji4XuQypwV4/rR9qvsDoAVGy+mlHTUxdigals7g3aMdDLOMu9PUj7IPhQ=
X-Gm-Gg: AZFdTZf3inEIVwywKBAwcfkMuQkxjdw3HSDixuw3jWie/lPccHhLAliO0tcgUefvv0u
	b0khBS7U/CpryyzPjboG2jkNk6w3WLUtYdwh8GatCKgnsuUJScsrLhsRidA9kHd+xX6UYDhqEOV
	Vh59iOMRwgtlFAWsB5Z63PralAebomS5zWjmC7EcwfyoIgrgadI58GvjAAsowL/dLcgI8SMC7iD
	srRtKGrW5fD0aTskyPDHReNMkiRkuFmRM8bSqF65bQ5QOA+mr/diZDfn16OEXYKPTWNDAJpIcLU
	5xbmpatgpmTHLJLp9+kUbPSEcQfCfqBPe6A/eOt4V8E1r+qo/iSp/y+RP5e9nuvDJxStlfaNJmF
	Ak3lEVi2W4bigJ/ZykUnMvzZpg7ldV+PPDxM6p5K/0+Jsea3MvBYSeAWW5li99yJPKhk2of0xUw
	t7yoO74A3GGdASM+psQXNvu6tdThtt0Gu4DkbT25L0u+ctHC+kq92AN1ZouNyUTN1gs77hutxFg
	olVsXZQKO+5bFBbTw5nXQK2VKx2GYuUCcH5u5Q=
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631671cf.38.1797330305628;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631471cf.38.1797330305018;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:04 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:56 +0100
Subject: [PATCH v5 05/15] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-5-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX/H0o+exsNDYC
 MoyMFTlvmt8Ny80uyzSFQy9upl4cZpXed891/vEO9dFEfh2B6mk4IFM/ID49JLJURp/jvA2HL/5
 BssIUUpgOSI1dYodnrXJDMckElfachw=
X-Proofpoint-GUID: 9oRv5Id_WLz06MAqm18PZc9jsAqHTs7h
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211582 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 9oRv5Id_WLz06MAqm18PZc9jsAqHTs7h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX/LceyTjF93Jc
 E5MUblpPkUSzYvrISbEA4RELzHTGpc+Zo6JSz01X7uA+f2yBeyLMOtrStnhtW4gwE1PVc057Ux+
 aBJWWpNaZvgFmIbYleLRoxQ2UtA8RWM/irbrhNE8Hvst3E8wTVVy9em9jcg7JISF1sLRGnsZ59C
 lkTSFBrL1VErrqo1c2I9943IR4i1Dp1Tvc2qEnzGwMtcQkrRRGMPm7E2sRfBsSYQGUu12H70bxv
 DBYWAuMW1U1bjkU4e14fwFjykSiXPSO1FIWJXWUGRRMWQ0OD4LXItucaTZMsEbn+OrQu1sQKjlc
 dfpw70PmUSqLrR55pr1buJF+pY+U+kLpxiit0DK5wfWpEEaSKm23ngOTwCuwPwNiZV47Qam6tID
 xWbj8Mvs7asCJHmvMEm0/o+ZJ1bQyPHd/HZuts422KAGE0W9e0+oc1YcHP9ARhy+mfRCrmdZ905
 aUFD6VT3NzG/87uFSmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 429576b108c5292888c527633d9ac19682d06377..858330cb1e31876fa8391957836a458289f3d0e5 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -380,6 +380,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -463,6 +477,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

