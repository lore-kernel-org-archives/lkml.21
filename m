Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919197;
	b=1Wfi7iKTj/2T3rej+/JdYK2tXWE/QQGMrTrJ6shtMJyOvXRWdE8mJozUC0uXwcW8qFlT
	 /2vCLBe1NLGPRoRhtDpS4L490u0mYBKeLwOlsMbrDUl+Zgvtj0OLl8MhK9CxfUF91dUBl
	 Yf++hDupu8IADE1ytY7vXxn95KiI3xeQWE3owkyS568cKfihH2Kg9Wg3neGPT6ruIqrqJ
	 DwDl9Fl//rui51hVnCdLKXaNphUs1K848EFzncV6FDV/WQ6Y9F2Y6SGhgpKOsfsmlnW83
	 tyiphoWFfxYLLhEseMa0btQD850uet3nsjaU8Jl6YB8wNa7GzDeN0o7OizPeoYBQawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919197;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9WrOhsHc3aWWpsuIsoXHQpe822RjoT2Rd3NxNk3HzGk=;
	b=dWbLic/WYlrd36a9KEKpF0ULFL3NlM2micNIlMqx0A29LBPuOXhImSzkL6H6OLT1X9+W
	 zEfmgS9sBurnBpYobPzNP6V+bYSI6XXbbD5u4FPT+XTX6+lihJIEqsQx//cMQpfpD0LrR
	 i3lt5Mzgv9j7vVoJs9lHexFhCLzpNz2xcvf0dZM6s2at8vkcteo2vqAvf0+P+2etaKyT5
	 6YiK5J0rgMId0FZ12O8+pZMiDnDFDBDWCq+miI2Mst0zjnjh/Lkj6GvKFJ63C5RwO7IZx
	 4Myh3T5eqvmUZskT/LLcAOon2x1LLZq4yYWOEy7Lmn81yhXtgYfRwZHOxy04ri2eVcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEppfS2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D254E606A335;
	Thu, 10 Dec 2026 16:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEppfS2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6781F00A07;
	Thu, 10 Dec 2026 16:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919197;
	bh=9WrOhsHc3aWWpsuIsoXHQpe822RjoT2Rd3NxNk3HzGk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WEppfS2q5e2MhN+Oh/nGWuPLdk3XO2c0GjoQuPnmxqGJt6R2o5SB+4boHp5BKrC1L
	 LXciqz5N58a9nankzJQ+04cl4xloocWp2FaIg46wDBioy+Xjj1xppTjmuNspPBSxH8
	 +kZcvdKLZRKiKqnTCOCL4C77AckjHSV+zRCGEmqB2/URSwAnEYyKwFsGf8A6UE+0tv
	 GaCcAiC05Av/bCTWWy66C1I9jPu5FFN9Q9RVA30JoHOk+GKvZbbRFqIrLaI4XZr5XL
	 UVjiOJoDvNRiYU8J1dtwWx+4YgZt9yOGZnzi8cg7/E5ZFt7eOwAovF/4KxAzzUm/eF
	 tudzjI15yImVA==
Subject: Re: [PATCH net-next v2 4/4] ipv6: keep a superseded pcpu dst working
 until its holders notice
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Thu, 10 Dec 2026 16:13:16 +0000
Message-ID: <179691919641.3148.3309695598190021286@kernel.org>
In-Reply-To: <4798d3d7c1c63a045ca2e36514367aa1a03bf31b.1796746099.git.ralf@mandelbit.com>
References: <4798d3d7c1c63a045ca2e36514367aa1a03bf31b.1796746099.git.ralf@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When a nexthop group is replaced, the pcpu dsts of the old
  group's members are still blackholed.
- [Medium] ipv6: unconditional xchg() in rt6_get_pcpu_route() races on
  PREEMPT_RT
- [Medium] ipv6: rt6_get_pcpu_route() ignores NULL rt->from after route
  delete
- [Low] A superseded RTF_PCPU dst that rt6_get_pcpu_route() moves onto
  the uncached list keeps its rt->from reference to the fib6_info.

