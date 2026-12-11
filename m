Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955093;
	b=01aVMfSWdTGfcQUQM9ekC5MZQ2FWH587R2wn4zO6uKlLx6fvHbOJsvs2SaCQEDZomu+f
	 dK0BJ1IobDqfSawiqt4usxENq6IWMsGrEOL+eAZ9NSVy1HaZ3HOPHy8LrjVYy77q79NXF
	 oG8m3PlRKP2mJnxP0YgOOkpSM5Hy6GXbbKGMy1b6nUftOoctSDZ7yumC3vzDaz+XczvDQ
	 0EFyP5fL2N+ErukulMZGJyRDAHSGEozWn6UGfu3p62QIC4EISij/ar8QnlJ2zC5LtjyE/
	 2FYtmBh7MKHgVvNry4ZrO8GXgxbjvuAQ+LK00/Z5+qZPsTUxaMD5bLfxuuksQo81Rzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955093;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=PWRA1gs/VoroAPBsbs6hyzMPAkUvlmzD/fFqQtuGng4=;
	b=NCx7kdq28fL7hPe19AwRzoQaC2RurNFq2SoZQnaWyJeamYHwGo1mGHHsNegAji5DBWvJ
	 HQ8l76Sj4h9wNwE9mz4krzZ+2XW2dyhv9Ld9MmnfGzDfRx5WcXofo0RxBu+z89U261NT/
	 YkifwW4Rooj4E7tIni7KAPSu1jq5sVhE9w8oddSAAuJOS9+95BexklZbUYdaRzzPZ92+6
	 cbvNJNq56di0oa66ZsRq9IjNHZ4qzkUgY++j22QdL4mGQtmos5HuucChFIp/LdHcVOHja
	 XR1+AJBa0LzSX0JUl32+ecISARpdNES7J+yonu+OkARRh2My9L7b4Qv/reByKncFSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d+gSA0h9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A83606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d+gSA0h9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796955093;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PWRA1gs/VoroAPBsbs6hyzMPAkUvlmzD/fFqQtuGng4=;
	b=d+gSA0h9gFs9tyyxvy/R0jfYQwvUtYxKXF8bOlnlRys9tI7xhnKvyiohxx4njg5gCJnPHO
	n6HwtJ8EmldT2pRWS22OLyb3rQcBEQe1Obqf4ACadBlGkXyqr87iBgX/qOlBiciisA2v77
	NaK75GNIjeGwSS2tv8ZJ7Mdl4RE+kog=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-553-aTHBfbhuMd2uaqEJSkX6mA-1; Fri,
 11 Dec 2026 02:11:28 +0000
X-MC-Unique: aTHBfbhuMd2uaqEJSkX6mA-1
X-Mimecast-MFC-AGG-ID: aTHBfbhuMd2uaqEJSkX6mA_1796955087
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66816180049F;
	Fri, 11 Dec 2026 02:11:26 +0000 (UTC)
Received: from [100.91.18.181] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EAB091956086;
	Fri, 11 Dec 2026 02:11:24 +0000 (UTC)
Message-ID: <bf3ab743-e282-4cf8-80a1-cad5c1da45ca@redhat.com>
Date: Thu, 10 Dec 2026 21:11:24 -0500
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
Subject: Re: [PATCH v2 1/2] cgroup/cpuset: Separate v1 and v2 sibling
 exclusivity checks
To: Chuyi Zhou <zhouchuyi@bytedance.com>, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, ridong.chen@linux.dev
Cc: linux-kernel@vger.kernel.org
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
 <a0c119bb5efc26662fd0c13116d4834553992278.1796886868.git.zhouchuyi@bytedance.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <a0c119bb5efc26662fd0c13116d4834553992278.1796886868.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/10/26 7:39 AM, Chuyi Zhou wrote:
