Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343269;
	b=LycA7RXy+JI1DsJ2eldUt+ZnawOKji444fHT04WM6940bj2PXLP0REdqh+QnKeYdencW
	 mzGRUqAQGcThiHP1hGdT7XgQnvIYlSBQit6rtBxGoJeNxdc/FmcK9oqYkroDgIyswfSEM
	 MpmTIypIrHpfzMceO0ZrYoJ55G1ltP1aH49z8CA8NzMIQzgo3Mgi+SYluPJBmZAvwbJQA
	 b4I55e861sJIO7BWrDBUhjjBB1BsAq3HSsvBglCKS/MsfQuODgDd+KCa0ro84jTBpqTMA
	 8Rw0M7m67tBhPtWQKFVGECGc3qQUUs2IOZCbSNq9ttQHr3OVZBUiax5Azi/ZKtq5ZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
	b=FowchUIkHLhveedEvpbzAz7qbAySEBAj17OU0nNam9GZgccTD8cNQQ6W6VcOUyS8M68p
	 No30jplkyzHIjf/Gei1bVkvjaPxUMyEM9ZUlOmTxiRwMkIJAIgYUrcbQcvSZtRnqhEyK7
	 7QR1ycTgBmV46Cb7jb0GIkg9mNio3qVdX2DRs8znuUtjFWLtUcz80WuQuwOM9b2YXcNjT
	 6hwFYmoTRxT8mqRDe+EHZ+bwFTB8IZjaYAvKsYdb+Iuhsrhh4FnBTPukTz0w6Pv5bEKDI
	 ZIq5p890UTYrM22qRkeR7+FuTuXKm1kguBJQ7eA54GMMR9BvBk5aTrYO6zOQLgYZTZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505FD606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Low605784
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 00:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=; b=ZHQHkFXqOppHdxCc
	fIFETBnSHlhdWFmVYg9mQWAymczs7V5efkiJ/XF1aHP6PKEzbVPg+d5NtecFEDFV
	RR/4s6oy4zsWaK+Fhj+Q8/om789dzERTf9JHxb9W7/ZOJkQBSn/NQtFHFOQ2dJXr
	nbWBO53015XoE7PRccXTWL5IwwMU+c9SZO/6BYpNl6TM0NJSTCT6gUhXaTafAoNN
	UTbdAi/QgGagjVb7DvpzPAaZPeoujCQyOp5awixvRu0JJjSRM8yaStMx/8CTxwQy
	rL8J7QY9cgVGMMcDTQvj1R3zC5kKhWFY4hO/QX98zDI6MnEZc1AW+nVPjKA0JIBB
	5FLqtg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20gqnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:14:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-313c7315becso68942eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343267; x=1796948067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=X8WtUahdU+e+8uxtyVaeNA+hJH1capLCZqB9mVu0bkcKtU2aEsxjmjiut0cYdToJcI
         dHNOLW0di79mOZ+pzUajAz3yhkGI+iEsZGYBkYO/5L3tybP4KvfF9wDSuI8h4ey5cZ+g
         HN2pFXR5ZBmPkZ1Dfaso1E+JwRDnLogvgHAhxYIG+jBlDWpEcxn2RDvd/cbaoWWwlyk5
         vPq/nCjxNMFpDhufXanhNeNH6awx3CTIOGmA6jnh1zcRh7cvACRHksN59B0MPsgcfX4S
         ozBZBGSrSvCWqkX3ndkMSrZ6Cd3NXd34ZtaVNRNFj2zNuvMYYqoUdsiVHgQEemj7c4G3
         PcCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343267; x=1796948067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=vJX9QlxouzKGFZezXs/1dYoxs4cO13o5cZ581N0+F+LwRFVPMBi+J2adaxzLZU7fgv
         yEnWtQSjJ2w7bqm2BhN6kuB0o1VnXRVFbq0pALVdZ4YdbvqD9QACfj13dNa+6ErVF/cd
         39JhKNvSuliAPotOrHctZPj/NpjIc13iSTDpsL5WBR5jrd4ie2GIsJ1k6zaamiaPCEpG
         VlqndaBG9TlqS/q+ek8G+qIN5iKrvqdS0jaS5SeTLIgByrWajKKqi4+VsJR0a721kaag
         Xo0OSxoZ0qzOmIiqcWGSCPy4kAYTXQ/By/7tNGJ8fpPMDSdZxJ2tR5slagGAJ4jmH8sG
         ypcw==
X-Forwarded-Encrypted: i=1; AL+hErGPmFGuDRI30E+MHtbQf5Clbqm3Vm+K1kUDxE6YI/3G0e1TBUqCsdhVbSl8PFYxYYKTZzae8RxTNtGFRF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z90dURTkLLs8dWo57z+aBe4LjrMXemUe/wYx85hE8PyEUz00Oxl
	hTPo5jCOWjo0GvGfXNzh0qeRreQl0b2hC2XB52STAs3yIcxvIg6s5RXofSbRujzoYuWrHBXiM5B
	DdiNTkVqVDUJyvUtsklBtLArFAlLuXB8kx5WuhqXK/2aRVJ7HPAb5+AENHu9krPxN6jY=
