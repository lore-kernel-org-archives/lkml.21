Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316831;
	b=AoQUE9UXvQ6ypk9QxwSSP71xYE2mT7fSQGiV0vtJ8Vw/ZeRT9UOIMoWohxmVCEeUFx7c
	 XoacPoYvBe6TBYgTDoLyHasu81LczE/BoXWFetmJa8h6n9tSf2l0nJBv5N2OV4orY/vWm
	 JyywQU+QQhmg9dVKNFFpGZOK2WvUTZ3lDSfQk7XmNSsK5IIr9McjfHWO2KAdy4I7lJJ+0
	 wjEI2bz2rFTASXNO98vf2twtaqNhH07E2Pok16Ss0qh14d8r+FjIqDkWTWPTKV5uYOFM+
	 xFMPpwXYa3mbaJ8YHxOraHmcs931Kuf1W9DP3jW+64XZP4IsYIKhWP131oRYHeUdtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
	b=4+5uurjAfBC+bcMeDkgd/cmoA17bSl0FFF1bb7puFPzR7DdnfzvHAEEtxdoVtxWgCVRX
	 Ge4GxAYFaURY1w9jbXy4WxBH3oRW8nN8meoiBE3ut8Wx/DjE0la8Wrc4yLWxne1PTcZZe
	 Wjfnu0jZR/AhyRxfY2moYBGQzg6NemY6Wl6TqOzjHU1ByiU5wABOPKt+0qopnhTcQNtcD
	 NYh/NjKTTvKC1HFlCxkkjdqvjRB2zT+A5V78loTYwexEZ0Cx4/83grMJQGZ2g0a6q1BeN
	 E7a72Pcb5KFpChWykkHcvMSlG61d1aB4Z1T9NT/C0nwEeA2WxgNTIVqTIiCtlcEABEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E8B60A261B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E8B60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeBMoU9H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5H3WmSY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmdPm2625370
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=; b=LeBMoU9HbhjVR3Pg
	lJY8CYtaTAFAW9Q1U/sL1/Nw76g9uiW2Y2oNBFTtNZVCTOuUEPFRFwHckwW7en0L
	BgppYgw10Lx2epS0lZokqd33AFjlqt2mbnLzt4m5+Vi582q+2bL7Cznc1jMepS5o
	s+C5mmZ3sbIVqaB2OHsYvJduc4Sd0P1LIeTYiwF6YEzbnpHLxddU1yHR/+cpkaCu
	z+BZzQyGAJZqeSV7UN+8RUJusOlFnz29PmyWtlGbpVtZrgBy1SUMAzm+pl+ZQ84l
	hIgew2EszDqpfpy+BJsgIDxG/xybs/0/LbxRPSNWIBN22Pq35QZezx0zUKqzJLS8
	nDkZKA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2ajr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3bf3so118295885a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316830; x=1796921630; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=O5H3WmSYs8BrBT4PZv7ni7HA0ddW92rrYQPOMdNEhOe/MLf9C9lhIL4zYbnhN0Kar3
         HmA2VVjn56IIEBcLAyIZ5IgAv+6idd/jKO/bJu3yGbrvAPggecyFyp2KMhRno8hHYXwM
         dNnWXHBBf8rBuJhGhf8OcDYo9WKGfYiR/2fyqpD1wAP+QceMi4E8OopLeLLuHqCP+DhM
         5/Q9S4JIzaHYhKaM+0dZMG8e9WPGJYNroZHzPJyPI7o6NC4lpBB30l7qbxWok3MapZox
         VqVTkzoz5PJqSjkl/DTfST48NQkf6F8paVUuCOEd2t/mVnEf7v4i+T8agRnlF2fQkash
         2EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316830; x=1796921630;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8F6NOXZbO5+aBuyxtstfEHLDrLabiSsP+3Vy3TAHes=;
        b=QNs4+Tn6JaksLGamiNoN+XH0q6t6TDP7zM5IxCeI+8GBdHJSQiJygvZSMl0pm8ODz4
         wfUt/6PO5SsEKk9RVSp/E4jPcsVEp2JWAsZmOJwDHR2tejPYGHDWPy5jCKt0EbBeUXyM
         BKK2t3zm8ZX4Kln7HqSWQPugvgkjOBuBv5EvfaYK0C2pld6HNy8GC93d7EhWpPVh+/po
         msSbW8MSWi1vp3fT13Xn7r96JxIft6IPXSs5D0kepxtpijPDeXnr7+xbjtmoFqamgnyv
         Xf/uJptMdEB2/wwuLBg9U1xGXN+dlOE621t8TQUe1YhWo4F1eg4dEmrqDP6QxENzBOfk
         BT/w==
X-Forwarded-Encrypted: i=1; AL+hErEtZybeBzXYfmst5YBcnoAevRdK+HXmQH9Rzou2XuexBDa++csKCokLzztNilSqhh/rYab0Nmw8Qqr8peU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jQSjGS2EZI8cyCauOVRD2Ng47oFDZgrTSHWCBKhaT7HzENt1g
	+iCju2wNzLw45lmsioeybcjmwAdyvu3mzTEbxoL5I6y6D9JvX2NkbJFr+6XgPIOBKbFCxt36q8u
	DfLlA86QAQLi3aRhZF/5Soy7W2lkaJ8CpIa7cyR3nRjVNHdfa4TyVUDs0IidFl1jcBfAtfK9X6z
	gWLA==
