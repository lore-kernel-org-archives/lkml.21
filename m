Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874835;
	b=2jg0iC3snK3fAIXl8ooKj0nAxpH9vswZuyyIJ0iCvRrUV9bznvRN/iotXdwgz28WJAko
	 86XsaoVSpNU22XnQDbYSgm1G2go/xkkNQ449gAijPjg+jUr05ZPMO+6DFGCQ8pcgs1IkZ
	 99cvW7YTrul2jpR/kgLOPva9uM2qOKyD43Eqn7ofArTkY8NgM2VsQURbgm2r0fY6kuWwn
	 QN/Cg52BaFexWr3vb+74B78mtMJ4j7wB6Ku3IAN0NzCeQ/RdAbRE9cZasTnX+/hR9v5Hz
	 BA6hyTYdaIbiF101TIWlIJx5/J2gdYhYKyoIIHjfVJqa7B3ImuvdY1Kastvd8j/ckzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874835;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2NcLwXw2GNn3GanuS2Vql4HIOW/qQ21EEOt6yV0xSWs=;
	b=OFP1FWExhI9P0gKq562tgl+m82m+n5LVA87bmQhNDy4AGD5b4ZHBYJm98Ta2esFxJgQ0
	 wLPaIFZGiPBSY/vH4mFHaUxWaVUcfkEP+SCVnspmtDpf7wrMI2hNoxrguP3uuGR/X6q0s
	 Rtx+0lutMXy6VIMBfky/S25eHZNPPVAPxnIVzsR+nCvvKmYuyoYOPoGPv/DfRAVSWH3XW
	 6ZT8LHhgtNEqLa/qSVy89lq0Xi0/T950Mgt/StIToRMbZ7G+sCGTyfC/z1/P6jIRHbdUW
	 FOwsJjahezQRVaqQ1qJEvrk5C0rWo4ey4BHlWOHWZK7GiG8nNJVM99wKuT/V6I7V4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvsbLWcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D257606A31A;
	Thu, 10 Dec 2026 03:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvsbLWcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE7B1F0092B;
	Thu, 10 Dec 2026 03:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874834;
	bh=2NcLwXw2GNn3GanuS2Vql4HIOW/qQ21EEOt6yV0xSWs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NvsbLWcFPxp+qSCBtKcmgzyjgEDhN1x5hDiTVpKzUVXHM8gbMdKT0qhM/3vhEb7GW
	 0GWs7tRFIP3YpUFvFvboX6xpv3FyB8lvV3JIedI2ixNibOqZIFuRyZ1UItDgUpct9g
	 1/ySr8o2kmQAUCsQGYWPwYgBiw0LrbF7g5FisoHilToRtvJqXEp7v/0ta+MxA1RE6P
	 LVT3Ufn71AXDpM4HfVYQaYgqhPmKz3vGu6bbWUay8LqI7j8A4dfsUFOdkF3La4cDzK
	 nhs3A/kpn+AjYh4AWDdA/zKPPlGFStxnKm/maVdW8nYI88lRgGpRSX82PZW74cheDE
	 2w/GMlJj7okIw==
Subject: Re: [PATCH net-next v2 1/2] ipv6: stamp the default route node with a
 fresh serial on link failure
From: netdev-bot+sashiko@kernel.org
To: ralf@mandelbit.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com
Date: Thu, 10 Dec 2026 03:53:53 +0000
Message-ID: <179687483346.3148.17680599486416040956@kernel.org>
In-Reply-To: <6b9d3777898764fe065d87be4aeb42e89dcd4b32.1796737684.git.ralf@mandelbit.com>
References: <6b9d3777898764fe065d87be4aeb42e89dcd4b32.1796737684.git.ralf@mandelbit.com>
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

- [Medium] ipv6: unthrottled tb6_lock and root serial updates in
  ip6_link_failure()
- [Low] The commit message describes a real correctness bug in the
  existing code, but the patch is presented only as "a preparation for…

--

ipv6: stamp the default route node with a fresh serial on link failure

In ip6_link_failure(), the constant -1 written into fn_sernum for
RTF_DEFAULT routes is replaced by a fresh serial allocated through
fib6_update_sernum() under tb6_lock. The commit message says this is
preparation for validating dsts by comparing serials by age.

> diff --git a/net/ipv6/route.c b/net/ipv6/route.c
> index d3c77941d2cf8..7abf78b623384 100644
> --- a/net/ipv6/route.c
> +++ b/net/ipv6/route.c

[ ... ]

