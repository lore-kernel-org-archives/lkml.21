Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721871;
	b=TD2FN0E10xgcfHJ8HEiAU4YgcNC0PtGdeX6w4SaEyQpq6guq1SakziK5+VgJoo6yTT7S
	 pLjn1720lPS7QIwgM6x4Ys0lh99zsp88xppJm0Nl58pHetT/WgUBsSjbiR3yzw2CR//C/
	 M7GS4/RUIXS4vgxH+iOCf7Ym/ciIWOV2eDpyhMiiKvueVRflTaSBD2MGejl/5KWCab0ru
	 8zQBcZoFVs73FDCvWrCyftJ0X05LlXDGOFfLh9Y3POnK3/HFDxF/QuwfPjJyAsDBODkHW
	 D9VDTjHxHYyu1u9hCrXuPZjYhR3FRLDBdENddceY04bI8BxXeX4j7NJxM/PMsW2x31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721871;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QST+WUf/HlS12eNK8sNh+aTokoViVFVFBBH54/XOW58=;
	b=0ONGiLxrsMa9pB6NBCNO7y2RkXBmbDAhD9H4mFWksLJ0BOAAFr7g6CJQmpIeqt1SGHKR
	 LfdSA/xgnsYl3Wd6y1G1Ahaog73tbeP/ksXw73qDNVUtfIiJUnUqLHfjOg8Jbt2stdIdd
	 +g6MTail2NkqTt3WnW6iZOOe4bZNlJjiMjTaL4GU/lJ96o2UPg6D/1B0Q8dwxoRuyy9HX
	 HJ62n0WIgcPl0zoR1TceR9TUMPtic762KoMwmTtviubnZzmOrs1GAFeeF27qBOkm6mbqi
	 vO9OLfyCF8CdeXAZnrX1Bo2SioZp0BWIuazksi4kRG525ozCg7DOef12C2JxSGJA8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OKEujZNl;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0605606A31D;
	Tue,  8 Dec 2026 09:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OKEujZNl
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QST+WUf/HlS12eNK8sNh+aTokoViVFVFBBH54/XOW58=;
	b=OKEujZNlyrZKkKbzzcTl+ELuEj+CCz9y5MY80ctn169J8lD939epDJQ+FryYMZtrWGjVD14ys
	vJUsTKG9bRPWYsa6oF+cdRNpQj3t1CBa62Qn201BHUlaAsRe4TYoWvi/OWU9nlYlhPIBNo9z/FD
	1jRlGXRF7OhEg46bVdlmxZE=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jkD5q6VtWzKm5D;
	Tue,  8 Dec 2026 17:22:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A53C34057A;
	Tue,  8 Dec 2026 17:24:24 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 17:24:23 +0800
Message-ID: <8a1a3517-9f0e-4935-8a7e-a163017e5ed3@huawei.com>
Date: Tue, 8 Dec 2026 17:24:23 +0800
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
Subject: Re: [PATCH v7 5/6] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<bp@alien8.de>, <tan.shaopeng@fujitsu.com>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <gshan@redhat.com>, <jic23@kernel.org>,
	<ben.horgan@arm.com>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261126095038.2276975-1-ruanjinjie@huawei.com>
 <20261126095038.2276975-6-ruanjinjie@huawei.com>
 <99edd56e-f8cc-46be-8a34-589c427c5fc2@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <99edd56e-f8cc-46be-8a34-589c427c5fc2@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/4 4:15, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette,

> 
> Thank you for this redesign. I find rebuilding the dirty RMIDs
> to be the right approach.
> 
> On 11/26/26 1:50 AM, Jinjie Ruan wrote:
>> On MPAM an RMID is read through the PARTIDs of its CLOSID: CLOSID c is
>> PARTID c without CDP, and PARTIDs 2c and 2c+1 with CDP. A mount that
>> changes the CDP state changes how every RMID is read, but the RMIDs keep
>> the dirty state they had under the previous CDP state.
>>
>> With 5 PARTIDs:
>>
>>   mount                  CDP off, CLOSID c -> PARTID c
>>   mkdir g1..g4           CLOSIDs 1..4
>>   umount                 RMIDs enter limbo with CLOSIDs 1..4
>>   mount -o cdp           CDP on, CLOSID c -> PARTIDs 2c, 2c+1
>>   limbo handler          reads CLOSID 2 as PARTID 5 > PARTID_MAX 4
>>
>>   mpam:__mpam_irq_handler: error irq from msc:1 'MSMONCFG_ID_RANGE', partid:5, pmg: 0, ris: 0
>>   mpam:mpam_disable: MPAM disabled due to hardware error interrupt
>>
>> The other direction fails silently, and the free RMIDs are affected too.
>> With CDP the default group's code accesses tag cache lines with PARTID 1.
>> Mounted again without CDP, a new group given CLOSID 1 and RMID 0 starts
>> out counting those lines, although that RMID was never in limbo.
>>
>> When a mount changes the CDP state, put every RMID that can be allocated
>> back in limbo, so that each one is checked as it is now read before it
> 
> "back in limbo" is not quite accurate since the RMIDs may be on free list.
> This could perhaps just be "put every RMID that can be allocated in limbo"?