X-Gm-Gg: AZFdTZcZLkvJO3OsDiuddXg3KdjvKgEX9zaxvqMJBHvNCXrGBVWkhfzuHGjjkSLDADE
	eIUB3KfNu5s3ak/sAaysJdkuLZZAWHUdRQB2OQ7GAUO6X5qRfnSEZ9q1zO/dtDpCl18sXLOw6TY
	Ouzb815f6DXwJ9xKoo3gKIXjM3tATfgcppNgQHGTQe4PCG25iGB7nj7mAZIbFickMRISUM3uIAH
	RafinajJwhcQVhcGJdqs3J7PMtGoLbtk0GAOSWgLfaNNoJoe5+rVVMo9xVuzAtOgGWiFrb4c8jC
	BPCRwrvbR6zBBUH/uJpWAOcKtc/AyK/iFijWulGlBiGSqm1ZKaWxNKH2tL7XYWFkF96P0x87ZJH
	9jMsKZ7zfu+td/uXpr6JseS3BqAJh3PqoIuicQmm2vVmHIy1blSM8OURmBFR7youbnUW3oFIBiG
	yXz8sLBmptMuolsf3y9dU/D7Xu+O0Tl0+WnmtAw3GJM4hJobu7DKIZxXG1l9AxXVSgal+70xguX
	SP3UIQHNK0O9I8fl5XGXqirmvo8
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586291385a.64.1796316829758;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93e:942f:b8b1 with SMTP id af79cd13be357-949bab0eb61mr8586287485a.64.1796316829238;
        Thu, 03 Dec 2026 08:53:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:42 +0100
Subject: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX2Lawm6xr1chO
 1eCXyySrM2spT7yYZzk+Wvwg2FooMSNv8JqZudW/Z7EnunlzRZB4olOTMkxUCnjX/qtCUOp8Dp6
 iMfFkNhC6qsHCLE1Pdew3WPZAfABFFspYqAla/WOLXPOwX4X7ZHhQLr8zbodEaOhTdFCABsIO+O
 IhJQ22czsp7pvXQFh/UE7/cxghRn/KgufKX3QZy7Xt21e9zytHvNRn44WM0Uur+jC1tfwjStCbp
 i4wx32RAXeihiFTS5iX+uIH0RDkgk/fmnnnK3JIuFeG0AHzF0e4L1+ywV9or3glBUm6qNYe5GaS
 TZHNAB+4JnHT/cbIB9kKQ9rjH55hlK9EOBpbHkdyCos2Vq/lVNUs6jkDJusQAJ6I5+NcEKahqNs
 XWroBHu1ACN9ujhKF5DxuVRfgNInqW1mLRq62cMySOjvGGjuUv1HzaJFJrH3FFu796l4ZWsuJrE
 x+qIltTqXoIT17+YZRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX/g63vTChtO5A
 Tjpgiiqr5m+TRkhtEOGlOj/5aF9VD8DBomqu0CEQeV7qEzET+U+Y/U4Eskt0q47JBVgJDbNtc0Z
 jH7sz0/dAnTaC/mtrNXaAkQJghhSh7I=
X-Proofpoint-ORIG-GUID: U6vgtVqXiQCV4D05E8b8XiZ-JACnbBKH
X-Proofpoint-GUID: U6vgtVqXiQCV4D05E8b8XiZ-JACnbBKH
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b119e9e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=uYcjsKY6Ai37ZVY45MYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
on every start of frame. Implement the sof_ts operation so that the
value is used for the frame sync event and the buffer timestamp, instead
of the time at which the interrupt happened to be serviced.

The register pair is latched, not free running, so the two halves belong
to the same SOF whatever the read order.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen3.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 5dce6f722d05817f43341d22560cbe32def08cf0..5da77dcd3471033525f6fecde547892fff5965a8 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -118,6 +118,12 @@
 #define CSID_RDI_IRQ_SUBSAMPLE_PERIOD(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x34C + 0x100 * (rdi)) :\
 							(0x54C + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x394 + 0x100 * (rdi)) :\
+							(0x594 + 0x100 * (rdi)))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
+							(0x398 + 0x100 * (rdi)) :\
+							(0x598 + 0x100 * (rdi)))
 #define CSI2_RX_CFG0_PHY_SEL_BASE_IDX	1
 
 static void __csid_configure_rx(struct csid_device *csid,
@@ -391,12 +397,27 @@ static void csid_subdev_init(struct csid_device *csid)
 	csid->testgen.nmodes = CSID_PAYLOAD_MODE_DISABLED;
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
 const struct csid_hw_ops csid_ops_gen3 = {
 	.configure_stream = csid_configure_stream,
 	.configure_testgen_pattern = csid_configure_testgen_pattern,
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 	.reg_update = csid_subdev_reg_update,

-- 
2.34.1

