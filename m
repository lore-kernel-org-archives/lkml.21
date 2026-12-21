Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860790;
	b=IP1MkZO+htMVCe//jL/9uMeDDPtrXzaEstUrhGwFDjmKyJbC+77XUHJQxV+YX3+u/dIF
	 5cE5lQDIwwJ9o43ECW8HTZhnpyUP/Gv5nD9EsGKQe/k/owyZBdbAMhUaSwW8NI7EMtBNz
	 Ipebzw4b526P2fnJck0fPWJkHBGdwmvOLuDYRXfZdJQNuCYyzlKHwiQHRShnrvlYsetOy
	 NuzE/Y48NbPmQmRZ3+BUhBJUc6oQyBpCOx/hoiOMoAoTEkLk+eWZbLlSF7bN8h1Kvd1cp
	 zZk51JSEcI0jZcdnfiVN9yFOWph43tLhQ59Mb7SQESSARHmxJZPONeSSkhbv+/kQkZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
	b=yK0oUeRvLDwkg1nC1QFlUk99dMy3YdWHfVOvykcATcwbrmwaiUAym2txWY0JFeMxcGtu
	 AWlXC+2YQJQAsQGhJqA0bdz3rCmqlBxk5DXSUCHNRvB/4Np5Qxk1SD/8Itr37rad/kidy
	 QSJL9fpupCW2ebanwfUqfbox6OkTfRu0nKPznJm4MH/NGyUYx/kz/vFdaWdhWeDpJJk47
	 rfp2qQ+999PL2XXyDCrSS9jhQ+adgPOUnsCNR2tq6twzskAtp7LawO3QC1ye7GQUkSkty
	 ON2zab3m1R45b20HznKFs6MXMdabQ+XlzcvdUTeGt5VY5qByf7a3ZmSRCDyQpNBec7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMRDG3IU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSjOx2ba;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4F9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMRDG3IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSjOx2ba
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9Gj3295002
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:46:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=; b=DMRDG3IUPt0gI+Th
	SUBOS/Ui389DFD//fl+TaQVfKkIX1XVCx0SXNzDC/494zQ7nLPGI5j3Vd4n0lk5S
	zTB5tr4+BQcgj25xFwIgFSDJU6hEzY0C7ysEf6pw1jLoa4GrMwPeTzpYpkEN2WkI
	chWu6g0DhaHjzK/3LmCIGZbuCG0gUXHyKS/SPs361h485O41VBxZdKhKiEoaPx72
	mAEjKEb2DFeXfAMzMDmqNCuXBw6K5YgAqPnZVgChP15LvY0stE33P9IhvSh36X0n
	jIu8sz60g/dRLeKkWY+DqqjCdkQn9ZNJTBPvERgOflpRRYxp1uLrfUxM35acEuye
	HIZO4A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qseds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:46:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4361676a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860787; x=1798465587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
        b=KSjOx2baFVS3Fk1v0mlmNJtm99S++vv950gaXXhCTY/honYOj1oSFv3AE+2c8VWceW
         ZCUGIQGn/V0YXvQ8o6yGBhlTOJ4a5/90KaYtMQHpt6VaA7JpK6COxW/zyAFYg5dfL9Sd
         kHGYt9Oyrqsu7TCPP6BV041N69VAd6CzONN1JkaLQUdhb9CW9w2daGMIkXrugmy+a8Nn
         hFUlNAa1nvz9sPqYf4TTVmvkbC8OejiXP5Peygy5lWXVAQXIUS0GTeLEjlTudcBw6M7x
         6oTUldHRnGKai9NSEeiWVlM7WcCD+YjJJqLceWz1r9dQErasOCIdzeph0qlP8l8zQBJY
         Objg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860787; x=1798465587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEppkvqzMnFoUY/z4o0KoWRDgh6K3s9JAGbVMucTz/E=;
        b=Jn9mxofcdUXejdoiMe6Cpf2wAIGCo5N675rNsINv2QnV9btLc/lXQ/YNCq7hlrusUZ
         VoC7Z+z0P+800sebXLxxSYH6sCBM66m9TAkIvtwB78Cxu3hy6P2apjTHl13FtWC1QbCn
         Ebn8zI1Sd0W29CZvhQoNn1G3Xz3Pek+8u8HsE/HyT8Vak9g7tmAEJ2fGCis551/g1g92
         5HRaAT6kLC8pIcs6Gv79lUOI7C3MwYEhoLIymGxb3C7+SZHpZdFhPvkijqkmdcP6NNhX
         vdQ4v2IE/ewwDPkr5VN/puCb91nTjcoHcSlsrkucJrOzYYzIlqfutZxWYDFzLKiflB3i
         jm4A==
X-Forwarded-Encrypted: i=1; AL+hErFkH8OT3OrQC1qqqElK31xa+qYpJRXo8XsMhXPqbsTrECbbdDHyvZ1H2lmJjN1nNfxxeabCOaIWeBp0pnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7x2uN8qaO6vU+QidN5r0+x3bo/WhXJmcPEnf8nmJFzRZKvSOy
	lIDuBkZO50qCJO+tOhtI7ziXh5+zYP5496O8x7rWDLRuHNiboeznGhw9KTsDPcn/KLmYgL0y7aT
	Dj3VMknXaX/AYupsqEBeiqRToyNnD7+M9uyqlwWkAbb0sKUsyLaUpiEaxcKN9oiwcpOQ=
