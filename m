Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949799;
	b=GdfqdRYnozdx+fztPOTZbSZS3zpgJcfQihueaj3AycZWWk2S5GfZMCPbN/OlPwnbRK0R
	 NveC+r3j6ko+u2PDBooeGP6FZv7mV5Z0FbH13MVfQNsZsp/vDwdC42jVdWBC/ZAlNeNXl
	 mioR1GY4vUrD84cMQhE3QuzPoH55Ptwu5upwx1EhRXkZnOnSDaWepQ/jKADbR55zwnTwd
	 pqwqZjOPziqlSgQgMp5JVv4wrNdXAyNQZSqgQ9lcQTvjmtZXZEJDMvhKf0YkOEyEnhV9j
	 CZ9dcqLBKhEtNLDm2L1Pio3NQFPsyhM/nb7MRxMiIifRHukhpgrd2pnbTEAYsigZufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mD0Ki5ZhSj9XSU72wM2WELPo/7YAdBhkooy2MwCX3KQ=;
	b=3Vj7ChqHAQ8nETGGZPhn2/vv5+bkD/9x0vgR+yIvycHM+d1t0niyVdjL/hbbaazegjBn
	 jG79YBfzbuUdFJ2zBn6vX49HROk1ZzbuDO8Unoe2yjyLfIAAgkaVyr9aLoSEVJUcr+vLd
	 BHnLbouCPmc9Hbq16eA5SZDA3Gef60sRLVMno6qopfywiAMEedtQy0EOPKjXqXlBd2e/7
	 /fjhAmpcRhPSrwLetfK6fFYlSrR01BAP/moJ6YzCHLb62Qt69OFZ7ZToG1WGGE26zSJz8
	 KnG6k2XGJ+XBtfgY9/FF53UKdALDh1guJB2ELd5fh/hAdnBtsBrWr+1n+p4MMPSX3NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XriXCTgG;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEAD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XriXCTgG
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXcTO585191;
	Tue, 22 Dec 2026 14:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=mD0Ki5
	ZhSj9XSU72wM2WELPo/7YAdBhkooy2MwCX3KQ=; b=XriXCTgG61ZlR0PV3hqyUB
	H1/qk1bUUZF1SLEjK4oRD9Bn/2/V4N7KuWNkllNTBwQiw/RmS8XC7i0PTxcqY7Hu
	xzcd7I0/K3lJqnuX71hixXg7bXyBE7DNCJ9twqxOC8gfu2Vm3CBAlLyu4G79RDHw
	3IUhCRSfDq78Sv7al7EGrwqZoxNSqeWoQT9dMQo9vmrwme6lsZqSs9uxPiU9cdHC
	HAQv1JSoDAbGiQ82TNsy8iS53gxZ6ILUlKs63+/k4nY9OMqpBTY3jSqvurvhtmpR
	VAZIlExgdWtBRJ6NpHI6E8QuZKhRe+DKtbCnMZso2VAPcgz26QqLxHuWyrzQbx6Q
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjms1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:29:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMMTm2379838;
	Tue, 22 Dec 2026 14:29:28 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19gdt1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:29:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMETQOR42991938
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 14:29:26 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E9BCE20043;
	Tue, 22 Dec 2026 14:29:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 098F820040;
	Tue, 22 Dec 2026 14:29:22 +0000 (GMT)
Received: from [9.39.20.174] (unknown [9.39.20.174])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 14:29:21 +0000 (GMT)
Message-ID: <38e9a256-80c6-43c8-9bb3-454ad80501c0@linux.ibm.com>
Date: Tue, 22 Dec 2026 19:59:21 +0530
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
        Jianyong Wu <wujianyong@hygon.cn>, Jemmy Wong <jemmywong512@gmail.com>,
        Phil Auld <pauld@redhat.com>
References: <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
 <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev>
 <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
 <ayZgw5nw2kDLoYW0@chenyu-dev>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <ayZgw5nw2kDLoYW0@chenyu-dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a8949 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=USIYnEFabZWoxeLkULAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: s0rhxBb_FAYm6JVlqs2XeBDSj0_L-0er
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX3expGNhA/W6d
 TW+Bni0h/E2gaqJULLrdbybYrM/gKQf0UypUXj9fx1CKRgAq/Bt3+1EZ6wueP6jx62U/q8r+uW3
 VR+17ZNLyMuHXtPDX0gRoJNsXy88K9iEdI/FQdDUU6S586NDhQE39Q6dDBcZrZywkygSicPa3Ua
 dE3/NxJqfbGOW02GciHStQ6ObnbzO5YoakLJeuhOWyOit5cXWF/eyHaD8Ky+DNXkJU7VEi459pp
 kqR5+iYy4arktgpXpQplvUJ8mKQadkvbpMbLDcC/r95iaVvXbM+F7JASEjVxhJAH+enh1/98gVq
 1NV7B+Tg49hAM6SDgWYUPTatYtbQWaqAFYdF7BBO9R9n6swjUghx1KOppdl7SR7RBmmZC/PZEW7
 Wdr9dezkyq1G0YFJOSqKUUoq0QPx5u15RyYbaFEHzlIRUdIU/Dhvxx6ov8dxEBtGqaLo393eO9N
 g314TsWEO23g76SJuVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfXwAkUndFSk3XJ
 GKqoEElqddJu8nm0Gpn21jtKBTW0pCV66rJ8G6KSxMSXf4oM3+KTbdg9htm0IAGQTb2x+rEozPo
 cDkOpX5vsGNahcUoLI5d06prF04PDrM=
