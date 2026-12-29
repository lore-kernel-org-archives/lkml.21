Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528267;
	b=qBr7K28i6VlbU236rt838DI0JeQniMVuIdyec65s96/sc8WedmN6S/AQd0In0KVtvtd0
	 ameGEpfdAU7/TVESDPqrWZ4TInZ/+4KMjDYO6Npa/j7oPqAyYbejgGagpaJPsd2Kqqgdg
	 0//8PGwEwgYbp+l1ZoEeb/g/jV9uO1pLNShAjDMJMmad4RirUtDveN7RGyCTvryi6T4bB
	 hgPecqT5qVOiNuCWXloOB1Gl31CqXZ78YhwV+IR1CECd6cP50NwrUjCi+ok/ls4reCktQ
	 089v7tOkCEntfGidwglLcJf+ECHKEhIBkGwoD7tij1V6Y92Xvg1kDoM7PlGXznbZ1+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=;
	b=VOiTKGskdzdwZQSf8romQ7KHfGZmVznOsygYBIAKPgG/lNQMWCWcWdQPMP/i9aObrYBX
	 HPH07nRFzka2XqhvZjSgyaO4WZQmjY7J12cKmPrphm0GDS3AdR4YWm3O60fbWZsf3MDZB
	 a0EwzlZrZpH9txydtLRGXZ+43mBti7HTyamyXh19tenGfEcDxfP09wLju8NXkTUkEPkes
	 ZCOtFMwv6eg+TYdbWRhgJZI9k57REZqC/2nxHZaylqZ8ZzBbpvWnb1bNVDPGVYXwDldZ3
	 EE8dQpd7oKWBpTovVC4PXjkAR/cc66CIafQkpjZEC194g/45LKSgklIJ2B4x0AXGJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq6ox3IK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2ZBZPXp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pq6ox3IK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2ZBZPXp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mRAe502162
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=; b=pq6ox3IKXxJMrmeu
	wtuuuuS5vUN2FY/a5Z9wLsUu3KPySpFbL9Z+YDBcsWrvRIVwtKNhW9dogBKxEHm6
	8YoKf3HqWbNVsGiMNFvKW7yzn+fFtCk3ftJFTkFwdWT/al2hw37NjRueitha2sAu
	Fsk1N8a9MpVjjzbQLL3PsiCI4v+gyqiigHPZ80RRP9aGueh6rxGjLFG7nq0jJ/Wr
	rKWHZ8rItaQrUs8f5/bx53Ed+FlGwU5PZFxnQ5tl283Sm3AEWPgiEI97WfvuUxt8
	SntgiVoXyfBYb4oEkHsL0zPPw1/H0jfx3WWFfq0uHMutVtpOhocvqd5ruNR7Mz/M
	+Cg0Bg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstsq1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:11:05 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f77ed2aefcso57596245ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528264; x=1799133064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=;
        b=G2ZBZPXpIwaNt59bq335HLN9UukXl0Brmq+odrqqXt+to2KoWFV829mBQlbT4Gpaq1
         npgB7cJN/RgtsI6RuJhT/bvJctKFi7BJzNsJSWwMYBADDlnRkq1nUtB9rpTDdbrFYPTl
         2jsqu0o9NiEODfKBXTUmQmPGHCMdiwKJDX+7maxOnAhEod/nVLYVzycC2QU+zoQLLcoe
         OE12x7aubN+HshFummduS7gY1D/1wzCjngYymn5RNQBeR/DCYvsHXBiekrnaz5uE7h0i
         TkpDGZq5iSpEApCmDHZcyjG2XhgJYxA1Q5HamiXubU79xaGPG4Jacd70+65tDFqRmFtb
         lHjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528264; x=1799133064;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h6MBcDY0ySVw+dFVvO27wmxyQxB0zdz+j02l0k76c0s=;
        b=ekJh4L/oz3TSEZzv2tz0wHFcTOy7TT53jwL4oFGFPZ+85N6vliYPY5POWHXxS+ld46
         bE4DTCpNIPqpdRN4PWnrjZGWsFRXJO4I7UaPQhJbfqMDVouN8UgnkeO2C3ykwGGyjB+U
         /1g3H4hP8H0o1PFJpExrEdbSL9vevUqprjYRlsuALDMefHsxkMSIUOZU1G43ORpl4MqT
         awxJX7oI3pfD0j+kmu+Mijw78CjWi072FDfIjKVEeiDCvUmm2R3DxBIe7uf2PW6uXnVg
         zyBMTYk6by8lhG4xPk4RPTouYE7l7Sdx/0Aq8uC2FQ2gPqVehjU8UpmnDpnzO/4DmaH5
         nZxw==
