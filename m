Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957994;
	b=oRsNh/ZVM1cJcv9anaa+ElDT+FXC/z8a+h/7n6kKnCmAqAAQ1IUDPRC21xzfVG24hrre
	 ovHFCt61xbTScQBimmayaUAQUxxiIDNFYQGRFrRQPjyfhX6L+wygLnf2KEngR4s/ucYJ4
	 jEUTQ/OBgJGpE1MjWtami29QwDmcptrw+1/vLlOPHPsbRW6zV2XVrYMsOYjT4umDEkVNg
	 N7yJgoPBP0ADDpzoIsOLBVtTS+VaVaiCt0VfAMU54K0FwjG5mF0fg1hQDN0gKv/Y8Zqsu
	 85jGor2Bvez4uUw2SzX9/C1uMHG/s4U5y2PdW9LABA/kKTsRU16igHmsZrB7HXG2BXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957994;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=SAELUbZzFptq93S+TC8dwNXhU/VU08EfM19JQTvw6uc=;
	b=np5JX1C/Pabci4daXcPbxO6sZfAJqG4F2O+JcblZsKSB1z5jcngFXN7gGpiImdt654lu
	 wBtZLDxe9CeTXnEdN5Ueh/v9ZgGRo3zYhHMgyk4zQTwqY5ahJ1V7EiCYDuoMAlkCh9je6
	 xkge7b1G/u7dyucv88strOCv7Ztu9sCAZj5zrX5uosquk18fKMgPOZ5vTs1b5nZUPMa5Z
	 lup3MXuWfDyZrfCvVT8rRrZbZIvfUZPZI3sRsyeRhpQHtk8RycQvmPX2cri/CnUCzpwIA
	 fkewI8glTn+BrmoyxKkrTT2E6fh6g0PWHgs1HbKTIc1MnxL7AjRPl5+fSdVRJPBOxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=O2c9yZ17;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F5860A380C;
	Fri, 11 Dec 2026 02:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F5860A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=O2c9yZ17
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SAELUbZzFptq93S+TC8dwNXhU/VU08EfM19JQTvw6uc=;
	b=O2c9yZ174VzxIy5J1rvcmnUAKHBTkzTBJouDWbNyin4thtyn9QsmYcqoViPoBjhVcdwe5iAgQ
	Ci8W4lmDhfRuBr+pVG2mBtAuKJ4GS0jZFcU+KC0a7ATnwwTqBhsg4Aq9azoQTr78gbGxxv48ORl
	LppWLfobMVgKJDh7bGRMwi8=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jlvQP4BGMzmV7q;
	Fri, 11 Dec 2026 10:58:05 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8FC284056A;
	Fri, 11 Dec 2026 10:59:41 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 10:59:40 +0800
Message-ID: <b192c0ee-f841-4dcb-9697-161d67c630d5@huawei.com>
Date: Fri, 11 Dec 2026 10:59:39 +0800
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
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
 <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

⚠
*[ThunderAI | 批量停止] *已处理 28 封邮件后停止邮件处理：超出了 AI
服务提供商的速率限制或配额。请稍后重试。
⋮
×忽略


在 2026/12/9 9:19, Reinette Chatre 写道:
> Hi Jinjie,

Hi Reinette，

> 
> On 12/8/26 4:08 AM, Jinjie Ruan wrote:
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
>> in limbo, so that each one is checked as it is now read before it is
>> reused. Until then, creating a group may fail with -EBUSY. The RMIDs of
> 
> Could this highlight the cost? I am considering the sashiko report here:
> 	https://sashiko.dev/#/message/20261208120853.4042454-9-ruanjinjie%40huawei.com
> 
> How long that pass takes depends on the MPAM implementation. Whether it is acceptable
> is for the MPAM folks to judge?
> 
>> a CLOSID that is out of range under the new CDP state can neither be
>> read nor allocated, and stay free. Compare the CDP state of every
>> resource, since CDP on any resource changes how every CLOSID is
>> monitored. Leave the limbo handling unchanged where the RMID does not
>> depend on the CLOSID, as on x86.
>>
>> Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
> 
>> @@ -1032,6 +1039,13 @@ int setup_rmid_lru_list(void)
>>  	if (rmid_ptrs)
>>  		return 0;
>>  
>> +	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
>> +		struct rdt_resource *res;
>> +
>> +		for_each_rdt_resource(res)
>> +			limbo_cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
>> +	}
> 
> The sashiko report looks real to me with this missing a CDP state that a
> failed mount enabled. Looks like even the first mount may now
> need to rebuild the RMID list?
> 
> Could the need for a rebuild be decided from the mount request, before
> rdt_enable_ctx() changes anything, and kept until the rebuild has been
> done? For example:
> 
> - limbo_cdp_enabled is the CDP state the RMIDs were last made valid
>   under. It starts as false and only a rebuild changes it.
> 
> - rdt_get_tree() sets a sticky flag before rdt_enable_ctx() when the
>   requested state, ctx->enable_cdpl2 || ctx->enable_cdpl3, differs from
>   limbo_cdp_enabled. Nothing but a rebuild clears it. A mount that
>   fails anywhere before the rebuild leaves it set for the next one

