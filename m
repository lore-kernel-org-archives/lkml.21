Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609642;
	b=FsOamqYUjnBr0gDjNSArjBzj710x9XmPh9woQpCXEQWjndc34GnjJGreZZFTjoLPKcAp
	 WWJLkjbLc8Dxon1lsjcs9eJ9lAucJ2VLv200x1XN74s67MLBJkICdRZhjF1dhSjGssNVy
	 o6WRvUve65m58KbLFxL2EYLf8nGrwPVwoXnugp+yuALb6Iyyf/XfAU9f9uKhYcDNqCCRY
	 ph3mhhn4DPGfxcBbiHdtMaZzcjko6tXx+K6absi8CtFYSIRkmJlCq2cyqkLxddFizJhcB
	 s/QvzOH2DXH6D1wuJzXGs0wlX6AkN8ICqqx0hDTzJwbfodsN4a/mhUe/2BGvMNcUoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609642;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tOhnY3CLzw9gBiX/fhfUsGGgAa3Dk10K76Pke5gXTa4=;
	b=prUqlhRt33nyuS8/RbEgKCRnuN4mlohyl/cIhvJhTqDefkkSvJZZHV9lYU3g3U+gU9r8
	 owj/NDseWmNfuja9NWOjCYZN9gscX4CoJrJbDtu4pZO5/mtaaSrWcX2ozC6Yj/UMkKw9k
	 jakAN8uq6i8vPWG3ZV8bLCOA6KJUdBzbRdfsngqLVfjSDX61GUgv4G2NHrDMaf1AVzfDH
	 X6fHV7A8FId2jbtouzjf7LC3n+DeZt65fvtAsCOnun7NFukULlC5fbWFxygxq53X8hi5F
	 ihuWHxW9LjVNDWRf907T365wvpX0fMZmSQrPoBkdiDJhXUgSZ4+bhg2Dr3R4QEDr6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JnAcmbxr;
	arc=none smtp.remote-ip=91.218.175.249
