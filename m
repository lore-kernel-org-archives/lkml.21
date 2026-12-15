Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336795;
	b=Ipbr/jnk/3LFe0y9OXOilthbSkX9uke/nBga5PEztTLDEM7/T/Xwk70rpy7/UnvEowv4
	 NERvrfU/qAwGAyoekw0UDHxJApLii9PHYmEWd4S2sRpEwmcXslJfeM/k6wDSpA9bTwj7T
	 DOilrogzYirM2QEgRUyB2JwuhcBZhsybYRapTOqN21IDshLn0sZ7YOd18JcX4tuX+jKEo
	 i50OUef0h/+ESwq1IYpTXLYtc8FeXazKUB6F/lsV5Eejqh5+cYVY4niQPh6lkDCcpr2aB
	 avFK2AJmiyGdwadrL3cqAUBWl3f8Set2/aVaKZOP/agyW/xuSk5SaVZ++QSH78qF5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kq09cw1VB8pGHNFgDhoK6V51cBUFXqoUzS5EQlHvGMU=;
	b=tCH35w/NnfsOMXW1d159o+ZTW04cQkQG41Mcm5EQrRF/u7ZjNSVfE//Opy6HmAbqJt+R
	 eXWm0DxS9kiXegWHt8dhmOVtmNV/aSkXW9JnuFPARdhi4kAPqphJA73lgGbMfP0rOmrXK
	 JQ4gHuB4ryU6SV3ZJ9SGOZ2y1/0BkrSkMQiPbQDNhBLf8Te8l2z7VF/sox/uDDV1s74t9
	 dSv+9dmoR546J+Inqu7MfFK8QucapD9GfuKdv8IvOudtdAsPcBv/OB74r1ziN9IcPM7lY
	 I+1cinkw5/AoevB00AbvzbWfqN4pfJAv6codBrcaySzpCHkt+ockHt0MVdRuY4GcuPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKniKLaw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzHRZLGY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AB0606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AB0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKniKLaw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzHRZLGY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAJepL1465285
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:13:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kq09cw1VB8pGHNFgDhoK6V51cBUFXqoUzS5EQlHvGMU=; b=RKniKLawM09ikGp1
	pCpVC4EKRMA8Rt2dKqqzOAJ1Cch3z8bNE2z4ccIVaVosJcwcDQwvZGgwtZ+tsKZF
	a8KQlXXzCKeUxU6O2J2QvDs4zcep4KoORzT6JeR0T42w1azlWlsZE46PqhDL5PD4
	ms1QvZEMn5BmrhZBc3yVVoOd6V3eglOBegHWdnbVbbObnb4t6DadXrhie04sl2Wo
	UfEh7dscFeS/XBomViGhPqNmZ777S1KOQi8R4EEURPsV+KGC2EErSeCiyPifbbX6
	epmOLHN6gdUIwEhqBSe/BiGKJKUFZ4QnFVW22FJBhB+mTLEdL6nV3HBJIhGy/58J
	MO6WXw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41us0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:13:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so539829b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336793; x=1797941593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kq09cw1VB8pGHNFgDhoK6V51cBUFXqoUzS5EQlHvGMU=;
        b=BzHRZLGYPhVjfx8nn34IFMoH0Q6NOkL1K1yHSctAYEuKNroIr63g6Pm7w1LXwPzGyo
         VUWtgAanxkJ87OB1WnKL33d0npwx0X8Zscqpsitinlloou7ZeW4jNXVmsAqn4WKvdvsd
         RvyznPXSFYtMkNgJ8w5w/6OQ6NeKsD3cMc9WdTFudhb2b6iCf3rLLCeWnW7M2JTqHhTX
         gpKn36Kw0L2j4WCADZ2My6m2jND3x+6BjRbgSf+cQKrB/ZyrNiPC5sUZuaLVHnxdNNW+
         O3yK70yldTat6aoXhvhYJAqf6Wgj6w6jeUsD4Yr8dG2nFG2EIqOgqOzOEBpj5TBSIakH
         tdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336793; x=1797941593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq09cw1VB8pGHNFgDhoK6V51cBUFXqoUzS5EQlHvGMU=;
        b=EBD+2Ki9e88DQY4STuu2TSdos4Zak6zHBanl2hwJdDEscjwkFfrxFScSC70Fl9xxLM
         LeGmUFlKLwGId+yrrBQA72mRWKoUsfzHMrrYUJQrO1IvVFl1FyKCK2wIGOlHHNN6UYJn
         8iJ+IOjgwqzFtd9SL2V98dVZrGbbqjyScq+FFTtHj/esBO7RCofFn7WRbaGmC4jJhpHr
         7UJuNssGMlnhPzC8T+aPT+MS4OGfDt5maU0PO6xJeZDtqtKOPDxLEcyhwKK9x5qfyrST
         4GrUgvYRHTADCl6Z3QIGjAPvIzASoaNDRQqXgTKGuo30prHVVeCD0lXvVRwCHUMIfSqh
         wnzQ==
