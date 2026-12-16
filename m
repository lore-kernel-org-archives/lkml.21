Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429195;
	b=s9puk9h5r5+AEyKfTxQKVXL/hVgXTaC1tPrnerfHqKGI9mMFwASExBVIJQ+mRsiAMYrs
	 NWrUF2czDMPw8z75JsZy6K//6FFbnKnDiRAezTdjK0uI2B3Sr7wTLoUOf2YhFLCMoUYXD
	 CWrdK3wOqIRExuEbT6r2D3gHyFYjqPbS9YwmQmSU6JJPBuat+8aiQoeO/8QaLw6lXfUWf
	 1pBNw2lO0+RpSCp3kah/f046VHkxLOznLM6gRxEPiXeztxNVCT/raSZ3zAOZ4f0LqrNKY
	 rXv8qiWYTNJzEhD7jcSuLXZppZuCV0hwaEOn53yIv/tzlV5Uf7GN0mKrFl9z8CrEdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiFGH6jGSkf3QtMUz/CcXPuYeP9y3swSz/OwtX1Jm88=;
	b=BmMD1GDQHqUAvlKVewnnuv1UpxbfN+YuV2qr+SgHC/NGxOU3LU6ZXO5voq4ts78am0Or
	 78E9WcemRg3E6EN/0uXq60jWENuiFH8/77iDjLvcwHwH9jO5FnoygZglFCKIY1T4bLBPb
	 cqBtqksl4ZEV3Ec0orVBgwHvIe65lPKorSJ/FHkK+XQ8NgAYGgsFKWlukmWhH2vzAESWa
	 K8n0OEeIV9X6a1+pPRcSspV66T1BJJEzgTHonH8hLnYfRucKWdoZjS0VC96Ly3MbatM9z
	 bIsD7DzgjExtZ7T33/r0a8hOBJ0k8TLNqHLLhqm8PyiYESwv7qCp9CMmXjz/rFEAj0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G9uIND+c;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D95E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D95E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G9uIND+c
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGC0IOD3672526;
	Wed, 16 Dec 2026 13:52:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eiFGH6
	jGSkf3QtMUz/CcXPuYeP9y3swSz/OwtX1Jm88=; b=G9uIND+cpbNx0pivTnwBOj
	KZvBdsXIXTfJTskaROtUSmBz2dGE1+WAnZnWRDCBntvc8sNs9ehmtg15wKTP+rhN
	iHZxy2/afsMsTIrluKi8StGWcTsSiJEOG12WL9kbJ0gWbyb8VJgPjMhA8OyZzhVM
	py5abGX0dfImSaEPYjdabHRxz9mF6zfRtmrA8/m0Xrm7kaVNhzUkbsVJ9ohMqt0X
	DJNflanVEr++TX5Z5reybRqBJNpISKIWdFyMC0RFXMsh01c2JEr3kiOXXWwlnHbo
	RbwBGnF3JTfRCCy74uMFs9qYdujjORYhJjSBlm/8VIpGD/6qs1uUIlwHr3lsWFFQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmnbm4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:52:50 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBnU8h1297154;
	Wed, 16 Dec 2026 13:52:50 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k35p7p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:52:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGDqmfk33030488
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 13:52:48 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 085D320043;
	Wed, 16 Dec 2026 13:52:48 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4AA0120040;
	Wed, 16 Dec 2026 13:52:44 +0000 (GMT)
