Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089856;
	b=LKBlVv/pwXc1G7z6pKrutVNPDENfrC/DUQ9yHN8lS9oSkWiu7Jd9Of3DtUU3qIUZdymm
	 6DZAp8yd8wDeOG4u5gswR+jRoCM74wQKzswUchyWzvKcDuBtj6VM6IB0iY2GSgD6pDHqH
	 FTKWI5QRcTA3gnwtW3vATqNMZaOzvBSCMv4DR1iFc4oTyyA/mI2iv9km1jLKwvglfcuXe
	 lpoMv+nwiV9l3eHnvI9I/WuVX5fCwdojlV9SJ+yiiT/ipOd9eTa2C5Ub70VQX+xHkJS4v
	 E9yuwYAiTF9sJIq0QvuCOcQF1LoypHMPd7m0ZJFMB+qxKyMqc3l7/PI9v8pvbBYFr1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPlhRBb8nzcWa0PRP9Zou3RZJZ5qu5GWgIzWHl0sroc=;
	b=HSuZYDquMToafcet3V2lDrfFRa3qkJNF8KpAfg/nhmUwgOvTqiMGQushV9KGuA+oqjxl
	 wFUiyAMhr2XXRclPtddapTjGmzlMXOqtYqgVjrE/FGL4Ncu8xN18tgppS/LRTjbzkeMvn
	 4nQy291108fWEzubIJUd/Awf/4ddGrspy3oxEaoEx9PnGTy7PGyIrJOk1yYPwr+Ak3mik
	 CWqDnlWXlR9m1OF9/gZ5Pb6G7iUXi/7Cd5vOAGakdJbcZf8CZ5X38n+vmjRnbqS3oc8zZ
	 19eZxgtSMFkfI17OVRucHy0Qh2QKoIMJ6+hqTvM0pIyHLjNH3Q8sMJrW6GrNWHNw2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e8JPyYT+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e8JPyYT+
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCCM5bX149076;
	Sat, 12 Dec 2026 15:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=cPlhRB
	b8nzcWa0PRP9Zou3RZJZ5qu5GWgIzWHl0sroc=; b=e8JPyYT+etjH8kqiI2a9FG
	zACSfTsdaurZiuDSYUuXiYo5BtV75KKij+Le2vn7WR8y1ommz8bng+e2ocj0irh8
	Jqp//WwhlV5KoNlVht3zZjFODaQdAZQMdjZaYLRyxPp0oBpDpHv1GVY5+X2/yqG7
	i1g13G0l97+JXHBwsuBiZaAVzcAjXjQgoH0/UATYwL1fYFtrpovnF/yPyvFnw4/D
	mJLdSNzN3BpcvSicxjjhvvvJr/tK9qXFfMv4m6DYiw3fu+QTVYCgtPrgsoHi8Wz0
	J9oZ1NRCM2/xtqxOAK8T940nMQ0tSQFxhYSIc5lRyEMwYHvo3RBC1utAwkH+cEyw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygr9vd2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 15:37:11 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCEe1dW426946;
	Sat, 12 Dec 2026 15:37:11 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgym91vvb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 15:37:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BCFb9cC49283392
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 15:37:09 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 36FF420043;
	Sat, 12 Dec 2026 15:37:09 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6297520040;
	Sat, 12 Dec 2026 15:37:04 +0000 (GMT)
Received: from [9.124.217.167] (unknown [9.124.217.167])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 12 Dec 2026 15:37:04 +0000 (GMT)
Message-ID: <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
Date: Sat, 12 Dec 2026 21:07:03 +0530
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
To: Tim Chen <tim.c.chen@linux.intel.com>, Jirka Hladky <jhladky@redhat.com>,
        Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfX2Y/0iv7+YquX
 nb3LSOxSPqm66XD8yrwb+MU6ewb3DKCNaXQQozpqBrUU5z8pw3eP+49EGamMgQGfJuyB9K0L26L
 fMTMEONQ/ZT8oB8oZEapY4ql+ZdPu4nzImXFZmjs8qeGcnnnTmXZNmtJ101QGZZQNMzsQlFxXmB
 cB2utAd92ynn7htPfdyddBBBhAhmznntEgQE/MYJWF+/xGjsupDbOTLQ8K8VufePeGuApNmtpSZ
 qlBucW56j6RViDKvFjlHJyBV6akUlYYDibf3c9uKHj2mub+I1vyISqkTZGlcsEdoYyK0pEW4b+B
 L9JPDv0yOp/Z3H5ZFAUshCWv1t1513g8BqICPgDzA4/+n0R24b+XrwrBeGVvFCQXXilgveSA6oT
 675CXYuw6WkB+fJiOedI92566fGMfRAlxMQltXpdcfMmeM1LRrV/IrMxDybzUvbLTFChYXeMi/s
 HaRLP0hORBMkAqbvdOQ==
X-Authority-Analysis: v=2.4 cv=EZ9d0/mC c=1 sm=1 tr=0 ts=6b1d6a28 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=CuWYEhzpDYXpv8lK:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8
 a=PIsnzVujw3SitaOl0c4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zGB_v-WEUOynl4TFGd_CIhoanafYp46N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfXxy258VkGn/Ez
 t8OZ3A878ASuBPlGBleHTmBd78TfidfXtNf2SZahAqAkOoBvCqvVVbGKwnWEI1+NO7oMU4HUHzD
 6xQGN1KuK4WsAL2jQMQKXa4rhuZDUJ8=
X-Proofpoint-GUID: ZI5u2FeVGw6m2xou6pd46ne2qEuuEaI1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 phishscore=0 clxscore=1015 spamscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120061

