Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742651;
	b=pVF5WdxbbYY8XcnFY2oMOZ9tA8TjLoW7B+Eg/Xt4BH1FEVMBd5seKwN08Xh2CHHcXMtW
	 26N+sHxPaVeil3yXxihhkYhzOTZ7LTTxrZmj6Y0tWypBdIfzaQdoh2z9H6bIu3PYuFgFH
	 5rN+Bwpn9MDBbhqYS56nTCCkIa6qs7Wgl0O6/78Ux8Xlo67wqwTQd0Hj/ZrVZVeoj5jyd
	 812NuXDQ/39CdiyRV5r1kWZS8JI2qzQn16quYuBvvyiPH7+Z/A13SbxTp9LhaYenRRBDb
	 jY8pJDa7a89qwEIfk9MQHfKJH9qF6ZZs+4HEcYEWa78wplz3uFoJNWn/jz16Ls+tjMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742651;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x9mRJUujqDZF++gSnEgnr1t+1B8jvLbcH6iWJd5VSyg=;
	b=zma0BTtIwiF0amTyzXcJlnzRGt40MHvU/6wJOyGXQj2gtotk+BZ72Wxy2uW/8BMzxSE3
	 grcC1PgR0tpoqmYZlf2CW0m0z1ZNmTTqxupmvmzb24QJi4JfVB+rdbpjudinTMsaGXFEB
	 1rPe3CA4+FMNXFLIprPXnvXbkJpS+0VdMYMAi30fZXAxwtzjoqT3CZnvxG4pzfVH2T5Cf
	 wbbj3BQRhUmFr7dJ2VKLbXfwSJE9dS7k3T5pqHq9SLkEqevkYHQOWe4hcL/gHOq31Z1sB
	 vk9yoIB53Oj9rj7DmxCabZtxVGhjs0mxM2c+E+qmkmgvzbM54Fvl0e1FEcqeaqa7Bjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r+cLjuxx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E31A9606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r+cLjuxx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2D4611476;
	Tue,  8 Dec 2026 07:10:47 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 882503F632;
	Tue,  8 Dec 2026 07:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796742649; bh=2AWQ8HF1dz0OBj8+YtJDyu0sVpZP0l7JXK5ggb/5jHo=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=r+cLjuxxdV13RGWJ40fVZo2THxjtUrlt1nW+i0x439xu7oerOBNRvHrZ8BnCkebaD
	 ui4tBKZYTp8ZIa42Jhs7FQoHhygh1QJ5eVCK4V23gNoyPBVK/hDNkNnNb0em0gbfu/
	 CEDDd43dPwZQu38LyTfyU80hBOZdLYmBm7jvFD4E=
Message-ID: <63cd4247-e87e-447d-bcb1-6f82c1c1a65f@arm.com>
Date: Tue, 8 Dec 2026 15:10:47 +0000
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
Subject: Re: [PATCH v4] arm_mpam: resctrl: Use the domain's counter ID
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 will@kernel.org, tan.shaopeng@jp.fujitsu.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124074552.1701376-1-ruanjinjie@huawei.com>
 <69a5e5d5-359a-48e3-8473-22741f7ec42b@arm.com>
 <86e8de33-5699-4cfb-860b-0377fd52f390@huawei.com>
 <9077d012-1b3e-49ba-8064-d27b0a5a3ae0@arm.com>
 <c338a22f-01ad-4acf-be63-f728f0825879@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <c338a22f-01ad-4acf-be63-f728f0825879@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jinjie,

