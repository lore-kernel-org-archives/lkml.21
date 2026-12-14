Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266800;
	b=oNpNL1Hhn2k5++LFfdaXARkHNrgtSs7w2loWbq9+BztSlRALUpUYlxqAqkK8/9lG4q7l
	 9x6xGR41D7AY6g8FhzqooxkaShaiEsdtisCByCmS6JCjUDR8zGkrj+UYXy9T1gH24cjkl
	 xQoBROpyiTh1EV2lzIyzydj4RwfsrHunzwmJXyiRjsDHRPmjq8FRKdlkBFAJ8RPfmtk6H
	 bVwn+W4Md3/YHnM4dx6cHZck6eOdvkExi9/KHJmrJVhCUzo8nQTlxKLHKwBXBnyvu7Zrh
	 lY6TNb8XBENEx16pSWdTlQuo2oK62Y96tU1fj8ToppjHzFFIFr7n6v1QuyWc4RBHkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wwKh7A6F88ruW3jcuzOVr15j+ri3vnoMkPGsCDdWmqQ=;
	b=cHy4BGpvYBUuYAhefJu7EyqxUhxMiiiNirS13NVeo58i78xLJX4F5mFClwHNreVWvbJu
	 gkIuYBJkmaynUvOchfBShxS9cK0aMdADO87K0sL53/pCWFUGgGyMwrJyinXr19asrvj5W
	 GMDkUhcfEdGTwcktzPpFFH7bWj06k+vygiZghlnJrFanlv26bc8TUMDJJY5zVGuEYLm0G
	 JACpo1bdsT/wtFbwR6dwzTokfQZyh/pF6tUoEAUqe/wGSXe6MIA+1Opto4ybYpRnZ5vKk
	 YkO0l20j0eNlKmiLQOtIPnxRkqC2dUrjZpB8gT0/gMBoMHNMGv9PFWck8fdCazpo7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ftUkgP6s;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFE3606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFE3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ftUkgP6s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:cc:
   from:in-reply-to:content-transfer-encoding;
  bh=wwKh7A6F88ruW3jcuzOVr15j+ri3vnoMkPGsCDdWmqQ=;
  b=ftUkgP6s3SdT6fyUegLAKjv0cr9vofxVxB+VzVfBnPySy4/19DgpBwkM
   /K9PL8D2lSpCWKSJokKjV7im0tGbZmg4kUBM8D/NemxUcT9aTusv7PHck
   sUrRTV63h/YWl0Hm9W/Z0UF9MIjMkagdSBIjmNxYXRwRWZHCVAnupcTUs
   w=;
X-CSE-ConnectionGUID: xp7qqQuuRVGzYDXefudmLg==
X-CSE-MsgGUID: nuqNJy8PT3+9ZZRHwtRywA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; 
   d="scan'208";a="310454576"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 17:46:36 +0100
Message-ID: <dff24a42-a1fe-4664-b7dc-3fdcfdfcb8c8@inria.fr>
Date: Mon, 14 Dec 2026 17:46:36 +0100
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
Subject: Re: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
To: Valentin Schneider <vschneid@redhat.com>,
 Tim Chen <tim.c.chen@linux.intel.com>, linux-kernel@vger.kernel.org
References: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
 <xhsmhik12nm2l.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <18ae59995c5c22b1751c639401ad3d19bdc5b682.camel@linux.intel.com>
 <xhsmha4m7opk1.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Language: en-US
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Barry Song <baohua@kernel.org>, Yicong Yang <yangyicong@hisilicon.com>,
 "Gautham R. Shenoy" <gautham.shenoy@amd.com>
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <xhsmha4m7opk1.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Valentin and Tim,

Thanks again for your feedback. I have sent v3, which adds the comment suggested 
by Tim. The implementation is unchanged from v2.

Best,
Keisuke

On 12/14/26 16:22, Valentin Schneider wrote:
> On 10/12/26 12:51, Tim Chen wrote:
>> On Wed, 2026-12-09 at 23:09 +0100, Valentin Schneider wrote:
>>> @@ -761,6 +747,24 @@ cpu_attach_domain(struct sched_domain *sd, struct root_domain *rd, int cpu)
>>>   	struct rq *rq = cpu_rq(cpu);
>>>   	struct sched_domain *tmp;
>>>   
>>> +	/*
>>> +	 * SD_CLUSTER represents real underlying hardware properties, but may
>>> +	 * be degenerated out due to hotplug or topology layouts, e.g. SMT and
>>> +	 * CLUSTER spans are the same so CLUSTER gets degenerated.
>>> +	 *
>>> +	 * keeping CLUSTER domains alive in such cases doesn't make sense, but
>>> +	 * they still carry relevant information for cpus_share_resources(), so
>>> +	 * record that before degeneration.
>>> +	 */
>>> +	if (static_branch_unlikely(&sched_cluster_active)) {
>>
>> Valentin,
>>
>> Taking the id from CLUSTER span before degeneration is nice.
>>
>> However, from my reading of the code, sched_cluster_active is not yet
>> set here.  build_sched_domains() increments it only after its
>> cpu_attach_domain() loop, and detach_destroy_domains() drops it before
>> a rebuild.  So with a single root domain sd_share_id is never written,
>> stays 0 on all CPUs, and cpus_share_resources() is true for any two
>> CPUs once the key is on.
>>
> 
> Ah damn, I glanced over that part too quickly. I suppose that could be
> changed but IMO not worth the hassle - sorry about the noise.
> 
>>> +		__for_each_domain(sd, tmp) {
>>> +			if (tmp->flags & SD_CLUSTER) {
>>> +				per_cpu(sd_share_id, cpu) = cpumask_first(sched_domain_span(tmp));
>>
>> The id is also left stale when there is no CLUSTER level.  That happens
>> when the whole root domain is a single SMT core, as
>> build_sched_domains() stops at the first level whose span equals
>> cpu_map, and when sd is NULL in detach_destroy_domains().  So we may
>> need a default: the first CPU of the sd span, or the CPU itself when
>> sd is NULL.
>>
> 
> And that's another vote for having this in update_top_cache_domain() then.
> 
>> Thanks.
>>
>> Tim
>>
>>
>>> +				break;
>>> +			}
>>> +		}
>>> +	}
>>> +
>>>   	/* Remove the sched domains which do not contribute to scheduling. */
>>>   	for (tmp = sd; tmp; ) {
>>>   		struct sched_domain *parent = tmp->parent;
>>>
> 

