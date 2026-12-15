Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321903;
	b=mCd8xfqW12Krp8V+7oXj8wT95iC4YmWXE+0kmyDE/lAVYRbCFT2SHNhisrR+5iwSRvoO
	 osKNgHAzUi3OHoO+7CGcPHDSSeqkQhXRkdftHHrh4begUChOVzt3NHM59mdEws8ZmNNR0
	 /j2nMeumhv2uSetndVVpqUkKg5uOn38hWLaSdWRGuXWnkslmAVz8HjdheXKs3klu5Caru
	 xQDAMBiL4uytoVlfv0D8eNv+LShQlV7EciQ1395dxVQ1kkHCq9GE+2FYPErT3K1HxpGFV
	 5/BJz5ePxjqTyeo24SwCLeIhriL/xnaKLARO4IpZsI8f919/gdHZiBL04u6G5RVCh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321903;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DsJPkbAN83uZTkgDDas85jItmPV5lg1rxdAWMkDHYRM=;
	b=laplcSjTlRn3Kjs/uipxImA9hnLQxSrqq9wLXeiJBGtU7vCYnBmzrAdvgpbJqRwUi+4H
	 Tb9kFV4oRxwFilQW0JQ16QCfQF0g1yZ4TYTzh3rnlLLYVEJItPlTrnYsDRhl9SRSGna+W
	 wk7feAwjkugZdt/8mPdUO/EozhTgeoE5cJs6IOVbvAKuOgZe2L2S3Fg5ihuivGldYILWl
	 LXD88QwdBrCTG19ihObzckmTDPHMqMoGbJ5iaZhvwZsGIJSG6efoPEw4XuEb4+AxXxYc9
	 Nj8g8W4DF6g/ZtJmV30GCLxQuyObXIE2+lXIR1n5U17YN3Lcc8rC3CYIq2bqZem+CnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMQkP26k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0B9606A336;
	Tue, 15 Dec 2026 08:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMQkP26k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4E1F1F00936;
	Tue, 15 Dec 2026 08:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321902;
	bh=DsJPkbAN83uZTkgDDas85jItmPV5lg1rxdAWMkDHYRM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IMQkP26knSLKrrbZxG+of1R+CA9O0tOBBZFJyb3LpZl9e2uqp0pBz4LlpXGcG2c0Y
	 kzke+reHgVMqMvxpJ3ujjnThQMB0ZxFt6O+pNt53ijrJ91jNRhJtgxFBFgBHtlRgka
	 wIgdjQroN4leO323jHrzi77atjIYMva0tEgY6n+Kg9/fpI9vva2iNM2jdOsnbQdgbu
	 87cd9zOaK2kY0JCs28yEinIT0vJnJjPQC1uRRAjTA8htl+mRMRiCIiU3MG6UEWzzV9
	 vpCcQEFzzRFXbyU/HGwnZIXY9Ru7uHnvWOZ79dGc0ki27+Rgcg9RYIfQn0e+28nppK
	 50QrumVgKYgPw==
Subject: Re: [PATCH net-next v3 3/4] net: dst: release a bundle's route child
 after a grace period
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Tue, 15 Dec 2026 08:05:01 +0000
Message-ID: <179732190138.3136.8969776405552445206@kernel.org>
In-Reply-To: <05b3dfa92fc5e81e8754161b6de9376e3e42b941.1796977900.git.ralf@mandelbit.com>
References: <05b3dfa92fc5e81e8754161b6de9376e3e42b941.1796977900.git.ralf@mandelbit.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch fixes a use-after-free that already exists before the
  series, but it has no Fixes: tag and no Cc: stable.
- [Low] dst_destroy() now uses `dst_xfrm(child)` to decide whether the
  child is one of the bundle's own xfrm_dst entries (released…

--

net: dst: release a bundle's route child after a grace period

