Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021838;
	b=tB0SvYjO4gCx6XczgoaX10VFL46r/fVqL3MlDWA4bF0US9iHRaqtUsc6Ij2j9L8I96F2
	 B3Rg8NjXratkiNyNbgYGrT1uaEJ1+i87oWgX36I9NC4gbKfxGxGbEZowtpVEScELpd5uT
	 IZbeAwtTRT/YDuvrL8zaFzOtjj0s5BwwJvbQo5zRq7RRz2w7DUalJMp+eTxvg3fG3/LRR
	 lRERMjbm0P89HU7Cy3VmxpNrhCpOv+kTAR1ELCLAsJx3svFAMcT2kH/x9YxKQyesKplqm
	 HOMKq6V0z9VVS1dfEC9XTh3MOt/TVWUC+iysLuBClyxVh8rIe5OmgR4XunzIUH04Nbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SXrzqSzgb5artsgMQ+MyujjgOkbpWlm9sC9j2NMh+Qo=;
	b=bupdArgv+/4PAon+4NLD/998L0h8MA40VY+NpNYDTQV2HC1APK3tTMwMhcuybPI+C5gV
	 DM44hTN/VPjJ5fLzZjVi94Q+SM0S5a4A3IU1mpm3Ppl0GpLP+H1JXcy0/6KwgHM/lxFPr
	 83XabijrWDEFHvoSU0Z4uKDeGcQE7ozwlMqi4qH6u2piYdds1bt0tDpGUdxq6G+rmxRU7
	 o4bVo4D2ZMk57ZyVklXtxpMmxUepPFqK/bolszPtZweE4pc2EToxUzAKWTrOLp/F3Yria
	 S5lND4VkUh7nyWs4c8So5zrcxCJjUOkA139OuiFSsetjwpLIx7r+M6yXt2WRVn2sQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaPG561X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SDO0/oRq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4870606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaPG561X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SDO0/oRq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNADuvS841954
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXrzqSzgb5artsgMQ+MyujjgOkbpWlm9sC9j2NMh+Qo=; b=EaPG561XM27gqpLs
	mDcWfMLxzn3LTjloEpmTZHdW8vnFOOUL10ncYiQfEh8sJ+m9IEInusdvXyE8DYUC
	CSDHEDG6sowOAaHZqe/flf6bdhLktg2EFN+zqAvngXTor/WsqQWPZ9ael18S8oJl
	WLAJxQyuDwAhl16vRwanRyvigOhKH6DjB3tunHtd0FzTVr5EXcgbnY/RjboMuG4D
	OaDH0hf+gethQcv0+dSCAwHl5WnXsaGmOzNAZrsmqVutDK7/OwnhwezpYMYC9HJx
	0LqrGJ5hXGzZYoE949a4K4k2Cgp8ciWbF62dO+CRhVDVYHqwEm5wJEUzDV14joTI
	HUDQAA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0r1xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:30:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso924469b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798021836; x=1798626636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXrzqSzgb5artsgMQ+MyujjgOkbpWlm9sC9j2NMh+Qo=;
        b=SDO0/oRqGNuIPxeCDizhy2elUCGRQkz+R8gpr4Jzj88StUNp8KzWZFw9tphzzY4Oc4
         92NZc4AT0aE6yJykk8n888YV46SChe/u+BlPyPbSb9Gk5PNw2ITUe2xV/7vX+KAaXw8K
         KbAypjKf5phbXGen5i4Uv2B1IjjqTVCbu/HqoYEclknAFOIhtC2Y4yVkRRNrrkjo1rxP
         z+Lp+0JRT2UNg7AM+nTB0F82yF/mfvS/GYNGjTtGN67iQf77M2sAoTRag+oTrF491MAY
         zk9Yo+kLDOR87Xs2Js/SVrCxfjr4MSyk7Bcf+cFQpg+/1u4XSQO9lGBWlmbPUpJLC2/i
         C3bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021836; x=1798626636;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXrzqSzgb5artsgMQ+MyujjgOkbpWlm9sC9j2NMh+Qo=;
        b=k9SCOPZLBsTIm9pX5PRU2DiZgzd2J0oLvYqLkvoXdFnceKYjAlyqbLLe+kkNA3bGSq
         WTWejlEr31OhO6J7jtY01q55GdEEcJfs1KgWRhbnJG/GC/yPyPpEE1QaXDHWdXqEZoJd
         ni7sI/x9VPqiBAcp+sLLzn6KCeDZJjjDUuSiTWjOUrJxaahfpd4hPnfpks1/118cgfQd
         Tb+pBtayHiG4CO1Bi4c2mokbPUuUh05Y8NZB3JGOFpSOb1CseGt9hA+wCHNCcADpJhk/
         O7OzTocTma4cuKpQO53ZMazKtNyrpLKHkbrYyQrb96VOB9zyt+6klniH2mCeBhkp3d9d
         l53A==
