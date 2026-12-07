Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630298;
	b=tdni7z8wEDlB/vgU8xTb1tLEkROVea9pRoFfomd6VQTVsXGvA8dhkvMBtqr6te1OpcKo
	 4QmJDp4w89FkBMbOlu8HSTtTl544HqsZmAA8ypy8znVwPk1BJVQBtfROXmp2CDQ+gPNwF
	 tNJOCxcR4YeOifmP7MfkbPjnz7IOVqlz+pnf2VOOxUMDhCmckYeCi0I6ME0ZSGcmGYJ6X
	 IJB1PcIPMTiCWS+2lZWYB4JcbcDz+dPW3wZN2qq9QxVdIufdUixmxdCdYBxJ0Ee9WZ7vV
	 nm/xk1pjeHWIZwQLl6x6dKkrHrt5qgub6PIawCiNVxzcbBN0IgDfqTMoj2EW1g2vlmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
	b=1MGxebXKmuN/mTH0gUIpL9ChNpmGyC48cMzqryhj0UQxYbVOCsPpiRVTypCNoCot30xN
	 3FcLzVNWtyet08DmNUINXZ560V32x5I9exfu6b0WRehehYg8Yqm9aq8VRPGLvj9K3S7jA
	 orD3TMAHwRZTb80kD/6g8bNi72iGxCFwTGtGRwY70hIf6Pajb8Kx1Vo6qe04YsuvC6LW6
	 Fya8oZHJnbidTCHmbj1ZEn1TLNpwaycUOgAUrpMoNbIFstdVRaGOqODN36tbF8yQTqye+
	 CfkqjwFQ6OnNzTq2pDxAMS4RwXE+rv5hsJA6yz1JMZHZxXvYAudep0wtITf+RLMppDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3858E606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3858E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kTov333873
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 07:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=; b=ITEAoNw7/lFLdgjt
	slNDkBuYf1Dw/iky6mIrrTnjJyKBj5DU7K6da0t64GS3dkwi1uhOJalov6paJf9A
	mKezdLdirZzDp9FS1roFn8k1PJ23rYNlbxyOHCyiuKtSpJEj/b+9G4egb1RSEoeq
	GKuX4/pE10cTAhP8ArQUxAQNBj3U29t+MxAIYMZ4JYilwCW+8N1lxQsQ1sO83bI1
	MYq/2zzNRSCY+6mv0a4mbognY+R9S3G9Kh4RJxHTmZsGQB+80YS0KiAgI86qRrC0
	KsD4eUCzDMQmF7FLh1B1UXkYpcmQ3+4l1AsJbkK+ksJm1dFIK8aUHtS3u9aa9o5/
	Zq+kcA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gemk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:58:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso4224126a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630296; x=1797235096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=KMUJ2diL8xL5glgBX/cFbT0l1KsQs7lWQWY685N/islwcXmTRJgOFxHXIxpncvHVYT
         PhmBYb0T2j1N8LsJkqRGAaoi6K7mGjamWfErKbwvuOyF7/QWyWzAqXtjYlDYTjXvoS8j
         GFuMLIRsgv/92SXy9/6VqPzgxdCXDHrrw7FribEd/u92n/9FZHf0DXp4h33faLRUfIl9
         f+ctsvDsaHvE/i2LhpIQcFATNmpW/lVN0TH54U0DCqwDr9FmlSVXNZ7AlH6fsV1ZVg3w
         8fBAUoJUeV6aZfTG/6OhFjfIbaP2VzFknyYComYwM+j+DxHAr0JvM5B3h5ZDUE1ANOyR
         39rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630296; x=1797235096;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=03WzS5Y9eL571qow5LZkNWQFkX1ZJ7IhKHcERAtbYe4At6RimN4CI9FNBm4ooYIKFR
         mJ2ZvGfidckActkEsMgVX/T/aKQwJZssGv7LAJQGM2x4APTqLjzQIxhXxufCCw1R9IAA
         9nrBKOHV5rJ7SAcwpTtTHxznRuw3bdW45cirvaXkIaf+2dBZbaaFiZY9RLUVisPT65LT
         byHjqd91MoBbXrGI3lotoUp3aw0jDBUiRL1BMMWUnYwYWfJdHrrsEiETgTF7P4726bed
         8xZ1ykFE4qOnljusin7bxn4gjHJW8biSvNYLS0Uwb/h3hzyTQpTcL1nnvRtAeefrhQ8k
         /kiw==
X-Forwarded-Encrypted: i=1; AL+hErHwd0P+CGLTxnyz/O4SgpBCHvKEfBv7GClCd4WXur5kfvpif9kQ1xoXVjgdNtwg+W1VPj8z9CjcDp1C0Ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPJcwg+ch93Ww4tUIVjDXIwC5By4zLL18Y/2/kqNZxqPJxHfoA
	NuzCxGsNv2fRkUXIe17PmuY4x3SV3UcE2HjFczSxDLYUQ02sariWJf5JFy50QAirkbyuQ1ssE0Z
	aiI1+CTnLvjNF1Aj8xIUhfuwKA0etflgebWhVRUW4cvlVtmm9BwvVcIZoZ0VvH96bEML7xzS5Gt
	0=