X-Forwarded-Encrypted: i=1; AL+hErH4PmdsHubBvIVpOn7IXkUBg0P0NLrzAe2/MOnLlFY6aRkexfyTw+QCBnVaURBSGGFgdApL4lCS4GXd0ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOKAt7qjZRUPtrR3T4AvodOkErgCpxYjZZx4Ck9SXITBlWCKNr
	fFboGQXmvkdEzncvP8GjoMcRiDpvbK2/AnpgoKaAG22k0P+0d1H+4f6OtTD5eMA+XwZDOFLjACB
	YdylRN7Gxxx1SbFt87pYYziQDd+ehzJytOTFTVsUWNuhztjS5dBwNxYcCEuRohP7Lr1k=
X-Gm-Gg: AZFdTZcQg6k1FJz4LHCcCUH1d8TIo56wluMoREU9RyZXyUW8BLjjZ/+CbwlMmHd75nX
	2tldZN+hRYZ5MBp9rVTn2xoFObaJU0PaX/T8GrzmxgRVMtCUdUWwyyVlzrM9p1tDOyP44IrBMiG
	8H4ysM7a4Llew5SrjUUSfE/ojvJiciTCX3CJ5GWVfAbTNyWhYopt7D8vJaW+5imc3Yobq14f0Fs
	15VYWstlodtWCWbrGxV1a6vrCpftcRWyF/x25F1Unl9apYSBAlghAMc09cBfFYvZ3ZvfdpWcyoU
	cpM39HpYKd7TNGEeDtdyKOxfDO/YsOQdAED7Pfd7g7UFydToEE9Bhkx3+HXka3mdR+REl0cn/aw
	DowKJY0x6k52sL5KqRie+ip1cBjpvf8XgOcNB1hxWUYWONVx9Os4GlSWVUbmn439afQnbbGB4zT
	2HhKrzM0rngRlE9+wCOLAzOz4Jvs7k/gplA9A1a1ITbaM9+l2aJaXv0Dhy7Q5xGVpFmWuyLVtOz
	w==
X-Received: by 2002:a05:6a00:3e10:b0:898:9b2:605b with SMTP id d2e1a72fcca58-8e9eb686756mr7889957b3a.56.1797336793044;
        Tue, 15 Dec 2026 04:13:13 -0800 (PST)
X-Received: by 2002:a05:6a00:3e10:b0:898:9b2:605b with SMTP id d2e1a72fcca58-8e9eb686756mr7889930b3a.56.1797336792474;
        Tue, 15 Dec 2026 04:13:12 -0800 (PST)
Received: from [10.79.116.189] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm1880180b3a.48.2026.12.15.04.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:13:12 -0800 (PST)
Message-ID: <797eaddd-1fc2-4948-95db-0625945ff68f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:43:05 +0530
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
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
To: Chen Yu <yu.c.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
        Ingo Molnar <mingo@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Tim Chen <tim.c.chen@linux.intel.com>,
        Juri Lelli <juri.lelli@redhat.com>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        linux-kernel@vger.kernel.org,
        Hang Zhengyang <hang.zhengyang1010@gmail.com>,
        Jemmy Wong <jemmywong512@gmail.com>, Jirka Hladky <jhladky@redhat.com>,
        Phil Auld <pauld@redhat.com>, Donet Tom <donet.tom@oss.qualcomm.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
