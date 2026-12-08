Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708044;
	b=g1qe1DepzRPelB8iwra6PecHvVHlSObRwyl5bnAkQl2tgeKc5WWg3G+/P42L6jkG+r9O
	 a6MHLLQiqdLyXUlLrKIhxE+29yPdvNhUymxGNFeO42bF4XhpNqdh+VoGlBfH0bHcOYaXI
	 sBStWLmgThXZtPUSs+RYlucKk5oAJEdFoNkOwpZt0oi8DZJU0G3C3OlP1KUZaJgmvnzk3
	 +11l96ZaEe74/6rckEXe6++mA/lJwqvjDl+4r1QVBmsWkZse/za1WFFt54FEzW/yez5O3
	 abU4L8EjM5OucQRIopxiNtKHJn7jASn6GlX8AsaPjKUl66vl/Gxz6acvX40lCqPKenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=;
	b=XyhrC1oFP4e/QnQllsNwfMGDttPhRDw1Q5JOl9nlJwdg52T37kaHtdtESMyc61/Larh7
	 x2j01o/zHDHpeMmw5hC40lGpYADaRav65opVKm0XNDpAGQ8ret4tu0q7cfsVsr6sKyrw0
	 8+bN8WYeafuQ0saS6OvXcj46a++wWNhPiievu5udFKM1W3NL4t/Q9Ija4oUXSD9G5SU57
	 Q3G6ITTaQ9vJQwvnufbrY9q09WX+djnjmy406+/XpprZjovLhaHv1CMxtrKFaynJBnHbq
	 mBnO396SsLjCgrB1bh4dn0Ffx7ocqck/WMzVAcI4V/5HJGwFQxUGJn8ZfAD13Ut6hmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INlp5JOJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BPUJYnOC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537F6606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537F6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INlp5JOJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BPUJYnOC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854r3E1189763
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 05:34:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=; b=INlp5JOJPLbePKXU
	yITqz8AT26C45q8hrw9gwV2b5eQSHScRlZxdwyl5UcQ0FrPsKQk8muo8ccVKO63R
	weYz6oF4Tgu9h302NfdYm40z8FyL0y1tV96baW1o5GNhUos3Wbjnjz8mc2hMecaN
	2LbfEl68aFnL9J755pExmyoOsywa/IUJfZEUxnrUR5LYaz/a8VelDmiWF9J2pv7G
	PAYnurDsqek4n9rBB2MZqlnWwANwyuC8JjRUjq/RqV36tF4Sy9baw30P7k9fIw+A
	Gr7S0Uq7oErddzNZWNfVItmgqVEuArkQ5gXuCh+39OjmbT0FyR6W4zblJqGh/O7m
	8NmllQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea83a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:34:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso40035885ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708041; x=1797312841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=;
        b=BPUJYnOCDzoAH/NAl5mafeVoc5vuqVLceZ16IlMwfHaZZiP++BiyzXEap/600QN4Hx
         Jr9jwN+0/9mhpiazsVPAu7VMxmOsZNpjJuUmwj7jMHfpWanYfIHalNeC+lPI85HDZPlO
         pQUOAt638pGHdyACOqxpfc5qwnaDUVP4vkRKEY9e+EAAb9PPNVLae8BlefPGfTFRExbQ
         I11fn/mQ1g9imVCCDWIiBfnt9WIuO7A3ZPFflg/G9duGqE0+pEhtKRwUmVugUobssCsP
         LZ+weXubZhX/9XmA93nrv11nBqQFjRHSIgQGtrCJmq0DGHFEmSIb7O6i3ffnBhqpGtZ+
         yWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708041; x=1797312841;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ov4LaUOimvhZEljl9vA3xoPMcfP5sqBtXuNmqytrNM4=;
        b=q+oS8NMCxBDFEQJIuwLezrQ0+wD1KW0T6X0nMgGgFyj7AZOnUC1XjHrHdhBGmDVZ+2
         aBY0nX24U1DgtA48rkoHSautO12l7gZZAyE4t7+/7oynIrzxUBWQ81q8zdMz36W3ivxa
         uekHglTK+QJL7U86an3Rgfo0WJiLe/utSbxCRIugBifyZo7Kl6TBtzYe3bg2RvWVKSyl
         z4FDZB4Kq0qesT9RRrRPHHjunsU+6y5KSYH9DE5LNm05K/IEpNUirGMY0dk95KzVLPtM
         VJld5/CP4pNeC4ntrfkbCwQ7KSQQQmP9cE35AABif2N8gaTClNpKoCTsvkOpFwDym1c0
         sfjw==
