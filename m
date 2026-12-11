Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966591;
	b=1u814XlrjajwG/bOCxnF1ljDpRzR0HuKhV2mudAEyjScXrZQ+Ts5HCxDMnYBQGWpKcdT
	 PeSSetiDxP7/1HWB4JMauc2pMmr+yqL9vr9CE77Nz5bguW2UqZ9jenphBUFhuEPoa0/Rd
	 XPW/HiqOnpb49YG6H3PU00kOZwmVmQkzCDp+5+P37ctnuFxlXRibiVbf/HYOSKvruiyyK
	 +QV5FlyguaKy+fpgt071XscmtRTPKe+Kwfc1YvdGdBOhDYCOofya5eoA2yvAKWnsj+Sds
	 8q5XAQ9MNEtjFmWHuiMt6wNCQ+RZGNpBx/D0XFhUyLFasPnLRHrE7jn1rRPGoX0TWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
	b=PxM2wGmbpOBaTSW+935kiXAMI9tyIho7Mhul31JeUsAl6ttNasuz7485qj6+ixKpvNJ7
	 8AONXlxXj9dTW+ArllVh+PhpkePsfEIgT8x4nuEdU7S/7ryeBQRYALYOJKVuKYcEOjMtR
	 xsGnLse+G4YrSCVb8T45BepFnVlzgILWKRPiZsJpEickaFxJfw5UjfxMigmp1M+xEPv+T
	 Xr5L4GvSmM9LokqSManeHl9Q0OKjd6MOKc8jMVGTtnWQ+TGtnsNptSTPN+ZNh1Gb1MYuK
	 fM7rLqQm6vzYV+AIlo99PhCdAjfLEbEvYBYig4xyMWRL4UMDfjj7toHE1blsIIBOc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iwUNJJD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8wdmDaN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B4D606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwUNJJD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8wdmDaN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uHPI3730631
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=; b=iwUNJJD/ralJT8qk
	Egt0nfNfPuNRNFwd6X5059d6A9XPr3Ir7G2sHIxGcpCB/svr1iE61qhnqNa+MeEV
	8u8X+3iRflP4csoO2GiOtdx2iMvgQeSmPR3FyQJwhWdkPh8H8t/PSh6ZULeDeCH/
	0LX4BwhgHhDBtAn4zkJk4vXAX5l7VeLMlzBkT4vAOhViHzmO06zFTlO2DRcX/1Cq
	HrIirzBplKwxyFBt30XCGY3eHdT4QME4n+aBsdFMkl0m6dnwv8P5z3QLK8zlMJP3
	tFnE7u2D7GtLUVKtYPaPvB+PwAgx4t/oyEPEw3rQoQGWPl9zaEsfAdItRDayR2P2
	iu2ofQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdbrvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:23:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so1297229eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966588; x=1797571388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
        b=F8wdmDaNU2NNpz7t49WijAyFPXN5gV/bhk+/laC+E5u+sXnnbQbxI6rk3DwYvzI6GG
         ijfw93px+fIIVdWl9hFlQo/KBBzQCZKDD+y2q7fAUE6eQJCwt9IzlQ94ngVGfoVTTkeT
         UF7/mHc68V4V9CtEpzVDsNl6zWTL5oYqYaZAUP7XkYi2tkSJMnSqLu3WyWYZE+CvnbiF
         LQuYb014VJkNnGRZzVcJWSN7TE0wQJEXsTSqmAV45QoVZ/cF5vhV5n2pPPzyVun5eCql
         TZd6wfUQrwQEc878/S5+fhqRlgJ+LzyjObxI3iD655vAQg6p4eiSFuiR5iuVf8cQ1yL6
         qkJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966588; x=1797571388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLhtHdmUkdr13IcuMcsbxgtJsKbifBs1fsiELHs4u+4=;
        b=endoNkRBQVQbAgLZdRK8esPUarRTUcYhwUfJFUoqGf1L4Vrymdaz1MtlsmtJ10AtRv
         jEitDH8uzxrbCxeM3O3reS1JHtsiO6RAuHhjuhELGZ1cQvZyLPSWdJUTddP8U84WR4b0
         8Ysdk3lczmVttJbjBY5MclaNowFK9YKNL2sdz/LG6df388cgLLJq14kdLnUw2Pv+rroC
         SEOj7BioUxANx5sjFWlSJrz9EoVDk7Wv5qA1hUW2p2DF3uqnzbKYK3AYmLcokOXyFtn5
         G2mtOlG7puSBJ+tFvAvrIoGZJzJ1JNQbi9+9PUUEzpFsbr+U6osRbUTKF3Lau+GN8ocE
         mzbg==
X-Forwarded-Encrypted: i=1; AL+hErFLgLjB05he1PI0jEtYdnRqT5Ef2Wp85Mij7swUMS6IncAgjJRdpAi3HyKOBASrPVOM13GVs3NFHqaOAkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFeq8RDEgEcnUED91inIuPCUGeTxSLyRvCDBzVHJKpOZuw3i3A
	M0x+rbMs/RJxfEUm8+vZoOF43Z+djuu6dVXXH7x0lxgqTw7Oi471HMR9H1DvNqwL6QJsDEkdUS1
	ziWdvYd590knRrT78wMn66DXjIwVJ7k1ysaEmLEsiHr0xzDuc3MSfBKlgqYKdAP1/8hc=