Look fine to me.

> 
>> is reused. Until then, creating a group may fail with -EBUSY. The RMIDs
>> of a CLOSID that is out of range under the new CDP state can neither be
>> read nor allocated, and stay free. CDP on any resource changes how every
>> CLOSID is monitored, so the CDP state of every resource is compared.
>> Where the RMID does not depend on the CLOSID, as on x86, nothing changes.
> 
> Please write with imperative tone. For example,
> 	Compare the CDP state of every resource, since CDP on any resource
> 	changes how every CLOSID is monitored. Leave the limbo handling
> 	unchanged where the RMID does not depend on the CLOSID, as on x86.

That looks more direct..

> 
> ...
> 
>> ---
>>  fs/resctrl/monitor.c | 57 +++++++++++++++++++++++++++++++++++++++++++-
>>  1 file changed, 56 insertions(+), 1 deletion(-)
>>
>> diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
>> index 5f3d39f0d3ed..8d78360efda8 100644
>> --- a/fs/resctrl/monitor.c
>> +++ b/fs/resctrl/monitor.c
>> @@ -70,6 +70,13 @@ static u32 *closid_num_dirty_rmid;
>>   */
>>  static unsigned int rmid_limbo_count;
>>  
>> +/*
>> + * @limbo_cdp_state - 1 if the RMIDs were last checked with CDP enabled, 0 if
>> + *     not, -1 before the first mount, when only the default RMID has been
>> + *     used. Only used when CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID is defined.
>> + */
>> +static int limbo_cdp_state = -1;
> 
> This is a big change. Previously this was a simple boolean named "limbo_cdp_enabled"
> that tracked just the CDP state but now this becomes an int that tracks two different
> things, the CDP state as well as the mount state. Having a single variable overloaded
> like this is not ideal. The types are also inconsistent with it later being assigned
> a boolean. 
> 
> Not rebuilding the list on first mount is right, but I think this can be accomplished
> without adding a third value here.
> 
> setup_rmid_lru_list() already knows which mount is the first, since that is the one that
> allocates rmid_ptrs[]. If its call in rdt_get_tree() moved after closid_init(), both things

if rmid_ptrs is not NULL, mount is not the first.

> the rebuild needs would be known when it runs: the CDP state from rdt_enable_ctx() and the
> number of CLOSIDs from closid_init(). Nothing between the two calls uses rmid_ptrs[] or
> the free list. The first mount could then record the CDP state, later mounts compare against

Yes. And move setup_rmid_lru_list() after closid_init() is consistent
with a small refactoring direction in my narrow partid series.

> it and rebuild if it changed, and this could go back to a bool just like it was in v6.

Make sense. That sounds more clear and simple.

> 
>> +
>>  /*
>>   * @rmid_entry - The entry in the limbo and free lists.
>>   */
>> @@ -1040,11 +1047,42 @@ int setup_rmid_lru_list(void)
>>  	return 0;
>>  }
>>  
>> +/*
>> + * A change of the CDP state changes how every RMID is read, so any RMID, free
>> + * or in limbo, may now count cache lines left by another. Put every RMID that
>> + * can be allocated back in limbo. The others can neither be read nor
>> + * allocated until the CDP state changes back.
>> + */
>> +static void recreate_dirty_rmids(struct rdt_resource *r)
> 
> Could this be named more specific, for example "limbo_redirty_all()"?

Make sense.

