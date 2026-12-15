Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321904;
	b=35HqobfcEclZIkA+Il5O4JLuJeYOtL5nePjQDigL7dCvWrNUaL2MFsKPqGj29clNjBfu
	 mtDBayiIlFQ5kQnMw1/xyED57w0BffedJ1ujpcPWhHOcMdSiJDERKGet+juB56lBytdqs
	 ebvhMbHcIMRvyL56FZtU1SIBQnMm/3kqQkRsJM7Srs+/T/mgBuJtl3dACbH42TsWsKNEQ
	 wRVOGB5fk3llDjJARFr3VYIZ9t1daQLbE09v8dqCDjB36i0ne9YJKISUI10TaT49pH/au
	 fBjaTQyD7OBgo8uNsgGZ7h9/b6StFoursqssOap1CJ4eC/tB42wnFB7Cyam1Wib3vIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321904;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZxvDXc+CbvzpyF9GPKxfcD5FMCpmgyFkRmDNpZg3HO8=;
	b=Ws2keYNVuNkUFbC9VaYcjKvQTXUJxqnoTLi4yQRefT9jGRq49AEi/2VC9cEO49Znv5Fp
	 m5202wpU58Eu1aiFKMRjAcTh3EaRPJ+jf0jvxexDT42/H+jwhqC/FIFp5UJjqvBEzInHD
	 XD1UHAKqWtYNB+FxhJQiP48HM3ig0DTjg3z0XRXxlndojamnecjs3DAK7V3Cx/DuFHz24
	 yLtMvKftYIdOa4+jgK4h+ejdlJztjGXe1wTmt6GfCE5qX479jbsk5z2G7eIsZ/wkqpNnG
	 SAPk4iWu2q1cXt6wjHxyNSOhT2XYxd3/pi1S6zUMBOD6OIKmkGN876GO+yXGinDgbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VftakZR0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D7B606A322;
	Tue, 15 Dec 2026 08:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VftakZR0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446CC1F00936;
	Tue, 15 Dec 2026 08:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321904;
	bh=ZxvDXc+CbvzpyF9GPKxfcD5FMCpmgyFkRmDNpZg3HO8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VftakZR0hsDFpwvXyQm0sw1YrYSQXeQVxpA+HVQBREbtEpMENxyujFGvSG4SCnGyL
	 a4UhC4H4wRyPAC1RBSJ/S9auBAa/hUfWSTRpccC4gEkJc+V5MEj0JYwOuMSLOr0MnS
	 l+wLJuXcEXw9IPZp7iyLgirq3eO3ZlXVUCnkg/X86gLwY7WQ9AcQHmFw7ZiD1276G/
	 2g1CDLn9uy6lojxeV/EHSWFhpuwu0XzqRK/D8yEqPRWKT1Jedy44YLhSbyv5O0P2uF
	 uec5mFzzbvteGjd91rx9H4XPGJ1Rxtws+yCkckF15j8SDIFf5NOPkSfx2zPRMC847p
	 sSy7Vcew4tunA==
Subject: Re: [PATCH net-next v3 4/4] ipv6: keep a superseded pcpu dst working
 until its holders notice
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Tue, 15 Dec 2026 08:05:02 +0000
Message-ID: <179732190281.3136.8361322956284506500@kernel.org>
In-Reply-To: <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
References: <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix leaves a sibling path that still blackholes superseded
  IPv6 per-CPU dsts.
- [Low] A comment in __fib6_drop_pcpu_from() (net/ipv6/ip6_fib.c:1031) is
  now stale.

--

ipv6: keep a superseded pcpu dst working until its holders notice

This changes rt6_get_pcpu_route() so a stale per-CPU dst of a route that
uses a nexthop object is no longer blackholed with dst_dev_put(). The dst
that was found stale is taken out of its slot with try_cmpxchg(). Its
rt->from reference is released, and it goes on the uncached list so that
rt6_uncached_list_flush_dev() can detach it when the device is
unregistered.