X-Forwarded-Encrypted: i=1; AL+hErG70U1V7I0ExS6XqW5+BTF4/NOwunOXS7BaZxFyrgRjqQXhS9cDxhdEYLFLpG5rSHMNuYlnKsmVjgb80oM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtWGahMshTqpLuMIPqASH8dc5e0OQogUE4pPZgJHGc2fN+bP/O
	K1MLGDGpYTny6ih6Pj8CcDQScpZeWAcAiYmKgnO9hZDKGKgz2gX1SAebqnnn+3K9xRpFfLdyyAA
	hQ37kLzqH3KjdQq+OgklOvqwyAQZgFrTHQisp/2MamqSOuivXTMxZE+XMz2ZxyV6GA4A=
X-Gm-Gg: AZFdTZcdy2kLIL247ySc1jNSUGSSZT4YLTH7dOppUM5xzRt46XpDqtr2fRppFSC1uyO
	pbGKmdMO8llWgnm1y+Sjj5e0hU50uKQSSOXANc7Wm9T0RxMRKZK0rEEianCSCtCwu21GxyMiSDS
	sZroGRAEPbxNBL80VxbPBcmxJVYni0YP/LkAT04sXmfrUQukwoDdYKtJPGgm8C4pnKiL6vWpRB6
	NISr+TIlauS22UQt6/JpQkQVIyooMmKMzsakj74ojqKSMhznJbA+CD7XueOZR8eKJLqIY4WSviE
	Y0M2x0AyuWzz+ihWcw4rrsaKg2F1eDFtmYEwCfkHHwcuC9AicbKqNcvaSkDfugRWMllzogg523y
	5FmCjfnlQhfkWK7+eA0NuV5io0j2PCFh62N54UsnZs76Elps+pns+IwJLe5p7vnGtqkjjhaw5W7
	ycg52K64Rra/GRd0NEA7F+bvotIOQKJIirC+KC8EKrRdRZCT8KKe10MzX+MxcU6edletusMCOsQ
	A==
X-Received: by 2002:a05:6a00:138e:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8f274d8977amr4135449b3a.41.1798021836173;
        Wed, 23 Dec 2026 02:30:36 -0800 (PST)
X-Received: by 2002:a05:6a00:138e:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8f274d8977amr4135412b3a.41.1798021835604;
        Wed, 23 Dec 2026 02:30:35 -0800 (PST)
Received: from [10.79.116.189] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm10597514b3a.34.2026.12.23.02.30.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:30:35 -0800 (PST)
Message-ID: <fd148e9d-137b-4c62-8314-fd18e8b8a010@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:00:29 +0530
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzOSBTYWx0ZWRfX5hpB08ACUvRP
 FMeAufui8wgZ11YocyPpsHIsnaHFjA7L4x/fLmeXDotH509aYs4QIvBRU7B1YcTqk28n0TEE10y
 /Vxs/iZay5nOFVFyHsMPPf/s2jlz9V72Tj7nC1bZhJN8TE92L77ZNQk/Ffy8JFkei1d8E5sQ41H
 Fb6oegpIcE85TieOwrZKgHBpSEzI/vgIeSD3QKU3ZJNaN6ukORN2DUg/os+GfUOXc90lUua+Kbx
 QEqnevdFoVQR3n9pFddko1VC9rIutOihP24+s2UdGiaP5I2gW5+9i6d/52XECVuC7w5OFdekNi+
 73XVJfqB1EgxfeYmGCgOlETbkZE/ULsagTbrSrLlw97u6Gx9vsXuCDF3njZu68Ww4K+Yl7Wlv5I
 QFJndJiVL2tt2+cWsxaP7BZDGMLx6OfT9YW1PqtCuka88KDmiGvSYIOFZgAdiu8zxPzmus2ddn3
 RUSxkcBxKveD9XRq6og==
