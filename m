Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594984;
	b=pfSs3AY4m4IONlFTj2Cn9CTZoWpng11dPag8UXq/PaN3j4dVUdQdh67MYxwjL4mtt8Vy
	 9IaOWdur8EyHGSy2YMQ41N63/W40G5Q2QoJhysM2T0TkGBd9AZuIYSYvp+sIHb+aPdlHs
	 36Efqs+rRQ8xKt2T6HAhMt4KmT88yJUWGh5sDoeMOZwfAYmpu0YagF53p5lHTxf6F7uW4
	 oyTsFp7XelQUFytPIYJzLjNiaIaK5TNR24z3M94rQoBcx5oSpgTWrA2C3xeSNwqzlQUyc
	 /I0uXicssflro+OoL1EKkfD0Fpea7C6+4gUV/wuxg+MC1uY44x3tQ8SR/HqrF9FxyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
	b=aZFkZQm0jGxYTQqqWDljtCT4m8AdWew3yKsbaQe5530GQjm7RnnrAX3D0o8zsUC/ps9w
	 Zu7tnbztj6eSeoXJni4kqW8fvLC8Ue8UKH6+5BtFxQnmWIYL0x686i+lvnWnLwZZSz6N0
	 zjMd0TBT0cFN/M0MKvlBjWyuDpBtEDm5lIhEfBd3VlMvx4Bx9/NlBeUlBejI+jUx4tBe/
	 IRPcSD/yP7McToyeR0Yinggg6k0dr7AYcWNuGgPAo0J69kwnVeUKvrAvN27hi25QmSfu8
	 TomVxo7otES46axV5x2ChcNP1m7k7SlnT/BFkCmByl5APZqPJhOsBQ8TtPJbt0gjtLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGALR2pN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWJ9pSSz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638FC60A3820
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638FC60A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGALR2pN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWJ9pSSz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsYv2436770
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=; b=TGALR2pNFPQA3FbN
	UIgGTuWV7Xdk1f5+VEIyQk9gcX1J1cEpR3yBXOW+kIczIJbVEvMZXOCRE1lv2CLF
	Hz952x/t4xqx7exuWn5Pp5/3SPL+Ak6GDWuw+uEU6c1FfPy+gbmF1j0ONSj2oY/4
	No0uSgi/AlVLgXxlGI3EB6ggr+QZFiC3YFMEfom/uLUyFRsNmx//X70vD6plYCUO
	fEfmslGW3u2SdsvCWU9Eo80VZHNYjTu+LbJg6hkC/3HzFoR4guw97ZQzanhgdf4t
	5X8AnpAWaNZsV60XMZeQl2leTiswZkp+CH9OryDySTfC5bfKaH5B1SI3oWtunmLM
	2qrd9w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2fbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:23 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d32919a3so50739546d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594983; x=1798199783; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
        b=RWJ9pSSzNW8cDebzWVSvjCmnoRoSBQ1Kjfqxoy0t7CkzzQ0PGySrTL1WdZ0zadkG2f
         XmEfvpBhXzL5CkkqGM1XH2NJunT5m/cYB5A/u7tUjZBi3y8gTHUcqjaDNIkUZf/W53lf
         2EqyCZxZ2wMwu3CVQHdEOfMa0WItW7R1lj69PxgBLxZ7FnfTHA9NFDklUPq10EftPR3l
         rUao51BHamIVZ92nUZyle0FTPw48RcrZVstihrfkrcIxbU5YhIwlfLHicwoG/kVJDXDl
         s5+IYmTWb7np/MSrFBUX7fzEsNaFE+cZjlgfWTkzntMyKqtuNQ5xoNzWpSXbMLGVZgM/
         s17w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594983; x=1798199783;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ktd71DpkWEY9H9LuUCUIa5hx/hTUGXBDbwVLI9iAsz4=;
        b=rurNG98NnL65PEGtsJDFD5u5nX/ml7QjeaMp4KbZWEBKsqNVn7yhysuHbYsMLzVPpJ
         9SwbI5Qkb6ilM9AsIcFlcEzC5rsC673L0JN8AY86ZhFNeSTkJMlmj+VwVx/b8X7uaZ0Y
         Gzatc4P9M9/sITXRJ8RswZmLBbCwZifbHJC8qneU7CjmPQnRMXPb4f3falECIZa4DH4p
         3+0F1oyy0xOOIlrQ6ezACbVMtkP5tMgZZouxIOABfq5Q2oF2oeTwFH6WrclHKTYNWJKP
         M7jUsk16PH2qeBuqpcaOeCecw7FzLjBCeZ76URtp5twwGxMPV3+u31BAtj49YyJEfJc9
         hxGg==
X-Forwarded-Encrypted: i=1; AL+hErFqCQCqyXny8oWi3RhYelf5dCxLRe0/bAGLRuEt/YBh6yXoGzMoTm/okOrOQWbweVXQVQebc7lOHFmkJK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Nu1hCj8ixCNCShCwl4KyyzPk5fkFlH2D6YizwyFwB8N6pVfb
	+Cq4AU21NQPHuC703oZ3kLv2tBHXcO3xrKarwp2FE1r/fupdAA0AMKLHEzWr1PYnYQj3uaMA/pS
	PNvHN8EhmMXDD2giv7oDjpLHpqQbCyGyts+ijE9YS88A/yz1YMi97lM2uToNfhZKvSxM=
