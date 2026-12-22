Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908754;
	b=w4BgfSDGp9sdjcTjdtMWv7Kakdj8KK7/FmDidfGALCp2q0T+f7HHjdQeoc1LhJiKf6td
	 jNo5cL6WFFECw9oExWCw+LnA/ihKXDr73Cdxo+w6NpWsWspjcQ536P7cigjC1asb3Iz3I
	 dq6OAr/pGTeOHk+YuUApWjDFWLkznHAYB5wHb88IzWE72n+7FbpVXc4AlEVZJpfkk3THU
	 37UhUxLzxPiq/3D3S7MFB2oczgSKZTosBMLyaqbAYaD6A/xy9Gp9VKOxz3oeFs/frfhG1
	 dFv9c1ZcfPqQWLagI+BEJFWty+l6BP8hhkF4WCovLyI0TbogWnH3xmu/4s8RnwkjNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+NMLrYyodI9cis2zVqdAkylVfZF7ciDgIT7D/+Uh4tg=;
	b=2h8+K2dl1VcFfmBDo+hBy9SN2ufFjt1/3hBKSyPdWo4P/jXms0LWEqwm9Zghz1kJ6g79
	 n7zyd20ncTvwmeO9OSBWyr2/PZdOZqezOGvjUfE2OPpt2gjahOMR9FswcP0KkU2SPD369
	 AoKMFhdcmaT3tXFNn/zylsRTpsB8G8yR+1HH+KO4UUH2Cz4sviOBS/3koAc3Xfx8jxZ5u
	 S1U5dvpLmlCJ1fkEZ2w4vGQwO7SJ57u6zNL2bwjl8iv5JVmV7Bk11gtYXr8Dq887R3wDH
	 YE/C21NrfejQYes2iEJo1Rbn3WlhS8zJ1p7/y4pPnuHH6vI/t26V7YLY9HQoaAKAoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3Zml2BF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TS1RCG89;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2866B606A6A2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2866B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3Zml2BF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TS1RCG89
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kJZh1880404
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+NMLrYyodI9cis2zVqdAkylVfZF7ciDgIT7D/+Uh4tg=; b=F3Zml2BF6LcfoaIs
	rnzlYJ3gLWNqT0wmvbfH2RqZACYvaJ8jTjAateEBUmXRGztMiBClJNqG65tuAiqV
	7QfsgCstivR5kdn7aabKsc4tSJWhjwhkVXekS1nGiBgKXg8+fImtgmrHoPU7h3Yt
	cCUiCsAmjcw23bDWAGPeWJU4fYi+wrELv/+WKQ7ypBCoePgTngPnZ91W7/imNaW8
	65A25aOyq9y2lmsvD2xChBXv6392IJnlUvxR4Z9e99xgqWvNSu7R2tBglrtaFjUm
	NBlH4g2A3TL3umsnfMlTuM8oOCfwEof2Aun2o8IPVY5YuWb9I1HZZ3e3SBr6VVnM
	2m9+yg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2am2wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:53 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92492ac44faso4510036d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908752; x=1798513552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMLrYyodI9cis2zVqdAkylVfZF7ciDgIT7D/+Uh4tg=;
        b=TS1RCG89CQEHrNDRoWp1e25TKL7IsZM6ZtrTa0T46Q+SIiEa63uwOcWnePYWtc9QKd
         nRHexHOhxXrztiNOGGPPiW8pqImm4GNpGxE6RKGoQRdB67t/bPLpBIuFqR85cp9eOegG
         UxziYNIXf3G/1MyWG2021OKJdb49yOVBTnyzsbf364f8AsiNI5n0RMON7mJqfJtTl2Z1
         neIBh7lFCiCJigYWLLbekNsy/pSLhG2rcza0xJs5Yu6fJNKW6VQOiSgdAXFbnWhGN4qt
         TeNJmhNHr0r2dTEXPd/1v7BI9m4giz1RyY4aytQ2C7DIc/Q59LOQQy4cUtDOTSVNFFHj
         38Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908752; x=1798513552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMLrYyodI9cis2zVqdAkylVfZF7ciDgIT7D/+Uh4tg=;
        b=YIGe7bXpkuyQozX637B8UzH4+YkAept2GsDEbEBQG0a4BKEKr9WAx8+aa0PTzlmewl
         XzA67cKt34WT+RyJmTJ/s/GskcXQCg7E0wVcx9m/YOrnCMFIDMH0ED84YVHi0XJjUTph
         ZIS2b+caiVu3k7jSyD/ln7GaVb5Kf4g/TzYgGbAejwSr3YTzeEs5NguVqv6yDykE+aLl
         x7qeUyPYC6QWQISkUdXD2vF8WNBv6BdRYyakU2KlpW39M9sbDIZ6QBpqZlf3X78b1Le4
         bmxfe6HjQAaBJyql/R/Yj84DG46hCgp+PQdeDkFvFPQX/DAR100GICI5akJ811mamqSr
         mYuw==
