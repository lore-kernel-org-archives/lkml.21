Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527972;
	b=dxnt5K7pwfrO6ruJyCPfzAPK5zQJMwf32PcmwEeO+t25qoxFo8XFS9tGB19qKci1Ts0s
	 JstcHaa4abYiGle4QCJ92QzOcnBqAOvuTt5sUNAlZI+UUHot+Faav8kJz23L0ywkHqUw5
	 nPUxe7l6mecCXyh8yqDwatvRwfe5dKbNeKt41zWNAybMcjiOoZg6hZK/kXItHi2nq3bAy
	 Tz1Oj7dH8xdqaYaUhTr/L5/pXrbVV3JlkWv03OFY0G0FtlW3nspxnJK5LxQZ/yw7QIreE
	 mZtauAZK3vOu4uKTp4f90e0sIsH0kAu5XYpR7VPuK8sekvieoWxWREdWWvu5veSacJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
	b=daS6DaUqv1mGJzvhnIR0DcYB5w+o97qYL3Ox0P0FqW358tbDGpJY/pdWMJrevPh3sn6R
	 aBuX0uB9semEIo2xy+9Ce0aeO5q1Hh0loEtMrYXDERyAbQHsa35wgZt/3v2Cr7+E8scOe
	 TmjXQUVLq3LZ0VHy6MI2ySDh2dvLwRLmCQZWoce5QENeUQzAaCtdlZLROygCtCsOjH/GF
	 toxo7IkOlWPM1YbfrKx344YF7tefyQRQohCby0KrZx1aYhto75Cd7YWnik1JlTq3JYZNw
	 n+7P3GK8K7G2V8YHPSo53Vs9V5iEZKxNxyq5Q+HcFrzyGdYh364+2hrMKRmqR3rzRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJ3PatLk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBxN3m1X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E17606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJ3PatLk;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBxN3m1X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mx4o2150723
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=; b=IJ3PatLkq5zFXH69
	XUhiVUW1tyMQVNzjSNKCmK0Il8rkKkO/aouLpFUXO7bytrtgod/2sWNlkpRJsZou
	bVecISeraELkobSIiZE22HgMeRbLss2dB1L8tstiFqGMIcWnJUBFLApXROAf5HmC
	DKUALfFf8sr3FJqWJ/KbF9egSJKazEMIjR+TGSqltSvCGiI4RhnyR4FNc1gZ4ln8
	M+Kr1eX/ncq9nrAupR+HLt/CK+RbUdgUH8OkCMDmV+VlvrJnNEY5I4oBZ7VhknvK
	5w+iRKh/dfFTy4GfGL4mCCUbjRWcBcnjmjPY4JPugv6+ZWhH9OMhXF08xo4KF8Ci
	3pJbvA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7hykk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so6086239a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798527969; x=1799132769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
        b=EBxN3m1X+AnnThReCrjOkZs72UEHcYc/8CbNrWrEULFU5vcu9JtpgebFLyTCj3DxBX
         hO4ND/Bs4dmQ5u2c2ngmTQSYGmed2O9F/XJzI9NaCq69Vi1Rps2ZfQQ7tdnSMLeFR+Dm
         eIqwfhcLTsKK34dDdUZnvjBJsMFIfIfsvsHcp2+bt/u2EneeSa+bIPrXBPnCjcgkLaag
         Dx76EQmLAr4ntyna+mO5vCD5+LcFCaWGarvfERuZyFfLA9zJnQgt7ETkdf+5jZRdy/0t
         7D+rZq8Wng0OpSpsl22njoyJDj8i0tvL16avFwJ70rmmXn6SshFq3LyCkHj8dxlYJD4H
         HYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527969; x=1799132769;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xCmDUttBhBQ6KAwM5vgKMhccLa4O0B6NCv+4Wntho90=;
        b=0en8rsrykKcjc2YQT6cZlUaywC9VGyZNezU3p7UpVE7q/eah3LnhmKxAaGefC+WF1O
         2zK1szAvDVl5TVZADSCAJNSw0ExZ6NEiX7j/M7TyMU3cdrlpiCXKRW44tWoRimEeN8dX
         TeVzuiIZbUjJs45RLdMcSQMe3BDZ2IiVYEpJwf/brN0l4OHn/XbQd3sedNhjPeqy34VA
         QK1GZq0VXU9y8rLKgOshk7JR8acODEbCif4nuIOwT+FFc/OYkYtZRO4BiPfoES/WWf1S
         FlbOnxyLNIf8/r5XsZotlN7fMbpn4wBwARJjQhVhWQBIeDZC3X4UhgbxxHJxIJjJksA3
         zNcA==
