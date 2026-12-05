Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444436;
	b=BGCIYMbHh2DyG7PkadjeuyvW3P8p3g/Ydi/9ONWeaRoLfYeCLBOEYjQz9EHkFVTusRvP
	 DVrdvt5ziGpGO8+AmOh2ya85RuQuDuSDfR7FLqYjOusrgshvI/HS3WmcwoMVja1LsN5EI
	 +9RaB8Xfiw7w2PGIH8eUwsuYihOcKUJgUbL5BP2ydF/WOE/04aGMQvvdIwggcOhqjRNTI
	 JPMYtgc6mVjDZE1eWce7xlxfVoPEoAV7JynD/YoUc5b8pt7NgcJRy3998X0ODvzq6bLE3
	 tkJ9coNiArc9C97Rue7vpr4wqErZdxMjdv02mdSvmmta+hTG3XcG9+TPpgRca64RXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DuCUdIAoyVRaMtCBwqv1syNBOjdLJULi6ZYped/BeDo=;
	b=p+cB2Nk1uwBK5S5FnZ2+bfifPCLwFoM669vBGmQdF/qZYKtDsbhKJD810OcsGysu72IF
	 sjlPWdDew3j/B089zZrN29n5j2NFfZiKst06DTgwlBDFgLulM5wuu3HhLnB8M7JVfBbCY
	 WhGf+MM2ul8LpbSKvfaYhqkFoPQBHPvauZkgb7Lig9f4h2MTrBVIwKzW7DL//Qc4RhTve
	 AdfmaPXlj5I0kWu6BqHNHCWWDhLG3WReOc2+9MZpEKRxxZOGO3fuOH6zeGU8n3BGZfmq0
	 1h9FhyzHEmAD5v+hViEBJfB/k1kJQqnOQucLknu8Uj9KKCiP/DP0QfeaYJlPu69tbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzM75b8X;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5865E606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5865E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LzM75b8X
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+ZUG3bJa50he7tcvPpCxCUPlv8M49005zVuo4g08uVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796444433; v=1; x=1797049233;
 b=LzM75b8X0UTL4iMEwhh1a8d1hFu/U3iFLk0Y5RBMIwnLARNg/No0n0jxy8CPdQuizP2M/97X
 j3Ww+78VjsgbcKLOtuiolwu1tQzZ22proBrqd7Z4P8BtjXlbhkrUKeIux4nlUr9WRrhBDhnZh6l
 bqyT9aVHHllWYBIHeP9A0Cxk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c787d923fbc5ed10;
	Sat, 05 Dec 2026 04:20:31 +0000
X-Mizu-Trace-ID: c787d923fbc5ed10
X-Migadu-Flow: FLOW_OUT
Message-ID: <71bfee63-057b-4d29-b0ae-aca61d6e3abe@linux.dev>
Date: Sat, 5 Dec 2026 12:20:25 +0800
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
Subject: Re: [PATCH v6 02/12] cpuset: introduce partition_disable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-3-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261129024431.2485721-3-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/11/29 10:44, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Add partition_disable() to consolidate updates to key cpuset structures
> during partition disablement, including:
> 1. remote_partition
> 2. effective_xcpus
> 3. partition_root_state
> 4. prs_err
> 
> Key operations performed:
> 1. Cleaning up remote_partition
> 2. Removing exclusive CPUs via partition_xcpus_del()
> 3. Recomputing effective exclusive CPUs mask
> 4. Updating partition state and error status
> 5. Triggering required scheduler domain rebuilds
> 6. Sending partition change notifications
> 7. Propagating the change of the parent's effective_cpus
> 
> Only the CPUs actually granted by the parent are given back, as the
> parent may have shrunk. An invalid partition, or a partition under an
> invalid parent, has already given back its exclusive CPUs, so there is
> nothing to delete. A remote partition gets its CPUs from top_cpuset,
> which owns all the CPUs.
> 
> effective_xcpus is only recomputed when exclusive_cpus is set. With an
> empty exclusive_cpus, it is cleared by reset_partition_data() right
> after, so the sibling scan in compute_excpus() would be wasted work
> under callback_lock.
> 
> The parent is derived from @cs, top_cpuset for a remote partition.
> When a valid partition gives back its CPUs, the change of the parent's
> effective_cpus is propagated to the tasks of the parent and to its
> other children. A member or an invalid partition only has its state
> updated, so that all the callers can call partition_disable()
> directly.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 37b28159d37a..cfad92cf89d6 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1764,6 +1764,67 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
>  	notify_partition_change(cs, old_prs);
>  }
>  
> +/**
> + * partition_disable - Disable partition root state for a cpuset
> + * @cs: The cpuset to disable partition for
> + * @new_prs: New partition root state (should be non-positive)
> + * @prs_err: Error code to set if disabling due to validation failure
> + * @tmp: Temporary masks
> + *
> + * A valid partition gives its CPUs back to its parent (top_cpuset for a
> + * remote partition), and the change is propagated down the hierarchy.
> + */
> +static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
> +					     enum prs_errcode prs_err,
> +					     struct tmpmasks *tmp)
> +{
> +	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
> +	int old_prs = cs->partition_root_state;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(new_prs > 0);
> +	WARN_ON_ONCE(!cpuset_v2());
> +	/*
> +	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
> +	 * which should clear subpartitions_cpus. We should not emit a warning for this
> +	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
> +	 * may already be cleared when disabling a remote partition.
> +	 */
> +	if (!parent)
> +		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
> +			     !cpumask_empty(subpartitions_cpus));
> +
> +	spin_lock_irq(&callback_lock);
> +	cs->remote_partition = false;
> +	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
> +	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
> +		if (parent)
> +			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
> +				    parent->effective_xcpus);
> +		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
> +	}
> +	/*
> +	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
> +	 * empty, as reset_partition_data() clears it below.
> +	 */
> +	if (!cpumask_empty(cs->exclusive_cpus))
> +		compute_excpus(cs, cs->effective_xcpus);
> +	partition_state_update(cs, new_prs, prs_err);
> +	spin_unlock_irq(&callback_lock);
> +	cpuset_force_rebuild();
> +	notify_partition_change(cs, old_prs);
> +
> +	/* A member or an invalid partition owns no CPU, nothing to propagate */
> +	if (old_prs <= 0)
> +		return;
> +
> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
> +	if (!parent)
> +		parent = &top_cpuset;
> +	cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
> +	update_sibling_cpumasks(parent, cs, tmp);
> +}
> +
>  /*
>   * remote_partition_enable - Enable current cpuset as a remote partition root
>   * @cs: the cpuset to update

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