--

ipv6: keep a superseded pcpu dst working until its holders notice

Sometimes rt6_get_pcpu_route() finds that a pcpu dst of a nexthop object
route has been invalidated. With this patch it puts that dst on the
uncached list instead of calling dst_dev_put() on it, so holders keep a
working dst until they notice it is stale. The slot's reference is now
dropped after an RCU grace period, which protects RT6_LOOKUP_F_DST_NOREF
lookups.

Link: https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 286b867f4055e..715f3fd631f9d 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -1499,8 +1499,8 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
>  		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
>  		prev = xchg(p, NULL);
>  		if (prev) {
> -			dst_dev_put(&prev->dst);
> -			dst_release(&prev->dst);
> +			rt6_uncached_list_add(prev);
> +			rt6_dst_release_deferred(prev);
>  		}

[Severity: Medium]
Since this patch reworks how a stale pcpu dst is retired here, should
it also retire one whose from has been cleared?

Several routes can use the same nexthop object, and so share one
fib6_nh and its rt6i_pcpu slots. The pcpu dst in a slot has from set
to whichever route created it. When that route is deleted,
fib6_purge_rt()->fib6_drop_pcpu_from()->__fib6_drop_pcpu_from() clears
pcpu_rt->from but leaves the dst in its slot.

fib6_del_route() does not bump the sernum, so rt6_is_valid() still
returns true for that dst. It only compares dst.obsolete and the
sernum. The check in rt6_get_pcpu_route() therefore keeps handing the
from-less dst to lookups of the surviving routes on that nexthop.

ip6_dst_check() rejects it, because from is NULL:

		dst_ret = from && rt6_is_valid(rt) ? dst : NULL;

So a socket, tunnel dst_cache or xfrm bundle drops its cached dst,
looks the route up again and gets the same dst back. That repeats on
every packet until something unrelated bumps the sernum.
__ip6_rt_update_pmtu() also bails out when rt6->from is NULL, so no
PMTU exception is created for the surviving routes in that window.

Packets still go out, but the dst cache does not work for those routes.
Could rt6_get_pcpu_route() also treat a NULL pcpu_rt->from as stale,
so the dst goes to the uncached list and a new one is made for the live
route? Or should rt6_is_valid() check from itself?

[Severity: Medium]
Can rt6_get_pcpu_route() put a dst that is still valid on the uncached
list?

rt6_get_pcpu_route() reads the slot with this_cpu_read(), decides the
dst is stale, and only then does xchg(p, NULL). ip6_pol_route() calls
it under local_bh_disable(). On PREEMPT_RT without
CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, __local_bh_disable_ip() only does
migrate_disable() and rcu_read_lock(), so another task on the same CPU
can run in that window. rt6_make_pcpu_route() already copes with it by
using cmpxchg().

Consider this sequence on one CPU:

  - task A reads a stale rt1 from the slot and is preempted before the
    xchg()
  - task B retires rt1, allocates rt2 with the current sernum and
    rt2->from set, installs it with cmpxchg() and hands it to a socket
    or a dst_cache
  - task A resumes, its xchg() returns rt2, and rt6_uncached_list_add()
    puts the valid rt2 on the uncached list

The xchg() itself is not new. Before this patch rt2 went through
dst_dev_put(), which cleared rt2->from, so the holder's next
ip6_dst_check() failed. Now rt2 keeps both its from reference and its
current sernum.

If the route is deleted later, this call chain only walks the per-CPU
slots and misses rt2:

fib6_purge_rt()->fib6_drop_pcpu_from()->__fib6_drop_pcpu_from()

fib6_del_route() does not bump the sernum either, and ip6_dst_check()
does not look at from->fib6_destroying:

	if (rt->sernum)
		dst_ret = from && rt6_is_valid(rt) ? dst : NULL;

So the holders of rt2 keep sending through the deleted route, and keep
the deleted fib6_info pinned. This lasts until an unrelated sernum
bump, or until the device goes down and rt6_uncached_list_flush_dev()
runs.