X-Forwarded-Encrypted: i=1; AL+hErFuz9Ha4/t+H3ETPdsTGSNjNEjfS8DeQuHljOKZNC/KuSrn3SU7NfGu9caXDk4nw9soYbe+Zjxed1zoAQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmkotGtVFILrWiI2q66mTd4LH3Iniqz8xczIUhRWrWwYkSqbQk
	R8MEpxTpJ81TbzmqnadgfxtNKtJMZdJUxOs3ETms5wIsMcuD6rTd46kNfbmer04Vk2OVk9Y5p5O
	X4yw/bGtb1i1l093I24y6PbF9Lu1b6xgZZLPmraaAN3pjbXJqSPvPQAp8+Yye7NjMVYA=
X-Gm-Gg: AZFdTZcOtsxoWekZ4rGK8CLvkR6YussfmHt0CdGlN25KdsKJ23xmhHaVXwvtEuiQhfQ
	4ppWmjtj0sG3ktfoeHULs1WnPdnPUBJI4o+jGYdAigfmOKUR5QxFPVk0Vc6y0pMCVLGLEel7DGV
	pNFMcKzdRl3e/xmYa3jc5nmqQ5X7Q9ydf/7juGU5ENMYszLSn1LTsi6MHNtuDOaVUPyi252X2Qn
	3dehuK/M4YdOEpgrqHd5qIzaT2++tzQVaRiC0SlxXUm9q7kyJR27CECX1sIyFEgrwXcxO63VP6p
	QUHPHyh+59Tn23Jv/SR4FsPOTrOa8mxVkTm1+D538AlpHvRXw0vKiQ5iWkxf/6KYvmbpHNDUTvC
	2oAtcUyxM+Ahpl33SKRzbihY84T/L4I7kHDaa2Dr8/fp6YzsAWmhcQx+KnIefvW4BbjO4gv9cXf
	zRrTJ7ezAF0Zey172TqUXuTGhXjtTf+qwFa6Q6V+mrbE+O+LWR/0UUwrQUdTEeAysk/WvQW4RX
X-Received: by 2002:a05:6214:4485:b0:91e:a545:691b with SMTP id 6a1803df08f44-9249fd54cb0mr15870906d6.56.1797908752332;
        Mon, 21 Dec 2026 19:05:52 -0800 (PST)
X-Received: by 2002:a05:6214:4485:b0:91e:a545:691b with SMTP id 6a1803df08f44-9249fd54cb0mr15870676d6.56.1797908751686;
        Mon, 21 Dec 2026 19:05:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:34 +0200
