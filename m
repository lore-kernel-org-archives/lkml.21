Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279908;
	b=PICLfM0FIfD/vy+qOsxBIzn8IZOtQVRxz/q1FHhO1sXzBCZv+dnPWF4P77MUuOqQ9OhN
	 pjSQTRt998Tr3I5J9LlfYOS6EJ762MUhZCZVVyMZkypGm+CzHktP3psSnRDppho87/gbE
	 nYzlRKP6m7VnPQiFJd4yevNuy5PZ4oVtljc7BRDymFJ4N7MiSx/Ke+b1LJcpsW2BpSUE1
	 t5hZgJhyoa0xZHeNpjaIUDPmGQplL4eteJP/+/hby5NOVv/UV72ZZzTn9XYCsslb+JqpV
	 yEtXePnZHR9tIPU77xqhcQSJK9NHkzyWtGHFDJzWS8MkUfogCE4opkhEq4nM0wrGcAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279908;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sux1I/CNoSFM4KiT6y0S6G/MI3soZ/GT4/AAulry8Mc=;
	b=NBh6dR7UBbhQv4IvvsxdkymUwxMOajdhHFsXF2UdviQ71Cicc5NQ9no2p++PMDRqsfAd
	 1/7Cgj8sKjnHDOiOLE0h3zKrkfeSrdcMM5bAYZl28LNT2u1xVVoNBdkpXON2nHiARPcn9
	 0fQf0pULbxYQ/FtJmhmbN9SJZBZ1LQeyJwccv/trxGbUfqFYzej3X+o02L76BHpHXXDLc
	 Eavt7DQaATtT6Ev7C7knEx4U66zJXrObmYdvWR9GReqRENdn6W0W2jcTG9rgf1HD67q6O
	 mvQ5BSwuztHgcQ3YwkE7lEFLdaUrUiCAPstieI5usItXYXWuRrQh6bNWngdMdJ9uU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bVxuEeSh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F4B1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bVxuEeSh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 861C21476;
	Mon, 14 Dec 2026 12:25:03 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0108E3F628;
	Mon, 14 Dec 2026 12:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797279906; bh=2bs+8Ld4DXdityG68mJ3lVZ1BSW5XxAZ+EUJamy/jz8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bVxuEeShLxzvDfQWTr3SW5/BJpsw/De/3uVEKGtrpaGO3Ljg1IuQPIb4i3OlHf89m
	 8NIF36UPDEmEEVFw634/1md6cvZ2+j1IP2zbPYXWsdADLSDhHHsfEwbsID+QEc2g/i
	 Vmrq02QlVxtwx3mLbQgOP59Qj4Q27kvBOazwQwxI=
Message-ID: <61aa06fc-3118-419d-9f8e-4acec0e31e9a@arm.com>
Date: Mon, 14 Dec 2026 20:25:01 +0000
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
 <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
 <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
 <334735e8-6023-4115-8f31-f9965485c378@arm.com>
 <7ea32acd-7610-4f55-8be8-eface9fa7028@intel.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <7ea32acd-7610-4f55-8be8-eface9fa7028@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Reinette,