Received: from mta0.migadu.com (out-249.mta0.migadu.com [91.218.175.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5865606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5865606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JnAcmbxr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4ZS8P3FiI5Ut4m5VQIDzgJcSG3jLNCzGxmiB3nznuDc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796609639; v=1; x=1797214439;
 b=JnAcmbxrtGCWyKxBBeMr8CprU9sGNEtXXgYIeoYtcyfZiZKKFcbC5RAiLb7sZXEL7opLH+nP
 JBa84e9TLrp8vRwJ93Om6O1TXjaqnLn2+LGf5hqkHDju52DMk8DEpE2PaeEsCowqPYRaENx1oPv
 jKxtO1e8oVeQ63UltD/MNwjQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 39c97a58565e4e2b;
	Mon, 07 Dec 2026 02:13:59 +0000
X-Mizu-Trace-ID: 39c97a58565e4e2b
X-Migadu-Flow: FLOW_OUT
Message-ID: <2d172d42-ba30-4dbd-b1dd-aaeab2057f28@linux.dev>
Date: Mon, 7 Dec 2026 10:13:51 +0800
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
Subject: Re: [PATCH v6 07/12] cpuset: introduce validate_local_partition()
To: Guopeng Zhang <guopeng.zhang@linux.dev>, Waiman Long
 <longman@redhat.com>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?=
 <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
 <20261129024431.2485721-8-ridong.chen@linux.dev>
 <d37d8936-ca87-4876-990b-9222d4b0562f@linux.dev>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <d37d8936-ca87-4876-990b-9222d4b0562f@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/5/2026 3:51 PM, Guopeng Zhang wrote:
> 
> 
> 在 2026/11/29 10:44, Ridong Chen 写道:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> Add validate_local_partition() to check the requirements of a local
>> partition in one place, so that local partition enablement and update
>> can share it:
>>
>> 1. The parent must be a valid partition root, otherwise PERR_INVPARENT
>>     or PERR_NOTPART is returned.
>> 2. If both cpuset.cpus and cpuset.cpus.exclusive are empty, return
>>     PERR_CPUSEMPTY rather than reporting an invalid cpu list.
>> 3. A root partition is not allowed under an isolated parent.
>> 4. Optionally, the user exclusive CPUs must not overlap with any
>>     sibling. A valid partition has passed this check already, so it is
>>     only needed when an invalid partition is to become valid again.
>> 5. validate_partition() for the common checks, including the
>>     housekeeping conflict and tasks_nocpu_error() checks.
>>
>> It is marked __maybe_unused until local_partition_enable() starts to
>> use it in the next patch.
>>
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
>>   kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 61 insertions(+)
>>
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 39d5b56f14b0..a3b3a3fe63ff 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
>> @@ -1989,6 +1989,67 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
>>   	partition_disable(cs, -prs, cs->prs_err, tmp);
>>   }
>>   
>> +static bool is_user_xcpus_exclusive(struct cpuset *cs)
>> +{
>> +	struct cpuset *parent = parent_cs(cs);
>> +	struct cgroup_subsys_state *css;
>> +	struct cpuset *child;
>> +	bool exclusive = true;
>> +
>> +	rcu_read_lock();
>> +	cpuset_for_each_child(child, css, parent) {
>> +		if (child == cs)
>> +			continue;
>> +		if (!cpusets_are_exclusive(cs, child)) {
>> +			exclusive = false;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>> +	return exclusive;
>> +}
>> +
>> +/**
>> + * validate_local_partition - Validate for local partition
>> + * @cs: Target cpuset to validate
>> + * @new_prs: New partition root state to validate
>> + * @excpus: New effective exclusive CPUs mask to validate
>> + * @excl_check: Flag to enable exclusive CPUs ownership validation
>> + * @tmp: Temporary masks
>> + *
>> + * Return: PERR_NONE if validation passes, appropriate error code otherwise
>> + *
>> + * Important: The caller must ensure that @cs's cpu mask is updated before
>> + * invoking this function when exclusive CPU validation is required.
>> + */
>> +static enum prs_errcode __maybe_unused
>> +validate_local_partition(struct cpuset *cs, int new_prs,
>> +			 struct cpumask *excpus, bool excl_check,
>> +			 struct tmpmasks *tmp)
>> +{
>> +	struct cpuset *parent = parent_cs(cs);
>> +
>> +	/* The parent must be a partition root */
>> +	if (!is_partition_valid(parent)) {
>> +		return is_partition_invalid(parent)
>> +			? PERR_INVPARENT : PERR_NOTPART;
>> +	}
>> +
>> +	/* Report the empty user cpumasks instead of an invalid cpu list */
>> +	if (cpumask_empty(excpus) && xcpus_empty(cs))
>> +		return PERR_CPUSEMPTY;
>> +
>> +	/* A root partition is not allowed under an isolated parent */
>> +	if (new_prs == PRS_ROOT && parent->partition_root_state == PRS_ISOLATED)
>> +		return PERR_ISOPARENT;
>> +
>> +	if (excl_check && !is_user_xcpus_exclusive(cs))
>> +		return PERR_NOTEXCL;
>> +
>> +	return validate_partition(cs, parent, new_prs, excpus,
>> +				  tmp ? tmp->delmask : NULL);
> 
> Hi Ridong,
> 
> I noticed that in this series, the last argument of
> validate_local_partition() is NULL in the enable path and tmp in the
> update path. When tmp is non-NULL, the function only uses tmp->delmask.
> 
> Would it make sense to take a struct cpumask *delmask directly instead
> of struct tmpmasks *tmp? The enable path could still pass NULL, while
> the update path could pass tmp->delmask directly.
> 
> Would this make the interface clearer about which CPU mask is actually
> needed?
> 

Hi Guopeng,

Thank you for you reviews.

Good point, only the delmask is needed. Will pass it directly in v7.

> 
>> +}
>> +
>>   /**
>>    * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>>    * @cs:      The cpuset that requests change in partition root state
> 

-- 
Best regards
Ridong