X-Gm-Gg: AZFdTZfwdtnW0IQfFrF3o6vCR+8v2ptkhX+nykVRAT0z6zUDXjfKXZRAcpxfIkMZA17
	4g9+vK3kyAd073yIOcDcBaUB65nytbXeAibjAloqsSVu8nAnsdXDCujlKmet6fR2tlLIG5QU7l8
	EED8Bjz2il6bxjdDdM3664xnm28xX1cQ0LHPRwPK5f/No1B8lJgjbuefeEhQqzvLS3Sc5X07PVP
	TGH/bFRX9iQ81Ua7200cQDnYnhU9qMWrP43u/O9TtxH8VKSTy9xMj0r62t6/FvgSqPr875l/AfD
	JW7xeM58L9SEYwuvRUiNF1yies9rxfeliXZA9pwwF4QAH8bmzWkTGia6vISa5LC7y9L3HX+HdeE
	TBiX70NcEhzB7W9LVIHVEVd84cHTMM8ilydyV7C4rCu8zZbz7OZsHa7CuTZb5/2aiyGJrlaGYzr
	QfuQ==
X-Received: by 2002:a05:7300:818d:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389e360e804mr1721148eec.23.1796966588305;
        Thu, 10 Dec 2026 21:23:08 -0800 (PST)
X-Received: by 2002:a05:7300:818d:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389e360e804mr1721125eec.23.1796966587806;
        Thu, 10 Dec 2026 21:23:07 -0800 (PST)
Received: from [10.72.41.18] ([106.192.28.26])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm2941908eec.3.2026.12.10.21.23.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:23:07 -0800 (PST)
Message-ID: <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:52:58 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1ahZukIemyQbCqKCA2vh8gqMUNNqwdjP
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b88bd cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=1DuSU5B78Ph5k4lPlK36nA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ybSM81NQoQgaoyN03VQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX3P8bNB9FS/zJ
 fBzXGYkV6yycosYlaVK+Jn/9a+SKu5juAAocd14WJMXehb2ajMqHZZkwEqvSRY87NnfbeyDuwcP
 Rke9rzUeaupeQCq68EBYSCAOH0ZcidQ=
X-Proofpoint-ORIG-GUID: 1ahZukIemyQbCqKCA2vh8gqMUNNqwdjP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX4JEQN6dKlIwa
 lRhi1IuAp/V6ies1Byn6raKiqAkKF3Ld5MBdAdTGq5vMdtipElzLBOmleBGa82NAtDFbxVZv99d
 EF1x3yW4e8d/dI6b1gnpB2cIHrHlaua77/YeaLmIK6oauz3c52WRPCI2K+Snp5+cmcJaWFIi7cv
 oE7L/gMubJzaGCPnEYHJ+hKOZM0mkpMINZe9jHEON8aVtq+BzuhcQmZjtvf10J7IR8Pqd6opmxf
 kv5DjZbeZqTzdlqzllQSZ4l0ZmOsPzW1kf6csoNwynufQc/u22nNj9AXC0391u6WfmKmLdUkdwv
 9obPSN/Wr/Zfmmfqj95dHQi0UUg2WHFpr1rbAlvExus+jSzLfjB7nNWCvBFlyJ72p/Pmi8T+WRV
 yRryF4VjMLVlTJNqXTB2srV1ejOYIPiydwASOKLsQtfwJ31MrwUxKiE9cz72aC0BhBOqn3yHJSL
 mbu9rd0Z8sqS6kxPatQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021


On 12/3/2026 3:52 PM, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.
>
> Return -ENOMEM when an allocation fails and free the control handler
> and the formats on the error paths, in reverse order of setup. As open
> now frees the formats, drop the free from the encoder instance init so
> they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>  drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>  drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>  3 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb0..2c7d173ebd0b8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>  
>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
> +		return -ENOMEM;

This introduces a memory leak on the partial allocation failure path. If one
of fmt_src or fmt_dst is allocated successfully and the other allocation fails,
the successfully allocated object is not freed before returning -ENOMEM.

>  
>  	inst->fw_min_count = 0;
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122c..0be34d63ea022 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>  
>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> -	if (!inst->fmt_src || !inst->fmt_dst) {
> -		kfree(inst->fmt_src);
> -		kfree(inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
>  		return -ENOMEM;
> -	}
>  
>  	f = inst->fmt_dst;
>  	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..b99375d7138cf 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>  	else if (inst->domain == ENCODER)
>  		ret = iris_venc_inst_init(inst);
>  	if (ret)
> -		goto fail_m2m_ctx_release;
> +		goto fail_free_fmt;
>  
>  	ret = iris_add_session(inst);
>  	if (ret)
> -		goto fail_inst_deinit;
> +		goto fail_free_ctrls;
>  
>  	inst->fh.m2m_ctx = inst->m2m_ctx;
>  
>  	return 0;
>  
> -fail_inst_deinit:
> +fail_free_ctrls:
> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
> +fail_free_fmt:
>  	kfree(inst->fmt_src);
>  	kfree(inst->fmt_dst);
> -fail_m2m_ctx_release:
>  	v4l2_m2m_ctx_release(inst->m2m_ctx);
>  fail_m2m_release:
>  	v4l2_m2m_release(inst->m2m_dev);
>