X-Forwarded-Encrypted: i=1; AL+hErHpejb8rPNRqFucJt3wYwOFIDlZBflog1e7OKeEyPPtTNde5jwyNHlnC2VKJ3uiDNekagdDB0VnCwxEUCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY2an48HVAblCRUQPg9xXIFTskgnGZr2ciBCuLv8yT7Unhi6E/
	osuj61P7bJDQOPFl6eDUek2kU/+1lzFqcw037f3suVa2AwNkDs+Q40oNtXGjO1bsbUE2iKdq2H4
	rNfpbVXcddrjpeQUo8AeoCrNZ+hg61fGtkj/Lc0AUQMV5vJ3ZmPyuSsT4iDSQ+qJTK9o=
X-Gm-Gg: AZFdTZfvazXwrtOWo5gjXPaiVYHeeinFnjLuHKJbWJ8pcqUiFCxZKvjkyMAbRfg3hcB
	Ek1yl/4J9pAad4Qm/W/fVwpBNpN3taSYAWeLYGb7QBqx8b1wXgmAFbzzKzw97CqI+26lI25W4zF
	p7z3dqyLRH62bLWoA3sKMFERfIYhUKG+CDyR9tmHutIqVUcYFU7YgmxtlsROS/Eug4BY9B5jZkL
	GP8EvvU23jOsbWUGNhiKEW7zF0JjROJDz77nQFgMwIj2HfTTjVSxfaIbdAv4kFEi3m0yxyMOXTQ
	KF5dFQhXtkS5CcG4A+X9m8fhwep6XuLmVeCfgUHBJfvzkBsUxIRQNsbuQqBq3LEd00rGA2RjLLk
	tpac8nhuOD+jHjfI3CCtJTWIQpxqWB5Eqo+k1vKEuOoFaVDAIu1tnZVdnFn7mT39LxKP4sQrIv5
	cbt+KaGOAqUFR1enuxOAHKZN6y5NKgmUhRVD4vy1W9HqU=
X-Received: by 2002:a17:90b:5868:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b5e067dc2amr10895533a91.26.1796708040858;
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
X-Received: by 2002:a17:90b:5868:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b5e067dc2amr10895506a91.26.1796708040325;
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm2271621a91.6.2026.12.07.21.33.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:34:00 -0800 (PST)
Message-ID: <170c1fed-ce44-4e94-be01-7a1900c5837e@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:33:53 +0800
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
Subject: Re: [PATCH 2/3] wifi: ath11k: use kvmalloc() for the TX completion
 status buffer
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
 <20261102-ath11k-oom-v1-2-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-2-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfXx/PC5U+EmMB7
 ieoBsAEIR73VbHu+3KS9QbLMoxM/96NpRLhXNZYcaM48lU1mehxFo9Yjvc4rXQfsQbvx9HDBmjI
 9XYNM6na7FC8dsjnP71BXGNsKP3GC6eTsRpzK6lERBVdvapQljpRVb8x7TppYRdVXipy495aaEP
 t0rFeYXnvAFBVhGe8Wf4IV8Y6ggvr55NHBIyU5Irt2rDxxvbMBa+ZLdypvgJ3YGCa0+fO2U/B5B
 g4Lpq95w8Nbdaovg2sVc2QP/DFtLyrwNKf1ciFUtAvpaQXWdDwdv6WZUZrBWtmP7E2DRO+kJ2lM
 JMVsYK1DzFtkeYgNnPsEfYGG7NH0QooutBGSS5m4Dkyuwdxlbjf0S3O/wSNCSvro+YVUiZcH+hp
 BQrB2d4J/vHtlEno+Ks8W/3wpojVlvM83VAA6i12S/2nIywcLWcqL6u8lCCG1uMfjt8Ir6Vv+au
 OADTuxrCeGSyaE2UfAw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b1796c9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=88O8MnbyuxHnkHClZ4EA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX6HlF2vC8b9tX
 L0SM9d75TqSbxlkFnPl67+hIAG3tijta0vqt0e655eRAhxACA2+lzwK9sNeTrLCGzDhn4UWwLu2
 uKcLNz9+hV57EaSf+gBRBNOEDy8bt5M=
