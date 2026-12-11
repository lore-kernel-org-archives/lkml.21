Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980974;
	b=dIoJRRVLlUWH9HwljLn4uYIDhwZhZ4zEQaWvchGB8/KiKNKtauTmEWV4kYjL+0JQ2bCw
	 7PiMeC9skZK2i8754m25AIqoHneTZjyfzsQ+TIFojsuGiuSEz8TgkSl/7kpSOEtwbkYGN
	 YnZz8kfMkoyr0e+bnb33Ot17RdxoS9MCne9gDTJkJIXT1k1wocwhBIjVg98i1epxsbm/B
	 AGd+4CttusCco6RkPUrxPuvdSmYJ6Rqvj+3lMxYxL4NGTJ2hWtsSro41C3YZWZBI4qQ3U
	 foWlX05VnjsbphpAtkcCP/f/826efgDnd1rM5aerXkPZqxYB3lg92joJxIt4xK/oMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980974;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=lfpRmAu9J7O4yM2qp9tvLFKZ1IEmshev9nWW8ByHFsQ=;
	b=cqZn3SoUdcFLyfAiV/RGWPW/6jlhNcEHfHsNOHPGOk9dmoiyn3581PVFuVQifZAQR6Uv
	 6tK2WUzLSlTgkFBRkWak6hMdAY9B3ceaXCQT3m+w3X4Kub5l4rxjSyUEviUD7MPnGe5ho
	 F4vcarr5d9INqAtLJag1OEib6t+/rQfMxmq/Ytsqoer+0rNsz55RDKqWhofSUCpRwxHTt
	 xJHeCA6dEFsCYIZHvx8oYVQXhpItny4P30G4VTMAxTbgSWJD7y87M+dxyi8nab7r/ESg4
	 F88hxqpiJu5tdW9gVA9qxpi8CIimp5snM+m06/Jg/UsBHHIVTgRWXkxCMlfm6kkKG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Chx5jfMS;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC65B606A336;
	Fri, 11 Dec 2026 09:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC65B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Chx5jfMS
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jm3yL6hXfzNlbQ;
	Fri, 11 Dec 2026 10:22:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796980970;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfpRmAu9J7O4yM2qp9tvLFKZ1IEmshev9nWW8ByHFsQ=;
	b=Chx5jfMSdKSRnFO9MKkplA+itchzwISI8A0IYRCC2MmDln1SHzslfD27NDy4NVTUTA1TPV
	CbEE7m4EI3FAj0nIl+HW7lT2i1jWn1sDup1W+hsXYhPwiw0jWPvImeXxpY7iFDj4YUOdcK
	ajnhHyB2zWvcFOVrnDYtjkHs6wcxLbUUZQvQU6w1S5mccSUTSO/ZP2SxV6QQ2XfbA6iNbM
	HN1cxZAntUwGAF6BYutoTbqcA/X8Vf00da3ANvIwewNRg0ceX5OKgIvnV6+ZKy9KYgBLp0
	HjSkF7x6Mzao+RFbMHMPk3ZdeFDkBUUh7q5kVFNDlCiDQ3isxVNEuGL2LGANwA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	antonio@mandelbit.com,
	dahern@nvidia.com,
	andrea.mayer@uniroma2.it
Subject: Re: [PATCH net-next v2 3/4] ipv6: drop the per-CPU dst references of a nexthop after a grace period
Date: Fri, 11 Dec 2026 10:22:37 +0100
Message-ID: <20261211092239.155099-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179691919501.3148.12429746874602844270@kernel.org>
References: <148608961b8496c7aff84b873a3f6018b95d6d16.1796746099.git.ralf@mandelbit.com> <179691919501.3148.12429746874602844270@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jm3yL6hXfzNlbQ

On Thu, 10 Dec 2026 16:13:15 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this fully close the window the commit message describes for the
> nexthop group replace case?
[...]
> Should rt6_remove_exception() also defer its dst_release() with
> rt6_dst_release_deferred()?

v3 fixes this by replacing the deferred release in fib6_nh_release_dsts
with a change to dst_destroy, which releases the route at the end of a
bundle after a grace period. This also covers exceptions.

> [Severity: Medium]
> The deferral now happens every time, including when
> fib6_nh_release_dsts() is itself called from an RCU callback:
>
>   fib6_info_destroy_rcu()->fib6_nh_release()->fib6_nh_release_dsts()
>   nexthop_free_rcu()->nexthop_free_single()->fib6_nh_release()
>     ->fib6_nh_release_dsts()
>
> On those paths the fib6_nh has already been unreachable for a grace
> period, so the extra deferral protects no reader. It does add one more
> level of chained callbacks before dst_destroy_rcu.
>
> Could this let a per-CPU dst outlive its struct net during netns
> teardown?
>
> dst->ops is &net->ipv6.ip6_dst_ops. struct net is freed after a fixed
> number of rcu_barrier() calls:
>
>   the one in dev_change_net_namespace() for each migrated device
>   the one in netdev_run_todo()
>   the one in cleanup_net()
>   the next cleanup_net() round's barrier before net_complete_free()
>
> Here is one chain that used to fit inside those barriers. It needs a
> nexthop-object route on a migratable physical device with a PMTU
> exception, torn down by nexthop_net_exit_rtnl()->flush_all_nexthops():
>
>   rt6_remove_exception()
>     dst_release(exception)                [L0 dst_destroy_rcu]
>       ip6_dst_destroy()
>         fib6_info_release(from)           [L1 fib6_info_destroy_rcu]
>           nexthop_put()                   [L2 nexthop_free_rcu]
>             fib6_nh_release()
>               fib6_nh_release_dsts()
>                 rt6_dst_release_deferred() [L3 rt6_dst_release_rcu, new]
>                   dst_release()           [L4 dst_destroy_rcu]

rt6_remove_exception calls dst_dev_put before dropping the table
reference. That invokes ip6_dst_ifdown, which clears and releases
rt->from immediately. By the time the exception's ip6_dst_destroy runs,
its from is already NULL. The FIB release therefore happens earlier than
this chain assumes.

> Before this patch the chain ended with dst_destroy_rcu at L3, which the
> next cleanup_net() round's barrier waits for. With the extra level, L4
> can be queued after that barrier's callback.
>
> In that case net_complete_free() would free struct net first. dst_destroy()
> would then read dst->ops->destroy and dst->ops->kmem_cachep from freed
> memory.
>
> This assumes no other pernet exit handler adds an rcu_barrier() between
> these points. It also assumes callback invocation lags, for example with
> rcu_nocbs offloading. So the window is narrow.
>
> Would it be better to defer only from the process-context
> nh_rt_cache_flush() caller? fib6_nh_release() could then keep the direct
> dst_release() when it runs from an RCU callback.

This issue is gone in v3 since it no longer defers in
fib6_nh_release_dsts.

-- 
Ralf Lici
Mandelbit Srl
