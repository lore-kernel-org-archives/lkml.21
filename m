Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750994;
	b=H6oNBVIJQpX22qaz2rQA+X4lk066PVTmtBrBV+oBvAiLXv4gUw9jhzU8LU30keVI2Ce+
	 pVgLWxRebj0rJIHigN0alqkQKRb0Az8NZ7TV9WcASKPnHitSGLt/Jp513FMmYkMd7kymF
	 hma7h6dJRkUny0UcsIFXHkt8B1B8cxk5lo7VpHj163s0phv3fw+qNpvgo/z+w2F8FwaFW
	 d5M2A29AReWVEG+96cKT27DRgu/TzMCArT9uoWKBFbzSKRpfgJix803dmxnFSkjlGZylD
	 OGYU3XcUZ/us4d+nNa2U5ObJMJYqTWjgk8SNxW1KSAoQMf2CS0fB5Aa1MpvzG5XTgUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750994;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mDIT1GRALflrW72XCHjbrCtiZlgzdt72m+Gnxc47aG8=;
	b=1iC1QQgn2qXogSMTtAGVylxmIplmS2zZtW+i1mA8joU0XmCLizfePNaJCK320kN/Za2d
	 Pa01DmXfzzQNk6til/Fjg/9O3sEFC/MTSpxgyFkr/1lLGT15i3k+NB0vdwuE8nKcyCnJ3
	 92Nw1c+lSU9pDYUz2PeHAmPivMmSTNd3opSGnL01yjL3KiUrxqvTQ5xkU+xaDOlGEXSM0
	 Bx3e/tlmPZeicyGmLDi7t4S/RuI4RP091IeeiKY6PkouOmQGUYhoHg9LgNgsvr/7+aadG
	 rOiJPVlyts6w/Okr2CEVGejrhhqquFJLXBErtQ8r8+/5GBj2WyoCxs3ScAct6oAQU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cxWxJ+Ou;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34851606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34851606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=cxWxJ+Ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mDIT1GRALflrW72XCHjbrCtiZlgzdt72m+Gnxc47aG8=;
  b=cxWxJ+Ou/FqIbkK3NRM4iHaRfuT/ce8a9KRlTxoGke4VWVyf7aacmcw3
   0Kq8nmnCNQhlf+RN1ejGJf0SbAsdlZ7XCQaLGBmxhLxrWEqIQ5ham5J46
   fjzjK/tVnVU5+Lpi0Fu+aZ04CTj21xgtpeizO2VCOS1VdEOkYhyGX7Jna
   Y=;
X-CSE-ConnectionGUID: ZBsFeD8lTVqk5XT2QLwXpw==
X-CSE-MsgGUID: eIeSF96tRkKgL3uuZR3QmQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; 
   d="scan'208";a="309545345"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:29:45 +0100
Message-ID: <5739ef2e-ea5d-4e75-b6df-0d8a93a5086a@inria.fr>
Date: Tue, 8 Dec 2026 18:29:45 +0100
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
Subject: Re: [PATCH] sched/topology: Fix sd_share_id of CPUs without a cluster
 domain
To: Tim Chen <tim.c.chen@linux.intel.com>,
 Valentin Schneider <vschneid@redhat.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Barry Song <baohua@kernel.org>, "Gautham R. Shenoy"
 <gautham.shenoy@amd.com>, linux-kernel@vger.kernel.org
References: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
 <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
 <7d31998db04bde5ef582915a57ae964159ab3352.camel@linux.intel.com>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <7d31998db04bde5ef582915a57ae964159ab3352.camel@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tim and Valentin,

Thank you for your comments. I've sent a v2 based on Tim's suggestion, with one 
small difference: the patch also takes the scheduling domain into account when 
using the SMT sibling mask.

Best,
Keisuke