Would it be safer to retire only the dst that was actually found stale,
for example with cmpxchg(p, pcpu_rt, NULL), and leave the slot alone if
it has changed in the meantime?

[Severity: Medium]
This changes rt6_get_pcpu_route(). Does the nexthop group replace path
still blackhole the pcpu dsts in the old way?

On a group replace, nh_rt_cache_flush() in net/ipv4/nexthop.c bumps the
IPv6 genid. It then releases the dsts of every AF_INET6 member of the old
group:

net/ipv4/nexthop.c:nh_rt_cache_flush() {
    ...
	if (have_f6i)
		rt_genid_bump_ipv6(net);
    ...
		if (nhi->family == AF_INET6)
			fib6_nh_release_dsts(&nhi->fib6_nh);
    ...
}

fib6_nh_release_dsts() in net/ipv6/route.c still does this:

		pcpu_rt = xchg(ppcpu_rt, NULL);
		if (pcpu_rt) {
			dst_dev_put(&pcpu_rt->dst);
			rt6_dst_release_deferred(pcpu_rt);
		}

That covers members that stay in the new group too, for example N1 in
{N1,N2} -> {N1,N3}.

dst_dev_put() does four things:

  - sets output to dst_discard_out
  - sets input to dst_discard
  - moves the dst to blackhole_netdev
  - clears rt->from

Some holders may still have the dst: a socket, a tunnel dst_cache, an xfrm
bundle, or an skb that has not reached dst_output() yet (queued, NFQUEUE
reinjected, async crypto). Their packets would be dropped. The genid bump
already makes the holder's next ip6_dst_check() fail.

A single nexthop replace returns early in nh_rt_cache_flush() and goes
through the rt6_get_pcpu_route() path fixed here. After this patch the
two kinds of replace behave differently.

The previous patch in the series, "ipv6: drop the per-CPU dst references
of a nexthop after a grace period", names group replace as a path where
these dsts remain reachable. It kept dst_dev_put() there anyway. The
commit message only mentions a later dst validation change for other
routes.

Could fib6_nh_release_dsts() use rt6_uncached_list_add() as well?
rt6_uncached_list_flush_dev() would still detach the dsts on unregister.
Or is there a reason this path has to keep blackholing?

[Severity: Low]
Does the superseded dst now hold its rt->from reference to the fib6_info
longer than before?

Before this patch, dst_dev_put() called ip6_dst_ifdown(), which released
the reference right away:

net/ipv6/route.c:ip6_dst_ifdown() {
    ...
	from = unrcu_pointer(xchg(&rt->from, NULL));
	fib6_info_release(from);
    ...
}

Now the dst leaves its per-CPU slot with from still set. When the route
is deleted later, this call chain only walks the per-CPU slots:

fib6_purge_rt()->fib6_drop_pcpu_from()->__fib6_drop_pcpu_from()

net/ipv6/ip6_fib.c:__fib6_drop_pcpu_from() {
    ...
	/* release the reference to this fib entry from
	 * all of its cached pcpu routes
	 */
	for_each_possible_cpu(cpu) {
		...
		ppcpu_rt = per_cpu_ptr(fib6_nh->rt6i_pcpu, cpu);
    ...
}

So it can't reach this dst. The deleted fib6_info stays allocated. Through
f6i->nh, so does the nexthop object, with its fib6_nh, percpu storage and
netdev reference. This lasts as long as a holder keeps the stale dst. An
example is an idle connected socket that never calls sk_dst_check().

The pin is bounded. ip6_dst_destroy() releases from when the last holder
lets go. rt6_uncached_list_flush_dev() releases it on any NETDEV_DOWN or
unregister event, including the flush(NULL) from netdev_run_todo(), via
this check:

			release_fib = from && from->fib6_destroying;

Uncached KNOWN_NH clones already behaved this way before this patch.

Is the longer lifetime of the deleted fib6_info and nexthop intended? If
so, the comments in __fib6_drop_pcpu_from() and fib6_purge_rt() no longer
match the actual behaviour. Should they be updated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796746099.git.ralf%40mandelbit.com
