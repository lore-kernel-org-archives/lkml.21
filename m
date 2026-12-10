Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919196;
	b=frS2Csm1WI/pf6vqUKCpXNvfH13QEVkiSmCCs6T0HQEXovEMV9M+teQSh0Y2rbitgtwt
	 OTk2dZ2fb/rWszFE/ryEgSFQWqBTo5Vv/chUHf1KdwMen2GRs/ikhp9fhlbFCRcDvDg4+
	 lz8eY4njHkEBvsGTJI3qshBiVbHAA/F+jWvE5X3AgY2YHvLoCuTfzKpQO2hwxcvTMZmvg
	 a2HARKpo3Ljw0L2QtvxgSbPp+OgSO4K+r+C5LbOY1XODcUQGm8eRYwBWP2UKmfGmOLAv/
	 GQsqj7mymL+tw1ojREuFgXTYaPjT7UbUcYwT1Yh1Y3tRJQNfEF6ThXZMmPfpfNq9efw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919196;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rPCuWl3Ad04Qu/X1Y46ZXJyGkqWzlwHmBYlDbvuLKFc=;
	b=VS3IeMO7KQGor6JszjnajJW+UVoavj6p7esem+nIBL3fVZeh9nEDgeUrlY75dh9yuI9v
	 W/vJrUjGpWMrz1dXE3I4lbAPXbe1PJMbo3hyQ1sOstYWZljy310XrBfrtdtKtzaiTAPat
	 uUfngK95PmJ/Lya4zYIL5yHa833K1bdLKh8/+h7rijB5DCZ+lMbkKSXZh4XE/2FA5oJQM
	 KjNyR6YyykTNR7n3H428J3FvgiNusNB3ERz11xIk6fPRJQNdmxSXTA/17x6jfzb70/BBw
	 LTbIVNf7+GhMaN/XEB3JULgAUCmUccfy+WdC3I80xnXoKDgSan457tWP2ztOzjcWFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi9KQ9OH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60167606A32D;
	Thu, 10 Dec 2026 16:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi9KQ9OH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739731F00936;
	Thu, 10 Dec 2026 16:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919196;
	bh=rPCuWl3Ad04Qu/X1Y46ZXJyGkqWzlwHmBYlDbvuLKFc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xi9KQ9OHiqyVcb5cbsO1o5BoKocxxgOBsptTUxNZYl76m6fPn/pYyNEEUY/rl8HzT
	 xmzVZedbYH46c6rVxFjmcGSZq+j+bUyc8cCI4FEFvJePYyiEn4QVab/hWSMz397wf0
	 rPdl2YvsDjGlA5hekd8/r2dX4dmQ4oOfoB+k+HYgUFJgCzjJGC/GZcmkXnkLLymcsi
	 3GadbxqFORi3D33JA7M2fJTjV/ejIN8d0ua9H3G/sq0Hb2H8NHznKm0Jomzozdh7Fo
	 R9h7sU8pAhjnGe3jtaLCmq6Ne2vDhFpHyEOHnzpvE8nGhx08AdqApkoAx3Cs6PeF8b
	 BVt9+vHL/u1MQ==
Subject: Re: [PATCH net-next v2 3/4] ipv6: drop the per-CPU dst references of
 a nexthop after a grace period
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it
Date: Thu, 10 Dec 2026 16:13:15 +0000
Message-ID: <179691919501.3148.12429746874602844270@kernel.org>
In-Reply-To: <148608961b8496c7aff84b873a3f6018b95d6d16.1796746099.git.ralf@mandelbit.com>
References: <148608961b8496c7aff84b873a3f6018b95d6d16.1796746099.git.ralf@mandelbit.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: exception (RTF_CACHE) dsts still lose
  their table reference immediately, on the same nexthop-group-replace…
- [Medium] fib6_nh_release_dsts() now always defers the per-CPU slot
  reference with call_rcu_hurry(rt6_dst_release_rcu), even when it is…
- [Low] The commit fixes a use-after-free of per-CPU dsts in
  fib6_nh_release_dsts() on nexthop group replace, but it has no Fixes:…

--

ipv6: drop the per-CPU dst references of a nexthop after a grace period

This patch changes fib6_nh_release_dsts() to drop the per-CPU slot
references of a nexthop's dsts after an RCU grace period, using
rt6_dst_release_deferred(), instead of right away. The goal is to keep a
dst found by an RT6_LOOKUP_F_DST_NOREF lookup alive when the only other
reference is an xfrm bundle child reference. dst_destroy() drops that
child reference with dst_release_immediate().

> Drop the slots' references after a grace period instead.
>
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

[Severity: Low]
This isn't a bug, but should this have a Fixes: tag? According to git
blame, the immediate dst_release() after xchg(ppcpu_rt, NULL) comes from:

8837cbbf8542 ("net: ipv6: add fib6_nh_release_dsts stub")

That commit added the helper that nh_rt_cache_flush() in
net/ipv4/nexthop.c calls on nexthop group replace.