X-Gm-Gg: AZFdTZd3AB1fmeDZRnwZdPIvQL4NEDcIxSe3ntAnj+k4XpJQVS//xILPVkRU1DosgqX
	lBN1vFfA9dITlld7aehgL6nodiDOvz7OyWO+rFyDka8mHBtlvXUpHztCWUsxz9Z8Aa3qf78SvGu
	pSPbiDj78ClNOEc9lQUVimt8h1OXvYIwlt/BmBTxc8YM4z9MR8LcafIv8bPK9ImPuVgYEwl3Nxp
	11U10j+wajHvHk6SHtux9DO3+5mM4GG7MnGbWxlH284fjeClrKhlVif36oCEn5ZZtSf2zXYb/+K
	85jxW63NEuf+lS5DAEWqANb1CyybnzkAHWWe70HjcI/3T+UrIeQabnu8lsKgs4KsOJmx0eGdVsB
	bpDoLV/hJ5u7qy9AOBDkEF4Uy3sgO0E/r0q1f686wa+GMRAoKK9SMV+z90LeZmhTCIWX+f5A/i2
	T/xNy8tLq1ZS18o7g/26ILl2i5VIbNtUEKfw==
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560442eec.0.1796343266880;
        Thu, 03 Dec 2026 16:14:26 -0800 (PST)
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560395eec.0.1796343266036;
        Thu, 03 Dec 2026 16:14:26 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm1104518eec.20.2026.12.03.16.14.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:14:25 -0800 (PST)
Message-ID: <d08f79cc-aaee-4a0b-b506-60546ff95a91@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:14:24 -0800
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
Subject: Re: [PATCH v2] media: iris: Fix out-of-bounds read in timestamp
 metadata fallback
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Birk Skyum <birk.skyum@pm.me>
References: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b1205e4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Qa43_uogUQ6V8PjxIzYA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: Z_SQfA8BxoPMOmpTa2BIu-X20x-rMQaB
X-Proofpoint-GUID: Z_SQfA8BxoPMOmpTa2BIu-X20x-rMQaB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfXxu9xfmZAYDIc
 umlj3KK5pTp3NLlLvor8JYMN/NySCrOLvSBDTnre1TuK/GPTqnmcqjbFW76fathOXDp7vmF939Q
 0aogPi5e7KdKHbONVGI5LA7h9kKm5gE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX011b7AWCuE5y
 2vv3nA3Da3zUi6Ob6xlyvulOkW1A6AIZsyxNBO1shY7XL9jrUm5rC0IUHYiPXn7/zCYbVhh+kDu
 bYcHr6vFMUCe5NUFU3pXRrdm8XpPhCH35OlZbYRNjid7gWb0hKhQg1ZlAMPWUWS+ALR5LZYxawl
 nROa4u1P/NPo5jf8+P8juD6joaIVys+tcRL6PF1ZTkFBUqNAewM6OSqiv1ICbxHVFC5cJNtFLDx
 fps7G62pQKH/0adFtuxRacrzqYFVTRHaaaM7iV1mCxglIffhAhIiopPu6FM5JQ6TAr5jEldTz0m
 8h1vtj3hhWRdhLrPuKX+shhMDkvIJl5RdV2VO2+3mm7S9e65OJi8mgJ5lJa09Enue/Be6+JnUua
 kznAZhuihlnFlG62+HsOBChSGhg/zc4Da1VSpm4dZNgdfgqYPMNVsCMqHobHglhCoGJQ2k1IudG
 N9bIgVJRW2QNWOMIToA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/17/2026 3:43 AM, Vishnu Reddy wrote:
> inst->tss[] has VIDEO_MAX_FRAME (32) entries, so valid indexes are 0
> through 31. iris_set_ts_metadata() writes at metadata_idx and then
> increments it, wrapping only on the next call. After the 32nd input
> buffer, metadata_idx is 32 until the next input buffer is queued.
>
> If iris_get_ts_metadata() finds no matching timestamp in that window,
> its fallback reads inst->tss[32], one entry past the end of the array.
> UBSAN reports this as an array-index-out-of-bounds error.
>
> Advance metadata_idx before the write instead, starting from the last
> slot so the first write still lands in slot 0. The index then always
> refers to the last written entry and is never out of range, so the
> fallback read needs no special handling.
>
> Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
> Cc: stable@vger.kernel.org
> Tested-by: Birk Skyum <birk.skyum@pm.me> # Lenovo Yoga Slim 7x (X1E80100)
> Tested-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
> Changes in v2:
> - Wrap metadata_idx in iris_set_ts_metadata() instead of fixing the fallback read (Bryan)
> - Link to v1: https://patch.msgid.link/20261017-fix-oob-tss-v1-1-fb86f4cabf65@oss.qualcomm.com
> ---
>   drivers/media/platform/qcom/iris/iris_common.c | 4 ++--
>   drivers/media/platform/qcom/iris/iris_vidc.c   | 1 +
>   2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
> index 25836561bcf3e..2ff15edeac286 100644
> --- a/drivers/media/platform/qcom/iris/iris_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_common.c
> @@ -33,6 +33,8 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	struct vb2_buffer *vb = &vbuf->vb2_buf;
>   	u64 ts_us = vb->timestamp;
>   
> +	inst->metadata_idx++;
> +
>   	if (inst->metadata_idx >= ARRAY_SIZE(inst->tss))
>   		inst->metadata_idx = 0;
>   
> @@ -42,8 +44,6 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	inst->tss[inst->metadata_idx].tc = vbuf->timecode;
>   	inst->tss[inst->metadata_idx].ts_us = ts_us;
>   	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
> -
> -	inst->metadata_idx++;
>   }
>   
>   int iris_process_streamon_input(struct iris_inst *inst)
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..c85626195285b 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -183,6 +183,7 @@ int iris_open(struct file *filp)
>   	inst->domain = session_type;
>   	inst->session_id = hash32_ptr(inst);
>   	inst->state = IRIS_INST_DEINIT;
> +	inst->metadata_idx = ARRAY_SIZE(inst->tss) - 1;
>   	kref_init(&inst->kref);
>   
>   	mutex_init(&inst->lock);
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261013-fix-oob-tss-7d317d612cf0
>
> Best regards,
> --
> Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Tested-by: Deepa Madivalara<deepa.madivalara@oss.qualcomm.com>

