Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727476;
	b=1MKOUY3RnopDHWqQ0+j11CnqZj7UtmBEicLGSuLf+6IT4YNNO63ntiJHc8qBI3b2TR46
	 JVty+Ecf3zwhmwz/bGItSiapBPyi/jCVTsPal/zI9CKVW22nJxO/m/ZkNoqijl9xDZA/R
	 J1XEg86QhVJ8uakwBIiEwlwNkG3fPKKAG7YAQWMO2wyFAs/u1TWpuDfIP0+KZiViOdQO6
	 wx1/zEsjWtkGWuabRtbj0BwJClr0AkJoMdcGVDiwC778xHHHYDRkkFjdQpitkUmx2nrv1
	 idQH0u+MNwjDaspodmcJmARw7XPDs+LDJoIhhWCKS3X3ebq5Ixdv9soLN/4wDX4HJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727476;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JuR4zc5x1+A8dKAlK9UaNg0sH4vLgB+uzBDi6AqjoO8=;
	b=cneDCKBnZzavSfHlKPq/Xhq4ww7AuYyyaO5Zf5EYRpO4tv80uxc3VehT9xaCWZ7FrCQ0
	 9fSLGZTGoFDCg1qgV86LheVx+J45VMDnIkbMd5C1ay6lso3yDoaMgAEpj6hXnq/TcTdC1
	 MYVAahyk7blD2Bmlct0QjlFv5SABupSrK0p5GbIlg+Is0rL4RrJxBEoBk+Aeo6upmeS5G
	 HUUE8bqld8o1ZxD34JoMf6Qj/1jQcdX5efe/vGr8luKgHdsRdGDlgWoXuOVkLat2axCHl
	 zBm4XQlKu1J/GwncMaI7z7A3J/c+7hZIWcbZfnWBb79MfKNKZ6TRFXCugJnCN9bJPQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9v8ezlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32578606A32F;
	Sun, 20 Dec 2026 00:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9v8ezlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8221F000DA;
	Sun, 20 Dec 2026 00:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727475;
	bh=JuR4zc5x1+A8dKAlK9UaNg0sH4vLgB+uzBDi6AqjoO8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q9v8ezlAF6Z2i8qQmnV57zXzepwUf8Av0boxIyU+mbg+tj4JddCsnzicc7cj4GAdz
	 zOuGmnmxh3aSSzPrxeKBH2Y2nfm0TLT+PlNglfD5G1jZidNi8derqibJwBXWHFD6b4
	 9nAnvqbh83bJr93obT5JAGD5USUzgjbAKzIU+Xc5gQEIJvykaNFfhgeagJrCkU89JW
	 DmzuHQkHg3Qok/c8/O5U/AHAbeDaqBJoaYC7yAzVf6FgauPTSU5Oc4pRWvPD3Zr2OG
	 GCQshjjCkm2oajfpMheGEZoK7RK+rdu5O+Qp425GjrimgyndYuQ3ucFVvvD4/jTmk1
	 NwgDxtguUdgVw==
Subject: Re: [PATCH net-next 1/4] ipv6: advance the generation when a
 nexthop-object route is deleted
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, andrea.mayer@uniroma2.it
Date: Sun, 20 Dec 2026 00:44:34 +0000
Message-ID: <179772747474.3147.2724439761969435975@kernel.org>
In-Reply-To: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
References: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only covers the nexthop's shared per-CPU dsts.

--

ipv6: advance the generation when a nexthop-object route is deleted

Routes that use a nexthop object share that nexthop's per-CPU dst cache.
A cached dst can therefore outlive the deletion of a route other than
the one recorded in rt->from. This patch advances the netns FIB
generation in fib6_del_route() when the deleted route uses a nexthop
object, so that the shared per-CPU dsts fail rt6_is_valid().

Link: https://lore.kernel.org/netdev/20261215085143.GA1449774@shredder/

> diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
> index 7a13e813ea44c..9215faf5f8c80 100644
> --- a/net/ipv6/ip6_fib.c
> +++ b/net/ipv6/ip6_fib.c
> @@ -2079,6 +2079,9 @@ static void fib6_del_route(struct fib6_table *table, struct fib6_node *fn,
>  		fn = fib6_repair_tree(net, table, fn);
>  	}
>  
> +	if (rt->nh)
> +		fib6_new_sernum(net);
> +

[Severity: High]
Does this also cover the RTF_CACHE exception dsts kept in the nexthop's
shared fib6_nh bucket? They look like they have the same problem after a
route is deleted.

ip6_rt_pcpu_alloc() sets rt->sernum for f6i->nh. ip6_rt_cache_alloc()
does not:

net/ipv6/route.c:ip6_rt_cache_alloc() {
    ...
	ip6_rt_copy_init(rt, res);
	rt->rt6i_flags |= RTF_CACHE;
    ...
}

For an exception, ip6_dst_check() therefore skips rt6_is_valid() and
falls back to rt6_check(), which compares the cookie with from's
fn_sernum:

net/ipv6/route.c:ip6_dst_check() {
    ...
	if (rt->sernum) {
		dst_ret = rt6_is_valid(rt) ? dst : NULL;
		goto out;
	}
    ...
		dst_ret = rt6_check(rt, from, cookie);
    ...
}

rt6_check() never reads the netns counter that fib6_new_sernum() bumps.

Consider routes A and B that both use nexthop N. Socket S matches B but
holds the shared pcpu dst, whose from is A. An ICMPv6 Packet Too Big
from a remote host reaches __ip6_rt_update_pmtu() with
res.f6i = rt6->from = A. That inserts an exception for S's daddr into
N's bucket with from == A.

On S's next lookup through B, rt6_find_cached_rt() returns that
exception. It matches only on daddr and src_key and does not compare
the exception's from with res->f6i:

net/ipv6/route.c:rt6_find_cached_rt() {
    ...
	bucket = fib6_nh_get_excptn_bucket(res->nh, NULL);
	rt6_ex = __rt6_find_exception_rcu(&bucket, daddr, src_key);

	if (rt6_ex && !rt6_check_expired(rt6_ex->rt6i))
		ret = rt6_ex->rt6i;
    ...
}

When B is deleted, the path below removes only exceptions whose from is
B:

fib6_del_route()->fib6_purge_rt(B)->rt6_flush_exceptions(B)
  ->fib6_nh_flush_exceptions()

net/ipv6/route.c:fib6_nh_flush_exceptions() {
    ...
			if (!from ||
			    rcu_access_pointer(rt6_ex->rt6i->from) == from)
				rt6_remove_exception(bucket, rt6_ex);
    ...
}

The exception with from == A survives. Nothing in the delete path writes
A's fn_sernum either. Its only writers appear to be fib6_update_sernum(),
__fib6_update_sernum_upto_root() and fib6_clean_node().

Could S keep sending through nexthop N after B is deleted? This is the
behaviour the commit message describes:

  "a socket that cached the shared dst through the deleted route keeps
  sending traffic through that nexthop"

With a PMTU exception this would last until ip6_rt_mtu_expires (600
seconds by default). A redirect exception has no RTF_EXPIRES, so it
could last as long as the flow stays active.

Would it make sense to also give exception dsts of nexthop-object routes
a sernum, or to flush or invalidate N's shared exceptions when any route
using N is deleted?

>  	fib6_purge_rt(rt, fn, net);
>  
>  	if (!info->skip_notify_kernel) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797513940.git.ralf%40mandelbit.com
