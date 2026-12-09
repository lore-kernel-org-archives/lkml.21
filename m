Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811872;
	b=ZXWCbdWNQ4Kq6hQUyCoHgKqgbqzA2MF16CZN816sy8NBaLRc6WLQ5Z6usMI1Mg27fYVV
	 6ObeGynkKwsz6wH//8ali5WaGxaThBuBBjmjwZ5aakp7trPmp3sDhAXn4lf4D1B/FIfXH
	 GWuoucs+i/q8WTAq+hJuhSUDhffrZmJWLKHztOgC3kNHRFVRPCCmbXzFJccrcxxaunzIz
	 5S/zustvYIObYLWY1yMC0Il8lDxo1SD5TS13eFJJd/MWeXmqaibkebddDIhlneCyjl9hz
	 1hgsjzyJeRTIvbNweyxoEwmRcI6fw//wqAKspdRS1KVxSwN+O90y3gIccsSb/xfUG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811872;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3ajpO3fkZpaTwxti0yLoEMo2Sh1hLYFkEHl3MyoOE9Y=;
	b=UnJFE04shSXs35IdgPe46N2tlHQZeMLaM9trQRqRePRJjXgIdC5vHPl0AE//ZXessllg
	 AkhUgPpHCXTNHlfoFIq5coI4O9R0myO+yNSOM35PBsO8Bxh24208xTmCpRqN5iRm2NbvK
	 /+1tXBuftptBJ4d0+/cQywi+numw5zR0SsjLMJYt8/KBI1WLeeFA/dQwEknUmPmP0Y6xw
	 XRFJFQ2YDABtFrBktq7bMMcZxV1396qnDdb6n2JUrVP+3YZ/UglZzy/ZHkaa/uNQ/TIvE
	 fFKjm4kQMsq1q1So6mTXhYPbCBvirE0s63rOaeh0/GMFN76GY/FyvSc0gQcXMGVNeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dV8gbtoL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8C31606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C31606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dV8gbtoL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 78F2A1476;
	Wed,  9 Dec 2026 02:24:28 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.61])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 980293F871;
	Wed,  9 Dec 2026 02:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796811871; bh=8eiLrfezHRx9ol3RrgraTQUvRPlFsxv7PPfnV/HNAbI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dV8gbtoLQ53d4NuTnXYIWBDqZvRIxa8H9AsSVJ+qTBA1GDx5UYeEPTjR6FGluJQ9C
	 nUFfM2j+Xpq3ilI5dnhirtfdjk9hyh2kbNl3sfCcVtoFePmhhvzfT0xCboQnxUKeUV
	 xi2rPMN+hK+xcw+9S6l4d3NkjUcbWaw78Yx3Fi7U=
Message-ID: <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
Date: Wed, 9 Dec 2026 10:24:19 +0000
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
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Reinette Chatre <reinette.chatre@intel.com>,
 Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
 <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

On 08/12/2026 21:34, Reinette Chatre wrote:
> Hi Ben,
> 
> On 12/8/26 11:17 AM, Ben Horgan wrote:
>> Hi Reinette,
>>
>> Thanks for taking a look. Apologies for adding the extra resctrl context so late.
> 
> No problem. 
> 
>>
>> On 08/12/2026 17:45, Reinette Chatre wrote:
>>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>>> On 22/10/2026 07:23, Ping Li wrote:
>>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>>> -EIO.
>>>>>
>>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>>
>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>>
>>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>>> success on monitor read.
>>>
>>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>>> that indicates something that can recover. 
>>
>> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
>> context. This should never happen in the existing code but the error is returned to be defensive against the callers
>> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
>> which would likely fail the check.
>>
>> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
>> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
> 
> If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
> but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
> monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
> calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
> mpam_mon_sel_lock() fails.

A human hallucination I'm afraid. The ACQUIRE() is only used in mpam_save_mbwu_state() and mpam_ris_hw_probe_csu_nrdy()
which don't return to resctrl.

> 
> This patch looks like an MPAM internal consistency change where the error code is not
> externally visible. Without the resctrl justification this looks fine to me. Considering
> this, a Fixes tag may not be needed.

Thanks, it seems that the only errors with this patch are my additions to the commit message: the part about resctrl and
the fixes tag.

> 
> Even so, while trying to understand this I looked closer at the monitor read
> implementation and it does look as though mpam_msmon_read() may return -EBUSY 
> to resctrl_arch_rmid_read() when the counter is NRDY(?) after the nrdy_usec wait
> and retry.

In a perfect world this wouldn't happen. The nrdy_usec is architected to be the maximum time needed to wait to get a
value from the counter. However, NRDY is tricky to get right in hardware so we should handling it anyway.

 This scenario will indeed result in resctrl treating it as success, but
> this is not the scenario addressed by this patch.
> 
>>
>> What do you think? If you want to go with -EIO but if you want to go with another error code or think this needs more
>> discussion then I'll ask Will to drop this patch for the moment.
>>
>>
>> If EBUSY indeed implies a recoverable, as in
>>> "try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
>>> could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".
>>
>> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
>> letting unknown error codes just return 'Error'?
>>
> I am not aware of a specific reason, I suspect the handling is just focused on what
> x86 was known to support at the time this was implemented.
> 
> Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
> choice of error code matter less though. The text displayed to user space is the only indication
> of error encountered by the architecture while the syscall returns the resctrl filesystem error.
> The architecture should thus ideally continue to pick an error code that maps to documented 
> meaning that fits best, more can surely be added.

Understood.

One other thing is I noticed about errors is that the mon_event_count() discards errors when reading monitor for a
control group which is fine if it's for new counters that are effectively zero, as per the comment. However, if an MPAM
error interrupt or MPAM-Fb transport failure happens during mon_event_count() then the counters returning an error are
unlikely to be effectively zero and the value shown to the user may be lower than the previous value.

For x86 could resctrl_arch_rmid_read() return success and set val to 0 if it knows the counter is new and effectively
zero. This looks to be assumed when RMID_VAL_UNAVAIL is seen in __rmid_read_phys(). At that point mon_event_count()
could stop ignoring errors.
> 
> btw ... could IS_ERR_OR_NULL() help to simplify this change?

Good point.

Thanks,

Ben

> 
> Reinette
> 

