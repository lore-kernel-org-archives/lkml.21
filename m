Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321901;
	b=QjXUBLbFAIMSWr0plnJeozVSmSxJldcFKbBj9TP9TFeJhhbE3i7wmymeEsjFiaiaZvDF
	 Fa4Af85uIjMAxAU65Z4s+nYZIl/0jFaKT5VZxtp6eVe6TcM6gLvi9dGc6ZFRsfaI5WeFo
	 uEJSnS4PB6QYUoMSTX1EV2J/GeJLZO+rCvmLABwKIoOK2tbF1zqvYz/NXNL3tvqHyZZIQ
	 oKQ6KJWNBVVpDIhhQcmvhmDK5ryERuF/Jzf5yuqPQYotkBtwiLXeKstTjtRCC+QfYzm9U
	 0k22/aOFLewzqEubVw2X0An9Z0H1pETqeURf3W7aeoBOZUSV9DLo+GRSxE1rrx0m92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321901;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lmyi4A4JP8KC2mKibe0vgNLueY3UFRTFBRknSyWs9l0=;
	b=jCUltn8ji6AlENZ3hZd6YXmBuDhKNJP9MYxWcM/sC2IZBBdmjTvsejfpa77nj8P38hSw
	 xUvt1dPzyaXJ71BtxbsiTdxE2TJLnqkNh5i6+Uaz7KOaoLUdHg+eeK5OsqZzjQf/Can8H
	 mkiSoNvYJLtBMLvnjrrjuKby++6a/IiRejivkT4TGGE3Z3KOghkGg4j7i5MeZSqS1Q/PJ
	 rP2U7megzJU8c4QUXjeqWvxaJxqRvVDiflEQi+t2ymfdmnpussrQvi2AK27imC2C1smhv
	 FnMu3Og8vLLwPxKyGIzJtf7ljZ33s1fQxmTqnn+49wszcnYKFb/khPLg92/nXfiJlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaDUsZct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B10606A31D;
	Tue, 15 Dec 2026 08:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaDUsZct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639EE1F00936;
	Tue, 15 Dec 2026 08:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321901;
	bh=lmyi4A4JP8KC2mKibe0vgNLueY3UFRTFBRknSyWs9l0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IaDUsZctoitj/yXtdguu8E4gw3pv4B5xYidloN0RY3AAK9G6SGHokJnEU2Q3PiFSH
	 TodaFilCIbZPWzU9oeVbzbf9QA7VLJcVpMAdx/YkFLLKfaYhoA7V4/PDXrA+6PlMuf
	 zeYtDSB+NePEHSD6Tf7W6dRkAVGWEwaGqdpn5g/G8/WaGuzNXtjXClQ4GMhslt6r4h
	 440iALmVzj/SMDd7OHGT6TajdexgBIbPzDf0il8poqRxaVo+9CnZbu+Wca8pnAxaMF
	 6jeiIGKeBaFrq8ZbpRLKbPpGtudnxV9afNltwmRWM9fuCqmiTwTKPuyNDGqK11shdP
	 t2LlJqyQZEckQ==
Subject: Re: [PATCH net-next v3 2/4] ipv6: check nexthop-object dsts under RCU
 and require their route
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Tue, 15 Dec 2026 08:04:59 +0000
Message-ID: <179732189987.3136.11351427959124798865@kernel.org>
In-Reply-To: <369e06d51f803dcc77718bd6c298ab4edc1a0c7c.1796977900.git.ralf@mandelbit.com>
References: <369e06d51f803dcc77718bd6c298ab4edc1a0c7c.1796977900.git.ralf@mandelbit.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new rt->from check in rt6_is_valid() (net/ipv6/route.c) only
  catches one case: deleting the route that created the shared per-…
- [Low] The patch fixes two bugs but has no Fixes: tag.
- [Low] rt6_is_valid() loads rt->from, then dst.obsolete, then dst.dev
  (dst_dev_net_rcu()) with no ordering against writers.

--

ipv6: check nexthop-object dsts under RCU and require their route

This patch moves the sernum validation in ip6_dst_check() under
rcu_read_lock(). It also makes rt6_is_valid() read the netns through
dst_dev_net_rcu() and require a non-NULL rt->from, so per-CPU dsts of
nexthop-object routes are rejected once their route is gone.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 56040f874c625..c77c209afef21 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1482,8 +1482,9 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
>  
>  static bool rt6_is_valid(const struct rt6_info *rt6)
>  {
> -	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
> -	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
> +	return rcu_access_pointer(rt6->from) &&
> +	       READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
> +	       rt6->sernum == rt_genid_ipv6(dst_dev_net_rcu(&rt6->dst));
>  }

[Severity: High]
Does the rt->from check cover deleting a route that did not create the
shared per-CPU dst?

With nexthop objects, the per-CPU slot belongs to the nexthop's fib6_nh,
and every fib6_info that uses that nexthop shares it.
rt6_get_pcpu_route() returns whatever is in the slot and never compares
pcpu_rt->from with res->f6i:

net/ipv6/route.c:rt6_get_pcpu_route() {
    ...
	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);

	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
    ...
}