The later patch in the series says it dropped its own Fixes tag on
purpose. This one gives no reason.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index 24271463a5aa4..286b867f4055e 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c
> @@ -3770,7 +3770,7 @@ void fib6_nh_release_dsts(struct fib6_nh *fib6_nh)
>  		pcpu_rt = xchg(ppcpu_rt, NULL);
>  		if (pcpu_rt) {
>  			dst_dev_put(&pcpu_rt->dst);
> -			dst_release(&pcpu_rt->dst);
> +			rt6_dst_release_deferred(pcpu_rt);

[Severity: High]
Does this fully close the window the commit message describes for the
nexthop group replace case?

Before it reaches this loop, fib6_nh_release_dsts() calls
fib6_nh_flush_exceptions(). That ends up in rt6_remove_exception(),
which still drops the exception table's reference with no grace period:

net/ipv6/route.c:rt6_remove_exception() {
    ...
	dst_dev_put(&rt6_ex->rt6i->dst);

	hlist_del_rcu(&rt6_ex->hlist);
	dst_release(&rt6_ex->rt6i->dst);
	kfree_rcu(rt6_ex, rcu);
    ...
}

Exception (RTF_CACHE) dsts are also handed out without a reference.
ip6_pol_route() finds them through rt6_find_cached_rt(), jumps to out,
and skips ip6_hold_safe() when RT6_LOOKUP_F_DST_NOREF is set:

net/ipv6/route.c:ip6_pol_route() {
    ...
	rt = rt6_find_cached_rt(&res, &fl6->daddr, &fl6->saddr);
	if (rt) {
		goto out;
    ...
out:
	if (!(flags & RT6_LOOKUP_F_DST_NOREF))
		ip6_hold_safe(net, &rt);
    ...
}

An exception dst can also be the child of an xfrm bundle. In tunnel
mode, xfrm_bundle_create() gets the outer route from
xfrm_dst_lookup()->ip6_route_output(). That lookup can return the PMTU
exception for the tunnel peer, and xfrm_bundle_create() stores it with
xfrm_dst_set_child(xdst_prev, dst).

If so, the same sequence still seems possible for an exception X:

  a NOREF reader finds X in the exception table
  rt6_remove_exception() drops the table reference (refcount 2 -> 1)
  the bundle's dst_destroy_rcu, queued before the reader's RCU section
    began, runs dst_destroy()->dst_release_immediate(child)
  X goes to kmem_cache_free() while the reader is still using it

The comment above rt6_dst_release_deferred() says a dst found without a
reference must stay alive for RCU readers. rt6_remove_exception() does
not follow that rule.

Nexthop group replace is not the only way exceptions get removed. Route
deletion and gc aging also remove them. So does eviction in
rt6_exception_remove_oldest() when a new PMTU or redirect exception is
inserted, and remote ICMPv6 Packet Too Big messages can drive that.

The later patch in the series ("ipv6: keep a superseded pcpu dst working
until its holders notice") only changes rt6_get_pcpu_route(). It does
not touch rt6_remove_exception() either.

Should rt6_remove_exception() also defer its dst_release() with
rt6_dst_release_deferred()?

[Severity: Medium]
The deferral now happens every time, including when
fib6_nh_release_dsts() is itself called from an RCU callback:

  fib6_info_destroy_rcu()->fib6_nh_release()->fib6_nh_release_dsts()
  nexthop_free_rcu()->nexthop_free_single()->fib6_nh_release()
    ->fib6_nh_release_dsts()

On those paths the fib6_nh has already been unreachable for a grace
period, so the extra deferral protects no reader. It does add one more
level of chained callbacks before dst_destroy_rcu.

Could this let a per-CPU dst outlive its struct net during netns
teardown?

dst->ops is &net->ipv6.ip6_dst_ops. struct net is freed after a fixed
number of rcu_barrier() calls:

  the one in dev_change_net_namespace() for each migrated device
  the one in netdev_run_todo()
  the one in cleanup_net()
  the next cleanup_net() round's barrier before net_complete_free()

Here is one chain that used to fit inside those barriers. It needs a
nexthop-object route on a migratable physical device with a PMTU
exception, torn down by nexthop_net_exit_rtnl()->flush_all_nexthops():

  rt6_remove_exception()
    dst_release(exception)                [L0 dst_destroy_rcu]
      ip6_dst_destroy()
        fib6_info_release(from)           [L1 fib6_info_destroy_rcu]
          nexthop_put()                   [L2 nexthop_free_rcu]
            fib6_nh_release()
              fib6_nh_release_dsts()
                rt6_dst_release_deferred() [L3 rt6_dst_release_rcu, new]
                  dst_release()           [L4 dst_destroy_rcu]

Before this patch the chain ended with dst_destroy_rcu at L3, which the
next cleanup_net() round's barrier waits for. With the extra level, L4
can be queued after that barrier's callback.

In that case net_complete_free() would free struct net first. dst_destroy()
would then read dst->ops->destroy and dst->ops->kmem_cachep from freed
memory.

This assumes no other pernet exit handler adds an rcu_barrier() between
these points. It also assumes callback invocation lags, for example with
rcu_nocbs offloading. So the window is narrow.

Would it be better to defer only from the process-context
nh_rt_cache_flush() caller? fib6_nh_release() could then keep the direct
dst_release() when it runs from an RCU callback.

>  		}
>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796746099.git.ralf%40mandelbit.com
