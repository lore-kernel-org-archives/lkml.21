Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707522;
	b=V1oT1D7VRGTiR3c8VvXS2zo0IVd+5iLmSqdQj1MAJSX8sgNAd/2DG8GtMAS9DPn78O+e
	 CQWK3el4xdOtR8Qnjdk9ptZGtV+LX0N8eRgbuVgnarKMBoRmNVdhBcFpeMlTP8mgBOAIp
	 Maax9vLa6Gh3+l+0Xi/SBbzkUPZgvy1gJNA+sNwZXGm9XhxDLadExY0cbNTNBY5YobnGJ
	 v8vaxOEmcw1gME7of9zuVL9pV3QTjny/MzaGY8Y3yo0eZ/xjR4HwGflYk2CfmNWzMlTBn
	 F4aQ7AFtYAVUISGEOjEadWVq+T0R7KfZlpkOJ1HTX7onEgjtZmT8X5lwPFOdCqXdxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
	b=K8TSswaGZbXoa7e0LnKn6iOdp6JzS0j5k8qQqVdUBzMrghEdisrgi4riZBDX7YVrgzhr
	 6GjeuMFh9LZ3AvOKw9ZnUSkM++xsjeapNCSgLFX3JzrsHOr+tOtYreS5j/N4iQO0SIcjg
	 Sugl+Cc+n7IJSkMiznr/4QtG8Q2swDTsI1pqs04zIZOrra+Iliu24/tIOkjvf3yzlUlw4
	 Rdd5LpfPPCyrG4Mtx4lIKq4Q+Pt9GBlSW2pXXmvxdfieUozw+McB3UWjHAeChfsPJqgwW
	 X4Jk2ftr0ek+0V6nERKNd7PaT/tENz9K3gEDUVE0E3fpIkCCLGoKiJZRrY4JWD7FM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT6KizzZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esD4fp9B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98211606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98211606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT6KizzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esD4fp9B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDXpK956433
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 05:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=; b=lT6KizzZV/q4HPcD
	Skd6zX3ZeoIYitCEWd4YL6/4YL2Rvjl1k1AZRUyFfRE/y/UBtlQZfvjhMkCx0qwO
	2HS7WoxRZF6joev1WVd6qYe+ckSecEmdLcYFAKaVoagVh5clGzXJDCm3uKMOz8Id
	H/NTxkhv90FrdRAWsDo8PLrBYRO8c3b7U1TxMgVHswIRVx+98UM6fbMlLqaVT/+e
	gEgUia3ozkAwPO2DJxvBR4EhNQGvEUd4VGolg7qzdkk4t8kVn5m6/rujXVzvPXtr
	zEo3ZSoQ8/z4bkzyAt22pYl/3r5trfsvB+NUEPcJixFLejYBNeopajbpcGR/3Fw4
	H/9x7Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcsjrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:25:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso476725a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796707519; x=1797312319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=esD4fp9BAid9YM6DtSXkKJxVuol4LuxelpdYkQbjt/POAsa44VwsAiefYlBfkF1M9S
         /eDFBM24Vh/XQ0JNZIXgOss9nYaCt0EX4wEAgF9mgEcQ8exUCaORDZ2T0jYtOi9iCRnb
         46f5IEQ4PDM586K+WuGqmZaov54parmnerB7PJXr7kwtRT3bldABTVI9hjTFIYYZ4BNA
         87Q/CXxplIgnoaONpsN5zC4Na2AbJi53xIIfeVyFxYoFRPcYkHN+FVyGpHfadaPm6VWo
         Xb1bMt9VdjhhDMASUWhRJgpvwMA4lJ+4/wMDIgB4vTzW8/gA3/00z5fVytvLbteF1fl8
         JYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707519; x=1797312319;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=gfTW1uNPeWBZ/6KhKZyAUpJlhRPQYc0T9BZ3AGq65zzxlu+PjRAyQ+Udo8oxU+qUCQ
         0kx5vtBtdyyy9oKEDaZwPtKmGXV7ho+onrM9xcbgolqNZYCUvOUYFd8YwUDBM4LLbTqM
         WYEyCWeVYjGpINChUhgPkww7GlbYf6NLS8/kKdR/bizclCgs37Bdw3ahEmdEdhFD2dCa
         aeV+MtT201AP6t9+zHZ5zLkzDy0QQIUAoucM2QGP3uInYmYwZeSITvRp3J0F54o4iGJs
         wsu3HW8HT2wgx3zgHPWHL9PSXng2w83Uwn89ewYh1b56fI0aZYIXLLpowCJLTuKo0nDx
         R/PA==
