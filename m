Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082671;
	b=c6uyjmiziOvrS9kLr1S9bMCs+agE6rwXloKfmVQwiivcUoSghgoe22FYu2M4J2P08yxA
	 hsRcI7u5oDwt7gO5vAON/Hh6i8O+wO+s5surjSPXnNlUfpYr5cgSU2DkfxS3g2Nzzb/6F
	 fv0/XbqGhr5K8JDdgYZ23IvOtOrUwr/fBS1mjoqOtFrWqhCzGS2V4lp7HTmX61QkV9Y0P
	 dmsjFS5V8ADLI5Ywk5Cpq+LmvVnCQGN6JVnm/s2lEMy3zI5yQaqNIetBycGttOiL781+r
	 uy2XRhdRryeuUphborz0DHAkktsxUI5DR0DqKb8yvQR8Ku6Ki4PmB994zOjvEeuztDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082671;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=65M/Z+KLEgqgCO7xd9X/3u0ekprnAFj4asgDT1oWb64=;
	b=zR2moeTDdUHqfjRxOBSwoQqn5xFPVc5UmBwpr51vkXnqgg5CJFzMUL38FM1+hTQeXmKs
	 Y/gzFfqTXI11TRjtYgmtlv29Lbn17QUpX7rtw/p2Ok17mdj8MViSBW618UY07dDZ/zzun
	 t3Qba1vnLy1qLJGeBle5+mmlaazQkbTqbfY1Yq2zmoHU10r6eMo0kQuh6hAmkbHMtacom
	 TELzpyL8xmNAbsaCR4CIJw0UqnJl/PGbPrkSav2nOgkmDJE/ImPzpvDk4UORXh583OLKi
	 ZsWU14Fa/BoSZSTvsUWkXehkyV6dJMiWTqLcVl4uSdQgJwyssNsePxjo5SmcDgFECuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcmEUTYY;
	arc=none smtp.remote-ip=91.218.175.144
Received: from out-144.mta0.migadu.com (out-144.mta0.migadu.com [91.218.175.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18363606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcmEUTYY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OgeIiutfht0z1SmiEelSgQIE0/7kS+oi3RmA0xu1ArM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798082668; v=1; x=1798687468;
 b=JcmEUTYYVP0wTrgXNF1EmQACjKj+sc3U6w/H4lnFWRTd6hHxO3Vcre7/15GP5FIit/RUUqhl
 S/cyA8y2+cxzJaQPbJRo6V5YA4uQzTDrW8bW0mb+lKYvAM/BTYZhNWWcEyaoIaaaPLYoTp2GdA3
 /83Y+EvYbfC1SDf4fX3Fzrfo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b6fc7f25994467f0;
	Thu, 24 Dec 2026 03:24:28 +0000
X-Mizu-Trace-ID: b6fc7f25994467f0
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab1f062c-6b33-41dd-98d8-4cc061d89be7@linux.dev>
Date: Thu, 24 Dec 2026 11:24:15 +0800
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
Subject: Re: [PATCH v10 02/14] cpuset: introduce partition_disable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-3-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261212102341.44275-3-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/12 18:23, Ridong Chen 写道:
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
> 5. Triggering scheduler domain rebuilds for a valid partition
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
> When CPUs are given back, the change of the parent's effective_cpus is
> propagated to the tasks of the parent and to its other children. A
> member or an invalid partition only has its state updated, so that all
> the callers can call partition_disable() directly.
> 
> The walk from top_cpuset may reach a remote partition being disabled
> and reset its prs_err, so prs_err is set again after the propagation,
> and the change is notified at the end with the final state.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 65 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 65 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 55d797d8977b..cee437506e5c 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1783,6 +1783,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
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
> +	bool parent_changed = false;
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
> +		parent_changed = !cpumask_empty(cs->effective_xcpus);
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
> +	/* Only a valid partition has a sched domain to remove */
> +	if (old_prs > 0)
> +		cpuset_force_rebuild();
> +
> +	/* Propagate changes in the parent's effective_cpus down the hierarchy */
> +	if (parent_changed) {
> +		if (!parent)
> +			parent = &top_cpuset;
> +		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
> +		update_sibling_cpumasks(parent, cs, tmp);
> +		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
> +		WRITE_ONCE(cs->prs_err, prs_err);
> +	}
> +	notify_partition_change(cs, old_prs);
> +}
> +
>  /*
>   * remote_partition_enable - Enable current cpuset as a remote partition root
>   * @cs: the cpuset to update

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
