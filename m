Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580424;
	b=5TMX6BtmYrFtMfGhmuWZXqaQm4k0EejdKBrZSMcmKH4LVuCYIti9oO766MFNsoRV/q98
	 +uqu34A+Vt3vlzubXGnat0mia8tSuRtsTcpu048vINlgcl42rXexOcqZSCNWnwADD3igk
	 5abjtVaGSSL/xvgKCrVC4k6WYbK3D2Yg5ckfM1Ng0VCbB1ZAt5SgJK0k5Gqmnrgi9qKvs
	 VDSeU0NaVqqb+bSuNlPndJ+wyS5tjNCd7Oo2CFAZ9Yq2kCxjV7iO2CMgfRsZ8v2/2XfLX
	 afABbo+1IiJPsVADdPowNqw8TpGvSsLEwppwqd9X95z5Ik8MYcqkpUnFKbhHHkpvK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jhShgAX/1wWmU8K/zHLPnMgaRBTOtaCTYqFz00rwfJc=;
	b=ucCEZOAk3a8GG1TEZuWBI7Zxg+XU8Tx0LZ5lCBJs5204IBqYQrM0D9G44H8lsSiXYloN
	 ONor8xVvuIYzKSQHi07H4XD47W6ICNV6eBmwnWgreVg+CpEdLWRIippMTBICemKQQ7oGo
	 oH+23bUktEjaZ6KtgrO2CGmgDhcmxk9X+fkIVz74rALxJJnM7qRvqAOHQAmy/UIiP4R8V
	 ebDp9cCKyc203urhH2w8ZFoSk02jMHomEKm0za7cERaEzocyjVlps6JIE5qAt3oLqS+eD
	 RMraB9hNWvBmeceqnfdWwZJR68+Fd5i5WWpLcXXkWLIOcIbTGtsCHdxsegaqAeTaD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NzR5sThu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7CKexI4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B052C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B052C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NzR5sThu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7CKexI4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QA3W2015587
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jhShgAX/1wWmU8K/zHLPnMgaRBTOtaCTYqFz00rwfJc=; b=NzR5sThu61phSww/
	ZFMVv+gOqx7iP/FPL6h/eiVCIe/EWGI8HBykgf24o7V1scWPvUUXcudO2I+e0tln
	bhvD79AFbclk+ChMqPF2YUs2yrPXSqKcF1E7zzI9qdcxz5ImDL2jKY7o6Ig+EXwk
	2eH0L8+KgmMQXuomgh1F5Dv1zQgsjPLjuKSiT3xpQZSfHr8Iw50OpASZm3zq/kZw
	4bHe9/nqFo2i64+DShmT8ZIg70ehJypgO+kGpHZ8ei8Eomzb/udiaw7ODDJ7edgt
	f9fOP0YHeCqxABNXD44wEklVRzxSNa5OcVgKeKsVbl78L7owSNlymFplJm21QSVn
	Au4y8Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaje1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso14532585ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797580421; x=1798185221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhShgAX/1wWmU8K/zHLPnMgaRBTOtaCTYqFz00rwfJc=;
        b=I7CKexI4VBXllqlaiTDygxiTiBGPJzMfG5auNqUtzm5fa/xCFAhViwQugVXFd/fo11
         cX6L+cH3a3W08F58zGDzc/mZvRPlakN+ioa1wJFWLCfWd8+aYWyvNDcjBriKtud5bbch
         dq96ODi9jLBtSNRTR73Oy9cLJMC34ZdHpCtVYNvmX/uMSd2g2qerEFMuaUNU4iWww22R
         qnPvqULUvWtNnLAb1xft0rwhgQV4tVl6BYTslqqypgHZ/h18alRXU9UzuLZmkXAo8YOu
         eOF8YgIc7MJETePOu0CI9KxfLJN5NCj2JuERR4emTOQ1YHszTLOSiQQEARWp7JPPraxj
         Tb0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580421; x=1798185221;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhShgAX/1wWmU8K/zHLPnMgaRBTOtaCTYqFz00rwfJc=;
        b=iAa5Eifom2erfriiGlACyoQOxOEbViWP+1bwkFGZdt9RY2wBYdIweKtdpwRbOpuzG7
         31UMJ/fMrYzVqeX//w88yPUIPH44Y9mkplQd4xwfh6YshO+kIIm3iI0fXa4dXswyloWl
         a9lpGjIoeqnVe+5EnzjUNl88H2oDr6dT8IxCNSLqb4dSNmKvD/pa+b4xE2fYIh9XMzoZ
         AZ2NLJlrQ4fZIAa5zy1ydHjntC/zexPuQNrQy7gplRMmMuLDmZWuCXToF0wexeQjzdDk
         eSqH7vW0thc+V+AWw6nRfUJCmkjrkZknILoE+rknbIp7cusCbp2iUnrCEX6L42yXhL+A
         UAmQ==
