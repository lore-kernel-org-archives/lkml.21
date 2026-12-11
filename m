Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947775;
	b=4SvdYDHKQ5pPZ7UlazgTtdtbhM3M9O4xjB1hNwFg4BgNA08WvJsKwZxX8BuBwZIfZyE5
	 RCgisPjLZvaAQGRWrY6hwqsrZ32PttCXG9mecnb+2xcrZkjTnB4LOM6VkDPBmev5JUe9y
	 A+R4eiw6jeyKfUvESNyhmyWqxiQZbwGro3iHEQXHEae2A3oXy6i2+05fM0eOMIDU2I343
	 10R1wuFTJxDmaHDEG1UZWZPLbb7Q5CBiKLBfKO6WpNlvNjIQO47qDdyUiW2p4QFjq4yYb
	 XZWi4CrSWZonWzhj79Bi6CTvUGPWymYd/2YupeuoBnM5K1AD/p3PNJRMM9iijY+2iyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=g8z3khNQCS9EljbWtB1Acvd7AjADKVMs4r/BPitFa08=;
	b=16s9QpF7UxE9ZFtIOLtHnMd00del5/lKyxiMN6aYoLc85UcEHEIr0wByFvjEScKQLWFB
	 As+c8NqHCBW9J6oO/XkqwLyKyi2cV0ge7rJ+BskM6yFhFG+M2DcBEsu+OEQfC4mr5G77D
	 oxSHV+HrbRQ+1rQ7l9nNaEUNObL7aNK8XCyBwhODTQfqJuvsVmW4r43oUK3V4pXjoFKLZ
	 5wgwWxpjM+l+OGpxDShUwLHugXvno7BW29C8vICFt21Fk+e85IH3tTIV6qfjayFbEIhrX
	 ZRV5nplKPQmDVfjqRp7e4SZow31X3KObgoM5qGcjx9ayYwJupOnzMfX/LDtbPWZ5jug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=NzkD+G1M;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF02A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF02A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=NzkD+G1M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=g8z3khNQCS9EljbWtB1Acvd7AjADKVMs4r/BPitFa08=;
  b=NzkD+G1MVPUlsYwBb3Lig9PP/l031+HCNY61WluPyeG9TXsEpv4zlPWZ
   JVIAMjvjCw3n/3qZ/s6LSdjY2KYatYbU7lQFOqPUhdXR3nipz29i+c/j9
   qoqjKxpONPQfh5bqTVr/n4bYwsCO5O6aW71dnhAPqyLi5e68tiWvL4pMS
   o=;
X-CSE-ConnectionGUID: hYlp6FpNTby1FloTLJhGzw==
X-CSE-MsgGUID: +ytDbRiiS3SniGXL48CWqg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,91,1794870000"; 
   d="scan'208";a="165361804"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:09:30 +0100
Message-ID: <a2a6beab-94ac-42f3-9d0b-de83d9ca358c@inria.fr>
Date: Fri, 11 Dec 2026 01:09:29 +0100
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
Subject: Re: [PATCH 2/2] sched/topology: Claim sched_domain_shared by span
 weight
To: Valentin Schneider <vschneid@redhat.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Tim Chen <tim.c.chen@linux.intel.com>, Chen Yu <yu.c.chen@intel.com>,
 Davi Chaves Azevedo <davichazbh@gmail.com>, linux-kernel@vger.kernel.org
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
 <20261203125235.180354-2-keisuke.nishimura@inria.fr>
 <xhsmhcxr9nj92.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <xhsmhcxr9nj92.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/10 18:22, Valentin Schneider wrote:
> On 03/12/26 13:52, Keisuke Nishimura wrote:
>> @@ -70,17 +70,14 @@ struct sched_domain_shared {
>>   	union {
>>   		int	nr_idle_scan;
>>   		/*
>> -		 * Used during allocation to claim the sched_domain_shared
>> -		 * object at multiple levels.
>> +		 * Span weight used to claim this object during allocation.
>> +		 * Distinct overlapping spans (non-NUMA) have different weights.
>>   		 *
>>   		 * Note: between build and the first periodic LB tick, which
>>   		 * rewrites the union via update_idle_cpu_scan(), readers of
>> -		 * nr_idle_scan may observe the transient SD_* flag value as
>> -		 * the scan bound. The flag bits are small positive integers,
>> -		 * so the effect is just a slightly relaxed scan bound for one
>> -		 * window and self-heals on the first tick.
>> +		 * nr_idle_scan may observe the span weight as the scan bound.
> 
> That's still for one window, and still self-heals on the first tick right?
> If so that should stay in the comment.

Yes, that is correct. I'll keep and tweak that part of the comment in v2.

Best,
Keisuke


> 
>>   		 */
>> -		int	alloc_flags;
>> +		int	alloc_weight;
>>   	};
>>   #ifdef CONFIG_SCHED_CACHE
>>   	unsigned long	util_avg;
> 