X-Forwarded-Encrypted: i=1; AL+hErGdVE+EIXFozw9Wt3mn0iwqLhvkqlYmkcMIw6oUenL6V6Ny4RFSoTN1VAn5dLsa1qtQUqs3uGEIWtXp5H0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcXlTEX03H88roVAySyljlnXcxka50jcNHvC1mUcCcYopcdr9N
	QwcOMxZDjRldJ9KjamTxuSlEA8IwrZ7RzRuuO2k/yENbJmkwkLBbrdSWX5aZGMEbOdBXysnfvbl
	YUPYeW342A+bEn84fQWPNI33GxWjgBTduK93/jufUhBo44dZp8Kr7+7EvDWUZoElqbXI=
X-Gm-Gg: AZFdTZdu4KRVFpwxa8hA8MuzKbHfDLLhhP0CpmRgNYpgAIVj9uZvFIcgCJ6WuWmJCXn
	dn8AN1OQhJwfqCCwp71Oh5L0zlZuvb2K8/5LUrdg+KsWd4ptE7QRxKuF6XAel2maxNp7pQ8rfQQ
	bqdmoows8EwipSnx6xAduUeit/QqTxVmpbzEpRlbM9qAct1g/GkJ5cNhP1EY5iSzqOcOHJ+TSWO
	sOzZjh90uLq3tiGeFWVZrchMYL6GFDvGSiLFrNVOkcpJqmzKaEcYf3v09Jry3oDCsnf/UuM9oJU
	CZEEpUIMOK+1Ab4qwMvd9S4N4G+xj88LBmiPcQD09UhRX8MWQVAuxZx3pOLNu7t7q+lt/UC//yq
	7gzQAd/XV0Afd99BQCicl7CLH+4DAvHnZeLhnNWvngP0j8Oyytak8mnRhal9o5VpzMIBn8rWRRS
	GliD+TYnqzUfyGPIzveg==
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f7721603bcmr163458225ad.61.1798528264360;
        Mon, 28 Dec 2026 23:11:04 -0800 (PST)
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f7721603bcmr163458065ad.61.1798528263848;
        Mon, 28 Dec 2026 23:11:03 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm16899105ad.51.2026.12.28.23.10.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:11:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <12abd3a7-6730-4407-9951-a7788b7c313b@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:40:58 +0530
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
Subject: Re: [PATCH v2] drm/msm/dpu: program the source split order for split
 planes
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
 <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX9hj+odslQv4B
 yB0d6yQ9N91VK+wkZj/5fOp6/cn/dygVChzE78dpwb8rIWsrNuupbkoa8Nt+suxhU6cE7NjpZNL
 VzJCYJaJgD5Urf0PsS33MN+rxsNmH+A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX31tb0+DqKqG4
 9u7RikM2nr8REAC009Lr9ueIAe45rjU3O3IeCsIgvrdeA5AjsXBnAZDV8XIdJaBseJ0xLKHKbk3
 IHUxsQDTZPmfYH8KYDTeOUJ6ihP2slQCnKs80UY/YV1IuzuabqGNPRtATxwM7uwAeVqrRZ6wAMi
 7UML5AQBo0019HDAbZsA3c/Vl0ZtjlwTVYfYpgd3xb9BiDuQi3m8hS4yOY34QFvo1Q23yAVUHF4
 TeBwkv9wVPkX0aID9E9byPgK+MNyXhtQ8fNsIyRjuW9G+MO1sik4wtQR2k5Ga+G9gyG6C/ZOghk
 tykpY1deHpK4+LlxEpxmm/W3TIjFCZyCYajACES2yVoBBN6atFlfE1Di5bcMzchIc+sTL91+k9A
 muOvSZm4Dulil134K7+YhJzHEnlXiPH6zC6w4pUe+PWODR1a07uP85ynXXr3Ju5eDrWvFTzzwxh
 PGj4maQRA0pE+GZLt/g==
X-Proofpoint-ORIG-GUID: dKHBjsStcKusVWq2SY2YvvBMlHPw-Xba
X-Proofpoint-GUID: dKHBjsStcKusVWq2SY2YvvBMlHPw-Xba
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b335d09 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NYomURSCbr_xSf2cSqAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028