X-Gm-Gg: AZFdTZc9WXSs8wHUFzDUt9vfaBwBM6rLND36hEU+k7HKSW6wVUBPS+BpfRX8Mot7BGs
	464b7EgXFUxGlA7t7A8o8px+qwIDn6iCdaqt3dqkpyLsrH0MZgI43MgPsSYOrPTVn4+4yzrso5A
	P18myQ1TCCdZHE7zgrGAUtE7HKZ1nsdyJQrshdU12KqYNvvM8XN72uipP2wMqr6KtOoRzlE8UN7
	+Iwej2wjZo5Ay8E6Dpv3C6/WbE9PMHx5MftY5wx4n+KAFy0LESgcKB1E+dxHLPsR4rilNceWp/l
	CdWxxVTDqD1Lj7Gc27QOuV73MlCJhSLPMC6vFoV7hgl9/v99D15FzTQkZvpgjW1jqKrV6PvkLZZ
	ACBPldnU7ZxFbAcaoPVrpkg5sb8G57g6n6WqTJ4L+pf13sTd+SRoPS1fAXd+ESmQLbvIKOO6dAf
	GKHzc//4Rz0iH1yw==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr3751635a91.19.1797860787377;
        Mon, 21 Dec 2026 05:46:27 -0800 (PST)
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr3751606a91.19.1797860786860;
        Mon, 21 Dec 2026 05:46:26 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm7674951a91.5.2026.12.21.05.46.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:46:26 -0800 (PST)
Message-ID: <00d13678-f3c0-4875-b8e4-10e7d4f00462@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:16:21 +0530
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
Subject: Re: [PATCH v3 12/15] media: iris: accept gen1 encoder output at a
 non-zero offset
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
 <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-12-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: k4xnMQMvI85NqUHidiHZd4lq1yh3RqaQ
X-Proofpoint-ORIG-GUID: k4xnMQMvI85NqUHidiHZd4lq1yh3RqaQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX03r9jYGRa9RQ
 dWFkVWJhU+/bKmAvUJCQ4nGfJOyFneCE/55qZ9IyqT5QJGajL4epqVn5kKyoU4/WoM/hFf6pBQt
 +InqoNYEowKRILxLk69yc//exJgE8yU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX3CJD6vxi2diK
 3cwFOJew977+c9ymXi3xuswMGZmJ/xbF8pafGOKYxox4mU3zRW02hgongFGvU5gRC7s84XC2AQS
 +GIxSMcJ1hjYUpnY97x6GlG3cuuNCUe98r7SjDpHCeMQDVrJKPSolsitIbeRBfq2L4pOY5MRVvD
 pc5UgL05DdU93k/bld19kajwFrD0tGZH3lqQaGVUS5XF6IyfaVsWcZr9J9v/exs1dr/op+hIIK1
 VXmpICOYTUHHG8y55b/S0n+l6gdVinQENH9uXaSUrD1QEbaCMlX0BkV3LAT9bMxHAaR3zOUpQvO
 O4eKVfZlMZH0gP957mzownjUV6niJOG2odVoHKjap/BxipcNxesaQ2kkRcAp4yuGaovYrF1HeHQ
 fLKlOu4SOE+kL/TU/aVmXITXPhcre4/grioHNhmQeZfnYtaumfyQx4Fmul4bJJfVQ0nDMNudXwo
 qNPQQuqnCX4Bg89wmLw==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292db4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JGY4Twr6I5ntgW8-3q4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
> and by the offset it was queued with, which is always zero, and reports
> the payload from the start of the buffer. Firmware that returns the
> bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
> every frame dropped with "error in ftb done", and the leading bytes would
> be reported as payload even if the buffer were found.
> 
> Match encoder output buffers by tag alone and report the offset through
> the plane's data_offset, with bytesused covering it as V4L2 requires.
> vb2 keeps data_offset across QBUF for MMAP capture buffers, so reset it
> when the buffer is queued again, or the old offset would be passed back
> to the firmware.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 3 +++
>  3 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index 5c0f76cbe828..7be3ca14c7da 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	}
>  
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
> -		vb2_set_plane_payload(vb2, 0, buf->data_size);
> +		vb2->planes[0].data_offset = buf->data_offset;
> +		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
>  		if (inst->domain == DECODER)
>  			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 8de6d86e7c66..4d4bd5fa92d0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
>  			if (!(buf->attr & BUF_ATTR_QUEUED))
>  				continue;
>  
> -			found = (buf->index == output_tag &&
> -				 buf->data_offset == offset);
> +			found = buf->index == output_tag &&
> +				(inst->domain == ENCODER || buf->data_offset == offset);
>  
>  			if (found)
>  				break;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 6638a899ea31..0b0d798d024c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -270,6 +270,9 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  			vbuf->field = V4L2_FIELD_NONE;
>  	}
>  
> +	if (V4L2_TYPE_IS_CAPTURE(vb->type))
> +		vb->planes[0].data_offset = 0;
> +
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
>  		if (vb->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
>  		    vb2_plane_size(vb, 0) < iris_get_buffer_size(inst, BUF_OUTPUT))
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