On 14/12/2026 17:38, Reinette Chatre wrote:
> Hi Ben,
> 
> On 12/14/26 6:36 AM, Ben Horgan wrote:
>> On 09/12/2026 16:34, Reinette Chatre wrote:
>>> On 12/9/26 2:24 AM, Ben Horgan wrote:
>>>> On 08/12/2026 21:34, Reinette Chatre wrote:
>>>>> On 12/8/26 11:17 AM, Ben Horgan wrote:
>>>>>> On 08/12/2026 17:45, Reinette Chatre wrote:
>>>>>>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>>>>>>> On 22/10/2026 07:23, Ping Li wrote:
>>>>>>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>>>>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>>>>>>> -EIO.
>>>>>>>>>
>>>>>>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>>>>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>>>>>>
>>>>>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>>>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>>>>>>
>>>>>>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>>>>>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>>>>>>> success on monitor read.
>>>>>>>
>>>>>>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>>>>>>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>>>>>>> that indicates something that can recover. 
>>>>>>
>>>>>> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
>>>>>> context. This should never happen in the existing code but the error is returned to be defensive against the callers
>>>>>> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
>>>>>> which would likely fail the check.
>>>>>>
>>>>>> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
>>>>>> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
>>>>>
>>>>> If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
>>>>> but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
>>>>> monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
>>>>> calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
>>>>> mpam_mon_sel_lock() fails.
>>>>
>>>> A human hallucination I'm afraid. The ACQUIRE() is only used in mpam_save_mbwu_state() and mpam_ris_hw_probe_csu_nrdy()
>>>> which don't return to resctrl.
>>>
>>> Only until a series of MPAM consistency changes that switch mpam_mon_sel_lock() within
>>> __ris_msmon_read() to the ACQUIRE(). This patch indeed prevents the resctrl filesystem
>>> impact side effect that such MPAM change may trip over.
>>>
>>> ...
>>>
>>>>>> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
>>>>>> letting unknown error codes just return 'Error'?
>>>>>>
>>>>> I am not aware of a specific reason, I suspect the handling is just focused on what
>>>>> x86 was known to support at the time this was implemented.
>>>>>
>>>>> Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
>>>>> choice of error code matter less though. The text displayed to user space is the only indication
>>>>> of error encountered by the architecture while the syscall returns the resctrl filesystem error.
>>>>> The architecture should thus ideally continue to pick an error code that maps to documented 
>>>>> meaning that fits best, more can surely be added.
>>>>
>>>> Understood.
>>>>
>>>> One other thing is I noticed about errors is that the mon_event_count() discards errors when reading monitor for a
>>>> control group which is fine if it's for new counters that are effectively zero, as per the comment. However, if an MPAM
>>>> error interrupt or MPAM-Fb transport failure happens during mon_event_count() then the counters returning an error are
>>>> unlikely to be effectively zero and the value shown to the user may be lower than the previous value.
>>>
>>> Stepping back just to ensure we are talking about the same thing ...
>>>
>>> mon_event_count() returns the event count of one domain belonging to a resource group.
>>> For a MON group mon_event_count() returns the current value of the event for all tasks
>>> in the MON group. For a CTRL_MON group mon_event_count() returns the sum of the event
>>> values for all tasks in the CTRL_MON group _and_ all tasks of all MON groups associated
>>> with the CTRL_MON group.
>>>
>>> When reading the event of a CTRL_MON group without any MON group then only the CTRL_MON's
>>> event is read and no error is discarded.
>>>
>>> When reading the event of a CTRL_MON group with MON group(s) then resctrl returns
>>> success if _any_ of the groups return data. In such scenario only the successful reads
>>> contribute to the cumulative count though. Are you seeing different behavior?
>>>
>>> I do not believe resctrl uses a count when resctrl_arch_rmid_read() returns an error.
>>> To handle errors resctrl uses the pattern found in __mon_event_count() and 
>>> __l3_mon_event_count():
>>>
>>> 	rr->err = resctrl_arch_rmid_read(rr->r, rr->hdr, closid, rmid
>>> 					 rr->evt->evtid, rr->evt->arch_priv,
>>> 					 &tval, rr->arch_mon_ctx);
>>> 	if (rr->err)
>>> 		return rr->err;
>>>
>>> 	rr->val += tval;
>>> 	
>>> Above should result in cumulative counts only using the results from successful reads.
>>
>> This is all correct.
>>
>> Let me try and rephrase and expand.
>>
>> If resctrl_arch_rmid_read() fails then the user won't know and may be shown a misleading value.
>> Consider a CTRL_MON group with one child MON group. If the the CTRL_MON and the MON group have roughly the same
>> occupancy then reading llc_occupancy for the CTRL_MON group will succeed but show a value about half that of what is
>> expected with no indication that it is inaccurate. I would contend that in this case it would be better to return
>> "Error" to the user rather than a wrong value. For memory bandwidth counters the values could be seen to go backwards.
>>
>> If there are cases where the architecture code returns an error on reading counters but the counters are know to be new
>> enough that they could be treated as 0 then the architecture code could be changed to just return 0. (I thought this was
>> what was going on with RMID_VAL_UNAVAIL but I'm not that sure.)
>>
>> Essentially, my query is why does mon_event_count() discard errors when any read succeeds and should this be changed?
> 
> mon_event_count() used to return error when any read fails but that was changed in
> 
> 	064855a69003 ("x86/resctrl: Fix default monitoring groups reporting")
> 
> Now that I understand AMD's counters a bit better I think there are a
> couple of things going on that the changelog of that fix does not capture.
> 
> As written the changelog presents the issue as resctrl behavior without mentioning
> how AMD's counter management is involved. I cannot recall if the issue with AMD
> counter management, and the subsequent fix with ABMC, was public at that time.
> This is important since the issue described in the changelog is not actually possible
> with resctrl behavior since resctrl always reads the counters when a new monitor group
> is created so if a counter always returns "Unavailable" on first read then that should
> be invisible to user space.
> 
> The actual issue is now clear to me after the discussions ([1]) around
> 	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")
> 
> The actual problem is that AMD's counters can often return "Unavailable", unrelated to the
> first monitor group creation. 
> 
> I speculate that for AMD returning success when any counter read returns "Unavailable"
> is "ok" since it reflects that the RMID has not been counted. This is not completely accurate
> though since it may have been counted for some time, but those counts are lost anyway
> by the time the event returns "Unavailable".
> 
> Whether we can change this back to resctrl returning an error when any read fails is
> not clear to me. The original bug report behind 064855a69003 shows how the issue is
> encountered with the default behavior of the pqos utility:
> 
> 	https://bugzilla.kernel.org/show_bug.cgi?id=213311
> 
> This same default pqos behavior is what is behind 7782a6a8dfc0. pqos has issues with supporting
> events returning text values. I assume this is because pqos initially targeted Intel hardware
> where this is not possible. pqos team is aware of at least the issues described in
> 7782a6a8dfc0.
> 
> How resctrl should return errors to appease pqos is contentious ([1]). Please see the
> changelog of 
> 	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")
> for some details about what needs to be considered. You can also consider the pqos
> bug 
> 
> 	https://github.com/intel/intel-cmt-cat/issues/311
> 
> created in support of 7782a6a8dfc0.

Thanks for the explanation and references. So, essentially AMD are trading counter accuracy and reliability for looking
like they've got more counters. I guess that's their pejorative. Would it be worth restricting the "fix" of ignoring
errors to just those cases where we are playing fast and lose with counters? This would allow other errors such as time
out errors to be propagated to the user. (Reporting retry-able time out errors to the user may be useful for a slow
MPAM-Fb implementation - I hope not though. At the moment we don't even need to retry within the driver so we are quite
a way away from that.) Could the "your counter has been repurposed" errors be reported by the architecture with a
special error code, e.g. -ENODATA and then only that error needs to ignored. It seems the AMD arch code should be able
to keep track to know when a counter has been reconfigured.

Thanks,

Ben

> 
> Reinette
> 
> [1] https://lore.kernel.org/all/8cb66e18e32e4087a9712c1e68ee6da614efe244.1784322818.git.babu.moger@amd.com/

