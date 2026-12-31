Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719088;
	b=ltu4aD1RpFb0JxVd1xy0dAVMqbn1DA4GjCajLjSIh0xB0nXrcKZ8Wbsc4fKdkVJ12BY2
	 KR8bkk4swxHVoNO0bcWVhZkjAajvf4eamEQJ72bPRrt/nlbuXAWRLLZuFgdEdf9S0hgEc
	 BF0nbN8FwVfLcRQ6RiAqgdGVjDTo4JGr0QtYRRV88pJOWo/wGtkZi3wiMtdBuoeskMqtU
	 Sftjde1r64fJy1fF5D88bW5QwmMcbQS//kLFeyNxE2ui/wLpoAhvLjmHqdhzOE9SKnUnI
	 fAMAOuhNs4BcJF4fS5Iqgf9A+8yC29O4dNPjabc6fUOtIhf8kalA/uSmXBJ6ZyloRrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719088;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ewthQzZCD50/9vkOoInTxvdt/hEwF9VKaSZQjsfkG5I=;
	b=v+AXtGXzSCrTtXAWDTOx69lDq5GNoQNnxF772wnQG4OdjBJEUCRmpyVS1c03rU+BNKUU
	 agyO8HZa1x+DDK1DT6AmNrGwkvzADeO0DUsPQ3lPY4YJNObqv2PGqWvzehGb5GuVUXnpK
	 unbqC1aFYR4qZerchStLDLwhlALlebGYNKrzN67kEPgTO/N+2AJkQRzUJ60WowIvr1IBQ
	 aTTOfdkKtwq8IL820S8doAjsQKHBEhlMQQY7LNUjRBfujG0qRiZAwF7tQ3dby0bw8nFNW
	 KW7yzFWfBjjMhLQojGtNk9evjFmoyOazXtkdrdvMhNIgVkTO36BtPcedgADaMs9pk0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PvM5MPyb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92BFB606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PvM5MPyb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E1367497;
	Thu, 31 Dec 2026 04:11:23 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D49A73F673;
	Thu, 31 Dec 2026 04:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798719086; bh=9y0PZUHzaYEInMdga/rAI/ClA5Wh1diaHtz5WY9O8NU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PvM5MPybmxSe1Yf7yCo0DyVPyeWTW57SLLxPje4QUKvFyTsNhXcNHrwqye+AlPKpE
	 poToQSiIZ62+5UJ4UqxDVX+FDgs8HKm47cIoXA0ilGjDUeqSPsy3qRiw/Oj/fcXFdY
	 Gk+wJI7FAeWAXgWNI2aH2SsHQDX0PSsLH8kTHM64=
Message-ID: <42bf8188-a2da-4424-b020-b5416c902a15@arm.com>
Date: Thu, 31 Dec 2026 12:11:21 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Drew Fustini <fustini@kernel.org>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
 Tony Luck <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
 Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>,
 Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <12f23d2a-ef3e-40e5-aa72-6056fd3b62d9@arm.com> <azVOppKoCrNj6yNG@thelio>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <azVOppKoCrNj6yNG@thelio>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Drew,