X-Forwarded-Encrypted: i=1; AL+hErGQG05y6PEMv2R6xhEogT1AY/tDUakafFSUUAxwRL7gWDIC1tXjsA880R0dCgrCDMF8ZmIHM+BSWNhzbr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/aX7izJuRAaf+zna6IEb2vAKa+ymqbv10I59CNFKTs9gUrSzy
	xUrbd1b8GazryFfo5Y+3TdUyzDvVimSnNtdZubknsAUo1XkxLmB8PPg52NoZRN+LhhWib5WNaot
	Wx0H6vz6k9EOm99elglJiM0YiBtD0X2o76OtsUhXvm2TutwSj6FlmnoR8+5Q3aDbBXhI=
X-Gm-Gg: AZFdTZcIKh++sTvmY/FBYAQmUP8j3Iy3i73WZHFnUI39YPeLi40UIe2egbjkkZ25fIj
	sWfsgq/DIkVdtq8fB3nYFH5YNN1WXcycPLk+O2cQndXP0WqYIuZv7bt3CsdowGGWK0ABAsqJPCr
	+dMmbWrYRZYdCizNncoAEdanpDCoEv6eYW7ctEuSa6CzZL+lgUnogW7i87zlr4TwpLV+S0V/P1M
	gNpFP0MMsy4q7lhCCjr/U0VFath5Vyfry7G82cUPL1YzCbMbeNgatwPjkO9TRtlc7dWkXIiiHG/
	DWbLB18z/rPHvbWaIKoc4mBF+bAb5/3QBEaNQ4WuLN2tapjilO6IxwO6Jgn13u3tRTnTTxREBjW
	fCrFpr/0ZJHOeoYi1I1lFzogF9NiR90XhDTgTmxZI0zdLTTXGSfW5tWi5MJ9835IsiY1JDWllkY
	cEfWa2D9YgZMhJiXzCrs19Gg25N/elTdwFIHX55FQ4Nho=
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990711a91.17.1796707519157;
        Mon, 07 Dec 2026 21:25:19 -0800 (PST)
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990683a91.17.1796707518633;
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm2223710a91.12.2026.12.07.21.25.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Message-ID: <07cc5096-4639-4986-8b29-de1a4378b2ef@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:25:11 +0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: don't free HAL SRNG memory when crash
 recovery fails
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1794c0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=sGRgD_mMNB22w7k0RnYA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: DFQYr79EZjG0Ew2QRwY-4x_VjE3FHRzz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX/9e4hQD63Rku
 beEcx9XNRrCEuHJyRbusVFoxElGI+Ypi/Qcpd4t36fMCMun8iKDiERYdC7RBGR+/sdRqbsL89VD
 Ef+0LGhsEZx2zjy+mcTJpHJlfs+BtUa2jnEpwVAiI07UWAWWYV4M00Am7Man7PF0JZgUPz5iOtf
 98KdibX04J6PMiTBzW1EWZVj1zwXEevEc2l7I9OlDX8jie6qOEd3cmtgyxG7RKUe921dSm+/aw5
 CJgkBsn10CKZLfM5y5aBA85i+UKjR5c59Oam5rbMF0Ug/5qzPD9+/7FHEADwsNLA22/graCjecC
 5YfCaLJ9pxdRsZxL3F5gfh0D21RIhcQa2u4qSJYT9gzhskmjmsaw8sBvZ10iHR1goDKabZjIYFW
 9iZZa7cEl1Ex5nM31PwIQnrCJRzt3XgJAgq0l8iRdmTE/BHTkmjj0jSgu3+Z9nptGBKNMQUOM1W
 nR84BXMzxY0dQ1aIdiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX4zC6ZH1w22e/
 /2wuomMkOu6iL78kEI3Wnu/Dj4PLc+Iyk1cTJIQGhaTWeYK+GnmcjSqT2Hutw8zSzVg01AQBcoG
 br5/mk4LGh+6PE1yHt4A/TR3EYiF7pI=