This changes dst_destroy() so the non-xfrm child of an xfrm bundle is
released with dst_release() instead of dst_release_immediate(), which
defers its free by a grace period. The goal is to avoid freeing a shared
route that lookups may still be using under RCU without a reference.

> diff --git a/net/core/dst.c b/net/core/dst.c
> index 092861133023c..a1b58850d56f0 100644
> --- a/net/core/dst.c
> +++ b/net/core/dst.c
> @@ -121,9 +121,15 @@ static void dst_destroy(struct dst_entry *dst)
>  	else
>  		kmem_cache_free(dst->ops->kmem_cachep, dst);
>  
> -	dst = child;
> -	if (dst)
> -		dst_release_immediate(dst);

[Severity: Low]

This seems to fix a use-after-free that can already happen before this
series. Should it carry a Fixes: tag and Cc: stable?

The removed lines come from 52df157f17e5 ("xfrm: take refcnt of dst when
creating struct xfrm_dst bundle"). The commit message presents the change
partly as groundwork ("lets the next patch keep doing so for a replaced
per-CPU dst"), but the race does not depend on the rest of the series.

xfrm_bundle_create() sets the bundle's last child with
xfrm_dst_set_child(xdst_prev, dst). That child is a shared route: an IPv6
exception or per-CPU rt6_info, or an IPv4 nhc_pcpu_rth_output/fnhe entry.
Those tables drop their reference right after unlinking the route:

rt6_remove_exception()
    hlist_del_rcu(...);
    dst_release(&rt6_ex->rt6i->dst);

fib6_drop_pcpu_from()
    xchg(...); dst_dev_put(...); dst_release(...);

So this order looks possible at the baseline:

1. The bundle's refcount reaches 0 and its grace period starts.
2. A reader enters an RCU section and finds the route without taking a
   reference (ip6_pol_route() with RT6_LOOKUP_F_DST_NOREF, or
   rt6_find_cached_rt()).
3. The table unlinks the route and drops its reference. The bundle now
   holds the last one.
4. The bundle's grace period ends without waiting for that reader.
5. dst_destroy() frees the route with dst_release_immediate() while the
   reader is still using it.

Without a Fixes: tag, could stable backporters take this for preparatory
work and skip it? The later patches in the series do not add a tag for
it either.

> +	if (child) {
> +		/* The last child of a bundle is a route that lookups may still
> +		 * use without a reference so release it after a grace period.
> +		 */
> +		if (dst_xfrm(child))
> +			dst_release_immediate(child);
> +		else
> +			dst_release(child);

[Severity: Low]

Is dst_xfrm(child) a reliable way to tell the bundle's own xfrm_dst
entries apart from the final route?

The comment and the commit message ("The bundle's own xfrm_dst children
are still released immediately") assume that any child with a NULL ->xfrm
is the last-hop route. However, xfrm_bundle_create() links a new xdst as
the previous one's child before it sets ->xfrm:

		else
			xfrm_dst_set_child(xdst_prev, &xdst->u.dst);
	...
		dst1->xfrm = xfrm[i];

Iteration i > 0 can fail between those two points. One case is the
inner_mode check for an AF_UNSPEC selector. Another is a failed
tunnel-mode xfrm_dst_lookup(), for example when there is no route to the
tunnel endpoint. Either way the code jumps to put_states and reaches:

free_dst:
	if (xdst0)
		dst_release_immediate(&xdst0->u.dst);

dst_destroy(xdst0) then finds a private, partly built xfrm_dst child
whose ->xfrm is still NULL. It releases that child through dst_release()
instead of immediately.

At runtime this only delays the free by one grace period. Still, the
comment and changelog promise something the check does not guarantee.
include/net/dst.h documents dst_xfrm() as "needs transformation if
dst->xfrm is valid", not as a test for "is this an xfrm_dst".

Could the wording be changed, or a predicate used that identifies
xfrm_dst entries directly?

> +	}
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977900.git.ralf%40mandelbit.com
