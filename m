Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825854;
	b=DNHiA7omYFVUUy22auatkklHSdJ7gQ3PvhjpznMA1Vw8xNiXfn3enuh1UMv4x1ubxSi8
	 GPY01qpEWsdnb5xrTnF2kJ3wWu0AgyLN07diiaPHu/luB0QszT/tJRkA40dTBIvCApvGi
	 fhoXKHYvaTYgUiF7mHhN0ZjeNtPdBQvf8nhsvx9t14Vhj6vLByGHyXHiei74gR6wFW0RF
	 0LVdX+77Cb2dSt7ApOhO6FQeaDbK/+qLN1/Yupk3xTp++nFW0DjUlbMRtoI3w88csUDWw
	 mZ6/zzMIUgqK0tbml/jJB31tuYXAx6t900IqgE30UgEkDnEKIR3gXKQnB1YoRRmBYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
	b=SI2INlYnZ2m6/5nWXa2guaBaLOk9TDDGESsCnkoc/NGc7uR8rqIjBZqBbomzmVfBB99g
	 qQnrXzAtGIwY2Uqip7eJfmy7PVh7VUeDaSauIHsngDXCMp3g1GkS3lGp29uCeskvFJIoF
	 efziaWnm/Y+9goXvO1ouTYZUHDW2j5P1gO/a1LttJwL+4njASo17xxKaaaxG9geIpaS2I
	 0GSX1sxPiiNMsV4B6WbG+ecO7tIvmkGRA4t5vtIkUiWC4s4QUT5VSx4uCnBsH7cUGFWYD
	 TQ2tJD2wBq+cQ45GTgFzI9O2fntj7cFo9pYYKgnKCrnMwI3lU606zx6oX/bGfAazw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLVBR0M9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7787606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7787606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLVBR0M9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v0xT1834073
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=; b=ephq9g0EB/+eUtF9
	vBIpIhBiME0bqOeDyCWvnRoumHcJ8tVwNd9TNtwKD/RCqL0JmqIg0j63VDO7/lft
	bfbYM/yIEjzomuHJnBsmUBXtimcAHfkys9JrHQzVJS2UOT5dGSkyED+0Iii4lHSx
	ppY39EiayQGm3emKmw0aJFkkGm3dmo87jTaDJ9C5gl6B8mVLWbtjz+tEUBm/YuZJ
	/Esh3eC7eyubYjlu9IyLAJGOjjFy6LEJ2Y+RBbnZ+3jDvlZEkmrVk6ebUNnuL2Il
	JG8QUvejGb2WTCUI0+E0xhqr3JCK6RBIK9N+0SSZj5wWlaVOnVDoESh9DaEki+GN
	1v4NSw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmevy6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:04:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c903836aso740995a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825852; x=1798430652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=VLVBR0M9Bjaj0841PT30Dib1UmwS1kRIuy59Py4OjZ5y+LkPmJJH2Nr6y1NY5OcRSy
         T3Z+nFUmHBUEzgJE4j4m8uMAwOTCLZHSIx1woqW+q2ky3+9MVNLS5oLeRKwCKt0ixkD+
         FmrNL5vjiauJOcIzUQuf+r3si/fGflne2O9A+zIPUlieJyucshael4EmJKCpAVLnWKcY
         ByvDkxS6Xlr+I/XwXTucm++zW9MuGD3CtLKERf94k9XPgBOIJ1OcVkjiBQxoIagCwrvr
         wEs5m1acnc0AY3+cH+hh9mM6A3NQ9eW+/CrdunVUXZaRsJBoLp++BOhSX4h3cGNOaFA+
         peVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825852; x=1798430652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=w0z275druiX7sgplrT7R417YjNn+9IBAtewzMhn2vD+Wqyqz8m/BVbsrpLRre+cfAl
         CY0+Ht+dD/zk+wasZMOCx/en8HYJaOX60dZNnhDZomEVbxieZsy3/5/B6m15eh/cTVtp
         Fa9dI/4soSiN6VEmUZfqX+8NPmMgub2lvn874fZ3jkrDx/A4bDiL0DijdvZtsNzAOI00
         mLJslS4x1uLLsXdeQnbyJOOroOepu1XmfbPOUuQBud3gjwByHoAhMdTZF8uv6UxdTjLT
         +69RkduroLhPvkNewVPypH34dnD2sENdgAka9Tjx0ILzW0XPT/a6Lj2H+uOe7a9ANMTk
         BvKg==
X-Forwarded-Encrypted: i=1; AL+hErFCrMXAlE9ETarw75F8HALcH0+cD9sMHEq7/SN+s6sC/uTY5PvA1vTV/QHhrUqI6faYmnbi7H70d6KV4X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt7sdTwAjp+nS+7zQc2VqLCTFdbcu+w9yaECj+7NrA9JhU6bDN
	S3Hje16zrocEJ1LtjKINHQZmV+lYl2LrHlltv6ceWeosaCJdVOHV4QTuNvT+ljso0SdfPeIewzT
	OR8xwd5f3LvZna1eAs/vfqervLY2Lp6UmZLykqGZAK+OGeDQfCviM/DaJPx3wcaYUX2Q=