> @@ -2874,13 +2876,12 @@ static void ip6_link_failure(struct sk_buff *skb)
>  			rt6_remove_exception_rt(rt);
>  		} else {
>  			struct fib6_info *from;
> -			struct fib6_node *fn;
>  
>  			from = rcu_dereference(rt->from);
> -			if (from) {
> -				fn = rcu_dereference(from->fib6_node);
> -				if (fn && (rt->rt6i_flags & RTF_DEFAULT))
> -					WRITE_ONCE(fn->fn_sernum, -1);
> +			if (from && (rt->rt6i_flags & RTF_DEFAULT)) {
> +				spin_lock_bh(&from->fib6_table->tb6_lock);
> +				fib6_update_sernum(rt6_exception_net(rt), from);
> +				spin_unlock_bh(&from->fib6_table->tb6_lock);

[Severity: Medium]
Does taking tb6_lock and allocating a new serial on every call turn
these error paths into a contention point?

Before this change, the non-RTF_CACHE branch did a lockless
WRITE_ONCE(fn->fn_sernum, -1). That became a no-op after the first
failure. Now every call takes spin_lock_bh() on the table-wide
from->fib6_table->tb6_lock. It also writes a distinct value from
fib6_new_sernum(). Nothing deduplicates repeated failures on the same
route.

Some of these callers run often:

- neigh_invalidate() calls ndisc_error_report() -> dst_link_failure()
  once per skb on neigh->arp_queue.
- ip6_tnl_xmit(), ipip6_tunnel_xmit() and ip_tunnel_xmit() call
  dst_link_failure() on every transmitted packet while t->err_count
  is non-zero.
- ip6gre_err() and ipip6_err() bump err_count on each ICMP error
  received from the remote end.
- The tx_err_link_failure paths in those drivers, vti6_xmit() and
  xfrmi_xmit2() also call it per packet.

These tunnel devices are lltx, so several CPUs can end up spinning on
the RT6_TABLE_MAIN tb6_lock in softirq. The icmpv6_send() rate limit
at the top of ip6_link_failure() only suppresses the ICMP reply. It
does not limit the locking that follows.

That lock is also held across full-table walks in __fib6_clean_all(),
fib6_gc_all() and the dump walkers. These softirq callers can stall
behind those walks.

There is a second effect. A ::/0 route sits directly on
table->tb6_root, so fib6_update_sernum() now changes
tb6_root.fn_sernum on every call. fib6_dump_table() and
ipv6_route_check_sernum() compare the walker root's fn_sernum with
the value saved at the previous step. When it differs, they restart
from the root with w->skip = w->count.

With a steady stream of link failures, RTM_GETROUTE dumps and
/proc/net/ipv6_route reads on a large table keep rescanning from the
start under tb6_lock. That lengthens the lock hold times that the
link failure path contends on.

The commit message says these are error paths that add no cost to
the fast path. But when a remote peer keeps a tunnel's err_count up,
this code runs on the per-packet xmit path.

Could the update be skipped when the node's serial has already moved
past the cookie the failing dst carries? Or could it be throttled in
some other way? If the unconditional bump is intended, could the
commit message spell out the cost on these paths?

[Severity: Low]
This isn't a bug in the code, but should the commit message present this
as a fix as well?

The message describes a real problem with the old behaviour:

  Once the node already holds -1, another link failure leaves the serial
  unchanged, so dsts cached with that cookie can survive subsequent
  failures.

It then frames the change only as:

  This is a preparation for validating dsts by comparing serials by age,
  which needs every node serial to come from fib6_new_sernum.

With the old code, a dst looked up after the first failure picks up cookie
-1 through rt6_get_cookie()->fib6_get_cookie_safe(). A second failure
writes -1 again. Validation only checks for equality:

net/ipv6/route.c:rt6_check() {
	...
	if (!from || !fib6_get_cookie_safe(from, &rt_cookie) ||
	    rt_cookie != cookie)
		return NULL;
	...
}

fib6_check() does the same, so ip6_dst_check() keeps accepting that dst.
A connected socket can then keep using a default-router route whose
neighbour has failed again.

Could the message say whether this fix is wanted on its own, and if so,
add a Fixes: tag? Blame traces the -1 stamping back to 1da177e4c3f4
("Linux-2.6.12-rc2"). It was later reworked in c5cff8561d2d, a68886a69180
and aafc2e3285c2.

It would also help to say whether this is meant for net or net-next and
stable. The same message notes that each call now bumps the netns-wide
generation, and that a remote host can trigger that path. A backporter
would want to know if that side effect is acceptable in stable.

>  			}
>  		}
>  		rcu_read_unlock();

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796737684.git.ralf%40mandelbit.com
