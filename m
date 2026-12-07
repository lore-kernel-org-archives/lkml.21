Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630919;
	b=C7oXtGCq1G923t5QEpgjTPZRlIqh7ReHbNtbt0BW4XzsmK78AwBWh8le6rw/6GqJnDjJ
	 jDt8vy9dIjo3CKq8lQLJWcCvmEqmqezZYaDYwj4KoJyRFt7eSPFZ2WrG0JUJF6M9UngHU
	 Fb9fnEQFG0q1Tcl/CZz6C2aew7bAZ0qZGTJqFquR3GUu1dfrT7W4UquVmdj2SHiaqKCfj
	 TANMXX2/I8/Arwckbtpanh2qLkkzDisQO379PLVCz3bVWhtkpSXItcsMd8uX7QjkYgDjK
	 RP+8YXcwsMAKJI9fB34rD6yzUY0uy6BxapyVJJQFHJdJfKuOiwu0tG5GD2+Cl6Hq6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
	b=xZz2pWxsRcn5uuoWCpWVCazFYGCngPufSDgyDivh8iKhEg9kUtdjPmlyQhTai2N+a0mb
	 lVbhj12fuU3exj7iif9TNN2NgVO6K6AGnTnbo63G8dfV6m6F5QPDMCHNZfLV3vUsLbahu
	 J1wzn4TD144eO+QmRwqwoEbjOWukrmEIqvL9TFG31lPzVVS+ciyjkWb2+o2SW9mnK1Vg/
	 3h0sb5FybiYFX1BRTjGeqwyATo+RSRR7tPyYa2Zy88xfOIg/RtchDJY6hvvGcbuAGLxzV
	 RTOyMqST8LS6xvP4HmRe+zvWql8w0kGJ3Y76GrHkykUH0T4A87PvHCBICU7pMZGIryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLwnXX6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FUNl28Xm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C34D606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C34D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLwnXX6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FUNl28Xm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2xi2543459
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:08:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=; b=CnLwnXX6sIDSvr6e
	qjQEeERHzQs8s/1fZYybf71c/6Mgy3oU0brHxYvJ6yJpOF49Zy2HsQjpe10XjD32
	F1IrlAqiNUuxjkYBabpjkxBQUQK0GFhlOGgQGc78E8RsSXB0nkFr8obA19HqGuKs
	uYYUquM1f+trORt4Pwt79t+tFfKCNbRgIpZ3Eyh9gvTOzrmvdB8oa2yJrTCA6fEW
	cPKEH3NHojTGzCJLHcy8elIzbrt6SDpJ+2zwwJA24wUrGVv6CT+KSa8ql7qwm/5A
	Y7dF+sUN1AQ2x95PdH9o7McTpr76mkDzhL51oxCwT2KbcbpLew35Qqubj+d1Fh/B
	N3Hnsg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtphsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:08:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso30518495ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630916; x=1797235716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
        b=FUNl28XmjT9xo9/h74G3Tnm01ql/DGm5oDjarYBpfhvvsGxAf4/h8srvhJ+p0M+AhN
         mukq7I0TqIEJFrwS0eYfyT5UVeG/UnGhShCwNl2kpHNq+Y3275aNIy0Xy0pttSabSmOn
         CRrTv/9WYN9oCHeFtj3WFi644MGEOs+VOqiUwwHsGD/mKL3+64dMmCViuJ06J97bF5Ao
         5CHnnRpIxvfV21HqClmUsS6EOW6cc5IWdamlbbXrVzltQF585/nAG/5BaHS1HySToi4v
         NiA3AUHfKvv9VKYF9Q6ptzt27M9pD5nHOpCBSId60VN/7l9tkcVAyoFo04tbL4bxgXdv
         0eYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630916; x=1797235716;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
        b=a0UHN0IRleZ0PMlxJgtx2WCUHIc367WXVtGVAqLEKPaOVokoFplU2t4rTMatdeOJJl
         bj+mww2NpNovrj5oq/Dq7slVloJPJBwZExQ0bI+0E+FeAHvCqijU607LS9e6PdmeWCqP
         5X5oVIcWsbnKkWPw3RKskOhbCr+Mrb9LlhoHpF4RdejxvOqBGnh+oflZbAnoLoLIx0Q5
         QVFT5EC2cTMemtDv47ArBl6wVVLXcKDqWWZR8nv1qBELeu1v+7m/SD64+4zvUTuVf1ai
         GkKwnyjqH6mSClCNbsztejG174d1bw+RQPPkrB3rip18jTe88mD2O2Rvs75aTdYc9iVB
         p+hA==