Content-Language: en-US
From: Donet Tom <donet.tom@oss.qualcomm.com>
In-Reply-To: <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b212ed9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=7h87bLwh2Pq56E_U9cwA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: BbkZ_5n753pwJwlfHmR5URNpvUn0Zc1c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1GW68NZL44o6
 N44jiQr4xEPddbzdfkt97nx22Pd3ewp9qwQFjYhOWkq6CKI6rRQQcmUzI/TjpJjhZMwENcWnEUd
 /hbiia42yU/qU3YHzM4qLfdIEnfVXNb3LF1eplDlmRGUHtzAGdAOdBds9wJvzsQgipObuB3EfsY
 Bia+dP/MtVjsvDXfbD25ysVA+crbIq4asdzEwYWylrfpZ8F7PfrXGWeoLsE93SfNDS7V391M+ij
 3P1r9ug1RIy7yxuIvozOj/nFimYdtCY5oe5zzh5PgkJMgfjQaq2pN7lRhF77zCj8bPGv0NYN3Cx
 CoPBU0OeVw4DbvP5BCBzsrd1NMBh6ZUlKPWJbNg3MSWiFfVxQTNAz3TXLn1Fu2zyLYCQEJpkSWb
 d3GB51lPZac7sCCH+PTt9UcdxZzCWVqONzxi9lN7sMKHfj8XbeqGAoGrpM8ki0zcNoOVzgaA/eH
 voPpdyqF3XWxhhiZSYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX8TgXDXuyyJgh
 lpR33uQHwIJSe1XqUHcl1k+rdn0sbV0b8px/jYyPJVjjBipk/a+ReVcmV2MU9A2l+NVzk8vEeOZ
 0lpcTNft59Hm2squ3LlWNieCl63kWCM=
X-Proofpoint-GUID: BbkZ_5n753pwJwlfHmR5URNpvUn0Zc1c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048


On 11-12-2026 22:37, Chen Yu wrote:

Hi Chen Yu