X-Forwarded-Encrypted: i=1; AL+hErHL9yRwGwJ09qqv87XLPUjyRZaq2ATdB1I4bvyn/IYGCiRp6do5nNUOp/ZQWTT54MnuROBk0+JxWD28XVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkuxulXNcsE8eTLDO66F+8txk5j85gDpx4jXvOF7cDisWHh4jj
	HFWyMkEI1s4p2A2ebwWN1kIXtRaOMAxC6G1bfe8t2jLjP7RKBK7aBcUxHh8QLlOIvlr+b1eIRs3
	wMN0QKDSFLFzZzG3zmI3Kdf0qCpRTQz75zoqfSVW+RhC9IxIo4eo8QVll4aNxBOBEy2M=
X-Gm-Gg: AZFdTZdOgYyfF+0TcmcJuUqMNrdOWbXXJmGOoFT2MQb8qz3YObVUwREBUrKSDRJdQYl
	HBtrnnXNbmoWBDxhs55D4cWn+mD7o27or9qKaqrfyXncvpy4VkeRqvt6to+063FESz7DxY0o63b
	ZHfl0L3d9iS8PaMRDzgJEnGsrKFsD7nm50WyX841udRspLJAH1O9iDRRkXtL7wew4HJCrCRsQK8
	rXXJh/nKQeX0HJUZsx3+hGuTIkRs6ceYtVzqoAUh8VX/WkcFfxrjErIVlnyZd3I6+meNucoyFXg
	tuu5OoAQ5lhDCiJFhmKGaXhM5bFbOj/H9rR9rfyFp6u1OtjTOmJu2bmgzTXq4vA+9vBQojgKQcB
	j8KJj5QHgA/iNUPDwo4SiB7K4P+jQmfSDqoX8Mqzez7Mvj85EIP+3HNkI26dugUjXgnYc77cG1E
	UjifC0aM4YBqMV3iie8w==
X-Received: by 2002:a17:90b:384b:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3bbbb7db4bbmr18777752a91.51.1798527968772;
        Mon, 28 Dec 2026 23:06:08 -0800 (PST)
X-Received: by 2002:a17:90b:384b:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3bbbb7db4bbmr18777720a91.51.1798527968187;
        Mon, 28 Dec 2026 23:06:08 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm4886938a12.28.2026.12.28.23.06.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:06:07 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <73cfeb5a-b72f-4914-a475-161138898e2f@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:36:01 +0530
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
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261228-pipe_order-v2-1-c85a42e00663@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX71sRlSfgHShT
 NecEghBc6fqcmGVPoFnjhFk16anCjiVdoAR8n/6D4C6vpWAdFPKU12Uj0tLWW1+ccdQYP/KADDW
 ARrMA/xKjFqCFWApAWKW1APULeG+WrY=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b335be1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W6ukPIWSZYgaht498E4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: tAoE_uof5mVCtm3pFPlkjFJVvczAGomY
X-Proofpoint-GUID: tAoE_uof5mVCtm3pFPlkjFJVvczAGomY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXw7eJ3vsARyzy
 06qxUqdqnaOxA0j+dxCpKF+3O/8mA+ioXlzxyTukKthp97GIzkwHzEB/sW6mCjPrQtkx6txgEBN
 krc1k9xxXfO5H0s5eUyvPxHVWuKJ+V/XZCqtzv9e078IQgrkqJ0wkkS2qFQrbMKE2M9Gnv0Wj41
 HRxgwnkZMFizHcUhHAnlQmbGEbPNC1v9U0S1xd+I5jNvKYcm5tfp1ZY9u6kr0B3KDGL/R6y+WLg
 F66gsJat/2KCGi2fZAHyg3q7mn+A/Rtr9oyMcGV9OJMOjJLtcXNEgssrBLjl4GjRjlKnBSN8n96
 GRear+j2BdIlhlWU7rMmXPFZgzj8cTVxibfI0g/cUgmhgyFUTx1m+XUnyAPR9CTAF0tiRJwoy0F
 RLUzJDHKmyljuoIoqOPArS5iC7vM2CPraIW/00cqMFku7NqEArpssT2GSKsy1WIml3/7j/jlecb
 yOnZbO3V/AO6oBH+OjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028


