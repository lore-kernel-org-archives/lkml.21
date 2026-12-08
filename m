Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746325;
	b=ZjD3KClmwc6BHd8K+yV2Fpz+4ZLsia95VKI4G3xxiVrYt9iWV/m0bwGyUpwOEcEP5XvK
	 GCm8Mv17TGtsL1pfgfs6zN8v2I5T1s9C3wiko8ZrXxJteVtxO+GxK2QuwUDeaIPHwbq3s
	 R6y3JhrR7lA+WyhF7AzNAQytPxsunjuGeVMg1w8sLpdo7Qren4gGs5Irdxbztc+Gefhw5
	 RJfq0XS6JOzj1pnCTVYXCbGom/SR13MwLfq3L2VwcYZL0yOHd77GlwPRCPKQ0JpFWp3f0
	 jYUex7ZPrSMidQ9wraN7JsA0YzeHGlEC9a65foa39mHfmDyTTcB0KwQtAO6N6qNkq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746325;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=QE9saT0TxvRaDVUIAeQUIhJuATdj6tptA74QAG/B2Jk=;
	b=paZSzuLQjZtdbKg+NDBuGFAc+piWCgskZKYV6GiytHE6lNC1WhpBXgFM0xzMV05ht/aE
	 PNJA9hSRh9Tg+FKoOR0urulAnyG23a7b5t4pQscERvG0fq4TqXB6JGAGzfBzU1db25003
	 vAqOkqP8pg58GenwzWbqjVjPm9206oVSDe5X3VreAd6Ol9OgTSqK3u/cFwD0BUH1/Hmn/
	 GcYdHBuNIQ+HY/vBtP/v1Jkgu7DrETSCePDuZAtb8dtVmExIlGqkIL2a8g79Pe3W3zWn3
	 aWg/guDxZrcAs16EYV0SltRgrwCufGAbfDBiXm1QCN3OX6NngEClsfOzgF0wSTsOqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=L2vD0h0e;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BD0606A338;
	Tue,  8 Dec 2026 16:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BD0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=L2vD0h0e
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jkP9r5CCQz9s1x;
	Tue, 08 Dec 2026 17:12:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796746320;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QE9saT0TxvRaDVUIAeQUIhJuATdj6tptA74QAG/B2Jk=;
	b=L2vD0h0eIN67blg045ySvebJ3QDNpNXfnKf3YrRVVyH/IIyTrD/ZGdjsXUOvEG+ujm23Gg
	2qIjMGwJkLq3LT2ItH8Zaq82ef4AmQyPJVpp2qEGA04TgwxDa9lLz1aHtlrBcCo43s5bGu
	gLvHzJY1EUxJvVQYQ5xeDocsZIcRtUu6QCUzUye4dnEuTImtoDDh6mTil/f8LN1cHgc7Qi
	VPUIw3+fncQEYQnVFAFmuRdmcWYd1Oy742YP4KKup5Wabcm/pRxny4EtCAaRg0tmpHbWmq
	CGWos3gkg5xIjr616ZFfEEaJ+R0DL1NK24T1LGAvzHRE75f9w7Tk8Ub/SMoSfw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next v2 2/4] ipv6: check nexthop-object dsts under RCU and require their route
Date: Tue,  8 Dec 2026 17:11:39 +0100
Message-ID: <7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796746099.git.ralf@mandelbit.com>
References: <cover.1796746099.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkP9r5CCQz9s1x

ip6_dst_check validates a dst that carries a sernum, which only the
per-CPU dsts of routes using nexthop objects do, against the generation
of its device's netns. It does so before taking rcu_read_lock and
without looking at rt->from.

Reading rt->dst.dev outside an RCU section races with the device being
unregistered: dst_dev_put and rt6_uncached_list_flush_dev point the dst
to blackhole_netdev and drop the reference on the old device, which a
caller running preemptible, such as sk_dst_check, may be about to use.

Ignoring rt->from lets the dst validate after its route is gone.
Deleting the route clears rt->from but does not advance the generation
the dst is compared with, so its holders keep using it. The same will
apply to a superseded dst kept on the uncached list: when its device is
unregistered, the flush clears rt->from and points the dst to
blackhole_netdev, whose netns generation can then match by chance.

Do the check under rcu_read_lock, read the netns with dst_dev_net_rcu
and reject the dst once rt->from is cleared, as for other dsts.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
New in v2.

 net/ipv6/route.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 3786c1f2ec6f..24271463a5aa 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1482,7 +1482,7 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
 	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
-	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
+	       rt6->sernum == rt_genid_ipv6(dst_dev_net_rcu(&rt6->dst));
 }
 
 /* It should be called with rcu_read_lock() acquired */
@@ -2831,9 +2831,6 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
 
 	rt = dst_rt6_info(dst);
 
-	if (rt->sernum)
-		return rt6_is_valid(rt) ? dst : NULL;
-
 	rcu_read_lock();
 
 	/* All IPV6 dsts are created with ->obsolete set to the value
@@ -2843,8 +2840,10 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
 
 	from = rcu_dereference(rt->from);
 
-	if (from && (rt->rt6i_flags & RTF_PCPU ||
-	    unlikely(rt->dst.rt_uncached_list)))
+	if (rt->sernum)
+		dst_ret = from && rt6_is_valid(rt) ? dst : NULL;
+	else if (from && (rt->rt6i_flags & RTF_PCPU ||
+			  unlikely(rt->dst.rt_uncached_list)))
 		dst_ret = rt6_dst_from_check(rt, from, cookie);
 	else
 		dst_ret = rt6_check(rt, from, cookie);
-- 
2.56.1