Received: from [9.39.28.232] (unknown [9.39.28.232])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 13:52:44 +0000 (GMT)
Message-ID: <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
Date: Wed, 16 Dec 2026 19:22:33 +0530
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
To: Chen Yu <yu.c.chen@intel.com>, Jirka Hladky <jhladky@redhat.com>
Cc: Tim Chen <tim.c.chen@linux.intel.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        K Prateek Nayak <kprateek.nayak@amd.com>,
        Juri Lelli
 <juri.lelli@redhat.com>,
        Dietmar Eggemann <dietmar.eggemann@arm.com>,
        Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
        Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
        linux-kernel@vger.kernel.org,
        Hang Zhengyang <hang.zhengyang1010@gmail.com>,
        Jemmy Wong <jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <ayKEhIygu79WYH5t@chenyu-dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2297b3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=88pOpNbdQZksh_ofPc4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: miFu4M9PYKn36ISp4CZg-VAIIBozb59O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXyffRRm2tPJMl
 paX8YBEjWVqfbMyO35ZgcAgFDqpsHMG5Ta6hfOGyLfwJl8C/IUlKTn9wxZaAGN1KC3bjHwHBe7/
 R1dtzlY8d9jtuwKsisCaChYvbgNGi70=
X-Proofpoint-GUID: NDqyL11msPJS6yd8c24Ix8ZPbXXtE4aw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXylDDzJrMU5jG
 MBPZzbe7oS0WqP9gx7Eb7ugVbYu1hOb5ovfkPEFJGvyNm7+cf66e44ouV+M5VOaNYZYeWaiAYWS
 hJB2jFR6wi5VMax0pggTC7jwGsiTdkMQDcoZPecxEt2fbsCq2gMl5bIWBfHbUAXLtgklsv7zzT9
 nZp0bxDLKKreK4oho2iQBZio8lMRN+YLrlQhZ/PIkU7FS/oIv0LktlzNkYdph77X5yGTyAhQtjI
 bRuffuwxIQQygZb5gvctvmh0glNAUMjG1MsD2SPJDW+JmMnDyy3ZsSxWlFxq8dgsLJAk4rXjZ0d
 DTwpFOxSpu8IQ7DLUbSL88X/UZdL+WbE+CdXUdlPNI8guLzrgurwK0DFGN6KIj6aaeH9RWJR7ND
 cByxY6L1QCd2dZaZjr7JtOydASihLqXcW4QSG2Y1FqRyDqySerjQg4AXO14YtfMJJWJEoyyUt4f
 wE4scQll4gtnVCmHnhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160053

Hi Chen Yu, Jirka,

Thanks for running the experiments and providing the data.