On 30/12/2026 18:34, Drew Fustini wrote:
> On Tue, Dec 29, 2026 at 05:34:43PM +0000, Ben Horgan wrote:
>> Hi Reinette, Drew (for RISC-V CDP question),
> 
> Hi Ben,
> 
>>
>> On 20/11/2026 05:04, Reinette Chatre wrote:
>>> Hi Everybody,
>>>
>>> I believe that discussions around resctrl's upcoming support for multiple
>>> controls are starting to settle. This RFC aims to capture all the remaining
>>> items in implementation as well as documentation. Please point out to me if
>>> there is anything I missed.
>>>
>>> RFC v3 of this PoC can be found at:
>>> git://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git branch resctrl/controls_rfc_v3
>>>
>>> Please refer to the documentation patch for an overview of the planned interface
>>> changes as well as user space contracts/expectations:
>>>
>>> https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=95ff9ff7430095cb7264946c944c750315db73d9
>>>
>>> Remaining opens:
>>> ---------------
>>> - Ben: I do have a question about the formula used to determine the size of
>>>   a scalar cache control. Please see patch changelog of:
>>>   https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=8695aab0997d5aa60e104374fae9701f51156c18
>>> - MPAM only compile tested.
>>> - The same x86 "SAMPLE" code as RFC v2 to demonstrate emulated controls.
>>> - Add relationships between controls. For example, cannot set "MIN" control
>>>   value to be larger than "MAX. Unclear how to do this in resctrl fs when
>>>   considering that the relationship may span between emulated and backing
>>>   controls. This is potentially something that needs to be managed by architecture
>>>   and thus potentially without a consistent failure to user space.
>>>
>>
>> Looking at: arm,x86,fs/resctrl: Use properties of cache control for CDP configuration
>>
>> In MPAM if CDP is enabled for the cache portion bitmap but disabled for CMAX and CMIN then CMAX and CMIN would need to
>> be hidden from the user and kept at their defaults. As "CDP" is global for all resources for MPAM, it is determined at
>> the CPU requestor rather than the resources, if it is enabled at all it needs to be emulated off for the controls that
>> don't support it. CMAX/CMIN don't "alias", ie. if the cache allocations share 2 PARTIDs there is no way to set their
>> control values so they act as one, so can't emulate CDP as off and so need to be hidden. (Setting 50% and 50% can give
>> limits allocations to near 50% when one PARTID has most of the allocations but is close to 100% is the allocations are
>> split between the PARTIDs.)
>>
>> Hence, from an MPAM point of view if CDP is enabled for a cache using --cdp or --cdpl2 it would be cleanest if it is
>> enabled for all controls on that cache resource.
> 
> This would work for CBQRI.
> 
>> For RISC-V it looks like there might be a similar problem in that cache block allocations always need to take into
>> account access type and so a cache maximum requires CDP to be enabled. Drew, is this the case?
> 
> The CBQRI capacity allocation control register (cc_alloc_ctl) contains
> both the RCID (i.e. CLOSID) and the access type (AT), so it still
> uses the same RCID when CDP is on. When CDP is off, it just writes the
> same block mask for both access types.
> 
> There is no cache maximum like CMAX in CBQRI. But there is a cc_cunits
> which is a limit on the number of capacity units from the capacity
> blocks that are allocated to the RCID and AT pair. In practical terms,
> that is the total number of cache lines that can be used across the
> cache ways allocated to the RCID/AT.

This sounds equivalent to CMAX to me. What's the difference between the two that makes them not equivalent? The CMAX is
a limit on the fraction of the cache that can be used by a PARTID (i.e. CLOSID). As the cache has a fixed size this is
the same as a limit  on the number of cache lines. The cache portion bitmap which specify which portions (i.e. cache
ways in practice) that a PARTID can use is, as I understand it, equivalent to the RIS-C allocation of capacity blocks.
Combining CMAX and the cache portion bitmap gives a limit on the number of cache lines that can be allocated across the
cache ways specified by the bitmap. If there is no bitmap it's as if all the cache ways are specified.

> 
> So I don't think a unit limit would require CDP to be enabled. It would
> just need to follow the block mask, which is why enabling CDP for all> controls of the cache would work for CBQRI.

I don't think the configuration of the unit limit can necessarily follow that of the block mask a limit and a block mask
act differently when combining two controls (RCID/PARTID) into one. This is what I was trying to get at with the concept
of whether a control "aliases" or not that I mention above. On MPAM systems this distinction has caused extra
complication in our support of CDP. If you set separate limits for CODE and DATA then it behaves differently from a
single limit for both. With separate limits unused capacity from one limit can't be used by the other limit. One way to
visualize the difference between separate limits and a single limit is to plot it.

Separate limits:

number of CODE
cache lines
^
|
|
|__________
| Allowed  |
|  region  |
|__________|_______>

   number of DATA
     cache lines

Single limit:

number of CODE
cache lines
^
|
|\ Allowed region in the triangle
| \
|  \
|   \
|____\_____________>

   number of DATA
     cache lines

For a separate limit the shape of the allowed region is a rectangle whilst for a single limit the shape of the allowed
region is a triangle.

Thanks,

Ben


> 
> Thanks,
> Drew