On 28-12-2026 14:44, Mahadevan P wrote:
> Program SRC_SPLIT_ORDER during mixer setup using the pipe index. Set
> it for the right source at an odd index and clear it for left and
> unsplit sources at even indices.
>
> Add the SSPP operation for both the DPU 5.0 through 12.x register
> layout and the DPU 13.x REC0/REC1 banks.
>
> Fixes: 8c62a31607f6 ("drm/msm/dpu: allow using two SSPP blocks for a single plane")
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> ---
> Changes in v2:
> - Drop the pre-DPU-5 SSPP priority patch, which has already been applied.
> - Use the odd pipe index to identify the right source instead of comparing destination
>    rectangles. (Dmitry)
> - Squash the SSPP operation, mixer programming, and DPU 13.x support into one fix. (Dmitry)
> - Link to v1: https://lore.kernel.org/r/20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com
> ---
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c        |  6 +++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c     | 35 +++++++++++++++++++++++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h     | 11 ++++++++
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c | 14 ++++++++++
>   4 files changed, 66 insertions(+)


Reviewed-by: Jayant Shekhar <jshekhar@oss.qualcomm.com>


> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index b6ef9746c2fb..3d35b6938d95 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -443,10 +443,13 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
>   	struct drm_plane_state *state;
>   	struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc->state);
>   	struct dpu_plane_state *pstate = NULL;
> +	struct dpu_sw_pipe *pipe;
>   	const struct msm_format *format;
>   	struct dpu_hw_ctl *ctl = mixer->lm_ctl;
>   	u32 lm_idx, stage, i, pipe_idx, head_pipe_in_stage, lms_in_pair;
>   	bool bg_alpha_enable = false;
> +	bool src_split = test_bit(DPU_MIXER_SOURCESPLIT,
> +				  &mixer->hw_lm->cap->features);
>   	DECLARE_BITMAP(active_fetch, SSPP_MAX);
>   	DECLARE_BITMAP(active_pipes, SSPP_MAX);
>   
> @@ -475,6 +478,9 @@ static void _dpu_crtc_blend_setup_mixer(struct drm_crtc *crtc,
>   				pipe_idx = i + head_pipe_in_stage;
>   				if (!pstate->pipe[pipe_idx].sspp)
>   					continue;
> +				pipe = &pstate->pipe[pipe_idx];
> +				if (src_split && pipe->sspp->ops.setup_src_split_order)
> +					pipe->sspp->ops.setup_src_split_order(pipe, pipe_idx & 1);
>   				lms_in_pair = min(cstate->num_mixers - (stage * PIPES_PER_STAGE),
>   						  PIPES_PER_STAGE);
>   				set_bit(pstate->pipe[pipe_idx].sspp->idx, active_fetch);
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> index b5e50fc1916f..f6ec883f9066 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.c
> @@ -84,6 +84,7 @@
>   #define MDSS_MDP_OP_IGC_EN                 BIT(16)
>   #define MDSS_MDP_OP_FLIP_UD                BIT(14)
>   #define MDSS_MDP_OP_FLIP_LR                BIT(13)
> +#define MDSS_MDP_OP_SRC_SPLIT_ORDER        BIT(4)
>   #define MDSS_MDP_OP_BWC_EN                 BIT(0)
>   #define MDSS_MDP_OP_PE_OVERRIDE            BIT(31)
>   #define MDSS_MDP_OP_BWC_LOSSLESS           (0 << 1)
> @@ -260,6 +261,38 @@ static void dpu_hw_sspp_setup_format(struct dpu_sw_pipe *pipe,
>   				 ubwc_ctrl_off, ubwc_error_off);
>   }
>   
> +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
> +				       u32 op_mode_off, bool right)
> +{
> +	u32 opmode;
> +
> +	opmode = DPU_REG_READ(&ctx->hw, op_mode_off);
> +	if (right)
> +		opmode |= MDSS_MDP_OP_SRC_SPLIT_ORDER;
> +	else
> +		opmode &= ~MDSS_MDP_OP_SRC_SPLIT_ORDER;
> +
> +	DPU_REG_WRITE(&ctx->hw, op_mode_off, opmode);
> +}
> +
> +static void dpu_hw_sspp_setup_src_split_order(struct dpu_sw_pipe *pipe,
> +					      bool right)
> +{
> +	struct dpu_hw_sspp *ctx = pipe->sspp;
> +	u32 op_mode_off;
> +
> +	if (!ctx)
> +		return;
> +
> +	if (pipe->multirect_index == DPU_SSPP_RECT_SOLO ||
> +	    pipe->multirect_index == DPU_SSPP_RECT_0)
> +		op_mode_off = SSPP_SRC_OP_MODE;
> +	else
> +		op_mode_off = SSPP_SRC_OP_MODE_REC1;
> +
> +	dpu_hw_setup_src_split_order_impl(ctx, op_mode_off, right);
> +}
> +
>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
>   			      u32 flags, struct dpu_hw_sspp *ctx, u32 op_mode_off,
>   			      u32 unpack_pat_off, u32 format_off, u32 ubwc_ctrl_off,
> @@ -636,6 +669,8 @@ static void _setup_layer_ops(struct dpu_hw_sspp *c,
>   	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress;
>   	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill;
>   	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config;
> +	if (mdss_rev->core_major_ver >= 5)
> +		c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order;
>   
>   	if (test_bit(DPU_SSPP_QOS, &features)) {
>   		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> index 69d68cc916b2..9b9ea2e00a00 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp.h
> @@ -236,6 +236,14 @@ struct dpu_hw_sspp_ops {
>   
>   	void (*setup_multirect)(struct dpu_sw_pipe *pipe);
>   
> +	/**
> +	 * @setup_src_split_order: program the position of the pipe within
> +	 *                         a source split pair
> +	 * @pipe: Pointer to pipe context
> +	 * @right: true if the pipe fetches the right half of the pair
> +	 */
> +	void (*setup_src_split_order)(struct dpu_sw_pipe *pipe, bool right);
> +
>   	/**
>   	 * @setup_sharpening: setup sharpening
>   	 * @ctx: Pointer to pipe context
> @@ -349,6 +357,9 @@ void dpu_hw_setup_multirect_impl(struct dpu_sw_pipe *pipe,
>   				 struct dpu_hw_sspp *ctx,
>   				 u32 op_mode_off);
>   
> +void dpu_hw_setup_src_split_order_impl(struct dpu_hw_sspp *ctx,
> +				       u32 op_mode_off, bool right);
> +
>   void dpu_hw_setup_format_impl(struct dpu_sw_pipe *pipe, const struct msm_format *fmt,
>   			      u32 flags, struct dpu_hw_sspp *ctx,
>   			      u32 op_mode_off, u32 unpack_pat_off, u32 format_off,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> index f8f96ad971d7..bdf1201d8134 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_sspp_v13.c
> @@ -149,6 +149,19 @@ static void dpu_hw_sspp_setup_format_v13(struct dpu_sw_pipe *pipe,
>   				 unpack_pat_off, format_off, ubwc_ctrl_off, ubwc_err_off);
>   }
>   
> +static void dpu_hw_sspp_setup_src_split_order_v13(struct dpu_sw_pipe *pipe,
> +						  bool right)
> +{
> +	struct dpu_hw_sspp *ctx = pipe->sspp;
> +	u32 offset;
> +
> +	if (!ctx)
> +		return;
> +
> +	offset = dpu_hw_sspp_calculate_rect_off(pipe->multirect_index, ctx);
> +	dpu_hw_setup_src_split_order_impl(ctx, offset + SSPP_REC_SRC_OP_MODE, right);
> +}
> +
>   static void dpu_hw_sspp_setup_pe_config_v13(struct dpu_hw_sspp *ctx,
>   					    struct dpu_hw_pixel_ext *pe_ext)
>   {
> @@ -299,6 +312,7 @@ void dpu_hw_sspp_init_v13(struct dpu_hw_sspp *c,
>   	c->ops.setup_sourceaddress = dpu_hw_sspp_setup_sourceaddress_v13;
>   	c->ops.setup_solidfill = dpu_hw_sspp_setup_solidfill_v13;
>   	c->ops.setup_pe = dpu_hw_sspp_setup_pe_config_v13;
> +	c->ops.setup_src_split_order = dpu_hw_sspp_setup_src_split_order_v13;
>   
>   	if (test_bit(DPU_SSPP_QOS, &features)) {
>   		c->ops.setup_qos_lut = dpu_hw_sspp_setup_qos_lut_v13;
>
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261009-pipe_order-87a83717ac4c
>
> Best regards,
