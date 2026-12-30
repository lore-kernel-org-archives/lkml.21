Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655656;
	b=bCFnvD0kPwZomBifqc/YYkMwsV5m7lJVoUIM0Ufb4t35rc53eFJk/0y8/Cteyp7EYrvt
	 c9ofgSYbKHcfb+iElU6gSLq8G0hdtnCAgzoJ2VB0J3xqTIMP+7giWGCy7oVQpUmdltfvR
	 VhYy0+HPmmI0y8gKXyCi1/XPMXY4gKPSkgrfc6Sp3GKcZ+iHcNKb1qd2LvQqJjYrxf4SF
	 Ocencc5Gu7P3O2X/IcvWMl9y7baAA7BSV/gA6aUAkbxojrgeJMKDwBRpKMd8G5cm/kK3U
	 l4Z4gCVbG/Xcnxj2qBHxt1cvie9jADjIAObMpHJiE7XaLSHyL329lQeu22ib57vfZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8KaJJsyXAZ8tWKICwLjYeBBogVJ0onWvzwkSmjE9Bz4=;
	b=WFh6Nx4PUcphm+tkbinlUhpk0AfrtY2mwFQM+s9XsY/P3tPzh2FBP5Hfu7w2nxFwmGek
	 T0a/Tql9apfIA0ZOmKuyCSZks+jBVF2kUCLHSj8Gjx4B9VyOJFuGQ4nNCA3nHIh++UMbr
	 dtrMck+GnfNvKgjXTbLZH8d4C5p754J8irWiUembWhpYcTLi7tDEIqM1xdB0A90AQawC4
	 tqWytVn3vkzhg0v9P4UY5sg94RDRbF20JqDKadbjA/fiJUo4ub3JpcppAEcVM634JrwA8
	 PwwDYBI0mTvjNaFqAmBkS18EDWKUe8EDb2GBb5YJeVHA33nMJoOlds4FOoMbEnfemAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0cprzH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669E0606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0cprzH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C191F00935;
	Wed, 30 Dec 2026 18:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655656;
	bh=8KaJJsyXAZ8tWKICwLjYeBBogVJ0onWvzwkSmjE9Bz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I0cprzH7mdx3OS4tt95H0W9hYEFOq8UhzTaHEEfIkP+xRPp8qnQ9WCfxIAyjsi5l0
	 ogXQi419RXHM5iAjT2b0X+PhR/IOoSenZ9tm05JSIOUjkYQLsupoBMyicyA+N7f/LC
	 UOqkFwDcJ6Q8qMoUNqk1eaP0HivauhW1qtXn9CnU9wpwMVoj6iVg9puBbJifruDh09
	 +HBCLHAMxscfFf4EC+X9YcVwDxw1wsTmvFAWL+h4SJy4OmDfC6PFP1MYgjyWlPJsFw
	 zwZQlaBtk3ARVD1zPJWlNS3TO6ZD8Ki1HmnszFpIKaQSbNYHOy+k/5179ENcZSWLbG
	 ygiZflgKUAlWA==
Date: Wed, 30 Dec 2026 10:34:14 -0800
From: Drew Fustini <fustini@kernel.org>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Tony Luck <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
	Dave Martin <Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>,
	Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
	Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@linutronix.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Peter Newman <peternewman@google.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <azVOppKoCrNj6yNG@thelio>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <12f23d2a-ef3e-40e5-aa72-6056fd3b62d9@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <12f23d2a-ef3e-40e5-aa72-6056fd3b62d9@arm.com>

On Tue, Dec 29, 2026 at 05:34:43PM +0000, Ben Horgan wrote:
> Hi Reinette, Drew (for RISC-V CDP question),

Hi Ben,

> 
> On 20/11/2026 05:04, Reinette Chatre wrote:
> > Hi Everybody,
> > 
> > I believe that discussions around resctrl's upcoming support for multiple
> > controls are starting to settle. This RFC aims to capture all the remaining
> > items in implementation as well as documentation. Please point out to me if
> > there is anything I missed.
> > 
> > RFC v3 of this PoC can be found at:
> > git://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git branch resctrl/controls_rfc_v3
> > 
> > Please refer to the documentation patch for an overview of the planned interface
> > changes as well as user space contracts/expectations:
> > 
> > https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=95ff9ff7430095cb7264946c944c750315db73d9
> > 
> > Remaining opens:
> > ---------------
> > - Ben: I do have a question about the formula used to determine the size of
> >   a scalar cache control. Please see patch changelog of:
> >   https://git.kernel.org/pub/scm/linux/kernel/git/reinette/linux.git/commit/?h=resctrl/controls_rfc_v3&id=8695aab0997d5aa60e104374fae9701f51156c18
> > - MPAM only compile tested.
> > - The same x86 "SAMPLE" code as RFC v2 to demonstrate emulated controls.
> > - Add relationships between controls. For example, cannot set "MIN" control
> >   value to be larger than "MAX. Unclear how to do this in resctrl fs when
> >   considering that the relationship may span between emulated and backing
> >   controls. This is potentially something that needs to be managed by architecture
> >   and thus potentially without a consistent failure to user space.
> > 
> 
> Looking at: arm,x86,fs/resctrl: Use properties of cache control for CDP configuration
> 
> In MPAM if CDP is enabled for the cache portion bitmap but disabled for CMAX and CMIN then CMAX and CMIN would need to
> be hidden from the user and kept at their defaults. As "CDP" is global for all resources for MPAM, it is determined at
> the CPU requestor rather than the resources, if it is enabled at all it needs to be emulated off for the controls that
> don't support it. CMAX/CMIN don't "alias", ie. if the cache allocations share 2 PARTIDs there is no way to set their
> control values so they act as one, so can't emulate CDP as off and so need to be hidden. (Setting 50% and 50% can give
> limits allocations to near 50% when one PARTID has most of the allocations but is close to 100% is the allocations are
> split between the PARTIDs.)
> 
> Hence, from an MPAM point of view if CDP is enabled for a cache using --cdp or --cdpl2 it would be cleanest if it is
> enabled for all controls on that cache resource.

This would work for CBQRI.

> For RISC-V it looks like there might be a similar problem in that cache block allocations always need to take into
> account access type and so a cache maximum requires CDP to be enabled. Drew, is this the case?

The CBQRI capacity allocation control register (cc_alloc_ctl) contains
both the RCID (i.e. CLOSID) and the access type (AT), so it still
uses the same RCID when CDP is on. When CDP is off, it just writes the
same block mask for both access types.

There is no cache maximum like CMAX in CBQRI. But there is a cc_cunits
which is a limit on the number of capacity units from the capacity
blocks that are allocated to the RCID and AT pair. In practical terms,
that is the total number of cache lines that can be used across the
cache ways allocated to the RCID/AT.

So I don't think a unit limit would require CDP to be enabled. It would
just need to follow the block mask, which is why enabling CDP for all
controls of the cache would work for CBQRI.

Thanks,
Drew
