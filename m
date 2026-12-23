Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032117;
	b=DLvM+mV0K5CRy6fgE1NUESoHEPXtQTRhbNE93qKMvrcclhMrarc5NlR8c0+Vpx8nyvnw
	 ycyTo0j938s8xqUNj9U8Wi9Up99XqQ+yFIGDS3KZw6xvmeQjZINKby9JRXLigzeocXN5Q
	 sJc9jJK/iyIbhxRaDnpIJzmKVfi8WWLsUNrIV4zM8s87FBS2FCMmWBs9O06zXOF8n1QIO
	 7fBPfpKGORO4KjVbKVhg335JYZa3PqESDwGkqJkaUGsZ1i06v2CURPgKmfB5tlfJBoi7D
	 5qZhLGNVL2wScrgtD5Q/0/mhTBsskD+Q6f6cuhEgqxWv0Wn99l8oZUX3Ft85zfAApVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032117;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JxMOtBL+l6egLiQceUQRpakPBlKeYy9K3BJmkZPQd8k=;
	b=A+C2xtJWeeThIpJvy8CFduQUyNhMVTb1P/jBzG8VgfjEIKbaxubSouqkZ03gVBbOSPGa
	 x6aqkiM8yGx4FORtloBLrxAgzWYN80acTzoRYVaATsBZIkvpmEdKXGQKnQvo3dH10Vfai
	 52kcoT5TSAVOpTmuUOAPU8ojRitY6SWLRLKm/o2VVokSbmAcn4y59tqGfKxKVTqWoYqxA
	 KMWWjlIRxKbISxEoYwV4+UL/pA6XqwgHg1dx8vJOp1Z/DlqWCsLv3Iercnm0zMZmw37IO
	 V99dnObvBipwJruVy/RdIsQpH349WIZjJR9gsiNMLHTXMyNjZojOV0KdTTwtDGEkoOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="WXMH6y/0";
	arc=none smtp.remote-ip=192.134.164.98
Received: from mail3-smtp-sop.national.inria.fr (mail3-smtp-sop.national.inria.fr [192.134.164.98])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A7E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=WXMH6y/0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JxMOtBL+l6egLiQceUQRpakPBlKeYy9K3BJmkZPQd8k=;
  b=WXMH6y/0reIA7yZeotZPEtRTrlQJton7ENuMBOs4XgHtLzHDGqN2h0In
   A594KzwVlrYhbfe/GLno4DW7EohJ1Cq5trf2o5SLh2Zia7C4rZQg9hRav
   lZpqhhQPn9YX7uIajWiuVm1vGP2yIjljPPZaD6/96oq9SKAQr/wCIJuH2
   A=;
X-CSE-ConnectionGUID: 4FW0N9uFTz6ORVJebuw3VA==
X-CSE-MsgGUID: 8LqYrmEcRxaDu6TmQzhjWQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="166399643"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:21:47 +0100
Message-ID: <1ca9e7bd-4dbd-43df-922e-e7bddb278483@inria.fr>
Date: Wed, 23 Dec 2026 14:21:45 +0100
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
Subject: Re: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch
 and fork
To: Frederic Weisbecker <frederic@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Wanpeng Li
 <wanpeng.li@hotmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Rik van Riel <riel@redhat.com>, Frederic Weisbecker <fweisbec@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
 <ayE9zh6vO4_Kd-4l@localhost.localdomain>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayE9zh6vO4_Kd-4l@localhost.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Frederic,

I sent v2, where pending vtime is flushed only when prev is TASK_DEAD.

I also included the other two patches about pending vtime. Patch 4 uses 
your 2022 proposal as a reference
  https://lore.kernel.org/all/20220928121134.GA233658@lothringen/

Best,
Keisuke

On 2026/12/15 14:17, Frederic Weisbecker wrote:
> Hi Keisuke,
> 
> Le Thu, Dec 10, 2026 at 03:49:49PM +0100, Keisuke Nishimura a écrit :
>> With generic vtime, CPU time below TICK_NSEC stays pending in
>> task_struct->vtime. A forked child inherits the parent's pending vtime,
>> which is then accounted twice. As pointed out in a previous discussion
>> [1], prev's pending vtime is not accounted to the CPU's kcpustat at
>> context switch, and it is discarded at exit. The duplication at fork and
>> the loss at exit have opposite effects and can partly cancel out.
> 
> Those are two different issues, can you split fork/exit fixes in two patches?
> 
>>
>> If the accounted system time is zero (e.g., the pending vtime was
>> discarded), cputime_adjust() counts all runtime as user time. With many
>> short-lived children, this biases the children's times towards user
>> time.
>>
>> Flush pending vtime when switching a task out. All CPU time accumulated
>> during its execution is accounted before it becomes inactive. Also,
>> clear the pending vtime of a new task.
>>
>> To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
>> coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
>> guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
>> cpuset partition. UnixBench throughput is in loops per second (lps) for
>> spawn and loops per minute (lpm) for shell1. For coreutils, the last
>> column is the wall time of the test suite. The table shows the mean of
>> five runs.
>>
>>                      GNU time        cgroup v2 cpu.stat
>> Workload  Kernel    user      sys      user    system   Throughput/Wall
>> spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
>>            Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
>> shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
>>            Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
>> coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
>>            Patch   24.27s   28.67s    24.66s    29.26s            87.99s
>>
>> In GNU time, user+sys is about the same on both kernels. Before the
>> patch, much of the system time is counted as user time. With the patch,
>> GNU time matches cgroup v2.
>>
>> This bug was found with the help of verification and random testing. I
>> used coding agents to help write this patch.
>>
>> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
>> Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
>> ---
>>   kernel/fork.c          |  1 +
>>   kernel/sched/cputime.c | 12 ++++++++++++
>>   2 files changed, 13 insertions(+)
>>
>> diff --git a/kernel/fork.c b/kernel/fork.c
>> index 5efceb8d58a7..ebf5efa58423 100644
>> --- a/kernel/fork.c
>> +++ b/kernel/fork.c
>> @@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
>>   	seqcount_init(&p->vtime.seqcount);
>>   	p->vtime.starttime = 0;
>>   	p->vtime.state = VTIME_INACTIVE;
>> +	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
>>   #endif
>>   
>>   #ifdef CONFIG_IO_URING
>> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
>> index 17f3cbd5d403..035b483d44f7 100644
>> --- a/kernel/sched/cputime.c
>> +++ b/kernel/sched/cputime.c
>> @@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
>>   		__vtime_account_idle(vtime);
>>   	else
>>   		__vtime_account_kernel(prev, vtime);
>> +	if (vtime->utime) {
>> +		account_user_time(prev, vtime->utime);
>> +		vtime->utime = 0;
>> +	}
>> +	if (vtime->stime) {
>> +		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
>> +		vtime->stime = 0;
>> +	}
>> +	if (vtime->gtime) {
>> +		account_guest_time(prev, vtime->gtime);
>> +		vtime->gtime = 0;
>> +	}
> 
> task_cputime()/task_gtime() already handles the pending utime/stime/gtime
> that is fed to cputime_adjusted(). It seems that we only lose the pending
> time on exit. So how about doing the above flush only when prev->state ==
> TASK_DEAD ?
> 
> Thanks.
> 
>>   	vtime->state = VTIME_INACTIVE;
>>   	vtime->cpu = -1;
>>   	write_seqcount_end(&vtime->seqcount);
>> -- 
>> 2.34.1
>>
> 