On 29-12-2026 12:36, Jayant Shekhar wrote:
>
> On 28-12-2026 14:44, Mahadevan P wrote:
>> Program SRC_SPLIT_ORDER during mixer setup using the pipe index. Set
>> it for the right source at an odd index and clear it for left and
>> unsplit sources at even indices.
>>
>> Add the SSPP operation for both the DPU 5.0 through 12.x register
>> layout and the DPU 13.x REC0/REC1 banks.
>>
>> Fixes: 8c62a31607f6 ("drm/msm/dpu: allow using two SSPP blocks for a 
>> single plane")
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Drop the pre-DPU-5 SSPP priority patch, which has already been 
>> applied.
>> - Use the odd pipe index to identify the right source instead of 
>> comparing destination
>>    rectangles. (Dmitry)
>> - Squash the SSPP operation, mixer programming, and DPU 13.x support 
>> into one fix. (Dmitry)
>> - Link to v1: 
>> https://lore.kernel.org/r/20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com
>> ---
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c        |  6 +++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c     | 35 
>> +++++++++++++++++++++++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h     | 11 ++++++++
>>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c | 14 ++++++++++
>>   4 files changed, 66 insertions(+)
>
>
> Reviewed-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>
>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> index b6ef9746c2fb..3d35b6938d95 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
>> @@ -443,10 +443,13 @@ static void _dpu_crtc_blend_setup_mixer(struct 
>> drm_crtc *crtc,
>>       struct drm_plane_state *state;
>>       struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc->state);
>>       struct dpu_plane_state *pstate = NULL;
>> +    struct dpu_sw_pipe *pipe;
>>       const struct msm_format *format;
>>       struct dpu_hw_ctl *ctl = mixer->lm_ctl;
>>       u32 lm_idx, stage, i, pipe_idx, head_pipe_in_stage, lms_in_pair;
>>       bool bg_alpha_enable = false;
>> +    bool src_split = test_bit(DPU_MIXER_SOURCESPLIT,
>> +                  &mixer->hw_lm->cap->features);
>>       DECLARE_BITMAP(active_fetch, SSPP_MAX);
>>       DECLARE_BITMAP(active_pipes, SSPP_MAX);
>>   @@ -475,6 +478,9 @@ static void _dpu_crtc_blend_setup_mixer(struct 
>> drm_crtc *crtc,
>>                   pipe_idx = i + head_pipe_in_stage;
>>                   if (!pstate->pipe[pipe_idx].sspp)
>>                       continue;
>> +                pipe = &pstate->pipe[pipe_idx];
>> +                if (src_split && pipe->sspp->ops.setup_src_split_order)
>> + pipe->sspp->ops.setup_src_split_order(pipe, pipe_idx & 1);
>>                   lms_in_pair = min(cstate->num_mixers - (stage * 
>> PIPES_PER_STAGE),
>>                             PIPES_PER_STAGE);
>> set_bit(pstate->pipe[pipe_idx].sspp->idx, active_fetch);
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> index b5e50fc1916f..f6ec883f9066 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
>> @@ -84,6 +84,7 @@
>>   #define MDSS_MDP_OP_IGC_EN                 BIT(16)
>>   #define MDSS_MDP_OP_FLIP_UD                BIT(14)
>>   #define MDSS_MDP_OP_FLIP_LR                BIT(13)
>> +#define MDSS_MDP_OP_SRC_SPLIT_ORDER        BIT(4)
>>   #define MDSS_MDP_OP_BWC_EN                 BIT(0)
>>   #define MDSS_MDP_OP_PE_OVERRIDE            BIT(31)
>>   #define MDSS_MDP_OP_BWC_LOSSLESS           (0 << 1)
>> @@ -260,6 +261,38 @@ static void dpu_hw_sspp_setup_format(struct 
>> dpu_sw_pipe *pipe,
>>                    ubwc_ctrl_off, ubwc_error_off);
>>   }
>>   +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
>> +                       u32 op_mode_off, bool right)
>> +{
>> +    u32 opmode;
>> +
>> +    opmode = DPU_REG_READ(&ctx->hw, op_mode_off);
>> +    if (right)
>> +        opmode |= MDSS_MDP_OP_SRC_SPLIT_ORDER;
>> +    else
>> +        opmode &= ~MDSS_MDP_OP_SRC_SPLIT_ORDER;
>> +
>> +    DPU_REG_WRITE(&ctx->hw, op_mode_off, opmode);
>> +}
>> +
>> +static void dpu_hw_sspp_setup_src_split_order(struct dpu_sw_pipe *pipe,
>> +                          bool right)
>> +{
>> +    struct dpu_hw_sspp *ctx = pipe->sspp;
>> +    u32 op_mode_off;
>> +
>> +    if (!ctx)
>> +        return;
>> +
>> +    if (pipe->multirect_index == DPU_SSPP_RECT_SOLO ||
>> +        pipe->multirect_index == DPU_SSPP_RECT_0)
>> +        op_mode_off = SSPP_SRC_OP_MODE;
>> +    else
>> +        op_mode_off = SSPP_SRC_OP_MODE_REC1;
>> +
>> +    dpu_hw_setup_src_split_order_impl(ctx, op_mode_off, right);
>> +}
>> +
>>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const 
>> struct msm_format *fmt,
>>                     u32 flags, struct dpu_hw_sspp *ctx, u32 op_mode_off,
>>                     u32 unpack_pat_off, u32 format_off, u32 
>> ubwc_ctrl_off,
>> @@ -636,6 +669,8 @@ static void _setup_layer_ops(struct dpu_hw_sspp *c,
>>       c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress;
>>       c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill;
>>       c->ops.setup_pe = dpu_hw_sspp_setup_pe_config;
>> +    if (mdss_rev->core_major_ver >= 5)
>> +        c->ops.setup_src_split_order = 
>> dpu_hw_sspp_setup_src_split_order;
>>         if (test_bit(DPU_SSPP_QOS, &features)) {
>>           c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut;
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> index 69d68cc916b2..9b9ea2e00a00 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
>> @@ -236,6 +236,14 @@ struct dpu_hw_sspp_ops {
>>         void (*setup_multirect)(struct dpu_sw_pipe *pipe);
>>   +    /**
>> +     * @setup_src_split_order: program the position of the pipe within
>> +     *                         a source split pair
>> +     * @pipe: Pointer to pipe context
>> +     * @right: true if the pipe fetches the right half of the pair
>> +     */
>> +    void (*setup_src_split_order)(struct dpu_sw_pipe *pipe, bool 
>> right);
>> +
>>       /**
>>        * @setup_sharpening: setup sharpening
>>        * @ctx: Pointer to pipe context
>> @@ -349,6 +357,9 @@ void dpu_hw_setup_multirect_impl(struct 
>> dpu_sw_pipe *pipe,
>>                    struct dpu_hw_sspp *ctx,
>>                    u32 op_mode_off);
>>   +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
>> +                       u32 op_mode_off, bool right);
>> +
>>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const 
>> struct msm_format *fmt,
>>                     u32 flags, struct dpu_hw_sspp *ctx,
>>                     u32 op_mode_off, u32 unpack_pat_off, u32 format_off,
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c 
>> b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> index f8f96ad971d7..bdf1201d8134 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
>> @@ -149,6 +149,19 @@ static void dpu_hw_sspp_setup_format_v13(struct 
>> dpu_sw_pipe *pipe,
>>                    unpack_pat_off, format_off, ubwc_ctrl_off, 
>> ubwc_err_off);
>>   }
>>   +static void dpu_hw_sspp_setup_src_split_order_v13(struct 
>> dpu_sw_pipe *pipe,
>> +                          bool right)
>> +{
>> +    struct dpu_hw_sspp *ctx = pipe->sspp;
>> +    u32 offset;
>> +
>> +    if (!ctx)
>> +        return;
>> +
>> +    offset = dpu_hw_sspp_calculate_rect_off(pipe->multirect_index, 
>> ctx);
>> +    dpu_hw_setup_src_split_order_impl(ctx, offset + 
>> SSPP_REC_SRC_OP_MODE, right);
>> +}
>> +
>>   static void dpu_hw_sspp_setup_pe_config_v13(struct dpu_hw_sspp *ctx,
>>                           struct dpu_hw_pixel_ext *pe_ext)
>>   {
>> @@ -299,6 +312,7 @@ void dpu_hw_sspp_init_v13(struct dpu_hw_sspp *c,
>>       c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress_v13;
>>       c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill_v13;
>>       c->ops.setup_pe = dpu_hw_sspp_setup_pe_config_v13;
>> +    c->ops.setup_src_split_order = 
>> dpu_hw_sspp_setup_src_split_order_v13;
>>         if (test_bit(DPU_SSPP_QOS, &features)) {
>>           c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut_v13;
>>
>> ---
>> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
>> change-id: 20261009-pipe_order-87a83717ac4c
>>
>> Best regards,
