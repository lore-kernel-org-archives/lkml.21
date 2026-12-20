Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727477;
	b=Yaa39VulzObhRu7rmvaiU6yk0SrP1q4WnfABfbWOGW7gkhJqnQ5ctxvwcP9mYzb39KQo
	 0OoGEMC4bE1Tc6qoxqxZfxPBHZHcwApQdV1e7/xKZ6BcGK0pMtHg2GepWHwZv2z/A+u6R
	 8vfk/GZo+sY7gAaghCbXTHGim3sXe2zWbPbrUSDAvyPS6W1fKkXS1C4JFlUoisC6pFVe7
	 uNqkHfE4pr9wyzEdSrNaEN7FaERqtwk4tQ1SPVFTC/qXBgiP1vWOG3WcX3Onx58y7eJWq
	 72Iz5wxllJpBe7c72bHDw07wXrh68aw5omDD3JsQclxXfj8mE1YnrpZPYS6SpEz1lmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727477;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WDKAqP86lYyXs8OgliZoQ7IR9xgVA1ivCGs6kf1kBLw=;
	b=n0z4n7MBLQHSCFPxYFGmTbLtDAFF4w0h6kqwgEXcJnyDgM48oSg9iospK9hcvIDtG6QI
	 Dkp8N43/EIy5iyordShaJVxgYqvKlNVigCD63NKhoSi8809/KYvbQM7pFjUvPC+4O+a1W
	 MHxIpsh6Zf3np7v++crad5vJkl0g1NO4ZA/qjo92ycdPFyfDz66y+xVu+NjcV4MgHEYZ1
	 WToBBpZ9czz4KDt6wVHH/edTKA0A/gO5/5YNmqg/EF+W5LyPhowgXdbTiOYwB21RadBas
	 GbgDJreTzINVmnwjSXAKlNHuaUevcFZkpUs75TgYqzNAkNSrVKxekl4CxBZAct0usbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOJlCqGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2971A606A339;
	Sun, 20 Dec 2026 00:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOJlCqGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D93B1F000D9;
	Sun, 20 Dec 2026 00:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727477;
	bh=WDKAqP86lYyXs8OgliZoQ7IR9xgVA1ivCGs6kf1kBLw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LOJlCqGz8UHourxtP5PfqWk9DWHPUP3C4WI9XzyItY9O7AGrJathQ+MMPSYAxOQ0N
	 Fof42D0AyX1HLaYu7Dp8NeLOnQa7/tQJHKQRD2RlveeD2BfJT+q75UMj+kx0fnIqHs
	 5U/bR3c0dJ9k/DhsaSTA4WuOf7N4t7heGyZ9j51yXrbPvvuGa1G/XkkMD6lTCejrqO
	 kMG95UsiNZvIjTsefT+OF761ncDA1OLgh+t8yb7LMhTd5txiVQOrqDsAKxS1NgDuDI
	 4vBmxgpZNJ7HnzwHI8zMxZ0hfOKJwbcaRx6XAiY7cSZ5buS/hWvSOPx/eLsn8YFgpV
	 lZEE7MzcYff0Q==
Subject: Re: [PATCH net-next 2/4] ipv6: take the netns of a nexthop-object dst
 from its ops
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, andrea.mayer@uniroma2.it
Date: Sun, 20 Dec 2026 00:44:35 +0000
Message-ID: <179772747596.3147.16416756991566887345@kernel.org>
In-Reply-To: <06beff525a923468fbcb7594b0a0ccfdc14a7c0a.1797513940.git.ralf@mandelbit.com>
References: <06beff525a923468fbcb7594b0a0ccfdc14a7c0a.1797513940.git.ralf@mandelbit.com>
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

- [Low] The patch fixes a user-visible bug in rt6_is_valid()
  (net/ipv6/route.c), but the commit message has no Fixes: tag.

--

ipv6: take the netns of a nexthop-object dst from its ops

rt6_is_valid() now gets the netns for the nexthop-object sernum check
from dst->ops, using rt6_exception_net(), and no longer reads it from
dst->dev. This prevents a comparison against init_net's generation when
dst_dev_put() or rt6_uncached_list_flush_dev() switches dst->dev to
blackhole_netdev during the check.

> ipv6: take the netns of a nexthop-object dst from its ops
>
> rt6_is_valid validates a nexthop-object dst by comparing its stored
> generation (rt->sernum) with the FIB generation of its device's netns
> (dst_dev_net_rcu(&rt->dst)).

[ ... ]

> Move and reuse rt6_exception_net to get the netns from dst->ops instead.
> It always returns the netns the dst was allocated and stamped in, and
> never changes when dst->dev is replaced.
>
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

[Severity: Low]
Should this have a Fixes: tag?

The commit message describes packets being dropped, a bug users can
see. The wrong-netns comparison seems to go back to commit 8f34e53b60b3
("ipv6: Use global sernum for dst validation with nexthop objects"). That
commit added rt6_is_valid() as:

    return rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));

The same commit also made rt6_get_pcpu_route() call dst_dev_put() on
stale per-CPU dsts that other code could still be holding.

The writer side of the race can still be reached with this patch applied.
fib6_nh_release_dsts() calls dst_dev_put() on per-CPU nexthop dsts, and
so does the PREEMPT_RT path in rt6_make_pcpu_route().

This also looks like it finishes the change made by bc499d790618 ("ipv6:
check nexthop-object dsts under RCU and require their route") earlier in
this cycle. That commit already named the blackhole_netdev genid match,
but it only added the rt->from check.

Without a Fixes: tag, stable maintainers may not see that kernels with
8f34e53b60b3 need this fix. If the tag was left out on purpose for a
net-next series, could the commit message say so?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797513940.git.ralf%40mandelbit.com