Link: https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index c77c209afef21..03ecb26c1f9d4 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1495,14 +1495,16 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
>  	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);
>  
>  	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
> -		struct rt6_info *prev, **p;
> +		struct fib6_info *from;
> +		struct rt6_info **p;
>  
>  		p = this_cpu_ptr(res->nh->rt6i_pcpu);
>  		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
> -		prev = xchg(p, NULL);
> -		if (prev) {
> -			dst_dev_put(&prev->dst);
> -			dst_release(&prev->dst);
> +		if (try_cmpxchg(p, &pcpu_rt, NULL)) {
> +			from = unrcu_pointer(xchg(&pcpu_rt->from, NULL));

[Severity: Low]

This isn't a bug, but are the comments in __fib6_drop_pcpu_from() in
net/ipv6/ip6_fib.c now out of date?

net/ipv6/ip6_fib.c:__fib6_drop_pcpu_from() {
    ...
		/* Paired with xchg() in rt6_get_pcpu_route() */
		pcpu_rt = READ_ONCE(*ppcpu_rt);

		/* only dropping the 'from' reference if the cached route
		 * is using 'match'. The cached pcpu_rt->from only changes
		 * from a fib6_info to NULL (ip6_dst_destroy); it can never
		 * change from one fib6_info reference to another
		 */
    ...
}

rt6_get_pcpu_route() now clears the slot with try_cmpxchg() instead of
xchg(). When it retires a dst, it also clears and releases pcpu_rt->from.

The second comment names only ip6_dst_destroy as the place where ->from
is cleared. That list was already incomplete, because
rt6_make_pcpu_route() and __fib6_drop_pcpu_from() clear it too. The rule
that ->from only goes from a fib6_info to NULL still holds.

Could these comments be updated to name the current writers of the slot
and of ->from?

> +			fib6_info_release(from);
> +			rt6_uncached_list_add(pcpu_rt);
> +			dst_release(&pcpu_rt->dst);
>  		}

[Severity: Medium]

Does the IPv6 nexthop group replace path still blackhole superseded
per-CPU dsts the old way?

An RTM_NEWNEXTHOP request with NLM_F_REPLACE goes through
replace_nexthop(), which calls nh_rt_cache_flush(). That function bumps
the IPv6 genid. It then releases the per-CPU dsts of every AF_INET6
member of the old group, including members that stay in the new group:

net/ipv4/nexthop.c:nh_rt_cache_flush() {
    ...
	nhg = rtnl_dereference(replaced_nh->nh_grp);
	for (i = 0; i < nhg->num_nh; i++) {
		...
		if (nhi->family == AF_INET6)
			fib6_nh_release_dsts(&nhi->fib6_nh);
	}
}

fib6_nh_release_dsts() still does this:

net/ipv6/route.c:fib6_nh_release_dsts() {
    ...
		pcpu_rt = xchg(ppcpu_rt, NULL);
		if (pcpu_rt) {
			dst_dev_put(&pcpu_rt->dst);
			dst_release(&pcpu_rt->dst);
		}
    ...
}

These dsts are removed from their slots before a later lookup can reach
rt6_get_pcpu_route(), so the new retirement code never runs for them.

Some holders may still have one of these dsts: a socket, a tunnel
dst_cache, an xfrm bundle, or an skb in flight (an NFQUEUE reinjection or
async crypto). Their packets would then be discarded through
blackhole_netdev, which is the failure the commit message describes.

Could fib6_nh_release_dsts() use the same retirement sequence? That means
clearing and releasing rt->from, calling rt6_uncached_list_add(), then
calling dst_release(). It would still drop the fib6_info references that
nh_rt_cache_flush() is concerned about. On unregister,
rt6_uncached_list_flush_dev() would detach the dst from the device.

>  
>  		pcpu_rt = NULL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977900.git.ralf%40mandelbit.com
