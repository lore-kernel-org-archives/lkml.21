Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444414;
	b=fDYYixTvwCoCWfYLDl0n+dOkssfzUDeV2shCjWrJNpFYsYRMoj7sxq4r0fiF5J+rfAsY
	 o9Xx3RtZI9/KcDZ9PaGt8MdUU3tLACEFOZ3qCBX4uncMBp6MsabpPx9gC3rn04nHf4X7r
	 yAwlFuBymo0SjPyr+XDNzZQLbzzji4P2DT842NK7FgTqQFEL3O88Kn9d6wCA5uHDVtC4T
	 iOx8Yu50ZoCngIwIdUjbmPsEZRNK+9SaB340Fa5TIWyNu5jK48CAZd7Pd4GMkeCYlVqLX
	 4Ywt9PCV/azFApc7Mf1Pyp/2yocap9J6M3GkaFNhlnThCEEURbWXRIJ09x03GqWYqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444414;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ph1oZrVOWlJelaOAaSorAR3Pq8pjkLRdCi5EvgZb8QE=;
	b=wOJm/qXNzuRsAx7Nsn3UN3SzVyVfIcAU3gyImixLJKvA+0k6+mSVSnpEQEvb+QfPS+MB
	 ZBURDP7YvGnYPb096qU5ncuz0Rj2jx9pxZpdPethPNu9m4LX54jJrORaz830ia/iNhiEO
	 AHevaHK7GyjaVCUbVv7/OvT9W0fMwXLvr5f50lpPX8seJtx64T0nq1AcJckk8u7p108k9
	 QDyCGoQovDRazis+mBYh3pG5n60chZ7XbebaV/GvRzZrSnDvNdlONj+us/cImqjAd3JOq
	 15cFN7l3omdgcfE83beC4HdZbAnKihRLw/jpCn257STC6LLnCuPyBoc6OFGShT6G8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="AUc7/4uH";
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611D7606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AUc7/4uH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zpKJ904hgONEC8tfNY3i6lCU6ikF2ayDAw1cQr5jLr0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796444411; v=1; x=1797049211;
 b=AUc7/4uHf03prr5Q8qVMBLKjSgmJXadcmLWekX4163/rqIZys14Qy9HoJ5rNLHa6leKFI1O9
 ZjVMJJeQPJeqCizPuWpYTO1vXkXUtDiPDON4kyoprnwfGcLh/9ZtL0hcrmlIEIUha4QjcQbEF3z
 FFrr0ngFIxPWq2Gfqr3c3Rko=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18fa41d5d2b6abb9;
	Sat, 05 Dec 2026 04:20:09 +0000
X-Mizu-Trace-ID: 18fa41d5d2b6abb9
X-Migadu-Flow: FLOW_OUT
Message-ID: <3a00ed1c-0e0e-4583-b711-d6b085c35ae0@linux.dev>
Date: Sat, 5 Dec 2026 12:20:01 +0800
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
Subject: Re: [PATCH v6 01/12] cpuset: introduce partition_enable()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-2-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261129024431.2485721-2-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/11/29 10:44, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Add partition_enable() to consolidate updates to key cpuset structures
> during partition enablement, including:
> 1. remote_partition
> 2. effective_xcpus
> 3. partition_root_state
> 4. prs_err
> 
> Key operations performed:
> 1. Invokes partition_xcpus_add() to assign exclusive CPUs
> 2. Maintains remote partition flag
> 3. Syncs the effective_xcpus mask
> 4. Updates partition_root_state and prs_err
> 5. Triggers scheduler domain rebuilds
> 6. Sends partition change notifications
> 
> This helper also handles the transition between root and isolated
> states of a valid partition. In that case the cpumasks are unchanged
> and only the isolation state of the CPUs in @new_excpus is updated. The
> caller passes the CPUs used by the partition itself, as the CPUs of its
> valid child partitions keep their own state.
> 
> A partition_state_update() helper is added to set partition_root_state
> and prs_err, and to reset the partition data when the new state is not
> a valid partition.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 56 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 45c6a2c99f20..37b28159d37a 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -1708,6 +1708,62 @@ static void compute_effective_nodemask(nodemask_t *new_mems,
>  		nodes_copy(*new_mems, parent->effective_mems);
>  }
>  
> +static void partition_state_update(struct cpuset *cs, int new_prs,
> +				   enum prs_errcode prs_err)
> +{
> +	lockdep_assert_held(&callback_lock);
> +
> +	cs->partition_root_state = new_prs;
> +	WRITE_ONCE(cs->prs_err, prs_err);
> +	if (!is_partition_valid(cs))
> +		reset_partition_data(cs);
> +}
> +
> +/**
> + * partition_enable - Transitions a cpuset to a partition root
> + * @cs: The cpuset to enable partition for
> + * @parent: Parent cpuset of @cs, NULL for remote parent
> + * @new_prs: New partition state to set
> + * @new_excpus: New effective exclusive CPUs mask for the partition, or the
> + *              CPUs whose isolation state changes when switching between
> + *              root and isolated
> + *
> + * Transitions a cpuset to a partition root, only for v2.
> + * It also supports the transition between root and isolated partition.
> + */
> +static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
> +					    int new_prs, struct cpumask *new_excpus)
> +{
> +	int old_prs = cs->partition_root_state;
> +
> +	lockdep_assert_cpuset_lock_held();
> +	WARN_ON_ONCE(new_prs <= 0);
> +	WARN_ON_ONCE(!cpuset_v2());
> +
> +	if (old_prs == new_prs)
> +		return;
> +
> +	spin_lock_irq(&callback_lock);
> +	if (old_prs > 0) {
> +		/*
> +		 * Switch between root and isolated, cpumasks are unchanged.
> +		 * @new_excpus holds the CPUs whose isolation state changes.
> +		 */
> +		isolated_cpus_update(new_prs, new_excpus);
> +	} else {
> +		/* enable partition should only add exclusive cpus */
> +		partition_xcpus_add(new_prs, parent, new_excpus);
> +		/* enable remote partition */
> +		if (!parent)
> +			cs->remote_partition = true;
> +		cpumask_copy(cs->effective_xcpus, new_excpus);
> +	}
> +	partition_state_update(cs, new_prs, PERR_NONE);
> +	spin_unlock_irq(&callback_lock);
> +	cpuset_force_rebuild();
> +	notify_partition_change(cs, old_prs);
> +}
> +
>  /*
>   * remote_partition_enable - Enable current cpuset as a remote partition root
>   * @cs: the cpuset to update

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
