Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565702;
	b=MXElhpqPldZ+9Y0ZR6EOlzkNq9BxV09y/aW50qklHPc3v75k7wjeV6CZvkhrWZnRTVVo
	 WCpviepTnBvPbV5hpw99a7NH1hEIjTegtbrR9UoWmG9YxajjPlEVpsY7YbWg0ShBzLiQ2
	 52I+woQjQ09AkrxJ21UX2X4vokAq/FUvONxXLIibjPW/56YEIf1EuvxaXCWcg5iLDK3pj
	 xYtVVTLGT9kQovqrvIIelvfHySWpCbqEmIKgUu7PGjTQemzQUyXGGS+x06eYlJRTJSZsV
	 zbx1ynSu/n3US297ccWT9D1OR/1p+sczYtqrGKbgTJ3/GOlGi1N/AmpxbFXfBcOX5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1Uy83FUI4OfBSnzfR/KqFFPFjLx3wV3cATfm/YxGImE=;
	b=R4Ikh5GqpsvG+rSnxXT+R4whosqq+4zZaGZgOl3X1LkI8QeHqRoxWvZhoS3ve8k/8uCq
	 X1gmDQG5kv43K6LaYIq73L6g6vl5O6iupSjVSwflJa4nuYCnld1FysOOvukAb5ZS+14wW
	 KEL7GJEaPNVeNRBYHfRdHZka7ndHt8Ilrhcv2alOy0871AbTeR/CAUNoev6Ctq9ceDwCP
	 HV1+jUfrpoN26qa78ZLhbtItgZxiBOgnjdPitMLVv9qakDeqtWBfWKlHz07k08Vdk7jKw
	 Z2OQ/LDOuU2f5ZnrGmuk43dJojI9SZMSljUkG4xKoS1rvTvNNlU7fapZjlcp9etcMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N4gH12QK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3533B606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3533B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N4gH12QK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DC878143D;
	Tue, 29 Dec 2026 09:34:51 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.82.152])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A06C93F673;
	Tue, 29 Dec 2026 09:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798565694; bh=h3oMriulxMYqFi7wWh1MCEva81zPbU2BEiPHAA7BnO0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N4gH12QK0qKnDa+qI1OIi/Mfe+9Eu3/zolo164LoRRk8UlPP18tmy4/e6HPNspTdX
	 oZCGpuYluDv1UpXiBxKJMTH4mvhwvQxTTAyT1G0I3DA6LWngbwNlv8yjw9HgytUNQ4
	 rppWMkQLf7TNlbJzDKSEpClG3D04nMhDZPa3mvLs=
Message-ID: <12f23d2a-ef3e-40e5-aa72-6056fd3b62d9@arm.com>
Date: Tue, 29 Dec 2026 17:34:43 +0000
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
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette, Drew (for RISC-V CDP question),

On 20/11/2026 05:04, Reinette Chatre wrote:
> Hi Everybody,
> 
> I believe that discussions around resctrl's upcoming support for multiple
> controls are starting to settle. This RFC aims to capture all the remaining
> items in implementation as well as documentation. Please point out to me if
> there is anything I missed.
> 
> RFC v3 of this PoC can be found at:
> git://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git branch resctrl/controls_rfc_v3
> 
> Please refer to the documentation patch for an overview of the planned interface
> changes as well as user space contracts/expectations:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=95ff9ff7430095cb7264946c944c750315db73d9
> 
> Remaining opens:
> ---------------
> - Ben: I do have a question about the formula used to determine the size of
>   a scalar cache control. Please see patch changelog of:
>   https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=8695aab0997d5aa60e104374fae9701f51156c18
> - MPAM only compile tested.
> - The same x86 "SAMPLE" code as RFC v2 to demonstrate emulated controls.
> - Add relationships between controls. For example, cannot set "MIN" control
>   value to be larger than "MAX. Unclear how to do this in resctrl fs when
>   considering that the relationship may span between emulated and backing
>   controls. This is potentially something that needs to be managed by architecture
>   and thus potentially without a consistent failure to user space.
> 

Looking at: arm,x86,fs/resctrl: Use properties of cache control for CDP configuration

In MPAM if CDP is enabled for the cache portion bitmap but disabled for CMAX and CMIN then CMAX and CMIN would need to
be hidden from the user and kept at their defaults. As "CDP" is global for all resources for MPAM, it is determined at
the CPU requestor rather than the resources, if it is enabled at all it needs to be emulated off for the controls that
don't support it. CMAX/CMIN don't "alias", ie. if the cache allocations share 2 PARTIDs there is no way to set their
control values so they act as one, so can't emulate CDP as off and so need to be hidden. (Setting 50% and 50% can give
limits allocations to near 50% when one PARTID has most of the allocations but is close to 100% is the allocations are
split between the PARTIDs.)

Hence, from an MPAM point of view if CDP is enabled for a cache using --cdp or --cdpl2 it would be cleanest if it is
enabled for all controls on that cache resource.

For RISC-V it looks like there might be a similar problem in that cache block allocations always need to take into
account access type and so a cache maximum requires CDP to be enabled. Drew, is this the case?

For x86, would enabling CDP for all of a cache's controls cause problems?

Extra mount options, e.g. --cdp-cmin --cdp-cmax --cdpl2-cmin --cdpl2-cmax looks to be the other option. I'm just
wondering if that adds unnecessary complexity or if the flexibility is needed.

Switching topic to address a question from Reinette:

"Question for MPAM: It looks like hardware configuration can fail. How
to best deal with this when the failure could occur in any of the
controls?"

If configuration of MPAM controls are failing then MPAM will already be in a terminal state and be in the process of
being disabled. After which linux can no longer use MPAM. This can be caused by either an MPAM error interrupt (always a
programming error) or an MPAM-Fb transport failure.

Thanks,

Ben

