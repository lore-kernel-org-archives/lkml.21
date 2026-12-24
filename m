Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093397;
	b=zKSvV1tzTjpbIyc4PG1Cd11DyvXZael1gRytEAXsmvU8sU0u+14WUfeAtOKjV/802Qs3
	 1QND/k4pdGB/8XhwA+GTYQgIIyGpQDa/cpjtwKIu19cfbZBQJxt8fGRIGTPgpI4ULJIQr
	 cvP75meag07U2DYNmEPxHq9fgJ5LDJfOqCtNfbSQkeubcKpfG29AcEZcfRi9essiy0Tve
	 fFCUq0Ezj1IuVzDCVVqr4VAW/jQiFR+eAyO/AfziWlJVeZJLt6jJX0gTei3st2Jrx1m3B
	 aiGtr8yJC2L3qsfpgyTg+QYrgqVEnksRodFw9Ujs6/2wtXoGeXKTE7bhFmNFEQclyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093397;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IVZHeniH1jefU8kFVFCwuhGoYo7Y9BejKI9tvwlHIlg=;
	b=3MZdxftJNamkd24RYQySV5TTFJr0IvrChtQ9B4xj+SodMiS0tP72ohNE32WXxW7ln3Di
	 hWct7jKXRQBLF0da52YM7zdv6JZk1WoSJ24gU6IwU+Wdsnsk1CgiWmTP4YUTnccVB2f9G
	 u2tRNOQwnCFj13/6zKIhGFeBQ22egQle3tQQn53I0Ba10RwAKXvC7oMgNXZ734H8SzYEP
	 9ExpwrXeFvOlzVlVEBb/+biYMljGjKeQ//1JMS5Sedcr2bza4VXGxtEhc/EOONew6ExUW
	 LZomB6zpuqGb4sbw6hsnwnbZX4Uwqo87cymr5Ht+Q3OR4ZHA9Xpl5F1SV/287SAHxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v5PALSsn;
	arc=none smtp.remote-ip=91.218.175.158
Received: from out-158.mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C02606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v5PALSsn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ccNNRSYdpe+HeEBpLCcOTtHfcUTf2VHdPJCAJX7KyN0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798093392; v=1; x=1798698192;
 b=v5PALSsnZeuVWjqwaCraWZj1CvpiWK/y4tG3P8NUkp/15oiKDAibeQzXWyC5QDU003GCg6Dc
 xOmewj6qi61tGmNIzJYTrb8jZYYaw/L/qKW5rFI9fgGWP8mUn79dP4lcbrawB121omDxjtpwRki
 NXW6k9viwfatDbS3NJcBk+Nw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e946043c313d6bb;
	Thu, 24 Dec 2026 06:23:11 +0000
X-Mizu-Trace-ID: 0e946043c313d6bb
X-Migadu-Flow: FLOW_OUT
Message-ID: <8d10ebd2-5d5c-4329-bc71-d19e3cd61ac0@linux.dev>
Date: Thu, 24 Dec 2026 14:23:00 +0800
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
Subject: Re: [PATCH v10 07/14] cpuset: introduce validate_local_partition()
To: Ridong Chen <ridong.chen@linux.dev>, Waiman Long <longman@redhat.com>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 Guopeng Zhang <zhangguopeng@kylinos.cn>, Ridong Chen <chenridong@xiaomi.com>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-8-ridong.chen@linux.dev>
Content-Language: en-US
From: Guopeng Zhang <guopeng.zhang@linux.dev>
In-Reply-To: <20261212102341.44275-8-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/12 18:23, Ridong Chen 写道:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> Add validate_local_partition() to check the requirements of a local
> partition in one place, so that local partition enablement and update
> can share it:
> 
> 1. The parent must be a valid partition root, otherwise PERR_INVPARENT
>    or PERR_NOTPART is returned.
> 2. If the effective exclusive CPUs are empty, return PERR_CPUSEMPTY
>    if both cpuset.cpus and cpuset.cpus.exclusive are empty, or
>    PERR_NOCPUS as the parent has no CPU to give, rather than reporting
>    an invalid cpu list. The update path without a new cpumask already
>    reported PERR_NOCPUS for this case. The enable path reported
>    PERR_INVCPUS, though the cpu list written by the user is not
>    invalid.
> 3. A root partition is not allowed under an isolated parent.
> 4. validate_partition() for the common checks, including the
>    housekeeping conflict and tasks_nocpu_error() checks.
> 
> It is marked __maybe_unused until local_partition_enable() starts to
> use it in the next patch.
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  kernel/cgroup/cpuset.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index d17590da73d0..f7f9fbc11b71 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -2017,6 +2017,41 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
>  	partition_disable(cs, -prs, cs->prs_err, tmp);
>  }
>  
> +/**
> + * validate_local_partition - Validate for local partition
> + * @cs: Target cpuset to validate
> + * @new_prs: New partition root state to validate
> + * @excpus: New effective exclusive CPUs mask to validate
> + * @delmask: CPUs to be removed from @cs, can be NULL
> + *
> + * Return: PERR_NONE if validation passes, appropriate error code otherwise
> + */
> +static enum prs_errcode __maybe_unused
> +validate_local_partition(struct cpuset *cs, int new_prs,
> +			 struct cpumask *excpus, struct cpumask *delmask)
> +{
> +	struct cpuset *parent = parent_cs(cs);
> +
> +	/* The parent must be a partition root */
> +	if (!is_partition_valid(parent)) {
> +		return is_partition_invalid(parent)
> +			? PERR_INVPARENT : PERR_NOTPART;
> +	}
> +
> +	/*
> +	 * Report the empty user cpumasks instead of an invalid cpu list,
> +	 * otherwise the parent has no CPU to give.
> +	 */
> +	if (cpumask_empty(excpus))
> +		return xcpus_empty(cs) ? PERR_CPUSEMPTY : PERR_NOCPUS;
> +
> +	/* A root partition is not allowed under an isolated parent */
> +	if (new_prs == PRS_ROOT && parent->partition_root_state == PRS_ISOLATED)
> +		return PERR_ISOPARENT;
> +
> +	return validate_partition(cs, parent, new_prs, excpus, delmask);
> +}
> +
>  /**
>   * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
>   * @cs:      The cpuset that requests change in partition root state

Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>

Thanks,
Guopeng