Subject: [PATCH v2 2/7] media: venus: drop deferred buffers when streaming
 stops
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
Message-Id: <20261222-venus-8996-v2-2-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2623;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EzZSbaEMOuK4MwDfrvtK3yhzYnvoL+laz05t2m2cj2I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKekDxuwCv4dAqynrCapM5I7VdjlKn4HFhTh4v
 Aw11lQt3TCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaynpAwAKCRCLPIo+Aiko
 1eD6CAChmeLxP1yjjwtft1w8sWUI11/gx3eANr0AygDki44luiLdgSwsg/K1kDbs+2Uza6p8xT/
 ilRsY8RO+ArkJQZzHb4MB3yk+tAqEO7BbacsyVknbP6CnxyWqPcXyEzpdZHbm58DQY6zd8T+8zV
 3KvktP0SKnlaYQICXMNFuP/ckaPX3nZYQyx+Yv4S2QDTymtgJJTepKyjUb4vyEY9ojSo71eeQ/6
 3wr6srBQBICDdS5kQr7O17GuxC2KJcf+cAJDvT6/CrwV9Z9Zfj58+0Eqicb3xxcQAKPcm3AuAwt
 IhS+tRKAvZMj3F/xwuNLNfEHw/rvOb+1RmIVNciUwKxSJqk/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX+Wul3PITLOi1
 8yM7UB9oqkkA57OKDHdcZJA0iENTKi98+svQn+EaoO4OKanTrKdauO882jnmJ8vcrQ4BRyGYdrx
 Cpq9ZLD9O9pfJdrgRQ5CZp+wOjGe9mM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX30En8cleIkgr
 1YaZB8UeOPI2Fl4MyAJyScZbPwBNXX4ylKWLnYCaCZGCgbOpJk5tpEvtr3aEWx1nG+bk4KtT4nA
 8D9bnBx5CcShsvpkF5r7IqXFqd4hK7WaL5AQfZEEgzJeay4GdbEGcRlJJtWVCEUXJcLY96dZePt
 IFQNmCec1jQK6+y9nbEFQTV8TZ9RjDIsaeae3CEYkddwYvILn4eYxB5j4HAg9NjZQpY9xjqOw7E
 e/+cehg4Z/9Bg2Fx5aWzu8A9ZeYGe3LBvY4NsxwibxW4KoANs2jcw7s9EI/BL+ILP/lZBB8yHv0
 WS/Y0wpZrVVNDa0ZVsmjBE48MPRkU496y5v2bmkrYbZCxYW+YwVn3oLpFBzEtD5SpM5HtQyguOG
 LdUM/8JpBB3wKPfy8OtvUiH/TnRSLsARC1AiONNt1HAinCGwkB3UEC0B8BkWukjmvUSLj81rTpt
 kr25eLSaYc4zTiNOcFg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29e911 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=eaIj8rsPEr0y4TzfT5UA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: V1RB8m-CD2anCutmC9-6tlPvqTeLBM0m
X-Proofpoint-ORIG-GUID: V1RB8m-CD2anCutmC9-6tlPvqTeLBM0m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

Stopping the stream leaves inst->delayed_process populated.  Buffers whose
processing was deferred because the firmware still held a reference stay
linked there while venus_helper_vb2_stop_streaming() hands every buffer
back to vb2 with venus_helper_buffers_done(), and the deferred work is
only cancelled much later, in vdec_close().

When delayed_process_buf_func() subsequently runs - it is rescheduled by
venus_helper_release_buf_ref() on every HFI_EVENT_RELEASE_BUFFER_REFERENCE
- it walks that stale list and calls return_buf_error(), which passes a
buffer that is no longer VB2_BUF_STATE_ACTIVE to vb2_buffer_done():

  WARNING: drivers/media/common/videobuf2/videobuf2-core.c:1181 at
           vb2_buffer_done+0x2c0/0x304
  Workqueue: events delayed_process_buf_func
  pc : vb2_buffer_done+0x2c0/0x304
  lr : delayed_process_buf_func+0xd4/0x108

Once the buffers have also been freed, the list nodes themselves are gone
and walking the list oopses in delayed_process_buf_func() instead.  The
streamon_out/streamon_cap check at the top of the work does not help:
stop_streaming clears only the flag of the queue being stopped, so the
work can still run with both flags seen as set.

Empty the deferred list before the buffers are returned.  Both happen
under inst->lock, which the work takes as well, so it can no longer
observe buffers the driver has already given up.

Fixes: af2c3834c8ca ("[media] media: venus: adding core part and helper functions")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 21efbfbafa60..f09abdac68a8 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -1562,6 +1562,15 @@ void venus_helper_vb2_stop_streaming(struct vb2_queue *q)
 		INIT_LIST_HEAD(&inst->registeredbufs);
 	}
 
+	/*
+	 * Buffers whose processing was deferred because the firmware still
+	 * held a reference are about to be handed back to vb2 below.  Drop
+	 * them from the deferred list first, otherwise the delayed work can
+	 * still find them there afterwards and pass buffers that are no
+	 * longer owned by the driver to vb2_buffer_done().
+	 */
+	INIT_LIST_HEAD(&inst->delayed_process);
+
 	venus_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
 				  VB2_BUF_STATE_ERROR);
 	venus_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE,

-- 
2.47.3