X-Proofpoint-ORIG-GUID: ywLe87l94nkm31rFpwlzEsrk0zLKsVFb
X-Proofpoint-GUID: ywLe87l94nkm31rFpwlzEsrk0zLKsVFb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzOSBTYWx0ZWRfX9IjXixcXHfCU
 gkiaxIGVHvetTJU4TXDV1IyC53kFeqvGp7CIzCoTi8S3+eIlBfLzUnCi6hnMhToWRGI1p4pgrTF
 Rfz1u3STxsU7NbtgkXszS/XNPSK2E2k=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2ba2cd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=V4TcVfTg5UfXrKPnKtYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230039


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
>
> But what you mentioned about a single-node system is a scenario we might need
> to deal with. Maybe we could split the NUMA balancing fault-statistics mechanism
> out of the NUMA balancing path for task footprint estimation that cache-aware
> scheduling can use.

Hi Chen Yu,

After going through the code, I understand there are two corner cases 
where the footprint calculation goes wrong:

1. On a single-node system with multiple LLCs, NUMA balancing is 
disabled by default. The hinting-fault and scanning machinery doesn't 
run, so the footprint is never computed correctly.
2. On a multi-node system, if NUMA balancing is turned off at boot or at 
run time, the same thing happens and the footprint calculation breaks.

I've been thinking about two ways to fix this.

Approach 1: Make CAS depend on NUMA balancing

- At boot, if the system has a single node with multiple LLCs, enable 
NUMA balancing so the footprint calculation works. Skip this if the user 
explicitly disabled it with numa_balancing=disable on the command line.

--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3325,8 +3325,16 @@ int __init sched_init_domains(const struct 
cpumask *cpu_map)
                 doms_cur = &fallback_doms;
         cpumask_and(doms_cur[0], cpu_map, 
housekeeping_cpumask(HK_TYPE_DOMAIN));
         err = build_sched_domains(doms_cur[0], NULL, &multi_llcs);
-       if (!err)
+       if (!err) {
+#ifdef CONFIG_NUMA_BALANCING
+               if ((num_online_nodes() == 1) && multi_llcs &&
+                   (numabalancing_override != -1) &&
+                   (sysctl_numa_balancing_mode == 
NUMA_BALANCING_DISABLED)) {
+                       set_numabalancing_state(true);
+               }
+#endif
                 sched_cache_set(multi_llcs);
+       }

         return err;
  }



- If the user disables NUMA balancing at run time through the sysctl, 
also disable CAS:

@@ -4769,6 +4769,10 @@ static int sysctl_numa_balancing(const struct 
ctl_table *table, int write,
                         reset_memory_tiering();
                 sysctl_numa_balancing_mode = state;
                 __set_numabalancing_state(state);
+               if (sysctl_numa_balancing_mode == NUMA_BALANCING_DISABLED) {
+                       sysctl_sched_cache_user = 0;
+                       sched_cache_active_set();
+               }
         }



- Only allow CAS to become active when NUMA balancing is enabled:

+++ b/kernel/sched/topology.c
@@ -978,14 +978,20 @@ static void _sched_cache_active_set(void)
          * for now.
          */
  ...
+               if (sysctl_numa_balancing_mode != NUMA_BALANCING
+  static_branch_enable_cpuslocked(&sched_cache_active);
+                       if (sched_debug())
+                               pr_info("%s: enabling cache aware 
scheduling\n", __func__);

With this approach, unless the user explicitly passes 
numa_balancing=disable, both NUMA balancing and CAS are enabled at boot, 
on single-node multi-LLC systems
and on multi-node systems. If NUMA balancing is later disabled at run 
time, CAS is disabled with it.


Approach 2: Decouple the scanning machinery from NUMA balancing

Split the hinting-fault and unmapping machinery out of NUMA balancing 
proper. Scanning, faults and footprint accounting would run whenever 
either NUMA balancing or CAS is enabled. Page and task migration would 
stay with NUMA balancing alone. This is a more involved change.

Which approach do you prefer? I'm happy to prepare a patch for either one.

Thanks
Donet



>
> thanks,
> Chenyu
