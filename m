Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921386;
	b=Qymi5291SL6vK+END7+ZpWiaUM+Mi85Kqb6ShzkkNHZ6Li3Om/rwrx8+4W/ZT6M3lUA2
	 mhvxC7oBMBzUXd56Qb/pcxIWvi5+/f45OdI06OuDU94e3rYBx0kSw/wZ5jwvyRKPiPz39
	 Zx0dJbA3HKThSysbQpl4spI2f9Ivy8gx10j5ZQB9PFaNI+GWW56ydc+XUiGRJb89pYFIY
	 hPXThI9vQfImjbTeT/+GCEmea7MogLY9RSiGNNlpFJpxGtaW5Zn+BcVJcTxJOaEep7p2N
	 vRkioE7oMM1DHadY8qul2WQEtZJi5emPMRF7VIIiwsvwmr+nzfa63UaS/dqn7l6zfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
	b=mNXNb09Ylrxy9ijtkgduWcPNz8QaH8oO5MqEorVhGKe2rx/i2wFA8ibsAJ5qZe6tztyv
	 iBSFlI2kkZfNWMKIMmaY/++42SkWWPqWHgknIv4u9Z83sr1ZAFOqFNc3niwFNrjfUoQ1I
	 1NQAbDe2Mab/7SYyJOWlos60mRV/3E8nMjt9lg6w0FaAnR4eSo21JpyyuFfyUZCl8LCyZ
	 sNmqZXNykj1CWqWFnfDFlmYFEYMmDle58bFgcJD62zBW81Agg7/hL/UvzhB0ecLz4dga3
	 yNelP71BXjkcl93MF8gfcplx/Bne4T/4tiQHDot9IaPtbN36Nw6htR1VRkvo1hIbWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626F7606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626F7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VFjp1519618
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=; b=YRjdPLc4vWIqkRTX
	9hEX3UOYM//y7Z3xO9pHmYKVTwnVxcwsuWwG98mhONL8v2LKpxif31IlZGH5l8uc
	UUOEKEfF7V8eR9GsrJPS13KDTIB4eLv/tSDS/rD42Vj3x80Yugs/CbXclF4Zkxzc
	pRFMMTEeP4KBEDuvftKOKjo7n9D6PG8ZA+OM2BVXsWZIIVe4Xs5xMzSufHJnmS5J
	5dSyjrRYOy2RZV8VS2SknY4oSXtmgJRl+v08+FT08M1j3fod5/+vetAD/KG1Qged
	EJYx2xgaVPQZ31mLyxIjQtVJN410Ta4C9QH4DgxzBV0DEAs2YtiDKz84dGgmHmqD
	2QrRDg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasg59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f51aeea895so8031365ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921384; x=1798526184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=ZunrZH7movUk2aR3JHxjUs9zxJ7/LYaHl+SPAwpVJoFcfZuaVtCI7TyohkrdrD8TnO
         kZeBwU0Hlg36d3yhfBkTJpep3iMxYTgG1T8hhuFAGU03N1NrinWmIOtHV3IJY2juHYMh
         XtoYc133MRJsK1nGKd0x6qK5r5eP3XTSQi5GvqfOhEg4qxTqN5NjrNa5h+W3MXa35eRc
         D2RujuZF7+p40REs+wxgADlve2RD/8rWZqgdoYRNO8/qeKiTdh7vHYqJpQjojE2G/AHL
         uMUEbKj8Ru3kF6WkSPU2sCrp3QDwAWcwFJCowKsoiankb8RpkrSRHTH1sa10zej3zFc/
         yg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921384; x=1798526184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=FpXIhw6cymv2Pm88SczVBf0MlhSLDrBO4GsuKzma4j5nHUDoeKSyl8/LCCgw+b5Smj
         4ZLqwatAU1J1axcIMSbGW4xI9XxyVD1uPoykTGMcBW9fJF8nfRnrqPxL8e0ONSZxIpBq
         TCvvR9t0mPsDA83/pH3Di4Fovch3+jwRLCh82nPGTBFCoQqNeXajbKvl23mPMcOo5j9r
         sMk9zVQ+pfE5rKp5Wl9AJy9NUKTXtYivFaU97B26SQogIh6y+/zrzwh6mP98VK80Wokw
         iO6fZK677BoTdvdAobTZUs3E/LrfflqAKI27bW4JIU78Vi4RoOR5lSpZvs8Rx8Xd93dv
         ttZw==
X-Forwarded-Encrypted: i=1; AL+hErGeBs2faqCpz0tjYDzvIsXVvpLlfVlN+MYrIn7Qf+WtXQA88ArqJkCFDd3d1nOxTtuidYwMVt9P3eI+11w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF18/YZhatirVenz1ejWaLWtWE7A5sY9wY0wU6qv2WSIycf8+Vi
	I9h4HUGwMFifkW1DOpBCT0++Ai2XJz2ojkum+YvbrAYtlt37hvs6Dw0TlsWTcROHebJSFqR95Ds
	LlTnwYrYUBT8705LZXw9jOxCCuoBb7gvm/nl/rnDQIETAza8OBj7hUC81oM2neKlmoV8=