X-Forwarded-Encrypted: i=1; AL+hErFO35YYREvziuFDDYUkR2nGOx0mE8iC1GfcVeKZOEM1OVpWwsgWc0re94/2Rr+0xCTn8TcUd4QJ+nTdJag=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEX6ys57Mv/N7LIwsU2cay3r78U8URTXTGts7/y5x5FaQMzo7D
	wplubTafu7G6w06dnJv7xaQlFV6ohHmbVuotZcMD+5WdcXpnvDX1qX1RvI+4WbPt7H1A6VGPQhQ
	CTyBs/SpDD3miu2ItFODTZ/4fByJ5Rl03zdTYeBbKwfqeAgH9LZEXLVRDNAByQxP7Ky0=
X-Gm-Gg: AZFdTZcEzrQ7dn1aN8xN9KUrHI4kKbjSUMwy96qegG3CfJ5CYQo6JPQyJtxpdIwsxV/
	vlyEOurwrtOgF/hfNbpQ5M7j1jXV9YM9Ysu0HPJw3yQJyjXa+vJuzMKHiqohS4GzHZZWMl5PayF
	A5lnBb4NtqE8RweD4CwgzJln5EkJlbP43GKXYHxXeZFeqLNuvW1IvV0q2W6nCOy1mnMNtqlka8Z
	jYdgugN6Bnjb5GLQUOeNLrgZhbV4XGq2Q960HdBJzcixfyxmvj2o3mLFFTI6zp27B8EAnv3tM6u
	dzpATCCB5IXEN0WnbjOy4nkDjLaXdiqpD40YxkG/mmrEp9CeHAh/BTOaK2hqojVvXAnn8ClnIrK
	3SPE3CPvwgJNzW8MgubueXxE6kyyqMODLCcI5I0IM8YAqL4MA1w/+cHuZ+BhDm4uYaR1vaLlaz4
	mK0WHTpWgrMtY=
X-Received: by 2002:a17:903:41c6:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f548b4d1fbmr45347315ad.25.1797580421457;
        Thu, 17 Dec 2026 23:53:41 -0800 (PST)
X-Received: by 2002:a17:903:41c6:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f548b4d1fbmr45347135ad.25.1797580420939;
        Thu, 17 Dec 2026 23:53:40 -0800 (PST)
