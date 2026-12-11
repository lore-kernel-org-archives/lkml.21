Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947974;
	b=Tr3imBTL2nGs6v31RHuhe+KgvNOpFMcE1WV8LT6BCkYTP3SJLw/BTmateXwmVfG6Gnn1
	 Tk+1jdnP+PUehAPsYXl298JM94G8uPjmGgH29spMEqxrWZzpi+uVJUChFjhkH0vso+d2Y
	 8BMbKuitih5WP9rUyavLO7crfXWRBJWaDeLvV9ifdDS3so7Qgh3c2lbXIme1diNxKtO+c
	 CCsz1TydlgD+T1HCoxVnl3EWgrclUtv9eHePaaVTIMu21z1GgEetg7cV8TH0purg/Mpk3
	 voHqYutr3tkEdNDIdCKANXVoBbh2+FRWRp3Isw7GYOFhT06doiUDu6YTc0BEBqHlAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947974;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wMANJy4ZoYVEetg3TkR6uJ/XIvokKdVgSEP5qu6uq4I=;
	b=tXaYm1F7lADcsCBy3aBixov4JE/bmIncOCUoF8+dPZnT0x6TbwF6xvZBI/G14c7iShO6
	 L8tVhfJtxYEkLajrt3GZLgO81RJ0YPezDGxFjTYqTsHmb1qXK66IZrG+neMyjMtHjwzC7
	 syXX8QMZgrl74O2J7xmtk8z3uaugYPCd33g7zLpNhr4w0iLJwn2IxqGhCiP9wJrOAch6/
	 TxeHZfkRh5FvZRajKwE9NIk7QRTXUqULz5X0IR2e1FcSoMau80kont+b8LJsVo1CSVANV
	 bOiB25lwOVbYsfcr1fzd1fvb9wG34XaWsF9BBOW1ij3ZaJfjwJQkK6XitPLBYXmDK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OCFvt1jY;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7DD606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A7DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OCFvt1jY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=wMANJy4ZoYVEetg3TkR6uJ/XIvokKdVgSEP5qu6uq4I=;
  b=OCFvt1jY5D4I7Mh/eOWN+INWzgASvbwp5xB9ThBvz4JnUXWbkv+q2O31
   9Bmhx9CWJZksE9qChi3utdiCUiw+pfYlrnX42HW8sdZuXMbx601oVx/gl
   JJkOST3GZzjNJ6U2g/9kG1Dp7aPvc1VEqB6uLFHETfWKcIIBeIaXFk54/
   8=;
X-CSE-ConnectionGUID: kr1x7jEHROSRb2W7sRUkIQ==
X-CSE-MsgGUID: WygeuPlnSy2vsKf4/ltJ4g==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,91,1794870000"; 
   d="scan'208";a="165361897"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:12:51 +0100
Message-ID: <1c85686c-f017-49a0-b6c9-feb76b51e1ab@inria.fr>
Date: Fri, 11 Dec 2026 01:12:50 +0100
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
Subject: Re: [PATCH 1/2] sched/topology: Preserve shared claims for single-CPU
 domains
To: Valentin Schneider <vschneid@redhat.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 linux-kernel@vger.kernel.org
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
 <xhsmhfqw5nk42.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <xhsmhfqw5nk42.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/10 18:03, Valentin Schneider wrote:
> On 03/12/26 13:52, Keisuke Nishimura wrote:
>> A single-CPU domain may temporarily use an already claimed
>> sched_domain_shared object because the domain degenerates later. If it
>> overwrites alloc_flags, subsequent CPUs in the span of the original
>> domain can skip that object and claim a second one for the same span.
>>
>> Keep the existing claim when a single-CPU domain temporarily uses a
>> sched_domain_shared object.
>>
> 
> I thought this was just a renumbering scheme but AIIUC this fixes some
> actual topologies (I think only through hotplug but maybe some cases exist
> out there). Showcasing one such topology in the changelog would be helpful.
> 

Yes, this fixes an issue that can occur when hotplug leaves only one CPU 
in an LLC. I will include such an example/explanation in the commit 
message in v2.

Best,
Keisuke

>> Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
>> ---
>>   kernel/sched/topology.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
>> index 528897a58aff..c9f91da1462b 100644
>> --- a/kernel/sched/topology.c
>> +++ b/kernel/sched/topology.c
>> @@ -2977,12 +2977,16 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
>>   		sds = *per_cpu_ptr(d->sds, cpu);
>>   
>>   		if (!sds->alloc_flags ||
>> -		    sd->span_weight == 1 ||
>>   		    sds->alloc_flags == flags) {
>>   			sds->alloc_flags = flags;
>>   			sd->shared = sds;
>>   			break;
>>   		}
>> +
>> +		if (sd->span_weight == 1) {
>> +			sd->shared = sds;
>> +			break;
>> +		}
>>   	}
>>   
>>   	/*
>> -- 
>> 2.34.1
> 