X-Gm-Gg: AZFdTZdFfguqxJReeJZcEguQ4xMe3JpfRaDkzkZXoPbkQZg5t1p9iOL6hIWK+Fm670/
	AtTcR9z841RszENvfX42VgQpMB8rJffYyVz9op0lar4ZORGCOxhgLEQAG6QtenagvFyGYk+wUTT
	UQuyaQR6h/sQLTnt/TdD03yYX9HaXJnXYzmxnoBd3/823w5aXxaGVFEmMvE2Eza6nW0PqvopoUU
	zuSXrWDntU0LJVwApm1sWm7yWiVkNZ1+7KbR0Y7i8H+jIXzmPADMe1AFJI3VkQ4yMSJ605fPW4v
	Y8yxphGkWEhdqMSLl47VwY8H/KRmkEma+5GNK2/uJ3DIWmFzQ1VDhSPUCUF0lrFi+mIP+0nGyb+
	3FERZ5SXfU70ArCDNA27k9+Z5nPnABuMeCu3R4E/DfMGKtunDv5N9UbOkAtPWZGB3ow87ddDYEe
	aAZmxM5kOTW0lMKw==
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548765ad.36.1797921384179;
        Mon, 21 Dec 2026 22:36:24 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548515ad.36.1797921383689;
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm5211155ad.44.2026.12.21.22.36.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Message-ID: <83ab050e-2b13-4d43-a0b2-f6827b26fe2f@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:06:17 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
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
 <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1a69 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bb5okMkM3QETncN6vBoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+XPYFHOdS+qQ
 zU7qJAcGP5RCqBjCV96VrI38iTwmr9GKdKGAvgsLFbzrafmnMlsqBRDs6N0YZVtAgJCMopmcdND
 NJBP8UFcyUnF6mJTdKe22ln0gwv0x9/dYA1l7+OH5qcO0KBrKJfdhwTJ45rv6Pjr81bTgZzbC5A
 a266kxTY7HFhYaYMBEoFJLH19BMCwJopWiAQkdemxYfeyn0lE61JqoExErFh+tthaRLVDRzJ92b
 GHHY2T9c6XonHifW+8+mUlZTVt2Jt2tBWfQ062mKzYOGvf5RINQyZRbXCD/5/n67yDa/L6i0sSD
 tOx/p/xlfDnEQYDFThbwxkee98MUf68DdBLzJj0wBe9T1vY5qjcXMC7/uWmVgdvx9usqY8VEHkP
 1KCqkJ9V13vWNat1QNQ0qYC8rAxs/PSJim+SI7sKWZ4Ou9+nM5mvgwKdBtPwf8Wkrh4MKCS971E
 kdQiHLyhaD+2VltF+UA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX4f4QYOUI/sOw
 faXY4hjNgskHJhJt0CMDwm2XesG8gb6P45Sw4uIpOCEALbUvcFQScNF52gISeIIIq2ZwQm6+4RY
 gTLkYoA9sIv4KORzGdgIoD40IvJF018=
X-Proofpoint-GUID: DYK9a8OaAGlMSSMmPc_VkUH0xBAyFo0u
X-Proofpoint-ORIG-GUID: DYK9a8OaAGlMSSMmPc_VkUH0xBAyFo0u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On 12/11/2026 10:52 AM, Vishnu Reddy wrote:
> 
> On 12/3/2026 3:52 PM, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
>>
>> Return -ENOMEM when an allocation fails and free the control handler
>> and the formats on the error paths, in reverse order of setup. As open
>> now frees the formats, drop the free from the encoder instance init so
>> they are freed only once.
>>
>> Cc: stable@vger.kernel.org
>> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
>> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
>> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
>> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
>> ---
>>  drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>>  drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>>  drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>>  3 files changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
>> index 0dd33ff447bb0..2c7d173ebd0b8 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
>> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>> +		return -ENOMEM;
> 
> This introduces a memory leak on the partial allocation failure path. If one
> of fmt_src or fmt_dst is allocated successfully and the other allocation fails,
> the successfully allocated object is not freed before returning -ENOMEM.

It is freed by caller. When the instance init fails, iris_open() jumps
to fail_free_fmt, which does kfree() on both fmt_src and fmt_dst.
kfree(NULL) is a no-op, so whichever one was allocated gets freed there.

> 
>>  
>>  	inst->fw_min_count = 0;
>>  
>> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
>> index 2f2c56bf9122c..0be34d63ea022 100644
>> --- a/drivers/media/platform/qcom/iris/iris_venc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
>> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> -	if (!inst->fmt_src || !inst->fmt_dst) {
>> -		kfree(inst->fmt_src);
>> -		kfree(inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>>  		return -ENOMEM;
>> -	}
>>  
>>  	f = inst->fmt_dst;
>>  	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
>> index 05aab6e3005d5..b99375d7138cf 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
>> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>>  	else if (inst->domain == ENCODER)
>>  		ret = iris_venc_inst_init(inst);
>>  	if (ret)
>> -		goto fail_m2m_ctx_release;
>> +		goto fail_free_fmt;
>>  
>>  	ret = iris_add_session(inst);
>>  	if (ret)
>> -		goto fail_inst_deinit;
>> +		goto fail_free_ctrls;
>>  
>>  	inst->fh.m2m_ctx = inst->m2m_ctx;
>>  
>>  	return 0;
>>  
>> -fail_inst_deinit:
>> +fail_free_ctrls:
>> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
>> +fail_free_fmt:
>>  	kfree(inst->fmt_src);
>>  	kfree(inst->fmt_dst);
>> -fail_m2m_ctx_release:
>>  	v4l2_m2m_ctx_release(inst->m2m_ctx);
>>  fail_m2m_release:
>>  	v4l2_m2m_release(inst->m2m_dev);
>>