X-Proofpoint-GUID: QZ7LiGr6rrlQLbtaPDIQakcfUTHs2rm2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220039

Hi Chenyu, Jirka,


>> Two side effects to keep in mind: on the IC922 almost no process with
>> two or more busy threads will pass the thread check any more, which
> 
> I suppose this is the expected behavior or trade-off that, for a system
> where each LLC has only 2 Cores, the bar to do task aggregation is relatively
> high to avoid resource contention. Not sure if other powerpc has LLCs that
> occupies more than 2 LLCs.

You mean then 2 cores? or 2 LLCs?

So far to my knowledge, CACHE domain can have 2 cores per LLC. Other than that
HW wise it is all one core per LLC. llc_override that i working on is an SW override.

Let me read through these mails and try the patch. It might take a while for me.

Hopefully by next year :)

> 
>> matches the small co-location gain we measured there (+5%); and on all
>> platforms the check now sees the real thread count, so processes that
>> were undercounted while climbing are refused more often, while
>> processes that went idle are accepted sooner.
>>
>> We tested both diffs on the IC922 (RHEL 9 backport, on top of
>> everything tested so far), stress-ng sem, CAS on vs off on the same
>> boot, median of 3:
>>
>>     N  threads  before  with both diffs  CAS on placement node0/node8
>>     4      8      +2%         -3%                 6/2
>>     8     16     -15%         -6%                 9/7
>>    10     20      -8%         -4%                11/9
>>    16     32     -20%         -5%                20/12
>>    20     40     -24%         -5%                29/11
>>    40     80     -20%        -14%                72/8
>>
>> The threads now spread over both nodes like with CAS off, and up to
>> N=20 the loss is at the aggr_tolerance=0 level we measured before
>> (-5%). NAS MG class C stays neutral.
>>
>> N=40 depends on where the processes start: started on node 0, CAS on
>> loses 16%; started on node 8, it gains 6%. Either way CAS moves about
>> 5 more threads to node 0. Tracing task_cache_work() shows two causes:
>>
>> 1. The thread count is a snapshot of rq->curr over the scanned CPUs.
>>     With the new step, one snapshot that misses the sibling (blocked
>>     in sem_wait, preempted, or on a node outside the scan mask) drops
>>     nr_running_avg from 2 to 1, so the process passes the check. That
>>     happens in 4-13% of the samples, and every sem process gets a
>>     preferred LLC at least once within 12 seconds.
>>
>> 2. The refusal resets grp->cpu to -1, so each new choice runs with
>>     curr_m_a_occ = 0 and the 2x hysteresis does not apply. With one
>>     fully busy thread on each node the two LLC occupancies are about
>>     equal, and the strict comparison in CPU order favours the first
>>     LLC: cross-node choices go to node 0 5 to 10 times more often than
>>     to node 8.
>>
>> Smoothing the sample (let it fall more slowly than it rises, or count
>> the CPUs where the group has occupancy instead of rq->curr), and
>> keeping the previous preferred LLC as the tie-breaker, would probably
>> address both.
>>
> 
> Good point. I would prefer to bias nr_running_avg toward the increasing
> direction rather than the decreasing direction. And yes, we can even use
> cpumask_weight(grp->visited_cpus) to estimate the active threads after
> "sched/cache: Reduce the overhead of task_cache_work" has landed.
> 
> As for keeping the previous preferred LLC, once nr_running_avg is
> handled properly, the sem processes are rejected and do not reach the
> LLC selection, so it should not matter for this regression. The
> tie-break towards the lowest numbered LLC should be OK as generic load
> balance/NUMA balancing should place the tasks properly, if Cache-Aware-Scheduling
> rejects to do task aggregation, I suppose:
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 3047288661f8..43bde83d270f 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -2110,6 +2110,7 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
>          int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
>          s64 diff = sample - *avg;
>          u32 divisor;
> +       s64 step;
> 
>          /*
>           * Scale the divisor based on the number of CPUs contained
> @@ -2120,7 +2121,11 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
>           * factor of EWMA in update_avg().
>           */
>          divisor = clamp_t(u32, (factor >> 2), 2, 8);
> -       *avg += div64_s64(diff, divisor);
> +       step = div64_s64(diff, divisor);
> +       if (!step && diff > 0)
> +               step = 1;
> +
> +       *avg += step;
>   }
> 
> thanks,
> Chenyu