Sahiko pointed out a bug here, if we do as below, when mpam
CONFIG_EXPERT=n is in effect, in a cdp mount,
`resctrl_arch_set_cdp_enabled` will fail, but we will set
limbo_cdp_rebuild to true but fail to do the latter rebuild and
limbo_cdp_enabled  will keep false.

Therefore, a plain mount after a cdp mount, `limbo_cdp_rebuild` is still
in the setting state, and rebuild will place all allocatable RMIDs into
limbo. The subsequent `mkdir` call will fail with an `-EBUSY` error,
while `cqm_handle_limbo()` will hold the `rdtgroup_mutex` throughout the
scanning process.

+void cqm_request_cdp_rebuild(bool cdp_enabled)
+{
+	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
+		return;
+
+	if (cdp_enabled != limbo_cdp_enabled)
+		limbo_cdp_rebuild = true;
+}

rdt_get_tree()
{
...
+	cqm_request_cdp_rebuild(ctx->enable_cdpl2 || ctx->enable_cdpl3);
+
 	ret = rdt_enable_ctx(ctx);
...
        setup_rmid_lru_list()
...
}

I think we could do cqm_request_cdp_rebuild() after
resctrl_arch_set_cdp_enabled() succeed in rdt_enable_ctx() and Only
cover the scenario where the mount type is changed from plain mount to
CDP mount.
.
> 
> - setup_rmid_lru_list() rebuilds when the flag is set (on the first
>   mount as well as on later ones). It records the CDP state the
>   architecture reports in limbo_cdp_enabled, and clears the flag.

If we switch CDP mount to a plain mount in the opposite direction, the
rebuild in setup_rmid_lru_list() could check and do it when rmid_ptrs is
not NULL (avoid entering limbo mindlessly for the first time.).

We can also rebuild according to the above plain -> cdp
limbo_cdp_rebuild flag.

After the rmid_ptrs allocation is successful, not rebuild but record the
CDP status in limbo_cdp_enabled.

What do you think of this idea?

And What do you think of these names?
- limbo_cdp_rebuild. The sticky flag for the requested state
- cqm_request_cdp_rebuild(), cqm_rebuild_rmids()

The implementation prototype is available at the following GitHub link:

Link: https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9

Thanks,
Jinjie

> 
> The flag is set from the request rather than from what the architecture
> did. This may thus rebuild once more than needed.
> 
> This drops the need to tell the first mount apart. Although,
> first mount with -o cdp after boot rebuilds while nothing has been
> used yet.
> 
> With this, cqm_resume_limbo_handler() only need to restart the handler.
> 
> The loop that computes the CDP state should only be needed once?
> 
>> +
>>  	idx_limit = resctrl_arch_system_num_rmid_idx();
>>  	rmid_ptrs = kzalloc_objs(struct rmid_entry, idx_limit);
>>  	if (!rmid_ptrs)
>> @@ -1058,11 +1072,45 @@ int setup_rmid_lru_list(void)
>>  	return 0;
>>  }
>>  
>> +/*
>> + * A change of the CDP state changes how every RMID is read, so any RMID, free
>> + * or in limbo, may now count cache lines left by another. Put every RMID that
>> + * can be allocated in limbo. The others can neither be read nor allocated
>> + * until the CDP state changes back. Without a resource that can allocate, only
>> + * the default CLOSID is used.
>> + */
>> +static void limbo_redirty_all(struct rdt_resource *r)
>> +{
>> +	u32 num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;
>> +	struct rmid_entry *entry, *tmp;
>> +	struct rdt_l3_mon_domain *d;
>> +
>> +	lockdep_assert_cpus_held();
>> +	lockdep_assert_held(&rdtgroup_mutex);
>> +
>> +	/* Only the default group exists, so this frees every other RMID. */
>> +	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
>> +		release_limbo_rmids(d);
>> +
>> +	/* The walk below relies on every RMID being on the free list. */
>> +	WARN_ON_ONCE(rmid_limbo_count);
>> +
>> +	/* Skip the default RMID, which stays allocated. */
> 
> Comment left over from v7?
> 
>> +	list_for_each_entry_safe(entry, tmp, &rmid_free_lru, list) {
>> +		if (entry->closid >= num_closid)
>> +			continue;
>> +
>> +		list_del(&entry->list);
> 
> The issue reported by sashiko looks real to me.
> 
>> +		limbo_add_entry(entry);
>> +	}
>> +}
>> +
> Reinette

