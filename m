Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696677;
	b=2kIp/36EaZCajXEhPNGu9mnGqpEuYPS5GPQnZXUbpZ9KXwqjBMysR+ugjZ+ukb3YVA03
	 SvLGHjGJPQvchCJ2/dmXZRATqHvOxrItWf8qN9waDla3bsCjQYmfl5Jby55iCv03UTALp
	 D1IQPQtGupvuz6hR7s71l1vKWgBWxILm3q2kKObafYdsdHvH6udKZqe8DeFRYNEJDvjum
	 z2yP9Jyc+wnvIlCWpS8qv0FHH33JoqCqDRXLdHIqlU2O3W9r67wPyWKjfvJMuoVDFYKsz
	 CPEdtce/56eqMIN9UjVYDzzq46kMIdV78W9SjqoCh7zUBZplDYz34v/zOj1/40Ng8DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696677;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=4CBqeAUfDkAiUIxJQbc8o+/uvFaNMY5863NDGRyFWa0=;
	b=drRuIOSlDmiF5ERv8+mrb+Lio4z2Z5pbp695wzapc+WlHIic5v5WVdoVjEVzolJPJWqG
	 WABIg3ai0hC7PzrOULkzuakPeb0DWn9C3Q5vF0/RUTfD1DaraKQBr1mQXvnZ+am2GYG9w
	 Z9iuYp+fOsIuKVuchLYcPhWr4DmvEwTI0hWg+wDN/jUG1NuAawjdVkXRIKGrRDhSuxshB
	 oPD4AZi+up0HxZaDdalBH0hncNNGoO5xojGJwXo7x1JLqGg2kiniO23cEnBGDGQPpfvj2
	 9J82c0OwKYpXdmOA6CXbokoJ3gTRQ0nhfFwjcwoJm5T7eGmzEceXx2vG1gDt5kNe5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mgvvftbg;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC36B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC36B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mgvvftbg
Received: from [192.168.0.7] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6B12020B7167;
	Wed, 30 Dec 2026 21:57:43 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6B12020B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798696665;
	bh=4CBqeAUfDkAiUIxJQbc8o+/uvFaNMY5863NDGRyFWa0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=mgvvftbgXI12fYMrt67Z0uDeJaBbBRqk2SmhAccLx9SgfhysKTase8QeTHqFn8Y11
	 r3wrKZWrXHj5XkRrT5RktWLphyjme42XJpVuJzc6zgW5JjPje+N2lLE1EFBeriy6h1
	 eNtLgefoC0Zg3tRb5FsEhF9UFnF/qCBfPUvzMTNQ=
Message-ID: <5052a457-6e14-497c-b638-86efe246a7be@linux.microsoft.com>
Date: Thu, 31 Dec 2026 11:27:48 +0530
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
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 tglx@kernel.org, peterz@infradead.org
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
 <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
 <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
 <ayzuptwQ1I2SjRke@csail.mit.edu>
 <1126eb25-7269-481b-b0d5-fcac7aa7cf41@linux.microsoft.com>
Content-Language: en-US
In-Reply-To: <1126eb25-7269-481b-b0d5-fcac7aa7cf41@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 31-12-2026 11:24, Prasanna Kumar T S M wrote:
> 
> 
> On 24-12-2026 15:36, Srivatsa S. Bhat wrote:
>> On Tue, Dec 22, 2026 at 03:05:43PM +0100, Julia Lawall wrote:
>>>
>>>
>>> On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:
>>>
>>>>
>>>>
>>>> On 15-12-2026 12:54, Julia Lawall wrote:
>>>>>
>>>>>
>>>>> On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
>>>>>
>> [...]
>>>>>
>>>>> Hello,
>>>>>
>>>>> What is all of the python code doing?  In particular, I wonder why you
>>>>> need to use python to check for NULL.  And can't you use regexps in 
>>>>> the
>>>>> matching rule to take care of the various endswiths, etc?
>>>>
>>>> Thanks for taking the time to look into this, much appreciated.
>>>>
>>>> Python is not required for NULL check, it is used for
>>>> coccilib.report.print_report in report mode. But Python is not strictly
>>>> required.
>>>>
>>>> I used regexps in v1, as Nicolas pointed out it was very slow. 
>>>> Moving away
>>>> from regexps led to 60x reduction in time required for running this 
>>>> script.
>>>>
>>>> Is Python usage not preferred for this? If so, I can redo this. I 
>>>> would like
>>>> to understand whether this cocci check is useful.
>>>
>>> It's not really in the spirit of Coccinelle to match code as strings 
>>> using
>>> python.  But you have a lot of relationships between different things 
>>> and
>>> special cases.  I think that doing anything different than what you have
>>> done would lead to a lot of rules and a lot of redundant endswith calls.
>>> I think that overall, what you have is probably the best one can do.
>>>
>>
>> Great to see the convergence on the approach for this patch! I have 
>> tested it
>> with my series [1] and the coccinelle script flags the same issues 
>> that the
>> series aims to fix and in addition, the two predown state names (arm/ 
>> bl:predown
>> and kernel/nohz:predown) that I decided to leave as is for now. I'll 
>> add my
>> Tested-by to this patch.
> 
> Yes, the idea of this script came out of the series mentioned in [1].
> 
>>
>> Regarding Prasanna's query on "whether this cocci check is useful", I 
>> believe
>> that the motivation for this coccinelle script was based on this 
>> series [1]
>> which identified and addressed CPU hotplug callback name vs state 
>> mismatches
>> across the tree. I had originally used AI to identify such mismatches, 
>> but it is
>> certainly good to have a non-AI based script to re-check the tree for 
>> mismatches
>> later (say after the current merge window is over). So, I think this 
>> script is a
>> useful addition and I'd vote to keep it.
>>
>> [1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0- 
>> c358f263e6de@csail.mit.edu/
>>
>> Regards,
>> Srivatsa
> 
> Thanks for your testing and tested-by.
> 
> I think this is in a good state now and can be merged.
> 

I just realized that this got merged. Apologize for the noise.

Thanks for merging it.