X-Proofpoint-GUID: DFQYr79EZjG0Ew2QRwY-4x_VjE3FHRzz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080021



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> During system suspend/resume (such as s2idle), the device can go through
> the crash recovery path (ath11k_core_restart() ->
> ath11k_core_reconfigure_on_crash()). In this path, ath11k_dp_alloc()
> requests a 1 MiB order-8 allocation for tx_status. Because the PM core
> restricts allocations to GFP_NOIO during suspend/resume (via
> pm_restrict_gfp_mask()), direct reclaim cannot perform I/O and direct
> memory compaction is disabled. If memory is fragmented, reclaim fails to
> form an order-8 contiguous block, and the 1 MiB allocation fails with
> -ENOMEM.
> 
> When firmware crash recovery fails due to this allocation failure (or any
> other failure during ath11k_core_qmi_firmware_ready()),

actually it is not 'firmware crash', so how about just saying 'when
ath11k_core_qmi_firmware_ready() fails ...' ?

> ath11k_core_reconfigure_on_crash() takes the error exit path and calls
> ath11k_hal_srng_deinit().
> 
> This is fatal for two reasons:
> 1. HAL SRNG memory is allocated at driver probe and freed at driver
>    remove. Freeing it during crash recovery leaves CE and DP rings
>    (which were already set up again, e.g. by ath11k_ce_init_pipes())
>    with dangling pointers into unmapped DMA coherent memory (hal->rdp).
> 2. ATH11K_FLAG_CRASH_FLUSH was cleared before the reconfiguration
>    attempt and was not set again on failure. Consequently, when the PM
>    framework subsequently resumes subordinate devices (e.g. wiphy via
>    wiphy_resume() -> drv_start() -> ath11k_mac_op_start()),
>    ath11k_ce_send() does not bail out. It attempts to access the CE3
>    source ring and calls ath11k_hal_srng_access_begin(), which dereferences
>    srng->u.src_ring.tp_addr (pointing to the freed rdp buffer). Under an
>    IOMMU this triggers an unhandled page fault in interrupt context,
>    panicking the kernel.
> 
> Fix this by preserving the HAL SRNG memory across failed crash recovery
> and setting ATH11K_FLAG_CRASH_FLUSH so that all subsequent CE, WMI, and
> DP send operations immediately bail out with -ESHUTDOWN.
> 
> Reported-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> Closes: https://bugs.debian.org/1152007
> Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-initialize again")
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: Jeroen Trappers <jeroen.trappers@gmail.com>
> Cc: 1152007@bugs.debian.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunseong Kim <yunseong.kim@est.tech>
> ---
>  drivers/net/wireless/ath/ath11k/core.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
> index 766ae27306f43..b859b26f31114 100644
> --- a/drivers/net/wireless/ath/ath11k/core.c
> +++ b/drivers/net/wireless/ath/ath11k/core.c
> @@ -2349,16 +2349,24 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
>  	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
>  
>  	ret = ath11k_core_qmi_firmware_ready(ab);
> -	if (ret)
> -		goto err_hal_srng_deinit;
> +	if (ret) {
> +		/* The firmware has been stopped and the data path is gone,

ath driver now follows networking block comment style: the first line only has a '/*', the
actual comment starts from the second line:

	/*
	 * comment starts from here
	 */

> +		 * but mac80211 may still call into the driver (e.g. drv_start
> +		 * from the wiphy resume). Treat the device as crashed so that
> +		 * WMI, CE and DP TX bail out until a later recovery succeeds.
> +		 *
> +		 * Do not free the HAL SRNG memory here: it is allocated at
> +		 * probe and freed at remove, and rings that were already set
> +		 * up again (e.g. by ath11k_ce_init_pipes()) still point into
> +		 * it.

the 'Do not free the HAL SRNG memory' reads odd since there is no HAL SRNG memory
allocation in this function. It makes sense in the patch context but not quite in the
code. Should we remove the second paragraph?

> +		 */
> +		set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
> +		return ret;
> +	}
>  
>  	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
>  
>  	return 0;
> -
> -err_hal_srng_deinit:
> -	ath11k_hal_srng_deinit(ab);
> -	return ret;
>  }
>  
>  void ath11k_core_halt(struct ath11k *ar)
> 

