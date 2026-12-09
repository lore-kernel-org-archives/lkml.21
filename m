Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805894;
	b=THkNtxgVTBL+X7ZvCiHOJIbkpKPwEyMU8eIT4Qch+uT6KWn4BfBOXSYgD4SXWDHhpxYZ
	 4W/Euw0r+dJAcdoAN8w5oappkhFV41s3wFmvSEZq5wm1x2EtyjTGaeAC0Qj+eExexEnru
	 AcFLYNJY5KMKEKb5lLXtXG8HUtJWK3B/FHEF2Ch2Gr1KfodF8Svus6xlXMI5DBgqz6KsM
	 8Vzz6hI6YLWS4Z9Pq7lmjoXDfpH2BAjgEnqJy6d26NzQeEy2YuUU4gELxvvzQWat+9c6R
	 oVUg6rJGdWQPkjOToj2snl5YzH3vfVsxa3g9MCDZAqWZt5G7/Wfmm90V1pMp92aohkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805894;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=oLuPUzZHzo4tHnI7GGf1Hdpd7r4AqzrViBVKNDTOX/s=;
	b=xEGDD06HSymBvTcZ7yOOoVjSRwD/wOcZM+FLAEbUO1e6zU8ehdrQWjW5B5Ie8mr0AMy+
	 6gnesUyCTKtuxgxTWco+jfHUPLxHvm+Ph6XVfUystvYnOJ1oA9EMNYfWFVk2wLj7HsElz
	 NOBVYMeL4cjJpXFCv+JjHpe9x70gakLRzQlycYD4ZNmaRDNdCFP6T2QXA1G884yJomL6F
	 RBCFSqSP9L+poHj5m2ndUcsCQIkZKgsEiEvyOWpk+yfwqyglYkySVltYkFIxyhs9iaFRn
	 gNmBYkqxK+Vz3E/Sy1DpNwzEReVRrpI1THDI2sre7lUhLZzGt2uDLYvLnjoQeps7Q/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cYR5k0ad;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6493606A31D;
	Wed,  9 Dec 2026 08:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cYR5k0ad
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=oLuPUzZHzo4tHnI7GGf1Hdpd7r4AqzrViBVKNDTOX/s=;
	b=cYR5k0adeqeFo2Bzl8BgpOOIce26yafIxTTG3dL9FjWdz9xnnYU4qY1xlDFZVOUfzYuqfooSG
	iK7nTiJGiVB4ovPYLkby6Ow2502xCZEcySaT7ycNG2OfkwCSQGPAysuve94enX0utcoTmCgca4g
	P2F0v0V4sbW1wuXMUkz/Uvc=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jkq9W2Kl9zpSth;
	Wed,  9 Dec 2026 16:43:11 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8BAF040572;
	Wed,  9 Dec 2026 16:44:38 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 16:44:37 +0800
Message-ID: <9d17773d-f7f0-4125-8e10-5d630b6c04eb@huawei.com>
Date: Wed, 9 Dec 2026 16:44:36 +0800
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
Subject: Re: [PATCH v8 5/8] fs/resctrl: Stop the limbo handler while resctrl
 is unmounted
To: Reinette Chatre <reinette.chatre@intel.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-6-ruanjinjie@huawei.com>
 <7bdbc60d-2824-4ab2-9ef0-91e6d71cc4ca@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <7bdbc60d-2824-4ab2-9ef0-91e6d71cc4ca@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/9 9:09, Reinette Chatre 写道:
> Hi Jinjie,
> 
> The issue reported by sashiko looks real to me:
> 	https://sashiko.dev/#/message/20261208120853.4042454-6-ruanjinjie%40huawei.com
> 
> On 12/8/26 4:08 AM, Jinjie Ruan wrote:
> 
> ...
> 
>> diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
>> index 0aac9bf3647c..f85d698d9120 100644
>> --- a/fs/resctrl/monitor.c
>> +++ b/fs/resctrl/monitor.c
>> @@ -852,6 +852,13 @@ void cqm_handle_limbo(struct work_struct *work)
>>  	 */
>>  	mutex_lock(&rdtgroup_mutex);
>>  
>> +	/*
>> +	 * If the filesystem has been unmounted this work no longer needs to
>> +	 * run. cqm_resume_limbo_handler() restarts it on the next mount.
>> +	 */
>> +	if (!resctrl_mounted)
>> +		goto out_unlock;
>> +
> 
> Could the patch make sure the limbo handler is neither queued nor
> running while resctrl is unmounted, rather than only stopping it from
> doing work? Then nothing is left for the next mount to trip over, and
> queuing it without a delay at mount cannot be redirected.
> 
> That needs two things. First, wait for the handler at the end of
> resctrl_unmount(), after resctrl_mounted is cleared and rdtgroup_mutex
> is dropped, since the worker takes that mutex, but while still holding