On 07/12/2026 03:01, Jinjie Ruan wrote:
> 
> 
> 在 2026/12/5 0:11, Ben Horgan 写道:
>> Hi Jinjie,
>>
>> On 04/12/2026 06:53, Jinjie Ruan wrote:
>>>
>>>
>>> 在 2026/12/3 17:26, Ben Horgan 写道:
>>>> Hi Jinjie,
>>>
>>> Hi Ben,
> 
> Hi Jinjie
> 
>>>
>>>>
>>>> On 24/11/2026 07:45, Jinjie Ruan wrote:
>>>>> resctrl assigns MBM counters per domain: mbm_L3_assignments takes a
>>>>> domain ID, a group can have a counter in one domain and none in
>>>>> another, and resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
>>>>> are given the counter to use.
>>>>>
>>>>> The driver ignores that counter and looks the monitor up in
>>>>> mbwu_idx_to_mon[], indexed by CLOSID and RMID.
>>>>> resctrl_arch_config_cntr() fills that array without looking at the
>>>>> domain, so each group has one monitor for the whole resource.
>>>>> Whichever assignment is written last selects the monitor the group
>>>>> reads in every domain.
>>>>>
>>>>> For example, with the counter ID each group uses for mbm_total_bytes
>>>>> on each domain and "_" for none:
>>>>>
>>>>>                                 domain 0         domain 1
>>>>>   mount, mkdir g1               default=0 g1=1   default=0 g1=1
>>>>>   unassign both on domain 1     default=0 g1=1   default=_ g1=_
>>>>>   assign g1 on domain 1         default=0 g1=1   default=_ g1=0
>>>>>
>>>>> g1 is assigned the lowest free counter on domain 1, counter 0. That
>>>>> assignment is the last one written for g1, so it selects the monitor
>>>>> g1 reads in every domain. On domain 0, g1 uses counter 1, but reads
>>>>> the monitor of counter 0:
>>>>>
>>>>>                       counter whose monitor is read on domain 0
>>>>>                       default      g1
>>>>>   expected            0            1
>>>>>   actual              0            0
>>>>
>>>> I'd like to assess how serious a problem this is. Have you seen this on real hardware? The only system that I have
>>>> access to with exposed bandwidth counters and multiple domains only has a single counter on each domain and so rather
>>>> than seeing incorrect counts I see a counter being unexpectedly Unassigned.
>>>
>>> Yes, and I reproduced exactly that on hardware.
>>>
>>> The driver keeps one monitor per group for the whole resource, so the
>>> last mbm_L3_assignments write for a group selects the monitor that group
>>> reads in every domain.  What that costs depends on how many counters
>>> there are.
>>>
>>> ## Plenty of counters
>>>
>>> I have 256 per domain, with the counter each group uses for mbm_total_bytes
>>> on each domain and "_" for none:
>>>
>>>                                 domain 0         domain 1
>>>   mount, mkdir g1               default=0 g1=1   default=0 g1=1
>>>   unassign both on domain 1     default=0 g1=1   default=_ g1=_
>>>   assign g1 on domain 1         default=0 g1=1   default=_ g1=0
>>>
>>> g1 gets counter 0 on domain 1, and that assignment is the last one
>>> written for g1, so it selects the monitor g1 reads everywhere.  On
>>> domain 0 g1 owns counter 1, but reads the monitor of counter 0:
>>>
>>>                       counter whose monitor is read on domain 0
>>>                       default      g1
>>>   expected            0            1
>>>   actual              0            0
>>>
>>> kprobe on mpam_msmon_read shows it: both groups end up on the same
>>> monitor instance, and only the domain written last reads the right
>>> counter.
>>>
>>> The numbers are still correct, even though two groups now share a
>>> monitor instance.  The read path puts the reader's own CLOSID into the
>>> filter before it touches the counter:
>>>
>>>   resctrl_arch_cntr_read(..., closid, rmid, cntr_id, ...)
>>>     __read_mon(...):
>>>         cfg = (struct mon_cfg) { .mon = mon_idx,      /* possibly wrong */
>>>                                  .match_pmg = true,
>>>                                  .partid = closid,    /* the reader */
>>>                                  .pmg = rmid };
>>>     mpam_msmon_read(mon_comp, &cfg, ...)
>>>       __ris_msmon_read_locked(m):                    /* under mon_sel
>>> lock */
>>>           mpam_mon_sel_lock_held(msc);
>>>           write MSMON_CFG_MON_SEL = cfg->mon
>>>           gen_msmon_ctl_flt_vals():
>>>               *flt_val = FIELD_PREP(MSMON_CFG_x_FLT_PARTID, ctx->partid);
>>>           write MSMON_CFG_MBWU_FLT = flt_val
>>>           read  MSMON_MBWU
>>>
>>>   So .mon may be the wrong counter, but the filter is always the
>>> reader's own PARTID/PMG, and the whole sequence is serialised by the
>>>   per-MSC monitor select lock.  Measured: g1 streaming on domain 1 while
>>>   default is idle gives g1 d1=21881, default d1=236.
>>>
>>> So with plenty of counters this is a bookkeeping problem: the assignment
>>> tells you one thing and the driver uses another, but the value is yours.
>>
>> If you end up with a set up where the same counter for the same domain is used for two different
>> groups then you will get the wrong count. This requires an unassign and reassign of counters because
>> of the removal of the mbwu_idx_to_mon mapping on any unassign.
>>
>> I gave this a go on a model you know well - thanks ;)
> 
> 
> QEMU is indeed convenient for testing, and I am working hard to
> familiarize myself with the code related to QEMU, resctrl, and mpam.
> 
>>
>> # cd /sys/fs/resctrl
>> # cat info/L3_MON/num_mbm_cntrs
>> 33751040=2;33751042=2
>> # cat mbm_L3_assignments
>> mbm_total_bytes:33751040=e;33751042=e
>> # mkdir g1
>> [  128.403130] ben: assign counter 1
>> [  128.403247] ben: assign counter 1
>>
>> Set up so the next group created gets 1 of each counter
>>
>> # echo 'mbm_total_bytes:33751040=e;33751042=_' > mbm_L3_assignments
>> # echo 'mbm_total_bytes:33751040=_;33751042=e' > g1/mbm_L3_assignments
>> # mkdir g2
>> [  205.971055] ben: assign counter 1
>> [  205.971162] ben: assign counter 0
>>
>> Undo and reassign counter 0 for the default group.
>>
>> # echo 'mbm_total_bytes:33751040=_;33751042=_' > mbm_L3_assignments
>> # echo 'mbm_total_bytes:33751040=e;33751042=_' > mbm_L3_assignments
>> [  255.836622] ben: assign counter 0
>>
>> Now, counter 0 is in use for the first domain of the default group and as it was the last assigned
>> counter on g2, both domains on g2 use counter 0. So, a read of the bandwidth counters for g2 will
>> read counter 0 and for the default group will read counter 0. At each switch of configuration, the
>> filter will change and so the driver will reset the counter. As this happens repeatedly, because of
>> the overflow handler in resctrl, neither of the counters is usable from that point onwards.
>>
>> # cat mon_data/mon_L3_3375104*/mbm_total_bytes
>> 6731740440
>> Unassigned
>> # cat mon_data/mon_L3_3375104*/mbm_total_bytes
>> 2003772090
>> Unassigned
>> # cat mon_data/mon_L3_3375104*/mbm_total_bytes
>> 7183926770
>> Unassigned
>> # cat mon_data/mon_L3_3375104*/mbm_total_bytes
>> 4983624620
>>
>> The counters stay low and go up and down. I was wondering if you were able to reproduce this on
>> actual hardware rather than just the model?
>>
>> In any case the commit message needs updating to include that we can get incorrect counts when there
>> are multiple counters and multiple domains.
> 
> Thank you for the reproduction operation.
> 
> I can reproduce the issue of hitting the same counter when using your
> operation sequence under the 2-counter configuration.