X-Forwarded-Encrypted: i=1; AL+hErGgjz776ZMTtlyVLSrbhGWtPkrHqnELQekAiVo6wMvog1Q5B7vN70F7/Gt8fGsd1URM9OzC99o+FUd8vwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKl8WRs+cguw4QDNYQqfxBrHgF0+Jh/x1I3JJTEp6DskD9ffLy
	OsrvvUiRbXx4ZzHp9s2lh0c7h0SU+KthBmMiqP4ZeKPFOh78b5xPii3h+FuHaAgoMFPaLkWkVHU
	H9O9S43KizFli3jwj6R2QmCHA4CvGfohT+3cmiVKrg4maE2bBerPJrnbGByDCcvo6Nw4=
X-Gm-Gg: AZFdTZdXSMxo2TVm6z7EdKiF4x6fJPrzIxcd1XgyubsrXjMy6A1pIAsXEm1S6kWY8ml
	ovTiunbIq/0zmSApugZWWfMPZ3SJhxFsDuQNszZH0F7E7Iom1TvNNIeSmlU5voAJcm9BQzKgAea
	czY6aFkz5k0mW3GtcBWDXeYjSL0AkZeeLFrNTJCiQW9L5d6dFQE8qEYxC6oxjov15XkITmbBsFV
	I8mmdt/5HjmBGmtFaFFzBR4tbTtvDgtOW3apS0nqsFFFsllX+rdXUei5nA59JeQ7EjOo+P7TAQ5
	KaDrQCQh1jXNaAKrNaL1U81vAvYhTDiU510NCz3J5vEGQ0/kyJKX841VfryIapSPJn6SqF5j2H+
	VnsCWYKR6DHsG9GMrQEchgwWX/IbbI75RvLilNllBfw9j8CQ5ZprPAP7Cghl5FlOz5RMCwO4kI8
	i1Yqg=
X-Received: by 2002:a17:903:2f87:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f1ba20f6d6mr95007885ad.51.1796630915773;
        Mon, 07 Dec 2026 00:08:35 -0800 (PST)
X-Received: by 2002:a17:903:2f87:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f1ba20f6d6mr95007775ad.51.1796630915303;
        Mon, 07 Dec 2026 00:08:35 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm43173555ad.35.2026.12.07.00.08.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:08:34 -0800 (PST)
Message-ID: <fce1fbe1-dc13-4b71-94d2-32bf26a2926d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:38:30 +0530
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
Subject: Re: [PATCH v2 10/13] media: iris: support interlaced MPEG2 content
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX09Pwq33NhABm
 4RLz6WpKtmuW14yeYZKzrgeujlscQ0Zx2ORqEGXmg0h4KRbVl8zxCdnwzEBGHGJiAoW4i5WzJs0
 HDVcAZ9dtY/n2T3xd8+S5gIsxs42iOZD3IHO65gwzD8LuYKeTnANzE/hLX7wwCDSDBQUdaLGqUc
 JKPO8q87E5jNf8U1vmuFxi+p3/jeiBgdXXGZ6+hvd4g3Bwgeh+qeYHYwsgwde2MhqRLkmAg8jEv
 SFy0ASekoZZzh6qL33gFy2iJmUqzJErm4RH3/ZUcokGjV14VW6xejFOSOtkpI9vmP/qQ8EOZ9+i
 SVhL572a92h3qRjaFVpUXnUOGeBhfOCFuOmOG15BnucRx2Tk4X4Oi+v+L7Nnobr2u22AqHN3ps3
 4a09R/gudKGgwe9RVtaRFDe3ribIrFU9beckcH1NTj/X+oCe8so4RbGaddQgESpiZf7k5uD8sr8
 Wb0hLKoaab1xTnl8t/A==