So a lookup that matches route B can return a dst whose from is route A.

When B is deleted, __fib6_drop_pcpu_from() clears from only if it
matches the deleted route:

net/ipv6/ip6_fib.c:__fib6_drop_pcpu_from() {
    ...
		if (pcpu_rt && rcu_access_pointer(pcpu_rt->from) == match) {
    ...
}

The fib6_del()->fib6_del_route()->fib6_purge_rt() path never calls
fib6_new_sernum(), so net->ipv6.fib6_sernum does not advance. obsolete
also stays at DST_OBSOLETE_FORCE_CHK. As a result, rt6_is_valid() keeps
returning true for sockets that were using route B.

Here is an example. Routes 2001:db8:1::/64 (A) and 2001:db8:2::/64 (B)
both use nhid 100:

  1. A lookup for A creates the per-CPU dst with from = A.
  2. On the same CPU, a TCP socket connects to 2001:db8:2::1 and caches
     that dst.
  3. "ip -6 route del 2001:db8:2::/64" runs.

After step 3 the socket keeps sending through nexthop 100. It stops only
when some unrelated FIB change bumps the netns generation. No later patch
in the series appears to change this.

The commit message describes this class of problem:

    Ignoring rt->from lets the dst validate after its route is gone.
    Deleting the route clears rt->from but does not advance the generation
    the dst is compared with, so its holders keep using it, and the dst
    stays in the per-CPU slot of the nexthop, which other routes may share.

A dst records only one route, so can a non-NULL check on rt->from close
the shared case? Would deleting a nexthop-object route need to advance
the generation instead, similar to how IPv4 flushes rt_genid in
fib_table_delete()?

[Severity: Low]
Can rt6_is_valid() see a mixed state while a dst is being retargeted to
blackhole_netdev?

It loads rt->from, then dst.obsolete, then dst.dev through
dst_dev_net_rcu(). Nothing orders these loads against the writers.

dst_dev_put() writes obsolete first and dev afterwards, and leaves
rt->from set:

net/core/dst.c:dst_dev_put() {
    ...
	WRITE_ONCE(dst->obsolete, DST_OBSOLETE_DEAD);
    ...
	rcu_assign_pointer(dst->dev_rcu, blackhole_netdev);
    ...
}

rt6_uncached_list_flush_dev() switches dev before it clears from:

net/ipv6/route.c:rt6_uncached_list_flush_dev() {
    ...
				rcu_assign_pointer(rt->dst.dev_rcu, blackhole_netdev);
    ...
				from = unrcu_pointer(xchg(&rt->from, NULL));
    ...
}

Another holder can run ip6_dst_check() concurrently, for example
sk_dst_check() on another CPU. It could read a non-NULL from and
DST_OBSOLETE_FORCE_CHK before the writer runs, then read blackhole_netdev
after it. It would then compare rt->sernum with init_net's fib6_sernum
instead of the generation of the dst's own netns.

Suppose the dst is already stale in its netns, and init_net's generation
happens to equal rt->sernum. Then the dst is accepted. The commit message
says the rt->from check closes this case ("netns generation can then
match by chance").

In this patch, dst_dev_put() is called on the replaced dst in
rt6_get_pcpu_route(). At the end of the series,
fib6_nh_release_dsts() still calls it on sernum'd per-CPU dsts whose
from is non-NULL. So the window can still be hit.

The impact looks limited to one more packet or batch going to
dst_discard_out. The next check sees DST_OBSOLETE_DEAD or a NULL from.

Would either of these remove the dependency on dst->dev?

  - read dev first, with acquire semantics
  - derive the netns from dst->ops, as rt6_exception_net() already does

[ ... ]

> @@ -2832,9 +2833,6 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
>  
>  	rt = dst_rt6_info(dst);
>  
> -	if (rt->sernum)
> -		return rt6_is_valid(rt) ? dst : NULL;
> -
>  	rcu_read_lock();
>  
>  	/* All IPV6 dsts are created with ->obsolete set to the value
> @@ -2842,16 +2840,20 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
>  	 * into this function always.
>  	 */
>  
> -	from = rcu_dereference(rt->from);
> +	if (rt->sernum) {
> +		dst_ret = rt6_is_valid(rt) ? dst : NULL;
> +		goto out;
> +	}

[Severity: Low]
This fixes two bugs: the dev read outside RCU and the missing rt->from
check. However, the patch has no Fixes: tag.

git blame shows that the early return before rcu_read_lock() and
rt6_is_valid() itself both come from commit 8f34e53b60b33 ("ipv6: Use
global sernum for dst validation with nexthop objects"). The recent fix
to this function, 86b669b1d3f0 ("ipv6: reject released nexthop object
routes in ip6_dst_check()"), carries Fixes: 8f34e53b60b33.

Should this patch also carry a Fixes: tag, so that stable trees with
8f34e53b60b33 pick it up? The last patch in the series says it dropped
its own Fixes tag on purpose, but nothing explains that choice for this
patch.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977900.git.ralf%40mandelbit.com