Yes, the worker indeed takes that rdtgroup_mutex.

> cpus_read_lock() to keep the domain list stable:

Sounds good.

> 
> 	resctrl_mounted = false;
> 	mutex_unlock(&rdtgroup_mutex);
> 	cqm_drain_limbo_handler();
> 	cpus_read_unlock();
> 
> with
> 
> 	void cqm_drain_limbo_handler(void)
> 	{
> 		struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
> 		struct rdt_l3_mon_domain *d;
> 
> 		lockdep_assert_cpus_held();
> 		lockdep_assert_not_held(&rdtgroup_mutex);
> 
> 		if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
> 			return;
> 
> 		list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
> 			cancel_delayed_work_sync(&d->cqm_limbo);
> 	}

Thank you for the code example!

> 
> The test is the same as in cqm_resume_limbo_handler(), because
> d->cqm_limbo is only initialized when the occupancy event is enabled.

Yes, you are absolutely right!

resctrl_online_mon_domain()
  -> if (resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
         INIT_DELAYED_WORK(&d->cqm_limbo, cqm_handle_limbo)

> The !resctrl_mounted test above is still needed, for a worker that
> fires between resctrl_mounted being cleared and the drain reaching its
> domain.

Yes, as you said above, we need to guarantee the limbo handler is
neither queued nor running while resctrl is unmounted

> 
> Second, keep the handler from being armed again until the next mount.
> resctrl_offline_cpu() queues it without a delay even while resctrl is
> unmounted, so cqm_setup_limbo_handler() could return early in that case,
> the way mbm_setup_overflow_handler() already does:

Sounds good, these two pieces of code are very similar now.

> 
> 	lockdep_assert_held(&rdtgroup_mutex);
> 
> 	/* The limbo handler does not run while resctrl is unmounted. */
> 	if (!resctrl_mounted)
> 		return;
> 
> Every caller holds rdtgroup_mutex. add_rmid_to_limbo() is still allowed
> to arm the handler while the groups are removed, since resctrl_mounted
> is only cleared afterwards, and that is the worker the drain then waits
> for.
> 
> Waiting after rdtgroup_mutex is dropped leaves one gap: a new mount can
> run while the drain is still going, and the drain can then cancel the
> worker that mount has just queued. Mounting and unmounting need to be
> serialized for this to be safe. Tony's "arm,x86,fs/resctrl: Enumerate
> AET on every resctrl mount" (v14 18/24) adds resctrl_mount_lock for
> exactly that, held across all of resctrl_unmount() and across
> rdt_get_tree() up to kernfs_get_tree():
> 
> 	https://lore.kernel.org/all/20261019205031.16977-19-tony.luck@intel.com/
> 
> Only the part that adds the lock is needed here, without the AET hooks.
> Could that be split out into a patch ahead of this one, with the drain
> done while resctrl_mount_lock is held? Tony's patch would then be based
> on it.

Will add the resctrl_mount_lock first.

> 
> 
>>  	/*
>>  	 * Ensure the worker is dedicated to a CPU as intended and not
>>  	 * relocated by workqueue subsystem as part of CPU going offline.
> 
> ...
> 
>> +void cqm_resume_limbo_handler(void)
>> +{
>> +	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
>> +	struct rdt_l3_mon_domain *d;
>> +
>> +	lockdep_assert_cpus_held();
>> +	lockdep_assert_held(&rdtgroup_mutex);
>> +
>> +	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
>> +		return;
>> +
>> +	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
>> +		if (!has_busy_rmid(d))
>> +			continue;
>> +
>> +		/*
>> +		 * The unmount may have left the worker queued. Cancel it so
>> +		 * it is queued again on a CPU picked now.
>> +		 */
>> +		cancel_delayed_work(&d->cqm_limbo);
> 
> With the handler drained on unmount there is nothing left queued to
> cancel here, so the cancel_delayed_work() and its comment could go.

Yes, you are right!

Thanks,
Jinjie

> 
> 
>> +		cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
>> +	}
>> +}
>> +
>>  void free_rmid_lru_list(void)
>>  {
> Reinette