> From: Tim Chen <tim.c.chen@linux.intel.com>
>
> Problem Statement:
> Jirka Hladky reported that NAS MG Class D ran 65% slower with
> Cache-Aware Scheduling on a two-socket Sierra Forest system.
>
> After saving the hint faults between adjacent VMA sweeps for
> each task in commit ("sched/cache: Account hint faults to the
> footprint as they arrive"), part of the regression has been
> resolved. The remaining issue is that there is still a gap
> between the NUMA fault footprint and the actual memory
> footprint: NUMA hint faults are only triggered after the scanner
> has invalidated the PTEs. For NAS MG Class D, the NUMA-fault-based
> footprint only exceeds the LLC size at about 4.4 s. During this
> 4.4-second period, NAS MG is confined to one socket and saturates
> it(cause negative consequences).
>
> Proposal:
> Use RSS if the NUMA-fault-based footprint is unavailable, because
> RSS reacts much faster to the workload's memory footprint.
>
> The condition for checking whether the NUMA-fault-based footprint
> is available is mm->numa_scan_seq >= 2. The reason for choosing 2
> rather than 1 is that, there is a race window: a time gap exists
> between the scanner setting the PTEs to PROT_NONE and the final
> NUMA hint fault being triggered. When mm->numa_scan_seq is 1, it
> means that NUMA balancing has finished scanning the VMA list and
> has set PROT_NONE, but it does not mean that NUMA faults have been
> triggered. Choosing 2 ensures that at least one cycle of NUMA faults
> has been accumulated.
>
> Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
> Reported-by: Jirka Hladky <jhladky@redhat.com>
> Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
> Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
> Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
> Co-developed-by: Chen Yu <yu.c.chen@intel.com>
> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> ---
>   include/linux/sched.h |  1 +
>   kernel/sched/fair.c   | 44 ++++++++++++++++++++++++++++++++++++++++---
>   2 files changed, 42 insertions(+), 3 deletions(-)
>
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 674dd7fe2424..a592b3b4ca3a 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -2411,6 +2411,7 @@ struct sched_cache_group {
>   	unsigned long next_scan;
>   	atomic_long_t footprint ____cacheline_aligned_in_smp;
>   	atomic_long_t footprint_pending;
> +	unsigned long rss;
>   	refcount_t refcnt;
>   	struct rcu_head rcu;
>   	cpumask_var_t visited_cpus;
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 4428420ba608..3047288661f8 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1438,6 +1438,33 @@ static inline int get_sched_cache_scale(int mul)
>   	return (1 + (tol - 1) * mul);
>   }
>   
> +#ifdef CONFIG_NUMA_BALANCING
> +static unsigned long sched_cache_early_rss(struct task_struct *p)
> +{
> +	struct mm_struct *mm = p->mm;
> +
> +	/*
> +	 * The RSS is only used until the NUMA balancing footprint can be
> +	 * trusted. mm->numa_scan_seq becomes 1 once the first sweep has
> +	 * marked all VMAs PROT_NONE, but the hint faults on those pages
> +	 * only arrive afterwards. By the time the second sweep completes
> +	 * (mm->numa_scan_seq >= 2), the accessed pages have taken a hint
> +	 * fault and been counted to the footprint, so the footprint is
> +	 * reliable and the RSS is no longer needed.
> +	 */
> +	if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
> +		return 0;
> +
> +	return get_mm_counter(mm, MM_ANONPAGES) +
> +		get_mm_counter(mm, MM_SHMEMPAGES);
> +}
> +#else
> +static unsigned long sched_cache_early_rss(struct task_struct *p)
> +{
> +	return 0;
> +}
> +#endif
> +
>   static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>   {
>   #ifdef CONFIG_NUMA_BALANCING
> @@ -1474,14 +1501,20 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>   		 * What is compared to the LLC size:
>   		 *
>   		 *   grp->footprint (H) ------------------>+
> -		 *                                         |--> max() --> footprint
> -		 *   H / 2 + grp->footprint_pending (W) -->+
> +		 *   H / 2 + grp->footprint_pending (W) -->|--> max() --> footprint
> +		 *   grp->rss (until the second sweep) --->+




I have one doubt. On a system with a single NUMA node and multiple
LLCs, NUMA balancing is not active, so exceed_llc_capacity() always
returns false. Would this cause the same problem there, where a process
with a large working set is aggregated onto one LLC without any capacity
check?



would it make sense to fall back to the process RSS on such
systems also?


Thanks
Donet


>   		 */
>   		footprint = atomic_long_read(&grp->footprint);
>   		footprint = max((footprint >> 1) +
>   				atomic_long_read(&grp->footprint_pending),
>   				footprint);
>   
> +		/*
> +		 * Until the second NUMA sweep completes, the RSS is
> +		 * the floor.
> +		 */
> +		footprint = max(footprint, READ_ONCE(grp->rss));
> +
>   		/*
>   		 * TBD: RDT exclusive LLC ways reserved should be
>   		 * excluded.
> @@ -1678,6 +1711,7 @@ int mm_init_sched(struct mm_struct *mm,
>   	grp->cpu = -1;
>   	grp->next_scan = jiffies;
>   	grp->nr_running_avg = 0;
> +	grp->rss = 0;
>   	atomic_long_set(&grp->footprint, 0);
>   	atomic_long_set(&grp->footprint_pending, 0);
>   	refcount_set(&grp->refcnt, 1);
> @@ -2094,7 +2128,7 @@ static void task_cache_work(struct callback_head *work)
>   	struct sched_cache_group *grp __free(sched_cache_group_put) = NULL;
>   	cpumask_var_t cpus __free(free_cpumask_var) = CPUMASK_VAR_NULL;
>   	int cpu, m_a_cpu = -1, nr_running = 0, curr_cpu;
> -	unsigned long next_scan, now = jiffies;
> +	unsigned long next_scan, rss, now = jiffies;
>   	struct task_struct *p = current, *cur;
>   	unsigned long curr_m_a_occ = 0;
>   	unsigned long m_a_occ = 0;
> @@ -2125,6 +2159,10 @@ static void task_cache_work(struct callback_head *work)
>   				     READ_ONCE(llc_epoch_period), 1)))
>   		return;
>   
> +	rss = sched_cache_early_rss(p);
> +	if (READ_ONCE(grp->rss) != rss)
> +		WRITE_ONCE(grp->rss, rss);
> +
>   	/*
>   	 * Skip the scan when aggregation is not done. The thread count
>   	 * limit is tested after the scan, which updates nr_running_avg.