Received: from [192.168.1.10] ([103.151.188.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm93473035ad.57.2026.12.17.23.53.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:53:40 -0800 (PST)
Message-ID: <d45028f6-46f1-440f-ba7d-876585f2bf87@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:34 +0530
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
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Tim Chen <tim.c.chen@linux.intel.com>,
        Juri Lelli <juri.lelli@redhat.com>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        linux-kernel@vger.kernel.org,
        Hang Zhengyang <hang.zhengyang1010@gmail.com>,
        Jemmy Wong <jemmywong512@gmail.com>, Jirka Hladky <jhladky@redhat.com>,
        Phil Auld <pauld@redhat.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <797eaddd-1fc2-4948-95db-0625945ff68f@oss.qualcomm.com>
 <ayPgjS2YoG7ceBfq@chenyu-dev>
Content-Language: en-US
From: Donet Tom <donet.tom@oss.qualcomm.com>
In-Reply-To: <ayPgjS2YoG7ceBfq@chenyu-dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24e686 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=7SaxuW4ickm5aryCg3ez+g==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=nwA8F48GizJR67ywuxMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfX2QNWiWzeW7a2
 bkaqJ5fWe1OhApn9Ir+vPjd39Qv4vPUadKlpgtzZYGq65/vCguyRyGB5MJ06dsLJnG6AJB5UcVM
 1TOthFYz/7oVYRvJvCQI3/BvYCVjpHw=
X-Proofpoint-GUID: Wn7dseEQzEYflWdJsGJLuEG4qil6PhBb
X-Proofpoint-ORIG-GUID: Wn7dseEQzEYflWdJsGJLuEG4qil6PhBb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfXzZNteFT4FojJ
 nWz/bFo0bHpYv801UuZ71QLDiMlZ5Anc3NGa/H7rlz8fp0HljIfgv6gOvRCPHLxRvfjnq2P2eW5
 efdTYeaVHELXnlenwMuQcgYoDhzih2ugWVm+ZzifIUIuIFI+iyJtwC8xu1DwmPTSEc1+3hbqKUO
 L43KnVIyqEHGg1KO53TGoF0I9mHXgPpS1CoUBRrWLzss1V3TbqUKxg57CUMSagG18zE9dzwueo0
 DgJoYQJg/AX5ISioYI3iV6CGBpCKMeC+r6ltQBsstQC89sGd0bF62MEhBC4/lHSnQwMPOJF7Yj/
 9mutyi7FY0vsqB1UvZb79mZIBN4nVcYV68oy+3tP+n4ZbxS+5FE1AA/M9wmsTWBVDOb08gEJLdS
 DpzWLElf8ChNW9fPoOiAddgplZOF8yq4S4/AhtjoA4YyZqVgEJ04LwhX7rFbW9EWBovjHubXvP5
 EHE7X4K8nEXxjGxl7/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180031


On 17-12-2026 18:45, Chen Yu wrote:
> Hi Donet,
>
> Thanks very much for the review,
>
> On Tue, Dec 15, 2026 at 05:43:05PM +0530, Donet Tom wrote:
>> Hi Chen Yu
>>
>>> From: Tim Chen <tim.c.chen@linux.intel.com>
>>>
>>> Problem Statement:
>>> Jirka Hladky reported that NAS MG Class D ran 65% slower with
>>> Cache-Aware Scheduling on a two-socket Sierra Forest system.
>>>
>>> After saving the hint faults between adjacent VMA sweeps for
>>> each task in commit ("sched/cache: Account hint faults to the
>>> footprint as they arrive"), part of the regression has been
>>> resolved. The remaining issue is that there is still a gap
>>> between the NUMA fault footprint and the actual memory
>>> footprint: NUMA hint faults are only triggered after the scanner
>>> has invalidated the PTEs. For NAS MG Class D, the NUMA-fault-based
>>> footprint only exceeds the LLC size at about 4.4 s. During this
>>> 4.4-second period, NAS MG is confined to one socket and saturates
>>> it(cause negative consequences).
>>>
>>> Proposal:
>>> Use RSS if the NUMA-fault-based footprint is unavailable, because
>>> RSS reacts much faster to the workload's memory footprint.
>>>
>>> The condition for checking whether the NUMA-fault-based footprint
>>> is available is mm->numa_scan_seq >= 2. The reason for choosing 2
>>> rather than 1 is that, there is a race window: a time gap exists
>>> between the scanner setting the PTEs to PROT_NONE and the final
>>> NUMA hint fault being triggered. When mm->numa_scan_seq is 1, it
>>> means that NUMA balancing has finished scanning the VMA list and
>>> has set PROT_NONE, but it does not mean that NUMA faults have been
>>> triggered. Choosing 2 ensures that at least one cycle of NUMA faults
>>> has been accumulated.
>>>
>>> Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
>>> Reported-by: Jirka Hladky <jhladky@redhat.com>
>>> Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
>>> Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
>>> Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
>>> Co-developed-by: Chen Yu <yu.c.chen@intel.com>
>>> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
>>> ---
>>>    include/linux/sched.h |  1 +
>>>    kernel/sched/fair.c   | 44 ++++++++++++++++++++++++++++++++++++++++---
>>>    2 files changed, 42 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/include/linux/sched.h b/include/linux/sched.h
>>> index 674dd7fe2424..a592b3b4ca3a 100644
>>> --- a/include/linux/sched.h
>>> +++ b/include/linux/sched.h
>>> @@ -2411,6 +2411,7 @@ struct sched_cache_group {
>>>    	unsigned long next_scan;
>>>    	atomic_long_t footprint ____cacheline_aligned_in_smp;
>>>    	atomic_long_t footprint_pending;
>>> +	unsigned long rss;
>>>    	refcount_t refcnt;
>>>    	struct rcu_head rcu;
>>>    	cpumask_var_t visited_cpus;
>>> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
>>> index 4428420ba608..3047288661f8 100644
>>> --- a/kernel/sched/fair.c
>>> +++ b/kernel/sched/fair.c
>>> @@ -1438,6 +1438,33 @@ static inline int get_sched_cache_scale(int mul)
>>>    	return (1 + (tol - 1) * mul);
>>>    }
>>> +#ifdef CONFIG_NUMA_BALANCING
>>> +static unsigned long sched_cache_early_rss(struct task_struct *p)
>>> +{
>>> +	struct mm_struct *mm = p->mm;
>>> +
>>> +	/*
>>> +	 * The RSS is only used until the NUMA balancing footprint can be
>>> +	 * trusted. mm->numa_scan_seq becomes 1 once the first sweep has
>>> +	 * marked all VMAs PROT_NONE, but the hint faults on those pages
>>> +	 * only arrive afterwards. By the time the second sweep completes
>>> +	 * (mm->numa_scan_seq >= 2), the accessed pages have taken a hint
>>> +	 * fault and been counted to the footprint, so the footprint is
>>> +	 * reliable and the RSS is no longer needed.
>>> +	 */
>>> +	if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
>>> +		return 0;
>>> +
>>> +	return get_mm_counter(mm, MM_ANONPAGES) +
>>> +		get_mm_counter(mm, MM_SHMEMPAGES);
>>> +}
>>> +#else
>>> +static unsigned long sched_cache_early_rss(struct task_struct *p)
>>> +{
>>> +	return 0;
>>> +}
>>> +#endif
>>> +
>>>    static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>>>    {
>>>    #ifdef CONFIG_NUMA_BALANCING
>>> @@ -1474,14 +1501,20 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>>>    		 * What is compared to the LLC size:
>>>    		 *
>>>    		 *   grp->footprint (H) ------------------>+
>>> -		 *                                         |--> max() --> footprint
>>> -		 *   H / 2 + grp->footprint_pending (W) -->+
>>> +		 *   H / 2 + grp->footprint_pending (W) -->|--> max() --> footprint
>>> +		 *   grp->rss (until the second sweep) --->+
>>
>>
>> I have one doubt. On a system with a single NUMA node and multiple
>> LLCs, NUMA balancing is not active, so exceed_llc_capacity() always
>> returns false. Would this cause the same problem there, where a process
>> with a large working set is aggregated onto one LLC without any capacity
>> check?
>>
>>
>> would it make sense to fall back to the process RSS on such
>> systems also?
>>
> Thanks, you are right that without NUMA balancing there is no footprint,
> and exceed_llc_capacity() does not reject anything. The utilization and
> active-thread checks are expected to prevent CPU over-aggregation, but
> they do not catch a few threads with a large working set.
>
> We deliberately do not fall back to RSS permanently. RSS is an upper bound
> of the footprint: it includes cold memory, so workloads with a large RSS but
> a small hot set would be rejected. We have seen this with MySQL, whose buffer
> pool is far larger than the LLC while its hot data fits. Using RSS during the
> first two NUMA sweeps is a short-lived safety net, using it forever would
> over-reject.
Got it.
>
> But what you mentioned about a single-node system is a scenario we might need
> to deal with. Maybe we could split the NUMA balancing fault-statistics mechanism
> out of the NUMA balancing path for task footprint estimation that cache-aware
> scheduling can use.


Thank you, Chen Yu, for your response and suggestion. I think that’s a 
good approach.
I’ll also look into how we could implement it.

Thanks
Donet
>
> thanks,
> Chenyu