X-Gm-Gg: AZFdTZfItid0A4uJXOugexk9tuxmXYXxXWFGr+2xH4Z6Bnvry0cjp2bNjRniEyCf3cL
	mpSbMW01G9ewVzLW5BQ7jOjvCz5Sj2i2FXJC4yOv8A4gkexAYfsjFrDRYTu9E9cYMfpt2nc4c9L
	3nd5UffkGpeLpFsnc1kU6PSh9wCmlMRHIl5EC/0jyObseL3N8vZZxFGvpUL24w1H1obapgMWR44
	WXfOyoKNipkug77P9edkAde1dqQGDnzhHF9gZiUeSwOTusKBMpiWZqppm60hktuNPUJKCXZ6Edc
	UKZEL/zn/dYeaJSpNHPgTC9GG+EEvsjU8p/GuNRBadb33pxoZ8SlJxr1V1JFj1U9J8nclDhVfN0
	RqJDJwOQzS2RMxevvIZqCfVkg48HlfIFCVyb8PLMENJEtbLGAVaQ/SPoY8ryza8NyxbzmoRxSM4
	yUE/vfhN6nHUjzHAWiSrUD6ck02Q6Nbj60lemhNMxqpsA2e55eQMJT2sg24CAHjD3YC7q4YTV9
X-Received: by 2002:ad4:5cec:0:b0:924:39bb:387f with SMTP id 6a1803df08f44-9245336eeadmr99885006d6.22.1797594982763;
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
X-Received: by 2002:ad4:5cec:0:b0:924:39bb:387f with SMTP id 6a1803df08f44-9245336eeadmr99884676d6.22.1797594982168;
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:40 +0200
Subject: [PATCH v2 17/26] media: iris: don't signal end of stream on a
 resolution change LAST buffer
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
Message-Id: <20261218-iris-gen1-fixes-v2-17-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2239;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HgZ+cBcSOtlDZeh39qBTYpFy0WClhOpQwQ1wk3OrGik=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR85qCbbDRTMwYSksDQHJRdeBBkNsqVXFCcwC
 P7SqhY231SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOQAKCRCLPIo+Aiko
 1fXfB/93NeouMJRkCo/AoYBHw7MDx+s+gC3ZuhXpT3IMR/Ob5dkKqjXrtJi7YKBN8gMtoeEVrP3
 BxfaWcDKjq9gPaPkuJvhbKMHRqIGvXNt1gVQKoXv1wo944TN4kTGH6seAvq1bPMqPwAG3onjwQA
 k2NxGYIJWEKM4H/fQDeCaXuVQNfM1NQ1sFmdKCr2cJDvdTStHDMJcsg3MwNXiSl21VUgyR5LnWa
 sNGoQaQm2AbrUxX0Uh8hq9LOHwLPo1TybRLCzC64ndtal7BshExIVGjIxMiEonUC6n7/bT5zcCJ
 zBy1I+XSp00oolfKuryhiRvwHtjFE5RbpCYfANoVEgiG5cR4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f67 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HCfOW19tE_2dJwMoGqoA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXyWtwIidjUXTr
 spIyLr0f/tjDnFwvi1aZiAXkQ27/BndLOJPg1LhJzB/CdcbiFLcpDNbpRNKqOUMJMan3bU+b9RR
 QlQ6Y7ol8wbUmfVdQTIzbhBPeKXQGASuPohy9nl5jyza9ppEcz1HTHpM7a+uD61zfEX9snG1eh7
 XBUHVZk924U+wch3ESbqzw7h124naX3g7iA6yQlR78ZX5gLsAhhBtDxse4IX18Wl0nynShWLjXr
 KaQGsz3urZUXf9sSQv6KK6vuxRHtm8U9gHKvRP1J5n/x23Jhi6nOrloQzG9t6KEl9iY7Rwiifny
 PIjZdYt45UJTZ3kai7Mc2QsKCGzDx7MvIE9odAl0uMiGmEH485r2Ymv8/sev8tMNd1zFHV+Pzfb
 KwsTFTkeVI69GqIMXLM/HG3VhFsKeMlY7AqPW6lwcaMJGDuzioAFLD5VPlLTarBC19EaP9ksZ1r
 h1I0t2K3Om5PTbV7ysQ==
X-Proofpoint-ORIG-GUID: 5MT4ugSrXghlbujG9jSTniF9qlbUIKlt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzmJxG40UFZ+d
 VCIkIox54RLV4qVJLK3yIv3Iccp4mtKrpmVoVWl2nEH8W4gFXU52rO+yhMGB++r7WfWMVkJWYwK
 KHoybsMpafmDbQxqF8oL4J6q4w3cKRY=
X-Proofpoint-GUID: 5MT4ugSrXghlbujG9jSTniF9qlbUIKlt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

FFmpeg stops decoding a VP9 stream at its first mid-stream resolution
change. The capture buffer that ends the old sequence carries
V4L2_BUF_FLAG_LAST, and both the firmware response path and buf_queue()
treat every LAST buffer as the end of a drain: they queue V4L2_EVENT_EOS
and mark the m2m context stopped. FFmpeg takes the EOS event as the end
of the stream.

The LAST buffer of a resolution change only ends the current sequence.
Send EOS and mark the context stopped only when the LAST buffer does not
belong to a resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index bcd958fd97fc..6137666ed7d7 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -951,7 +951,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (vbuf->flags & V4L2_BUF_FLAG_LAST) {
-		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+		if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+		    !v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
 			v4l2_event_queue_fh(&inst->fh, &ev);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index e9daa3a765ce..54792b48a832 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -347,7 +347,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vbuf->field = V4L2_FIELD_NONE;
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+			    !v4l2_m2m_has_stopped(m2m_ctx)) {
 				v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}

-- 
2.47.3

