Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919193;
	b=EevcedwoZdcvhZ+Wd27Kl/TDs6Ekc4R42qVtLDMvNNv67m62Ow1IdVaS/+lVqjsy6tj0
	 +ZNIap7jrXQsrWucvIOwQlnzj839b8Pouxttl8qroAiZOA1Ky4RWPe24ApOXCG6JYCh8l
	 juXaWJcfcdjnrCwcJtF5QC7CPiu/U4OnZPWdo/b3689WS8wfNPdcrGpq7qBSqOc3zG2+E
	 BAMdwb1+OWvY/RMJRDdISvi3QZRN4FyUspAx2hCQUeh0Kojo/c5epp/G6pRiQq+87Hf0i
	 mEWDkGL9dmaqscIq5MAC1MOp098pldPwvIird5BU6aOSbfTtpZ+hUaLERYtnllBoAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919193;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XwU6/RO9/GjzdcZVaZQSECAihLDDvDZ43plUoDogGdA=;
	b=ht0XrUEadtvjPK2TVnBQdTzrmid6nm9aeGbhuak6sZvzsZhH19eD5PJYM0RlCCQMugGN
	 IZe/uIJjjPQ50zsoEM9eSZPkVipBkqCcsctFQdKEceAW+2t9Ccw/7dzThTA08IEtF9Xns
	 eY+sP7iop7y1jwTKallmmGvOIGQDqDQuSSz11xGcaZHrbV2zRwKA1c9kqXxl4ltGUQSKH
	 qK0wOvPjlK/We98+6ZHgBPLXbY2iyBbzEdjY0i9u7Ir0SGH/NeOCijhdkj5AmikpnvPCf
	 Igm7PAzt4WDmV8tF0GkLpCsSW2V5TlRF8qGPagKE3jD9zJlFXzxzaRqCEfuD9kWZyZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fgfc58C6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD772606A31A;
	Thu, 10 Dec 2026 16:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fgfc58C6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F881F0092B;
	Thu, 10 Dec 2026 16:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919193;
	bh=XwU6/RO9/GjzdcZVaZQSECAihLDDvDZ43plUoDogGdA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fgfc58C6Bd/M9IpUO84DmR6UPWIykqlk0mzd2rT441GHlIRnzadz1thN6PiPEA6I9
	 VmL0qBfNKcABy/UinqSFphQGVJtGG5jetPxHB8pFeOxk4tC11/2WbIE/t0+oKSUKvv
	 J89JRPuys2PliNALuAMkPvEuGCDEW8DMHROtZjgzdd+7D7Efb5bPIBzzBuncEPnFAF
	 FEaKnViT6u9d8teJB7cihaaZ1YVhoNpOCKSBwVtLjDc01BAf1YgN+vao3XKy9Li1PQ
	 cHMEiKlGGHx588xVIbvMDnSWOBNmjQQSsLpfoQdsSVgpHVpPmnuWlczlgA5rUsWhqz
	 q4uS9w7ADVdOA==
Subject: Re: [PATCH net-next v2 1/4] ipv6: base dst ownership on
 RT6_LOOKUP_F_DST_NOREF only
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Thu, 10 Dec 2026 16:13:12 +0000
Message-ID: <179691919222.3148.10692538791575960972@kernel.org>
In-Reply-To: <d3946f136dbadcee6b24ca93e085f26353110fb3.1796746099.git.ralf@mandelbit.com>
References: <d3946f136dbadcee6b24ca93e085f26353110fb3.1796746099.git.ralf@mandelbit.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ipv6: deferred release in ip6_pol_route() triggers GC
  thrashing on KNOWN_NH

--

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -2310,12 +2325,14 @@ struct rt6_info *ip6_pol_route(struct net *net, struct fib6_table *table,
>  		rt = ip6_rt_cache_alloc(&res, &fl6->daddr, NULL);
>  
>  		if (rt) {
> -			/* 1 refcnt is taken during ip6_rt_cache_alloc().
> -			 * As rt6_uncached_list_add() does not consume refcnt,
> -			 * this refcnt is always returned to the caller even
> -			 * if caller sets RT6_LOOKUP_F_DST_NOREF flag.
> -			 */
>  			rt6_uncached_list_add(rt);
> +			/* A RT6_LOOKUP_F_DST_NOREF caller does not inherit the
> +			 * reference ip6_rt_cache_alloc returned. Dropping it
> +			 * after a grace period keeps the dst alive for the
> +			 * caller's RCU section.
> +			 */
> +			if (flags & RT6_LOOKUP_F_DST_NOREF)
> +				rt6_dst_release_deferred(rt);
>  			rcu_read_unlock();
>  
>  			return rt;

[Severity: Medium]
The commit message mentions the extra RCU callback per clone, but I
think the deferred release has a larger side effect than that.

ip6_rt_cache_alloc() allocates the clone with ip6_dst_alloc(..., 0),
i.e. without DST_NOCOUNT. Every clone is therefore counted in
net->ipv6.ip6_dst_ops until its last reference is dropped. Before this
patch the allocation reference went to the caller. On most devices
(IFF_XMIT_DST_RELEASE) the skb_dst_drop() in __dev_queue_xmit() dropped
it right away, so the counter stayed close to zero.

With this change the final reference is only dropped from
rt6_dst_release_rcu(). Every clone now stays counted for at least a
full grace period, whether the caller took its own reference
(ip6_route_output_flags()) or not (seg6_lookup_any_nexthop()).

On FLOWI_FLAG_KNOWN_NH paths with an on-link nexthop this happens per
packet. That covers SRv6 End.X and End.DX6, nf_dup_ipv6_route(), IPVS
with IP_VS_RT_MODE_KNOWN_NH, and rawv6_sendmsg() with IPV6_HDRINCL.
Once more than gc_thresh (1024) clones are allocated per grace period,
dst_alloc() calls ip6_dst_gc() on every allocation.

Even when ip6_rt_gc_min_interval rate limits the actual GC,
ip6_dst_gc() still writes net->ipv6.ip6_rt_gc_expire on each call.
That field shares a cacheline with read-mostly routing fields in
struct netns_ipv6, such as fib6_main_tbl and fib6_has_custom_rules.
All IPv6 lookups in the namespace then see the cacheline bouncing.

The GC can't help here either. These clones live only on the uncached
list, not in the exception table, so fib6 GC never frees them. The
counter stays above the threshold and ip6_rt_gc_expire decays to its
floor. fib6 GC then runs every ip6_rt_gc_min_interval, taking tb6_lock
and aging out unrelated, still valid exceptions early.

Would it make sense to allocate the uncached KNOWN_NH clones with
DST_NOCOUNT, the way ip6_rt_pcpu_alloc() does for per-CPU routes, while
leaving the PMTU/redirect exception clones counted? Or is there a
reason they need to be counted against gc_thresh?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796746099.git.ralf%40mandelbit.com