On 12/7/26 20:29, Tim Chen wrote:
> On Mon, 2026-12-07 at 19:31 +0100, Keisuke Nishimura wrote:
>> Thank you for your feedback.
>>
>>>>
>>>> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
>>>> uses the first CPU in the LLC as sd_share_id, because the cluster domain
>>>> degenerates into the SMT domain. Then, cpus_share_resources() returns
>>>> true for two CPUs that do not share an L2.
>>>> Consider the situation (e.g., Alder Lake):
>>>>
>>>>     CPU                    0   1   2   3   4   5   6   7
>>>>     L2 (hardware)         [------][------][--------------]
>>>>     SMT domain            [------][------]
>>>>     cluster domain                        [--------------]
>>>>     LLC domain            [------------------------------]
>>>>     sd_share_id (current)  0   0   0   0   4   4   4   4
>>>>     sd_share_id (patch)    0   0   2   2   4   4   4   4
>>>>
>>>
>>> So I think *not* degeneration the CLUSTER domain wouldn't really be
>>> useful/wanted, but what about computing sd_share_id before degeneration?
>>>
>>> I can't recall for which issue that was but this isn't the first time I
>>> ponder about pre-degeneration computation of topology stuff.
>>
>> That makes sense. I will send a v2 that computes sd_share_id before domain
>> degeneration.
> 
> I think the issue pointed to by Keisuke is valid.
> 
> Wonder if the id assignment can be simplified
> as below to directly look for domains with CLUSTER and
> SMT flags. A relocation of update_top_cache_domain()
> before degeneration is then not needed.
> 
> Thanks.
> 
> Tim
> 
> --- a/kernel/sched/topology.c                                                                                                                          11:06 [21/1873]
> +++ b/kernel/sched/topology.c
> @@ -703,12 +703,10 @@ static void update_top_cache_domain(int
> {
>    struct sched_domain_shared *sds = NULL;
>    struct sched_domain *sd;
> - int id = cpu;
>    int size = 1;
>                                                                                                                                                                          
>    sd = highest_flag_domain(cpu, SD_SHARE_LLC);
>    if (sd) {
> -         id = cpumask_first(sched_domain_span(sd));
>            size = cpumask_weight(sched_domain_span(sd));
>                                                                                                                                                                          
>            /* If sd_llc exists, sd_llc_shared should exist too. */
> @@ -720,16 +718,14 @@ static void update_top_cache_domain(int
>    per_cpu(sd_llc_size, cpu) = size;
>    rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
>                                                                                                   
> -       sd = lowest_flag_domain(cpu, SD_CLUSTER);
> -       if (sd)
> -               id = cpumask_first(sched_domain_span(sd));
> -
>          /*
> -        * This assignment should be placed after the sd_llc_id as
> -        * we want this id equals to cluster id on cluster machines
> -        * but equals to LLC id on non-Cluster machines.
> +        * CPUs in the same cluster domain use the first CPU of the cluster
> +        * as their id. Without a cluster domain, SMT siblings use the first
> +        * CPU of the core, which is the CPU itself when there is no SMT.
>           */
> -       per_cpu(sd_share_id, cpu) = id;
> +       sd = lowest_flag_domain(cpu, SD_CLUSTER);
> +       per_cpu(sd_share_id, cpu) = cpumask_first(sd ? sched_domain_span(sd) :
> +                                                      cpu_smt_mask(cpu));
> 
> Thanks.
> 
> Tim
> 
>>
>>>
>>> Do you have some sort of topology generator for QEMU? I've been meaning to
>>> publish something about debugging topologies via QEMU for ages and have
>>> been sitting on a small repo with useful topology descriptions, but kinda
>>> missed the CLUSTER train and it'd be nice to steal some CLUSTER topologies
>>> for that:
>>>
>>> https://github.com/valschneider/numacyclopedia
>>>
>>> (I started this for NUMA topologies but it's relevant for any topology
>>> debugging really)
>>
>> Thank you for sharing this:) Yes, I randomly tested some topologies on Qemu. I
>> am planning to make the script publicly available soon and will share it with
>> you. For testing CLUSTER topologies on x86, we can use
>>
>> -machine pc,smp-cache.0.cache=l2,smp-cache.0.topology=module
>> -smp 12,sockets=1,modules=3,cores=2,threads=2
>>
>> with CPU hotplug.
>>
>> For more flexible topologies, I have also been using custom Device Trees
>> on arm64, e.g.,
>>
>>     qemu-system-aarch64 -M virt,gic-version=3 -cpu cortex-a57 -accel
>> tcg,thread=multi \
>>         -smp 8 -m 512M -dtb rk8.dtb \
>>         -kernel arch/arm64/boot/Image -initrd <initrd> \
>>         -append "console=ttyAMA0" -nographic
>>
>> where rk8.dtb is a modified version of the QEMU-generated DTB describing
>> the desired CPU and cache topology.
>>
>> Best,
>> Keisuke