On 12/16/26 6:01 PM, Chen Yu wrote:
> Thanks Jirka, Shrikanth, Tim for the insights,
> 
> On Mon, Dec 14, 2026 at 08:17:26PM +0100, Jirka Hladky wrote:
>> Hi Shrikanth,
>>
>> Thanks for looking into this.
>>
>> On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
>>> Are you on powernv or powervm?
>> PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
>> and the run's test properties record CPU_SCALING_DRIVER=powernv-cpufreq.
>>
>>>> stress-ng sem regresses 29% on this machine, starting at the build
>>>> whose only kernel change is CONFIG_SCHED_CACHE=y.
>>>>
>>>>     34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>>> What's your scale value?
>> The knob is left at the default, aggr_tolerance=1, so
>> get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
>> and the thread-count check (mul 1).
>>
>>> With default, sd_llc_size = 4 since LLC is at SMT4 core.
>>> So effectively,
>>>          !(grp->nr_running_avg * 5 < scale * 4)
>>> So if the scale is 1, then almost always invalid_llc_nr == true.
>>> So it shouldn't aggregate.
>> The LLC spans more than one core on this machine, so the check
>> passes after all: the cache domain is a core pair, 8 CPUs.
>> lscpu (from the run's raw data):
>>
>>    POWER9, altivec supported
>>    CPU(s):                160
>>    Thread(s) per core:    4
>>    Core(s) per socket:    20
>>    Socket(s):             2
>>    L2 cache:              10 MiB (20 instances)
>>    L3 cache:              200 MiB (20 instances)
>>    NUMA node(s):          2
>>    NUMA node0 CPU(s):     0-79
>>    NUMA node8 CPU(s):     80-159
>>
>> and the first cache domain from lstopo --of console (trimmed; there
>> are 10 such domains per node, 20 in total):
>>
>>    Machine (1019GB total)
>>      Package L#0
>>        NUMANode L#0 (P#0 507GB)
>>        L3 L#0 (10MB) + L2 L#0 (512KB)
>>          L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
>>            PU L#0 (P#0)
>>            PU L#1 (P#1)
>>            PU L#2 (P#2)
>>            PU L#3 (P#3)
>>          L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
>>            PU L#4 (P#4)
>>            PU L#5 (P#5)
>>            PU L#6 (P#6)
>>            PU L#7 (P#7)
>>        ...
>>
>> Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
>> pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
>> naming quirk you may find relevant for the cacheinfo work: hwloc
>> reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
>> MiB (20 instances)", so the 10 MB slice appears under both names
>> depending on the reporting path.
>> With a stress-ng sem process keeping both its threads busy,
>> nr_running_avg settles at 1 (the integer average with divisor 2 never
>> reaches 2), so:
>>
>>    !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
>>     = !(1 * 4 * 5 < 1 * 8 * 4)
>>     = !(20 < 32) = false, valid
>>
>> so invalid_llc_nr() lets these processes through, and the capacity
>> check lets them through too: with llc_bytes == 0 a zero-footprint
>> process compares 0 < 0. Both gates pass, and the processes stay
>> aggregated.
>>
> Ah, nice catch, how about:
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index c6f594f2d764..2c54ebfff40c 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1442,6 +1442,9 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
>   		 * excluded.
>   		 */
>   		llc = sd->llc_bytes;
> +		if (!llc)
> +			return true;
> +
>   		footprint = READ_ONCE(grp->footprint);
>   

That's only temporary and masking the issue instead no?

Moment any arch, (powerpc) fills the info, then you will run into same issue.

>   		/*
> -- 2.25.1
>>> with scale == 1, one shouldn't see all threads on 1 SMT4 core,
>>> while other cores are completely idle. That is expected behaviour
>>> irrespective of SMT value.

>> To be precise, the packing is node-level, not within one core: the 32
>> busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
>> its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
>> empty (32.0 / 0.0 placement samples). Without CAS the same run
>> spreads to 21.2 / 10.8. The cost is staying confined to half the
>> machine with SMT4 sharing.

That means Cache aware scheduler is working as expected rather and
i expect this behaviour consistent across any arch spanning multiple NUMA
nodes then. But let me see if i see any quirks.

If there is only 1 thread per core, SMT mode hardly matters.

>>
>> One more data point that may help: we ran the RSS-floor version of
>> these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
>> CAS series) through CI on both IC922s, and it does not recover the
>> sem loss: the patched kernel is -20..-23% vs the same backport built
>> without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
>> unpatched CAS level, while the same kernel recovers the analogous x86
>> case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
>> baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
>> zero-estimate window on x86 but does not restore the spread on
>> Power9.

I haven;t read the series yet. trying to catch up still.

>>
>> A same-boot A/B on the unpatched backport (CAS as in v7.2, before
>> these fixes) points at where to look: with aggr_tolerance=0, where
>> both gates refuse every process (scale == 0 makes invalid_llc_nr()
>> refuse all), the threads still stay packed, while enabled=0 spreads
>> them. So a CAS path steers refused processes. From reading the code,
>> two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
>> and migrate_degrades_llc() in fair.c, and the fact that the refused
>> branch of task_cache_work() resets grp->cpu but never
>> p->preferred_llc.
>>
> It looks like there is a small window between task_cache_work() resetting
> grp->cpu and account_mm_sched() resetting p->preferred_llc, and the benchmark
> is sensitive to the stale p->preferred_llc. We rely on account_mm_sched() to
> reset p->preferred_llc because it involves per-rq statistic calculation.
> 
> I'm curious why the RSS floor check helps recover x86 but not Power9.
> I'll try to see if I can reproduce the issue
> stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -t 23
> 

I am wondering that too. Maybe different number of --sem based on the core
count and numa count might help.

> Furthermore, based on your analysis, do you think migrate_degrades_llc() in
> the LB is the offender that uses the stale p->preferred_llc and made a wrong
> decision? If so, maybe add the grp->cpu validation before checking p->preferred_llc,
> and also use the latest grp->cpu for p->preferred_llc when the task is enqueued.
> If you have more clues, it would be much appreciated if we could have more
> discussion on this symptom):
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 96e6a3b1b38c..c6f594f2d764 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1519,12 +1519,18 @@ static void pref_llc_running_dec(struct rq *rq, struct task_struct *p)
>   		rq->nr_pref_llc_running--;
>   }
>   
> +static int get_pref_llc(struct task_struct *p, struct sched_cache_group *grp);
> +
>   static void account_llc_enqueue(struct rq *rq, struct task_struct *p)
>   {
>   	int pref_llc, pref_llc_queued;
>   	struct sched_domain *sd;
>   
> -	pref_llc = p->preferred_llc;
> +	/* use the latest grp->cpu */
> +	pref_llc = get_pref_llc(p, rcu_dereference_all(p->sched_cache_grp));
> +	if (pref_llc != p->preferred_llc)
> +		WRITE_ONCE(p->preferred_llc, pref_llc);
> +
>   	if (pref_llc < 0)
>   		return;
>   
> @@ -11058,10 +11064,21 @@ alb_break_llc(struct lb_env *env)
>   static inline bool
>   migrate_llc_task_wrong_dst(struct task_struct *p, struct lb_env *env)
>   {
> -	return sched_cache_enabled() &&
> -	       (env->migration_type == migrate_llc_task ||
> -		env->flags & LBF_ACTIVE_LB_LLC) &&
> -	       READ_ONCE(p->preferred_llc) != llc_id(env->dst_cpu);
> +	struct sched_cache_group *grp;
> +
> +	if (!sched_cache_enabled())
> +		return false;
> +
> +	if (env->migration_type != migrate_llc_task &&
> +	    !(env->flags & LBF_ACTIVE_LB_LLC))
> +		return false;
> +
> +	/* if the group has invalid preferred llc, skip this task */
> +	grp = rcu_dereference_all(p->sched_cache_grp);
> +	if (grp && READ_ONCE(grp->cpu) < 0)
> +		return true;
> +
> +	return READ_ONCE(p->preferred_llc) != llc_id(env->dst_cpu);
>   }
>   
>   /*
> -- 2.25.1 thanks, Chenyu
>> I saw your "Move powerpc to generic cacheinfo" series today. If I read
>> the cover letter right, it is the missing data layer for exactly this:
>> with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
>> "disabled on PowerPC for now" state can retire. Two things our IC922
>> data suggests it does not cover by itself: the zero-footprint window
>> (a process that never takes NUMA faults still fails the capacity check
>> open even with a real llc_bytes, which is what the RSS-floor patch in
>> Chen Yu's series addresses), and the residual steering above, which
>> lives on the scheduler side. One thing worth testing once both series
>> meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
>> would pass the capacity check legitimately, so the packing outcome
>> will be decided by the balancer side rather than the capacity check.
>> We can apply both series as posted, without waiting for them to
>> merge, and run the combination on the IC922s: your cacheinfo series
>> first, then Chen Yu's footprint series on top, and the same-boot sem
>> A/B above (enabled 1 vs 0, and aggr_tolerance=0 for the refused-
>> process case).
>>

Please try and see if that makes any difference. with cacheinfo series
applied, you will see llc_bytes filled up.

>> Happy to share the placement and per-task NUMA-fault snapshots, and to
>> run any experiment you want on the IC922s.
>>
>> Jirka
>>


I will try to run similar experiment and see if i can find something.