> validate_change() selects the CPU exclusivity rules for each sibling
> and checks memory exclusivity on both hierarchies. On v1, exclusivity
> depends on flags and the allowed CPU and memory masks. On v2, the
> proposed exclusive CPU mask must be disjoint from each sibling's
> exclusive CPU mask. If the proposed mask changes, it must also leave at
> least one allowed CPU for each sibling with a nonempty allowed CPU mask.
>
> Select the hierarchy once before walking the siblings. Move the v1
> CPU and memory checks into cpuset-v1.c and keep the v2 CPU checks
> together in cpuset.c. Use cpuset_v2() so v1 mounts with the
> cpuset_v2_mode option retain their v1 exclusivity rules.
>
> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
> Link: https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
>   kernel/cgroup/cpuset-internal.h |  6 +--
>   kernel/cgroup/cpuset-v1.c       | 36 +++++++++----
>   kernel/cgroup/cpuset.c          | 92 +++++++++++++--------------------
>   3 files changed, 64 insertions(+), 70 deletions(-)
>
> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
> index b1c8f8fc2edf..84a67bfeae5b 100644
> --- a/kernel/cgroup/cpuset-internal.h
> +++ b/kernel/cgroup/cpuset-internal.h
> @@ -322,7 +322,7 @@ void cpuset1_hotplug_update_tasks(struct cpuset *cs,
>   			    struct cpumask *new_cpus, nodemask_t *new_mems,
>   			    bool cpus_updated, bool mems_updated);
>   int cpuset1_validate_change(struct cpuset *cur, struct cpuset *trial);
> -bool cpuset1_cpus_excl_conflict(struct cpuset *cs1, struct cpuset *cs2);
> +bool cpuset1_siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial);
>   void cpuset1_init(struct cpuset *cs);
>   void cpuset1_online_css(struct cgroup_subsys_state *css);
>   int cpuset1_generate_sched_domains(cpumask_var_t **domains,
> @@ -337,8 +337,8 @@ static inline void cpuset1_hotplug_update_tasks(struct cpuset *cs,
>   			    bool cpus_updated, bool mems_updated) {}
>   static inline int cpuset1_validate_change(struct cpuset *cur,
>   				struct cpuset *trial) { return 0; }
> -static inline bool cpuset1_cpus_excl_conflict(struct cpuset *cs1,
> -					struct cpuset *cs2) { return false; }
> +static inline bool cpuset1_siblings_excl_conflict(struct cpuset *cur,
> +						  struct cpuset *trial) { return false; }
>   static inline void cpuset1_init(struct cpuset *cs) {}
>   static inline void cpuset1_online_css(struct cgroup_subsys_state *css) {}
>   static inline int cpuset1_generate_sched_domains(cpumask_var_t **domains,
> diff --git a/kernel/cgroup/cpuset-v1.c b/kernel/cgroup/cpuset-v1.c
> index e64bbf181faf..babea80f3927 100644
> --- a/kernel/cgroup/cpuset-v1.c
> +++ b/kernel/cgroup/cpuset-v1.c
> @@ -382,21 +382,35 @@ int cpuset1_validate_change(struct cpuset *cur, struct cpuset *trial)
>   	return ret;
>   }
>   
> -/*
> - * cpuset1_cpus_excl_conflict() - Check if two cpusets have exclusive CPU conflicts
> - *                                to legacy (v1)
> - * @cs1: first cpuset to check
> - * @cs2: second cpuset to check
> +/**
> + * cpuset1_siblings_excl_conflict - Check v1 sibling CPU and memory exclusivity
> + * @cur:	Cpuset being updated, which must have a parent
> + * @trial:	Copy of @cur with the proposed changes
>    *
> - * Returns: true if CPU exclusivity conflict exists, false otherwise
> + * If either cpuset is CPU-exclusive, their allowed CPU masks must be
> + * disjoint. If either is memory-exclusive, their allowed memory nodes
> + * must be disjoint.
>    *
> - * If either cpuset is CPU exclusive, their allowed CPUs cannot intersect.
> + * Context: Caller holds cpuset_mutex and rcu_read_lock().
> + * Return: %true if @trial conflicts with an online sibling, %false otherwise.
>    */
> -bool cpuset1_cpus_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
> +bool cpuset1_siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
>   {
> -	if (is_cpu_exclusive(cs1) || is_cpu_exclusive(cs2))
> -		return cpumask_intersects(cs1->cpus_allowed,
> -					  cs2->cpus_allowed);
> +	struct cgroup_subsys_state *css;
> +	struct cpuset *sibling;
> +
> +	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
> +		if (sibling == cur)
> +			continue;
> +
> +		if ((is_cpu_exclusive(trial) || is_cpu_exclusive(sibling)) &&
> +		    cpumask_intersects(trial->cpus_allowed, sibling->cpus_allowed))
> +			return true;
> +
> +		if ((is_mem_exclusive(trial) || is_mem_exclusive(sibling)) &&
> +		    nodes_intersects(trial->mems_allowed, sibling->mems_allowed))
> +			return true;
> +	}
>   
>   	return false;
>   }
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 2a34edc4ae13..8dd92b2be967 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -706,39 +706,49 @@ static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
>   }
>   
>   /**
> - * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
> - * @trial:	the trial cpuset to be checked
> - * @sibling:	a sibling cpuset to be checked against
> - * @xcpus_changed: set if exclusive_cpus has been set
> + * siblings_excl_conflict - Check a cpuset change for sibling conflicts
> + * @cur:	Cpuset being updated, which must have a parent
> + * @trial:	Copy of @cur with the proposed changes
>    *
> - * Returns: true if CPU exclusivity conflict exists, false otherwise
> + * On v2, siblings' explicit exclusive CPU masks must be disjoint. A change
> + * to the exclusive mask must also leave at least one allowed CPU for each
> + * sibling with a nonempty allowed CPU mask.
>    *
> - * Conflict detection rules:
> - *  o cgroup v1
> - *    See cpuset1_cpus_excl_conflict()
> - *  o cgroup v2
> - *    - The exclusive_cpus values cannot overlap.
> - *    - New exclusive_cpus cannot be a superset of a sibling's cpus_allowed.
> + * Context: Caller holds cpuset_mutex and rcu_read_lock().
> + * Return: %true if @trial conflicts with an online sibling, %false otherwise.
>    */
> -static inline bool cpus_excl_conflict(struct cpuset *trial, struct cpuset *sibling,
> -				      bool xcpus_changed)
> +static bool siblings_excl_conflict(struct cpuset *cur, struct cpuset *trial)
>   {
> +	struct cgroup_subsys_state *css;
> +	struct cpuset *sibling;
> +	bool xcpus_changed;
> +
>   	if (!cpuset_v2())
> -		return cpuset1_cpus_excl_conflict(trial, sibling);
> +		return cpuset1_siblings_excl_conflict(cur, trial);
>   
> -	/* The cpus_allowed of a sibling cpuset cannot be a subset of the new exclusive_cpus */
> -	if (xcpus_changed && !cpumask_empty(sibling->cpus_allowed) &&
> -	    cpumask_subset(sibling->cpus_allowed, trial->exclusive_cpus))
> -		return true;
> +	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
>   
> -	/* Exclusive_cpus cannot intersect */
> -	return cpumask_intersects(trial->exclusive_cpus, sibling->exclusive_cpus);
> -}
> +	/*
> +	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
> +	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
> +	 */
> +	if (cs_is_member(cur) && !xcpus_changed &&
> +	    cpumask_empty(trial->exclusive_cpus))
> +		return false;
> +
> +	cpuset_for_each_child(sibling, css, parent_cs(cur)) {
> +		if (sibling == cur)
> +			continue;
> +
> +		/* New exclusive CPUs must leave siblings with allowed CPUs. */
> +		if (xcpus_changed && !cpumask_empty(sibling->cpus_allowed) &&
> +		    cpumask_subset(sibling->cpus_allowed, trial->exclusive_cpus))
> +			return true;
> +
> +		if (cpumask_intersects(trial->exclusive_cpus, sibling->exclusive_cpus))
> +			return true;
> +	}
>   
> -static inline bool mems_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
> -{
> -	if ((is_mem_exclusive(cs1) || is_mem_exclusive(cs2)))
> -		return nodes_intersects(cs1->mems_allowed, cs2->mems_allowed);
>   	return false;
>   }
>   
> @@ -764,9 +774,6 @@ static inline bool mems_excl_conflict(struct cpuset *cs1, struct cpuset *cs2)
>   
>   int validate_change(struct cpuset *cur, struct cpuset *trial)
>   {
> -	struct cgroup_subsys_state *css;
> -	struct cpuset *c, *par;
> -	bool xcpus_changed;
>   	int ret = 0;
>   
>   	rcu_read_lock();
> @@ -780,8 +787,6 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
>   	if (cur == &top_cpuset)
>   		goto out;
>   
> -	par = parent_cs(cur);
> -
>   	/*
>   	 * We can't shrink if we won't have enough room for SCHED_DEADLINE
>   	 * tasks. This check is not done when scheduling is disabled as the
> @@ -805,32 +810,7 @@ int validate_change(struct cpuset *cur, struct cpuset *trial)
>   	    !cpuset_cpumask_can_shrink(cur->effective_cpus, user_xcpus(trial)))
>   		goto out;
>   
> -	xcpus_changed = !cpumask_equal(cur->exclusive_cpus, trial->exclusive_cpus);
> -
> -	/*
> -	 * On v2 an unchanged, empty exclusive CPU mask cannot conflict with
> -	 * a sibling's CPU masks. Only the top cpuset is memory-exclusive.
> -	 */
> -	if (cpuset_v2() && cs_is_member(cur) && !xcpus_changed &&
> -	    cpumask_empty(trial->exclusive_cpus))
> -		goto valid;
> -
> -	/*
> -	 * If either I or some sibling (!= me) is exclusive, we can't
> -	 * overlap. exclusive_cpus cannot overlap with each other if set.
> -	 */
> -	ret = -EINVAL;
> -	cpuset_for_each_child(c, css, par) {
> -		if (c == cur)
> -			continue;
> -		if (cpus_excl_conflict(trial, c, xcpus_changed))
> -			goto out;
> -		if (mems_excl_conflict(trial, c))
> -			goto out;
> -	}
> -
> -valid:
> -	ret = 0;
> +	ret = siblings_excl_conflict(cur, trial) ? -EINVAL : 0;
>   out:
>   	rcu_read_unlock();
>   	return ret;
Reviewed-by: Waiman Long <longman@redhat.com>

