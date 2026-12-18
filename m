Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619390;
	b=Z6u7Gk+v9Fix0FkugEew9NGOb3IeGYwJ5aRPCViCC8iN/T5w1VRKhgig2jmZIGj3ek+w
	 cf0RiOYkGJKgdBq00A6XdzNiIBgQKy38cdBoMHNN+FJ//CvHgz5Q06rh1bfKSbrAZ86ln
	 ua+qtLxeXnN4jbMyZ6tJx5hbhKEK/mxvLwwTskdFzX2mknwk4QisSKwCUQb9kQcG/b/U7
	 EhZNCgIwiWr1uZ1b8bEJz/iGvbUsVxZSGmBkr9M9TprKCdSQlZEdfFMGl1OcYLkteN5Bc
	 C5k+ysoTQ+/pe8SKJRwIRMkvBTgxziYoYiRumsOCleHX/S1l+i9CvbqHJcq8xfC2PEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sIIPhMMcWsWQ9TqljJ5i8gC9wuwNxy10LIJJowvCAR0=;
	b=0oECF8OTocGn+sra7dQwlaWBHFG+hSUQKJBrxi4K20D+WczC8PjTpS0LpiAhtEiOc7C9
	 f2YM7ccvc00JuiSDJssPTiStpRsG0ZMKBPiNllDY+BtQRzSbOEtVsM5UMG2WyyjraRUSM
	 Cfp1Kjw9LNsnYj34Wthu5Q9JtvjU2z/V+5128LGb3iIn4RMdBZDNE0JDHtsh2qG3IfYWq
	 1TYo+po4FiGpwa1jQatRiOyN2IETIwf1XKhH70SR4inNuWRVoCalF8P7g+bURCXleVa44
	 e7FcmyywTTwtxPFvQtDI1uzAGb1AcJuGzIiqd+t+XNdWaSPrioR6+bm9HazbapWqkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YCwTFFzC;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0ED606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0ED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YCwTFFzC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:cc:
   from:in-reply-to:content-transfer-encoding;
  bh=sIIPhMMcWsWQ9TqljJ5i8gC9wuwNxy10LIJJowvCAR0=;
  b=YCwTFFzCD15RLQ5Y5scjXg3+hwG3UOwDruz1YJX5eXyAZddHQst55oJt
   MBVB6FYmCoEFiehP9Dx2K7GesF0GJv8S9vkaIiD+IBu/rq+KnR4BADvuc
   CahG1k5ve7sJBWqDMhSSA4TU2rwuyI/hR3w8sYBJycGA4gP0QM3LKk5uV
   4=;
X-CSE-ConnectionGUID: dA1yGUMPTb6DCs8vj6EEQQ==
X-CSE-MsgGUID: opGjHHNHTw+15lIeMFFkbw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="311269558"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:43:04 +0100
Message-ID: <a5f36d90-37ec-43cd-87f9-f101cf4a1b72@inria.fr>
Date: Fri, 18 Dec 2026 19:43:04 +0100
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
To: Valentin Schneider <vschneid@redhat.com>
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
 <20261203125235.180354-2-keisuke.nishimura@inria.fr>
 <xhsmhcxr9nj92.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Language: en-US
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Tim Chen <tim.c.chen@linux.intel.com>, Chen Yu <yu.c.chen@intel.com>,
 Davi Chaves Azevedo <davichazbh@gmail.com>, linux-kernel@vger.kernel.org
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <xhsmhcxr9nj92.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Valentin,

I've sent v2. The only changes are to the commit message and the comment. Sorry 
for the delay.

Best,
Keisuke

On 12/10/26 18:22, Valentin Schneider wrote:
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
> 
>>   		 */
>> -		int	alloc_flags;
>> +		int	alloc_weight;
>>   	};
>>   #ifdef CONFIG_SCHED_CACHE
>>   	unsigned long	util_avg;
> 