Hi Jirka, thanks for the report.

On 12/12/26 4:01 AM, Tim Chen wrote:
> On Fri, 2026-12-11 at 19:32 +0100, Jirka Hladky wrote:
>> Hi Chen Yu,
>>
>> On Fri, Dec 11, 2026 at 6:19 PM Chen Yu <yu.c.chen@intel.com> wrote:
>>>
>>> From: Tim Chen <tim.c.chen@linux.intel.com>
>>>
>>> Problem Statement:
>>> Jirka Hladky reported that NAS MG Class D ran 65% slower with
>>> Cache-Aware Scheduling on a two-socket Sierra Forest system.
>>> Proposal:
>>> Use RSS if the NUMA-fault-based footprint is unavailable, because
>>> RSS reacts much faster to the workload's memory footprint.
>>
>> While checking this series we found that the RSS floor also closes a
>> PowerPC hole that may be worth stating explicitly, because on POWER9
>> the current code aggregates workloads that the "disabled on PowerPC
>> for now" comment in kernel/sched/topology.c says it should not:
>>
>>      /*
>>       * Note: get_effective_llc_bytes() returns 0 on PowerPC.
>>       * thus cache aware scheduling is disabled on PowerPC for
>>       * now. PowerPC does not use the generic cacheinfo framework --
>>       * it has its own cacheinfo with a separate struct cache hierarchy
>>       * and does not populates the per-CPU struct cpu_cacheinfo array
>>       * that get_cpu_cacheinfo_llc() reads.
>>       */
>>
> 
> Perhaps we should add an explicit check for cache size to be 0 in
> exceed_llc_capacity() to actually do what the comment says.
> 
> Shrikanth is working on patch series to allow Power PC to properly
> report LLC size in cache info.  So this issue should be gone after
> that series landed.
> See: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm.com/
> 

Yes, it is work in progress. will cc you in the next version.

> Tim
> 
>> The setup: IBM ic922, 2-socket POWER9, SMT4, RHEL 9 development kernel
>> with the CAS series backported (the code paths in question match v7.2
>> through current mainline).
>>

Are you on powernv or powervm?

>> stress-ng sem regresses 29% on this machine, starting at the build
>> whose only kernel change is CONFIG_SCHED_CACHE=y. Turning CAS off via
>> /sys/kernel/debug/sched/llc_balancing/enabled on the same boot recovers
>> it fully. Reproducer:
>>
>>    stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -t 23
>>
>>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>>
>> The runs aggregate all sem processes onto node 0 and about half the
>> physical cores, so with SMT4 the processes end up sharing cores.
>>
>>> +static unsigned long sched_cache_early_rss(struct task_struct *p)
>>> +{
>>> + struct mm_struct *mm = p->mm;
>>> +
>>> + /*
>>> + * The RSS is only used until the NUMA balancing footprint can be
>>> + * trusted. ...
>>> + */
>>> + if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
>>> + return 0;
>>
>> The reason the current code fails open on PowerPC: llc_bytes stays 0
>> because PowerPC does not use the generic cacheinfo framework, and a
>> zero llc_bytes does not by itself disable anything. The capacity check
>> is
>>
>>    llc_bytes * scale < footprint * PAGE_SIZE
>>


What's your scale value?

>> and with llc_bytes == 0 it is true (aggregation refused) whenever the
>> footprint is nonzero, but false (aggregation allowed) when the
>> footprint is zero. A task that never takes NUMA faults never
>> accumulates a footprint, so for it the comparison is 0 < 0 and
>> aggregation goes ahead; stress-ng sem is such a workload during the
>> runs. The same fail-open shape exists on x86 for zero-fault tasks,



right, if footprint is 0, then it doesn't matter what llc_bytes gives you.

then it is likely fits_llc_nr which is deciding.

         return !fits_llc_nr(READ_ONCE(grp->nr_running_avg) * cpu_smt_num_threads,
                             scale * per_cpu(sd_llc_size, cpu));

With default, sd_llc_size =4 since LLC is at SMT4 core.
So effectively,

	!fits_llc_nr(READ_ONCE(grp->nr_running_avg) * 4 , scale * 4);

	!(grp->nr_running_avg * 5 < scale * 4)

So if the scale is 1, then almost always invalid_llc_nr == true. So it shouldn't aggregate.
So i am wondering what is your scale value.

>> PowerPC just makes the zero-estimate window permanent, and SMT4 makes
>> the damage large.

with scale == 1, one shouldn't see all threads on 1 SMT4 core, while other cores are
completely idle. That is expected behaviour irrespective of SMT value.


Can you share how does lscpu or topology looks?

>>
>> With the RSS floor in exceed_llc_capacity() every resident process
>> presents a positive footprint against the zero-sized LLC, aggregation
>> is refused, and CAS becomes effectively off on PowerPC, which happens
>> to match the "for now" intent. Two questions:
>>
>> 1. Is effective-off the desired end state for POWER until PowerPC
>>     fills in the generic cacheinfo LLC data? If so, would it be worth
>>     making it explicit in the capacity check (an "if (!llc) return
>>     true" would document it and also cover the residual case of a
>>     zero-footprint, already-scanned mm where the floor has expired),
>>     or in the documentation?
>>
>> 2. Would POWER9 numbers for this series be useful? We have ic922 in
>>     the lab and can report test results alongside the x86 testing we
>>     are doing.
>>
>> [1] https://lore.kernel.org/lkml/cover.1796981894.git.yu.c.chen@intel.com/
>> [2] https://lore.kernel.org/all/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/T/#u
>>
>> Jirka Hladky
>> Red Hat