X-Proofpoint-ORIG-GUID: TqyZtm3KuUjbYQu7QRNhXciC1AQDuv59
X-Proofpoint-GUID: TqyZtm3KuUjbYQu7QRNhXciC1AQDuv59
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080021



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> On devices where resume from suspend (e.g. s2idle) goes through the
> firmware crash recovery path (ath11k_core_restart() ->
> ath11k_core_reconfigure_on_crash()), the driver reinitializes the data
> path by calling ath11k_dp_alloc().
> 
> ath11k_dp_alloc() allocates a host-side copy of the TX completion ring:
>   size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
>   dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
> 
> With 32768 entries of 32 bytes each, this requires a 1 MiB allocation,
> corresponding to an order-8 page request from the buddy allocator.
> 
> During suspend/resume, the PM core restricts the allocation flags by
> clearing __GFP_IO and __GFP_FS from gfp_allowed_mask (via
> pm_restrict_gfp_mask()). Under GFP_NOIO, page reclaim cannot perform
> I/O to write out dirty pages or swap, and direct memory compaction is
> inhibited (gfp_compaction_allowed() returns false without __GFP_IO).
> When memory has become fragmented over time, reclaim fails to assemble
> a 1 MiB contiguous block, and the order-8 allocation fails with -ENOMEM
> even when hundreds of megabytes of total system memory remain free.
> 
> The tx_status buffer is accessed purely by host CPU software (memcpy from
> the hardware WBM release ring descriptors) and is never mapped to DMA or
> device physical addresses. It therefore does not require physically
> contiguous pages.
> 
> Switch the allocation from kmalloc() to kvmalloc() and kvfree() so that
> the allocation can fall back to virtually contiguous memory under
> fragmentation, avoiding the reclaim failure.
> 
> Additionally, fix the error unwind path in ath11k_dp_alloc(): if an
> allocation fails on a multi-ring device or on ring 0, previously allocated
> tx_status buffers and initialized txbuf_idr radix trees were never freed

not exactly: the old fail_cmn_srng_cleanup path left them allocated, but the tx_status
pointers stay in dp->tx_ring[], so the next ath11k_dp_free() frees them. That next call
happens on either path:

  ath11k_dp_free()
  ath11k_core_reconfigure_on_crash()

  ath11k_dp_free()
  ath11k_core_soc_destroy()
  ath11k_core_deinit()

So nothing leaks; the free just happens later.

> because the caller (ath11k_core_qmi_firmware_ready()) does not invoke
> ath11k_dp_free() on failure. Unwind all initialized rings cleanly by
> destroying their IDRs and freeing tx_status.
> 
> Reported-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> Closes: https://bugs.debian.org/1152007
> Fixes: d0998eb84ed3 ("ath11k: optimise ath11k_dp_tx_completion_handler")
> Cc: Jeroen Trappers <jeroen.trappers@gmail.com>
> Cc: 1152007@bugs.debian.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunseong Kim <yunseong.kim@est.tech>
> ---
>  drivers/net/wireless/ath/ath11k/dp.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
> index be65d73b904b6..45602ec2dce63 100644
> --- a/drivers/net/wireless/ath/ath11k/dp.c
> +++ b/drivers/net/wireless/ath/ath11k/dp.c
> @@ -1040,7 +1040,7 @@ void ath11k_dp_free(struct ath11k_base *ab)
>  			     ath11k_dp_tx_pending_cleanup, ab);
>  		idr_destroy(&dp->tx_ring[i].txbuf_idr);
>  		spin_unlock_bh(&dp->tx_ring[i].tx_idr_lock);
> -		kfree(dp->tx_ring[i].tx_status);
> +		kvfree(dp->tx_ring[i].tx_status);
>  		dp->tx_ring[i].tx_status = NULL;
>  	}
>  
> @@ -1093,10 +1093,10 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>  
>  		dp->tx_ring[i].tx_status_head = 0;
>  		dp->tx_ring[i].tx_status_tail = DP_TX_COMP_RING_SIZE - 1;
> -		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
> +		dp->tx_ring[i].tx_status = kvmalloc(size, GFP_KERNEL);
>  		if (!dp->tx_ring[i].tx_status) {
>  			ret = -ENOMEM;
> -			goto fail_cmn_srng_cleanup;
> +			goto fail_tx_status;
>  		}
>  	}
>  
> @@ -1107,7 +1107,14 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
>  
>  	return 0;
>  
> -fail_cmn_srng_cleanup:
> +fail_tx_status:

I would suggest the new label sitting above fail_cmn_srng_cleanup, rather than replacing
it, such that each label handles its own stuff.

Or I would suggest dropping this hunk (into a separate cleanup patch?) since doesn't
relate to the fix?

> +	while (i >= 0) {
> +		idr_destroy(&dp->tx_ring[i].txbuf_idr);
> +		kvfree(dp->tx_ring[i].tx_status);
> +		dp->tx_ring[i].tx_status = NULL;
> +		i--;
> +	}
> +
>  	ath11k_dp_srng_common_cleanup(ab);
>  
>  fail_link_desc_cleanup:
> 