X-Proofpoint-GUID: 8M85IuOej9v2NYVJX3FgIqpLGcU9mYA7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfXzyvbNyJZm86m
 YRGKvMIPq6UiC30m/nOGAABsdi/98wzGecQiJ6LnH3OvaBxiEnFkr/6pRHyWgDXZUOgiG4ivycI
 rNv+jDs9vAE4dO1IGIFvH9eC7wwDMp8=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b166985 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Sc_smjBC6LLSHEax-LQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 8M85IuOej9v2NYVJX3FgIqpLGcU9mYA7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 firmware reports whether a decoded stream is interlaced through
> the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
> driver treats any interlaced content as unsupported and moves the
> instance to the error state, so interlaced MPEG2, which is common, cannot
> be decoded at all.
> 
> Accept interlaced MPEG2. Track the interlaced state on the instance,
> report V4L2_FIELD_INTERLACED on the capture queue, use a single pipeline
> stage and skip the bin buffer, as the downstream driver does.
> 
> Keep rejecting interlaced H.264: streams mixing frame and field coding
> (MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
> SC7280, even with all internal buffers sized as downstream does.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
>  drivers/media/platform/qcom/iris/iris_vdec.c              | 2 ++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
>  6 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index b8414c6da2d0..5efbce4383c9 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  	u32 work_mode = STAGE_2;
>  
>  	if (inst->domain == DECODER) {
> -		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> -		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
> +		if (inst->is_interlaced ||
> +		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
>  		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
>  		    iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 3195cf0ffda7..8de6d86e7c66 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  		num_properties_changed--;
>  	} while (num_properties_changed > 0);
>  
> +	/* pic_struct carries progressive_only: 0 means the content is interlaced */
> +	inst->is_interlaced = !event.pic_struct;
> +
>  	pixmp_ip->width = event.width;
>  	pixmp_ip->height = event.height;
>  
>  	pixmp_op->width = ALIGN(event.width, 128);
>  	pixmp_op->height = ALIGN(event.height, 32);
> +	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;

Only the format gets INTERLACED.capture buffers returned to userspace
still have field NONE, so G_FMT and the buffers disagree.
buffer field should be set to interlaced as well.

>  	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
>  	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
>  
> @@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
> -	if (event.bit_depth || !event.pic_struct) {
> +	if (event.bit_depth ||
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..fe702ebc4409 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
>   * @metadata_idx: index for metadata buffer
>   * @codec: codec type
>   * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
> + * @is_interlaced: a flag to indicate that decoded content is interlaced
>   * @last_buf_ns: start time of received input buffer for current one second FPS window
>   * @frame_counter: input buffer counter for current one second FPS window
>   * @frame_rate: frame rate of current instance
> @@ -104,6 +105,7 @@ struct iris_inst {
>  	u32				metadata_idx;
>  	u32				codec;
>  	bool				last_buffer_dequeued;
> +	bool				is_interlaced;
>  	u64				last_buf_ns;
>  	u32				frame_counter;
>  	u32				frame_rate;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 2d5052782975..6638a899ea31 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
>  		if (vbuf->field == V4L2_FIELD_ANY)
>  			vbuf->field = V4L2_FIELD_NONE;
> -		if (vbuf->field != V4L2_FIELD_NONE)
> -			return -EINVAL;
>  	}
>  
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 737ccad68314..8ef3aa068c0c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -241,6 +241,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_src;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
>  		inst->codec = fmt->fmt.pix_mp.pixelformat;
>  		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
>  		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
> @@ -280,6 +281,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_dst;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;

It takes field value from userspace without any check, so G_FMT can
return value which driver never produces (e.g. ALTERNATE or garbage).
It can also overwrite INTERLACED, which driver sets after source change
event from firmware, with whatever userspace passes in a later S_FMT.

Could OUTPUT always be NONE, and CAPTURE always follow the interlaced
state of the stream, instead of userspace input?

>  		fmt->fmt.pix_mp.num_planes = 1;
>  		switch (f->fmt.pix_mp.pixelformat) {
>  		case V4L2_PIX_FMT_P010:
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index e4add2bd05e2..e74746d73ea7 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  	u32 height = f->fmt.pix_mp.height;
>  	u32 width = f->fmt.pix_mp.width;
>  
> +	/*
> +	 * The bin (scratch) buffer is not used when decoding interlaced
> +	 * content.
> +	 */
> +	if (inst->is_interlaced)
> +		return 0;
> +
>  	if (inst->codec == V4L2_PIX_FMT_H264)
>  		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
> 