X-Gm-Gg: AZFdTZfYghS0f52JeNCD2H2yc98t7h1xoJrbGxU323HSxjRgWtiUIRY4y1IYYOWg2Sw
	apOj1len07yDWTbGWU0B8vVwAyOYiZBcEVyKrI4O84jlmgosMwGfe78xyB9NwZviqtzwaF1lw9d
	1fTabk2pllCFk2e2e7UVK9FU77PucX+ScasdPVxwOocbohsNWBgVqwoddja+YWLPVhA+AKGrN7b
	uVWucNvqWze2JZ8FDQIvgYA3Mq1LCcONLdhmsN+/3D/WGTSL2DcXo1micb4Yjq0yvq9FAuZCV2X
	WY2iufMSnOBdduwvJUST1L7LwqtX0kxFUe1MTMvvK8SJIRxvfyDOphng4xUzEwYjubuJpRF/oLy
	ypSt2w7ULnICg3FgEeMHwICyCMHH3pbp2XPnKnZUnNvYVHA7uCW7GNNvZb64D67AtbFf0JzoLXq
	OrBBQ=
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773360a91.51.1796630295901;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773354a91.51.1796630295458;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm20635942a91.14.2026.12.06.23.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Message-ID: <2fafcb87-dbf8-4526-846e-88f30ae7cf65@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:10 +0530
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
Subject: Re: [PATCH v2 01/13] media: iris: apply the capture buffer minimum in
 queue_setup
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
 <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX8/EJuJO69l54
 cVsxLcsz4VZ/ko7GDyqC3ikt7l9FQxjUdSKVszBbZmhWvvEOeVanUeOw8ar+3tkBt+buF+/dmT8
 d5XWvy+q8tsQtzeNaDMuVfKaq46b7FpbuPgWjphkJtC4zHvQP91kw9PNpmZrfyK0LsKGQoNPWKF
 u9pU+/mUQTz1H5Sf2OmTPIEWJNCwKHXjC4zQNu7OrV9t1VNoCukdf2MxkaB291jnEiWIFaEtXLO
 47YSirkGa4Tb1OOT2SCICJxzMb3+cufem6jlD8Ehj1dyZEI4Ssf7eykJ8eEoq4oF+of1qErHLxk
 t2+eieFepodpgrvmy40bhjzfDGsvGoHFIi4wgGTiwMdn9CSarbVHq1poInidT1jlA59PvwJAFJr
 2pDMMHr6FIuoY0yZQaVxjz1e/d+Wr3f6wf1YwjCxp9yc2GEP4bYejl12HuEqoUolMdCu3z88YhC
 atiKhvn6WNWEJVC8O3w==
X-Proofpoint-ORIG-GUID: LJsoG4sd2Dt6dfIcVz7RhfFdcpNCDjtV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX6REVis/nTBSp
 vZvaF84p9ZtU3keO2vuaNG2uMlOoy3JD065lN1NQ3pl/CfV4NuAqNgklec8+63A9OmLga4eB3bJ
 GKdx4jUgih6IEDKPJN8vImLXU8XZasI=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b166719 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BffKWXVFPMAA3CPP8gkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: LJsoG4sd2Dt6dfIcVz7RhfFdcpNCDjtV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
> first VIDIOC_REQBUFS on the capture queue. The sequence change handler
> sets min_reqbufs_allocation on the capture queue from the firmware's
> buffer count, but it runs from the HFI response path without the queue
> lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
> request with the old minimum and then checks the allocation against the
> new, larger one, and fails.
> 
> Leave min_reqbufs_allocation alone and raise the requested count to the
> firmware minimum in queue_setup instead, which runs with the instance
> lock held, the same lock the sequence change handler holds while it
> updates that minimum.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
>  3 files changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb..a1167ce524ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	struct hfi_bit_depth *pixel_depth;
>  	struct hfi_pic_struct *pic_struct;
>  	struct hfi_framesize *frame_sz;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  	u32 full_range, ptype;
>  
> @@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  
>  	if (event.bit_depth || !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> index f0782c4b1e6e..69d5f0639fae 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> @@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	u32 video_signal_type_present_flag;
>  	struct iris_core *core = inst->core;
>  	u32 full_range, width, height;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  
>  	subsc_params = inst_hfi_gen2->src_subcr_params;
> @@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  }
>  
>  static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 8faf709c26c1..2d5052782975 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
>  			goto unlock;
>  	}
>  
> +	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
> +		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
> +				     q->max_num_buffers);
> +
>  	*num_planes = 1;
>  	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
>  
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
