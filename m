Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260378;
	b=hsqPYwjnDE0yVX/DHBrWBsYg/F54dmd8Fn+GJIqA4Y+H7kDqk8T7dDeFUGncQc6KtF/V
	 1skTXvcT2i1H0NH20lNF7ZHVN8eDTmVFvOl6cJDOnQ86fru4jIIWJi3qpt6V52qCTsJMx
	 iD7lW2JiLblDrhH08RsTh9DTbxL0rWvc+dHycae7MK0FYXAwWXePLg1Sz2wTcM4LS+rHL
	 WGwUPf2+zEBFfvE6FqFdM7qPD3HD6s9ZP5ae1AsHQS7bTqB/7Ft+Mq3ffuJ6nFXsnsz0F
	 SQaMtpgXBL4NyPkGoxLuqhUriKJgw+gxxqgfVAtDdrXySV9Winb3oaWowj4HCViA6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=71BlAqueylrRJ/mOoSMMZC7kX5zXFsMGipnQXnMlgFs=;
	b=l5hUi767/SIWxzYQraV5NBdJeGBHq5/g8Ojoo/IKUp0QDxHw6HCoX7mi5b0wl+cLuq7a
	 QE9Xl9MgPAsP3uVGvWZ0dzkdI5z2yxJm01X7AdC8XLo89A1sk1eqcYKq6iRmnSaZv3imI
	 qi0LSMSmVTu9Dhh6+QscS9NP62gRASg/5O6hUFaXvKR65Mh6MVJxmGLNQ84HIfOknJe+S
	 +XhDYNFbJ1ZAxt9nsIz4baPdrlqweWhPRILKLwQBpIWY+UlfqKjWUybh7QS5yukUvdFrN
	 jEKQ5GEMgORlv9G7u1DjdX3p50cqZ9gNJYhYRa8/1uF8erdtm/fiwHp5GUlJ9RG3yWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WPT99LPU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62337606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62337606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WPT99LPU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6E53143D;
	Mon, 14 Dec 2026 06:59:34 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C1883F628;
	Mon, 14 Dec 2026 06:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797260377; bh=lfRMadzX1mmbj87LMSsQqn2ppBM/VcISJf9MxciZZUk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WPT99LPUfauHREBUrN9SgxnqxMxExEOwHPdj4HYVAhL4fePu/xM9z2lo7qvGsK8Jd
	 GQNCoq8bpdfdA6eBTOdky30KdKt2iY3Akdsv0tzc8NRIo93Bb8A4R4ge/sJUngoGB9
	 s/GK6XNyCF31/ALr19KN/Yb76EfQzm/C2VdOhDiI=
Message-ID: <d539e4b0-bbe0-485c-837f-b05cbbbadc6f@arm.com>
Date: Mon, 14 Dec 2026 14:59:32 +0000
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
To: Reinette Chatre <reinette.chatre@intel.com>,
 Tony Luck <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
 Drew Fustini <fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b44bb19f-6202-43fd-8b22-8df33fba6a1d@arm.com>
 <cb86747a-4a4d-44d8-821f-e365173c867d@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <cb86747a-4a4d-44d8-821f-e365173c867d@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

On 08/12/2026 03:40, Reinette Chatre wrote:
> Hi Ben,
> 
> On 11/30/26 4:37 AM, Ben Horgan wrote:
>> On 20/11/2026 05:04, Reinette Chatre wrote:
> 
> ...
> 
>> Questions for Ben: [Copied from patch]
>> - The scalar size calculation divides by resolution before multiplying by
>>   scale and the control value, so precision is lost when resolution does
>>   not divide the cache size evenly. Is that intended?
>>
>> No, just a mistake.
>>
>> - What does "scale" represent for a cache control?
>>
>> Hmmm, my patch only really works if it's 1 which obviously isn't the most helpful thing.
>>
>> The scalar cache controls that I have been considering are CMAX and CMIN. These are programmed with
>> a proportion of the cache.
>>
>> 'scale' needs to keep a consistent meaning. And the 'size' of the control should be the same as for
>> any other scalar, that is '(ctrl_val * scale)' units.
>>
>> If we have non-proportional unit, e.g. bytes, the architecture should fill in the scale based on the
>> cache size and not leave this up to resctrl. In that way the same helper could be used for the size
>> of all scalars if we can make sure the units are correct. Although, we are now back to the same loss
>> of precision problem.
>>
>> If we have the special proportional unit, RESCTRL_CTRL_UNIT_ALL, then scale can always be 1 and then
>> resctrl can calculate the size based on the resolution and cache size. The loss of precision can be
>> avoided here and looks to be the best option, at least, for the MPAM controls. Here we could use:
>>
>> size = (ctrl * cache_size) / resolution
>>
>> Does that make sense?
> 
> I can address this in two parts:
> 
> - Grow controls_init() (called via resctrl_init() that is called by arch driver 
>   after all controls are initialized) to include a sanity check on cache
>   scalar controls to enforce supported properties of cache scalar control.
> 
>   Without knowing details about an absolute cache scalar control it is difficult
>   to add support for it, so resctrl can just start by constraining support for
>   cache scalar controls to proportional controls.
> 
>   For example:
> 
>   if ((r->rid == RDT_RESOURCE_L2 || r->rid == RDT_RESOURCE_L3) &&
>       ctrl->type == RESCTRL_CTRL_SCALAR &&
>       (ctrl->scalar.unit != RESCTRL_CTRL_UNIT_ALL ||
>        ctrl->scalar.scale != 1 || !ctrl->scalar.resolution)) {
> 	WARN_ONCE(1, "Scalar cache control must be proportional with scale 1\n");
> 	return -EINVAL;
>   }
> 
> - Fix size computation:
> 	resctrl_cache_ctrl_to_size()
> 	{
> 
> 		...
> 		} else if (ctrl->type == RESCTRL_CTRL_SCALAR) {
> 			/* Proportional control: ctrl_val parts of the cache out of resolution. */
> 			size = mult_frac(ci->size, ctrl_val, ctrl->scalar.resolution);
> 		}
> 		...
> 	}
> 
> Would this work for MPAM?

Yes, that seems sensible. For MPAM, CMAX and CMIN are the scalar cache controls and they both fit this.

Thanks,

Ben

> 
>>
>>
>>> - MPAM only compile tested.
>>> - The same x86 "SAMPLE" code as RFC v2 to demonstrate emulated controls.
>>> - Add relationships between controls. For example, cannot set "MIN" control
>>>   value to be larger than "MAX. Unclear how to do this in resctrl fs when
>>>   considering that the relationship may span between emulated and backing
>>>   controls. This is potentially something that needs to be managed by architecture
>>>   and thus potentially without a consistent failure to user space.
>>
>> The MPAM hardware configuration is still well-defined if MIN is greater than MAX. However, if MIN is
>> greater than MAX then only the MIN is relevant and so we don't gain any extra configurations. Hence,
>> from an MPAM point of view, the controls relationships aren't necessary but if they are there they
>> don't cause a problem.
>>
> Thank you very much for this insight.
> > Reinette
> 

