Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919195;
	b=RlZMDfi4J4QKIjK08yVF+5OlzAlU5/beXMKLRBeGirqgUn3Y24KfiDc8I/6PasfJ4iKk
	 IeuZWcy9qVse1fCKsimSdTE9bOAYbA5COKDklolIwoe+Q5a/xH4TVeynkbYH3zW433qUJ
	 RfxcJidRS2TFninF0i/lh54ec1RrLgo2XG9Joqimmy47tOPvZPiqXfIVYNJFdkVBwXklu
	 xlVI6h3u5cla48MC7kioHtHuqKoVQ1V435pPm7/Mpyg32B7noaYKcEuLXVUUeXKp98zOt
	 3VevoTvA5kNcAF6f841jOHFYYWWH07TxlvrcrkChgke+8RRQmL2NkkeroxB1uwtVofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919195;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z7hJJPRBVUBLFekpEvVIHlcxpjoFS2R96GlWdN3GIhU=;
	b=Io922RMdjw8VcUOjUBhGLhV+UdEB3+QspiNwzEtAmlAYfDiqY9DWszRJYxsaBSJwKll3
	 WWJwlDHjbFDrgR8SbtKLqQWTahwO4q1P7lSMdqi+vKefdP9GnRAxdDcL4JoPKm38xRS8L
	 pF5TY+0n/2dKePznY8sLZ1inKs6+AXpiHYo+YI5hPuSDKDJgs2poEz0A+SiCItGkg0HnK
	 +9Lu9j7AYIfbGs2Ja5OOB/vhCJTPMYfGlX1zL9nGni9NQL9ODR6AwkX1pn9BzEkS7A/pZ
	 k7MdzRyfxC1a5rfozD4XVFLC2gmBcdqyaw6SigsuSPbpUpEjYeZWEWteF3lfVLyATRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0D7o9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36111606A31D;
	Thu, 10 Dec 2026 16:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0D7o9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5381F0092B;
	Thu, 10 Dec 2026 16:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919194;
	bh=z7hJJPRBVUBLFekpEvVIHlcxpjoFS2R96GlWdN3GIhU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mv0D7o9MA21d5F/hlS0bboUsYpKKxyHXkNGrbOA/siBIC4D/q93/Fm3krldCROgc3
	 wONF/4pUjP8bJcJCGLTmYyycMJIRerJKkDOIddfFW/PEPhqwZryVVNLKDs8R8YTJsr
	 F0u/pGgGM8x51UhllvreKFULpN7mCzhWF1rMFX7K1wwJuOILDp4dE8K98GAjWPN75t
	 QOKweWdANNi8gYExGHtXCemkavAVWS5D+CXuOnMwnsgcMk9kMoCFkPBMPy1wyoiOW7
	 sqAVRGIve94h7zpRi8qFHccfcV+h2a1OeRHIGMYnXMu6UdCfcdwpTiLqPcFEJsP6mZ
	 TCxJH0aprpurg==