Thanks for checking.

> 
> The numerical oscillation cannot be reproduced because my machine reads
> instantaneous bandwidth values, not cumulative byte counts. After a

Ok but instantaneous bandwidth values aren't part of the MPAM architecture.

Thanks,

Ben

> reset, it recovers quickly, so I do not see jumps in the billions.
> 
> But under the 256-counter configuration, it does not collide: the RMID
> pool only has 128, so the counters are not exhausted.
> 
> Best regards,
> Jinjie
> 
>>
>> Thanks,
>>
>> Ben
>>
>>
>>>
>>> ## A single counter
>>>
>>> I limited num_mbm_cntrs to 2 per domain and left default on counter 0,
>>> so only one is free:
>>>
>>>                                 domain 0         domain 1
>>>   mount, mkdir g1               default=0 g1=1   default=_ g1=_
>>>
>>> g1 has counter 1 on domain 0 and none on domain 1:
>>>
>>>   g1: mbm_total_bytes:0=e;1=_;2=_;3=_
>>>   g1 d0 read: g1's own traffic
>>>   g1 d1 read: Unassigned
>>>
>>> Now make g1 give up domain 0 and take domain 1 instead -- the last write
>>> moves g1's monitor to counter 1, and domain 0 has no entry left:
>>>
>>>   g1: mbm_total_bytes:0=_;1=e;2=_;3=_
>>>   g1 d0 read: Unassigned        /* g1 gave this up */
>>>   g1 d1 read: Unassigned        /* but this one was granted */
>>>
>>> kprobe on resctrl_arch_config_cntr shows the domain 1 assignment did
>>> succeed:
>>>
>>>   cfg: closid=0x1 cntr_id=0x1 assign=0x1
>>>
>>> The counter exists and mbm_L3_assignments says =e, yet the read comes
>>> back Unassigned.  Writing the same assignment a second time makes it
>>> readable.
>>>
>>> That is the state you are describing.  With one counter per domain the
>>> array can only ever hold one answer, so any group whose last write was
>>> on a different domain reads Unassigned where it holds a counter.
>>>
>>> Thanks,
>>> Jinjie
>>>
>>>
>>>
>>>>
>>>> Thanks,
>>>>
>>>> BEn
>>>>
>>>>>
>>>>> That is the default group's monitor.
>>>>>
>>>>> Translate the counter ID with assigned_counters[], which maps a counter
>>>>> ID to a monitor of the class and is valid in every domain.
>>>>>
>>>>> mbwu_idx_to_mon[] is left alone: resctrl_arch_config_cntr() still fills
>>>>> it, but the read and reset paths no longer consult it, and a future
>>>>> default mbm_assign_mode may use the array, so removing it can be
>>>>> considered separately. Unassigning a counter now resets its monitor,
>>>>> where before the lookup made the reset a no-op; the monitor is reset
>>>>> again when the counter is next assigned.
>>>>>
>>>>> Fixes: a5ff6ef2d73e ("arm_mpam: resctrl: Add resctrl_arch_cntr_read() & resctrl_arch_reset_cntr()")
>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>>>>> Cc: <stable@vger.kernel.org>
>>>>> ---
>>>>> v4:
>>>>> - Rename: mon_for_cntr() -> mon_idx_from_cntr_id(), and drop the comment. (Ben)
>>>>> - Add is_cntr parameter to make read_mon_cdp_safe() and
>>>>>   reset_mon_cdp_safe() the same pattern. (Ben)
>>>>> - v3: https://lore.kernel.org/all/20261118125417.671859-1-ruanjinjie@huawei.com/
>>>>> v3:
>>>>> - Keep mbwu_idx_to_mon[] and remove the cleanup. (Ben)
>>>>> - Split out as a mpam seperate patch.
>>>>> - Remove unnessary stable version.
>>>>> - v2: https://lore.kernel.org/all/20261113083506.4129060-2-ruanjinjie@huawei.com/
>>>>> ---
>>>>>  drivers/resctrl/mpam_resctrl.c | 49 ++++++++++++++++++++++++++--------
>>>>>  1 file changed, 38 insertions(+), 11 deletions(-)
>>>>>
>>>>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>>>>> index 8e9d5c68c2c1..a81adb1b1bfc 100644
>>>>> --- a/drivers/resctrl/mpam_resctrl.c
>>>>> +++ b/drivers/resctrl/mpam_resctrl.c
>>>>> @@ -463,6 +463,14 @@ void resctrl_arch_mon_ctx_free(struct rdt_resource *r,
>>>>>  	resctrl_arch_mon_ctx_free_no_wait(evtid, mon_idx);
>>>>>  }
>>>>>  
>>>>> +static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
>>>>> +			enum resctrl_conf_type cdp_type)
>>>>> +{
>>>>> +	u32 idx = resctrl_get_config_index(cntr_id, cdp_type);
>>>>> +
>>>>> +	return mon->assigned_counters[idx];
>>>>> +}
>>>>> +
>>>>>  static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>>>>>  		      enum mpam_device_features mon_type,
>>>>>  		      int mon_idx,
>>>>> @@ -500,19 +508,25 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
>>>>>  }
>>>>>  
>>>>>  static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>>>>> -			     enum mpam_device_features mon_type,
>>>>> +			     enum mpam_device_features mon_type, bool is_cntr,
>>>>>  			     int mon_idx, u32 closid, u32 rmid, u64 *val)
>>>>>  {
>>>>>  	if (cdp_enabled) {
>>>>> +		int code_idx = mon_idx, data_idx = mon_idx;
>>>>>  		u64 code_val = 0, data_val = 0;
>>>>>  		int err;
>>>>>  
>>>>> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
>>>>> +		if (is_cntr) {
>>>>> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
>>>>> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
>>>>> +		}
>>>>> +
>>>>> +		err = __read_mon(mon, mon_comp, mon_type, code_idx,
>>>>>  				 CDP_CODE, closid, rmid, &code_val);
>>>>>  		if (err)
>>>>>  			return err;
>>>>>  
>>>>> -		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
>>>>> +		err = __read_mon(mon, mon_comp, mon_type, data_idx,
>>>>>  				 CDP_DATA, closid, rmid, &data_val);
>>>>>  		if (err)
>>>>>  			return err;
>>>>> @@ -521,6 +535,9 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>>>>>  		return 0;
>>>>>  	}
>>>>>  
>>>>> +	if (is_cntr)
>>>>> +		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
>>>>> +
>>>>>  	return __read_mon(mon, mon_comp, mon_type, mon_idx,
>>>>>  			  CDP_NONE, closid, rmid, val);
>>>>>  }
>>>>> @@ -552,13 +569,13 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>>>>>  
>>>>>  	mon_type = mpam_feat_msmon_csu;
>>>>>  
>>>>> -	return read_mon_cdp_safe(mon, mon_comp, mon_type, mon_idx,
>>>>> +	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
>>>>>  				 closid, rmid, val);
>>>>>  }
>>>>>  
>>>>>  /* MBWU counters when in ABMC mode */
>>>>>  int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>>>>> -			   u32 closid, u32 rmid, int mon_idx,
>>>>> +			   u32 closid, u32 rmid, int cntr_id,
>>>>>  			   enum resctrl_event_id eventid, u64 *val)
>>>>>  {
>>>>>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
>>>>> @@ -574,8 +591,8 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>>>>>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>>>>>  	mon_comp = l3_dom->mon_comp[eventid];
>>>>>  
>>>>> -	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
>>>>> -				 USE_PRE_ALLOCATED, closid, rmid, val);
>>>>> +	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
>>>>> +				 cntr_id, closid, rmid, val);
>>>>>  }
>>>>>  
>>>>>  static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>>>>> @@ -603,12 +620,22 @@ static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon
>>>>>  }
>>>>>  
>>>>>  static void reset_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
>>>>> -			       int mon_idx, u32 closid, u32 rmid)
>>>>> +			       bool is_cntr, int mon_idx, u32 closid, u32 rmid)
>>>>>  {
>>>>>  	if (cdp_enabled) {
>>>>> -		__reset_mon(mon, mon_comp, mon_idx, CDP_CODE, closid, rmid);
>>>>> -		__reset_mon(mon, mon_comp, mon_idx, CDP_DATA, closid, rmid);
>>>>> +		int code_idx = mon_idx, data_idx = mon_idx;
>>>>> +
>>>>> +		if (is_cntr) {
>>>>> +			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
>>>>> +			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
>>>>> +		}
>>>>> +
>>>>> +		__reset_mon(mon, mon_comp, code_idx, CDP_CODE, closid, rmid);
>>>>> +		__reset_mon(mon, mon_comp, data_idx, CDP_DATA, closid, rmid);
>>>>>  	} else {
>>>>> +		if (is_cntr)
>>>>> +			mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
>>>>> +
>>>>>  		__reset_mon(mon, mon_comp, mon_idx, CDP_NONE, closid, rmid);
>>>>>  	}
>>>>>  }
>>>>> @@ -631,7 +658,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>>>>>  	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
>>>>>  	mon_comp = l3_dom->mon_comp[eventid];
>>>>>  
>>>>> -	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
>>>>> +	reset_mon_cdp_safe(mon, mon_comp, true, cntr_id, closid, rmid);
>>>>>  }
>>>>>  
>>>>>  /*
>>>>
>>>
>>
> 