> 
>> +{
>> +	u32 idx_limit = resctrl_arch_system_num_rmid_idx();
>> +	struct rdt_l3_mon_domain *d;
>> +
>> +	lockdep_assert_cpus_held();
>> +	lockdep_assert_held(&rdtgroup_mutex);
>> +
>> +	/* Only the default group exists, so this frees every other RMID. */
>> +	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
>> +		release_limbo_rmids(d);
>> +
> 
> After this every RMID other than the default one is on the free list, and the loop below

Yes.

> depends on that. Could it be enforced, for example with WARN_ON_ONCE(rmid_limbo_count)

Look good to add a WARN_ON_ONCE.

> here? Something left in limbo would otherwise be skipped by the rebuild without any sign.
> 
>> +	/* Skip the default RMID, which stays allocated. */
>> +	for (u32 idx = 1; idx < idx_limit; idx++) {
> 
> Having the loop managed by the index and then removing the list entry for each
> creates an implicit dependency here on how the limbo entries were freed. I think
> walking the free list that release_limbo_rmids() just created will be more robust:
> 
> 	list_for_each_entry_safe(entry, tmp, &rmid_free_lru, list) {
> 		if (entry->closid >= num_closid)
> 			continue;
> 		list_del(&entry->list);
> 		...
> 	}

Traverse rmid_free_lru looks more consistent with
WARN_ON_ONCE(rmid_limbo_count).


> 
>> +		struct rmid_entry *entry = __rmid_entry(idx);
>> +
>> +		if (entry->closid >= closids_supported())
> 
> closids_supported() may be zero on a monitor-only system. This will mean that
> no RMIDs are placed back?

Yes, sashiko also pointed out it.

> 
> How about:
> 	/* Without allocation, only the default CLOSID is in use. */
> 	num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;

Make sense.

> 
>> +			continue;
>> +
>> +		list_del(&entry->list);
>> +		add_rmid_to_limbo(entry);
> 
> add_rmid_to_limbo() also arms the limbo handler with the default CQM_LIMBOCHECK_INTERVAL,
> just for cqm_resume_limbo_handler() to cancel and re-queue it. This is very difficult to
> follow.
> 
> Could the rebuild only mark the RMIDs dirty, and leave starting the handler to
> cqm_resume_limbo_handler()? A new "limbo_add_entry()" that splits out all but 
> arming the limbo handler would complements existing  "limbo_release_entry()"  and
> keep entry->busy, rmid_limbo_count and closid_num_dirty_rmid[] updated in one place:

This way, no additional unnecessary cqm_resume_limbo_handler() is
introduced.

> 
> 	/* Mark an RMID dirty in every domain, without arming the limbo handler. */
> 	static void limbo_add_entry(struct rmid_entry *entry)
> 	{
> 		struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
> 		struct rdt_l3_mon_domain *d;
> 		u32 idx;
> 
> 		lockdep_assert_held(&rdtgroup_mutex);
> 		lockdep_assert_cpus_held();
> 
> 		idx = resctrl_arch_rmid_idx_encode(entry->closid, entry->rmid);
> 
> 		entry->busy = 0;
> 		list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
> 			set_bit(idx, d->rmid_busy_llc);
> 			entry->busy++;
> 		}
> 
> 		rmid_limbo_count++;
> 		if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
> 			closid_num_dirty_rmid[entry->closid]++;
> 	}
> 
> add_rmid_to_limbo() would then call limbo_add_entry() and only add arming of the limbo handler.
> 
> Above changes should ideally be split into a few preparatory patches, which
> is now easier to manage with the CDP fixes not headed to stable. I see at least
> two preparatory patches:
> - moving setup_rmid_lru_list() to later in rdt_get_tree()
> - new limbo_add_entry() helper.

You are right, I understand that too.

> 
>> +	}
>> +}
> 
>> +
>>  /**
>>   * cqm_resume_limbo_handler() - Restart the limbo handler after a mount.
>>   *
>>   * The limbo handler stops while resctrl is unmounted. Restart it on every
>> - * domain that still has RMIDs in limbo.
>> + * domain that still has RMIDs in limbo, after checking every RMID again if
>> + * the mount changed how they are read.
>>   */
>>  void cqm_resume_limbo_handler(void)
>>  {
>> @@ -1057,6 +1095,23 @@ void cqm_resume_limbo_handler(void)
>>  	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
>>  		return;
>>  
>> +	/*
>> +	 * Where the RMID depends on the CLOSID, the CDP state decides how an
>> +	 * RMID is read. CDP on any resource changes how every CLOSID is
>> +	 * monitored, including by the L3.
> 
> This reads as if resctrl in general linked the CDP state of one resource to the
> monitoring of another. It does not; checking every resource is there for how MPAM
> emulates CDP, which is fine here because only MPAM selects
> CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID. Could the comment say so, wherever the check
> ends up? For example:
> 
> 	/*
> 	 * Only MPAM selects CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID. Its CDP
> 	 * emulation gives every CLOSID two PARTIDs in every MSC as soon as CDP
> 	 * is enabled on any resource, so CDP enabled on the L2 alone also
> 	 * changes how the L3 monitors read an RMID. Check the CDP state of
> 	 * every resource to accommodate that.
> 	 */
> 

That is fine.

> 
>> +	 */
>> +	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
>> +		struct rdt_resource *res;
>> +		bool cdp_enabled = false;
>> +
>> +		for_each_rdt_resource(res)
>> +			cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
>> +
>> +		if (limbo_cdp_state >= 0 && cdp_enabled != limbo_cdp_state)
>> +			recreate_dirty_rmids(r);
>> +		limbo_cdp_state = cdp_enabled;
>> +	}
>> +
>>  	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
>>  		if (!has_busy_rmid(d))
>>  			continue;
> 
> Based on the examples it seems there may be scenarios where only limited PARTID are
> available. If there is thus a system with only two PARTID and one PMG that is mounted
> with CDP then only CLOSID 0 is left. A rebuild may then not put any RMID back while a

Good catch.

Thanks.
Jinjie

> limbo worker is still queued.
> 
> Considering this, should above perhaps be:
> 	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
> 		/* Drop any worker the unmount left queued. */
> 		cancel_delayed_work(&d->cqm_limbo);
> 		if (has_busy_rmid(d))
> 			cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
> 	}
> 
> This may be 
> 
> Reinette