Subject: Re: [PATCH net-next v2 2/4] ipv6: check nexthop-object dsts under RCU
 and require their route
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Thu, 10 Dec 2026 16:13:13 +0000
Message-ID: <179691919360.3148.4257237181846587782@kernel.org>
In-Reply-To: <7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com>
References: <7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes ip6_dst_check() reject a sernum (nexthop-
  object) dst once rt->from is NULL (net/ipv6/route.c:2843-2844,…
- [Low] The patch fixes two real bugs but has no Fixes: tag: 1.

--

ipv6: check nexthop-object dsts under RCU and require their route

This commit moves the sernum validation in ip6_dst_check() inside the
rcu_read_lock() section and reads the netns with dst_dev_net_rcu(). It
also rejects nexthop-object per-CPU dsts once rt->from has been cleared.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 3786c1f2ec6f3..24271463a5aa4 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c

[ ... ]

> @@ -2831,9 +2831,6 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
>  
>  	rt = dst_rt6_info(dst);
>  
> -	if (rt->sernum)
> -		return rt6_is_valid(rt) ? dst : NULL;
> -
>  	rcu_read_lock();
>  

[Severity: Low]
Should this patch have a Fixes: tag? Both the early return before
rcu_read_lock() and the sernum-only test in rt6_is_valid() appear to come
from:

Fixes: 8f34e53b60b3 ("ipv6: Use global sernum for dst validation with nexthop objects")

The commit message describes two real bugs:

- the rt->dst.dev read outside RCU, which races with dst_dev_put() and
  rt6_uncached_list_flush_dev()
- the dst still validating after its route is deleted

Without the tag, stable backports may not pick up either fix.

The commit message also doesn't say whether the series targets net or
net-next. The last patch in the series says its Fixes tag was dropped on
purpose, but the reason given there doesn't seem to apply to this patch.

> @@ -2843,8 +2840,10 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
>  
>  	from = rcu_dereference(rt->from);
>  
> -	if (from && (rt->rt6i_flags & RTF_PCPU ||
> -	    unlikely(rt->dst.rt_uncached_list)))
> +	if (rt->sernum)
> +		dst_ret = from && rt6_is_valid(rt) ? dst : NULL;

[Severity: High]
ip6_dst_check() now rejects a sernum dst whose from is NULL. Does the
lookup side keep handing that same dst back?

rt6_get_pcpu_route() still evicts a cached entry only when rt6_is_valid()
fails, and rt6_is_valid() doesn't look at rt->from:

net/ipv6/route.c:rt6_get_pcpu_route() {
	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);

	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
	...
}

For nexthop objects, nexthop_path_fib6_result() sets res->nh to
&nhi->fib6_nh. So every fib6_info that uses the same nexthop id shares the
same per-CPU slots.

Take routes A and B that both use nexthop N:

1. Traffic through A on CPU X creates a pcpu_rt with from = A.

2. A is deleted, which goes through:

   fib6_del()
     fib6_del_route()
       fib6_purge_rt()
         fib6_drop_pcpu_from()
           __fib6_drop_pcpu_from()

   and does:

	if (pcpu_rt && rcu_access_pointer(pcpu_rt->from) == match) {
		...
		from = unrcu_pointer(xchg(&pcpu_rt->from, NULL));
		fib6_info_release(from);
	}

   This leaves the pcpu_rt in N's per-CPU slot. As the commit message
   notes, the genid is not bumped.

3. A lookup through B on CPU X goes ip6_pol_route()->rt6_get_pcpu_route().
   The sernum still matches, so the from-less dst is returned, and
   ip6_pol_route() doesn't check from before using it.

After that, every ip6_dst_check() on that dst fails. For example:

- inet6_csk_xmit()->__sk_dst_check() returns NULL.
- inet6_csk_route_socket() then does a full ip6_dst_lookup_flow() and
  ip6_dst_store().
- That lookup returns the same dead dst, and the next transmit fails the
  check again.

UDP ip6_sk_dst_check() and tunnel dst_cache users would loop the same way.
This lasts until something unrelated bumps the netns genid, such as a
route add or an address event.

rt6_make_pcpu_route() can also put a from-less dst into the shared slot
when res->f6i->fib6_destroying is set:

	if (res->f6i->fib6_destroying) {
		...
		from = unrcu_pointer(xchg(&pcpu_rt->from, NULL));
		fib6_info_release(from);
	}

So with a shared nexthop, the deleted route's dst is still used. The only
difference is an extra full lookup on each transmit.

The later patches in the series change how rt6_get_pcpu_route() disposes
of an evicted entry. They don't change its validity condition.

One option is to also evict a sernum pcpu_rt with a NULL from in
rt6_get_pcpu_route(). Another is to move the from check into
rt6_is_valid() so both callers apply the same rule. Would either of these
work here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796746099.git.ralf%40mandelbit.com