X-Gm-Gg: AZFdTZcFbFpdvyf+LhlePXkxVsviH1OHUHeZ5tSnB+m6vMxF9Xy52HWNXJNIcPwrKDq
	I/Cy77n1lgtlMuT61ZRgMtgJvVkXdTa9pdvqS4Xuf1nlS/9trZNE96xhckzWNF5yriyqaE6L2KL
	8/o7uqorfKOeoASRA2Ehuw7bSta2z6vU9MGaIcKTknaWAYdK/S84CpIAWfvJzN5f5wtf6XgI9NK
	+6BZGEOKk/ypgvWImKMrlS7TiGnK0nOMDTDKKK9pvBFT2NBSHA3Wm+bWzdfa3qJ138ybNsNH2ll
	LziOBWVkdAPBGB3OUukG4kKUCeV/lKZvmcX2UR+V2veHYco1J9MLzjNI9+Kz6K+BTVzWNLb2Jbp
	9Ley1LoZe39W+MvnZHLCHZrw97pgYdZm8HgExcCgi8QXMZUv8RE67qzrl4isLBBg+O1ySpgdooh
	+n6ukqwxFzPddDcKVBqw==
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84185a91.12.1797825852123;
        Sun, 20 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84170a91.12.1797825851552;
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm9951017a91.4.2026.12.20.20.04.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <6229c764-cd8f-42f6-bb57-4c05c0dd4e88@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:06 +0530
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
Subject: Re: [PATCH] bus: mhi: ep: Fix slab cache destroy order on
 registration failure
To: Luyao Bai <bailuyao1997@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>,
        Yuho Choi <oss.patchbox@gmail.com>, Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CsOnksA4QK9Hs1yby3T9EFstZLjg7pnN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX2K5/TKVTFkzs
 uJmVcz0Qdzd6VUvSoHKjJ2y4nHY1+BX46KzAJpP24R1tqG10+Koomwn6L8cY4zkMXvmpxxX5ah5
 g7WOsY/MUCxOmHCtdgBMCV/AV8KBXWPhkL+AvyUnxO/9JrYKTbDdRYug0aDqUZWVUDVeHahS/8p
 rBVqdB/7Lo3i/vCiHHo/V1enpvPsHpBOCHASF8UzBE8Q1aDCueIeib/6kcDkSrG1olmY18poy5W
 EPVx7g5x9ELI8TB/XQIhf5ZHf+LoLbZrj3/Q7Av/bAC3flXSQLzLk2MP5JEVK6qTdsQBbB9raTT
 Mc6CXwfuhMTB21N2/3aY4/HsyJFstj/V6H81V8tfivreDku+yvdJarLeHFH2olDZkFtNjRXbck2
 lw7RzLZYFYvHYiYwsqfopnlgDdi6gnvK3k+CYqGGbffKaqtO/+mIudqH2FwuJ+kG97MvX8soQTb
 uxq5ZdBwG7ExWv1d8Jw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28a53c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gqJ-sqv1lv1iOKuRV44A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: CsOnksA4QK9Hs1yby3T9EFstZLjg7pnN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX87sxLIkV6giq
 J6MJAe1j0/yKB9T4cNB7FOMbinjJLiQ/5mh2i9se1PgbbAYPZHXbLN9HcU6acdJJLBZDOtop/VX
 3PHwulaK+n7VzgRC+jTuVts+H5Bn+os=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011



On 12/21/2026 12:24 AM, Luyao Bai wrote:
> mhi_ep_register_controller() creates ev_ring_el_cache, then
> tre_buf_cache, then ring_item_cache, but the error labels release them
> as ring_item_cache, ev_ring_el_cache, tre_buf_cache.
>
> When creating ring_item_cache fails, the code jumps to
> err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
> ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
> jumps to err_destroy_ev_ring_el_cache and then also calls
> kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
> shows the order is wrong.
>
> Swap the two labels so the caches are destroyed in the reverse order of
> creation.
>
> This was found with an experimental script that looks for error labels
> whose order does not mirror the order in which the function acquires
> things. We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
>
> I have no MHI endpoint hardware. I tested in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
> that fills a struct mhi_ep_cntrl with stub callbacks and calls
> mhi_ep_register_controller() with the N-th allocation made to fail
> (fail-nth), for N = 1..151. Without this patch, each of the 4
> registrations that fail while creating the third cache leaves one
> mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
> registrations fail at that step and no cache is left. Not tested with a
> real endpoint controller.
>
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
>
> Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
Reviewed-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/bus/mhi/ep/main.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>
> diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
> index 4be20c368536..f84e409e75e0 100644
> --- a/drivers/bus/mhi/ep/main.c
> +++ b/drivers/bus/mhi/ep/main.c
> @@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
>  	destroy_workqueue(mhi_cntrl->wq);
>  err_destroy_ring_item_cache:
>  	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
> -err_destroy_ev_ring_el_cache:
> -	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_destroy_tre_buf_cache:
>  	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
> +err_destroy_ev_ring_el_cache:
> +	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_free_cmd:
>  	kfree(mhi_cntrl->mhi_cmd);
>  err_free_ch:
>
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

