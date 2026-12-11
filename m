Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981883;
	b=cdpp4xYm3Uu81DIdtEHMiEO8JJ4N/DjpC5zroCDjvB+CbWCmIbXk2QpPCV1pJ0G/k2x0
	 REhLM5Xyg7G11g3PrR42MKqfRzysy3qmTAtVfevidQjKpeHYxS5NFcGy8Zil+A4jYNWy3
	 ZVTgwMsiNHvnq3MRx6hqEej6C+Br1D+zhMvMGaFAia5aRMA430YPeqxGGveQH3oM6XBe9
	 Z8rHPrkmpb47lvBt4nH106MHp6+J+oB47GbEOnjyjuUE7Eb0+b3H4cNy1fetFazkNcoCL
	 nkiEMju0rIAuB5b9L6UbThekSoSrurHPdQSMT8eoUH13tACiBQyjMgehMWIZhubxUIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981883;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=le7kuqEBafXhPIcghCLc4Em4UfLxa8QJocGH05ydjbA=;
	b=JLDrGQb1O4feNJ5oBKSd2QYm0CIH8Pp0xO6myJXrAb+hInLgFBDjuJvG/rh5x2fxDJrU
	 aoK1zsKMr/IBCKdb2NTViy9EWZpQPZS2rnb+WGv36NolygFMwtbAuCbJdor1N2km8GlRw
	 lVmFVC6DxEaWXV6Djz9QNtGoOLjphKLS4Jjo4JRV6LpmambbWOXjo5o2XHpmcdYcMnUhV
	 GTnT6uIeZJkRtmmo3vU1k3+dUvl9G+MJI9asU4XTdGnC+kfFfUG+KIUTK4Ha+drreURgJ
	 PxRDswrWO1hth1phiycnF/h/sEM0qTbyBQ2vkmmnQpz5poaPwr57aOeTk8MS3L+EFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bH4AFJdt;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52E2606A31D;
	Fri, 11 Dec 2026 09:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=bH4AFJdt
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jm4Hp2BzgzFpgv;
	Fri, 11 Dec 2026 10:37:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=le7kuqEBafXhPIcghCLc4Em4UfLxa8QJocGH05ydjbA=;
	b=bH4AFJdtBzBWa4oZphw2T0SGgueW0k5p4nt7F1jlM37MPkafP/McLLnNpfl2xOtPorwRhc
	bFtTeU0qasHJ2UDoDl6qViwFFbEY1Qblx3j2Jmt9kG/ogeViEJTwjHj3ZB++Dp5nvEZ8wL
	DeAUC9679qJQ0c9lyySEhuaJWfY6w8XmaSK0te5oTzF1tQfXcF3GClkHzCXY3hW8/WA+yf
	7w83ln6dgnbx5x1Jx4rZ92PTM2CVDxvh250asUTvdqzgQTxxt8eoaQQ1Qp3GOtboQ79d28
	ek6TDDX7GSg61Gd+mppngsk+IlzjqgR/zG9VGlzJ38Q95BkEOlARtpKINGHfDw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: [PATCH net-next v3 1/4] ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
Date: Fri, 11 Dec 2026 10:37:41 +0100
Message-ID: <1b5ad8984542efa32b8cde4b85252a7dd3ab835f.1796977900.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796977900.git.ralf@mandelbit.com>
References: <cover.1796977900.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm4Hp2BzgzFpgv

A lookup with RT6_LOOKUP_F_DST_NOREF returns a dst without a reference,
except for the uncached RTF_CACHE clone of the FLOWI_FLAG_KNOWN_NH path,
whose allocation reference goes to the caller. Callers tell the two
apart by the dst's membership in the uncached list:
ip6_route_output_flags, ip6_rt_put_flags and seg6_lookup_any_nexthop.

That membership cannot mark ownership once a dst returned without a
reference can be moved to the uncached list afterwards, as a replaced
per-CPU dst still in use should be. The caller would then assume a
reference it does not have.

Base ownership on the flag only. A RT6_LOOKUP_F_DST_NOREF caller never
owns a reference, and the allocation reference of an uncached clone is
dropped after a grace period instead, so that the dst stays valid for
the caller's RCU section.

The deferred release reuses dst->rcu_head. The dst only queues it when
its last reference is dropped, which cannot happen while the deferred
reference is still held, and by the time the callback drops that
reference the head is no longer queued.

RT6_LOOKUP_F_DST_NOREF callers on the FLOWI_FLAG_KNOWN_NH path, such as
ip6_route_output and seg6_lookup_any_nexthop_noref, now pay one more RCU
callback per clone. The callback is queued with call_rcu_hurry, as
dst_release does, so that lazy RCU does not keep the clone and its
references around for seconds.

Allocate these clones with DST_NOCOUNT, as per-CPU dsts are. They are
not in the FIB, so the dst GC cannot reclaim them, and counting them for
the extra grace period could keep the count above gc_thresh at packet
rate, which would run the GC on every allocation.

This is needed to put replaced per-CPU dsts on the uncached list, which
a later patch in this series does for nexthop objects and a later change
to dst validation does for all routes.

Suggested-by: Ido Schimmel <idosch@nvidia.com>
Link: https://lore.kernel.org/netdev/20261202161942.GA2800642@shredder/
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/netdev/d3946f136dbadcee6b24ca93e085f26353110fb3.1796746099.git.ralf@mandelbit.com/
- Allocate the uncached FLOWI_FLAG_KNOWN_NH clones with DST_NOCOUNT.
  (Sashiko)

Changes since v1 https://lore.kernel.org/netdev/4ce33518174bd6b736b3535b3e3ede02c6d23184.1796382820.git.ralf@mandelbit.com/
- Use call_rcu_hurry for the deferred release and mention the extra
  callback per clone. (Sashiko)

 include/net/ip6_route.h |  7 ++-----
 net/ipv6/route.c        | 43 +++++++++++++++++++++++++++--------------
 net/ipv6/seg6_local.c   |  2 +-
 3 files changed, 32 insertions(+), 20 deletions(-)

diff --git a/include/net/ip6_route.h b/include/net/ip6_route.h
index 95f936be32c6..d5ef35899b34 100644
--- a/include/net/ip6_route.h
+++ b/include/net/ip6_route.h
@@ -100,13 +100,10 @@ static inline struct dst_entry *ip6_route_output(struct net *net,
 	return ip6_route_output_flags(net, sk, fl6, 0);
 }
 
-/* Only conditionally release dst if flags indicates
- * !RT6_LOOKUP_F_DST_NOREF or dst is uncached.
- */
+/* Release the dst unless it was looked up with RT6_LOOKUP_F_DST_NOREF */
 static inline void ip6_rt_put_flags(struct rt6_info *rt, int flags)
 {
-	if (!(flags & RT6_LOOKUP_F_DST_NOREF) ||
-	    rt->dst.rt_uncached_list)
+	if (!(flags & RT6_LOOKUP_F_DST_NOREF))
 		ip6_rt_put(rt);
 }
 
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d3c77941d2cf..56040f874c62 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -147,6 +147,21 @@ void rt6_uncached_list_add(struct rt6_info *rt)
 	spin_unlock_bh(&ul->lock);
 }
 
+static void rt6_dst_release_rcu(struct rcu_head *head)
+{
+	struct dst_entry *dst = container_of(head, struct dst_entry, rcu_head);
+
+	dst_release(dst);
+}
+
+/* Drop a reference after a grace period, so that RCU readers that found the
+ * dst without one can still use it and take their own.
+ */
+static void rt6_dst_release_deferred(struct rt6_info *rt)
+{
+	call_rcu_hurry(&rt->dst.rcu_head, rt6_dst_release_rcu);
+}
+
 void rt6_uncached_list_del(struct rt6_info *rt)
 {
 	struct uncached_list *ul = rt->dst.rt_uncached_list;
@@ -1397,7 +1412,8 @@ int ip6_ins_rt(struct net *net, struct fib6_info *rt)
 
 static struct rt6_info *ip6_rt_cache_alloc(const struct fib6_result *res,
 					   const struct in6_addr *daddr,
-					   const struct in6_addr *saddr)
+					   const struct in6_addr *saddr,
+					   unsigned short flags)
 {
 	struct fib6_info *f6i = res->f6i;
 	struct net_device *dev;
@@ -1411,7 +1427,7 @@ static struct rt6_info *ip6_rt_cache_alloc(const struct fib6_result *res,
 		return NULL;
 
 	dev = ip6_rt_get_dev_rcu(res);
-	rt = ip6_dst_alloc(dev_net(dev), dev, 0);
+	rt = ip6_dst_alloc(dev_net(dev), dev, flags);
 	if (!rt) {
 		fib6_info_release(f6i);
 		return NULL;
@@ -2307,15 +2323,17 @@ struct rt6_info *ip6_pol_route(struct net *net, struct fib6_table *table,
 		 * the daddr in the skb during the neighbor look-up is different
 		 * from the fl6->daddr used to look-up route here.
 		 */
-		rt = ip6_rt_cache_alloc(&res, &fl6->daddr, NULL);
+		rt = ip6_rt_cache_alloc(&res, &fl6->daddr, NULL, DST_NOCOUNT);
 
 		if (rt) {
-			/* 1 refcnt is taken during ip6_rt_cache_alloc().
-			 * As rt6_uncached_list_add() does not consume refcnt,
-			 * this refcnt is always returned to the caller even
-			 * if caller sets RT6_LOOKUP_F_DST_NOREF flag.
-			 */
 			rt6_uncached_list_add(rt);
+			/* A RT6_LOOKUP_F_DST_NOREF caller does not inherit the
+			 * reference ip6_rt_cache_alloc returned. Dropping it
+			 * after a grace period keeps the dst alive for the
+			 * caller's RCU section.
+			 */
+			if (flags & RT6_LOOKUP_F_DST_NOREF)
+				rt6_dst_release_deferred(rt);
 			rcu_read_unlock();
 
 			return rt;
@@ -2715,13 +2733,10 @@ struct dst_entry *ip6_route_output_flags(struct net *net,
 					 int flags)
 {
 	struct dst_entry *dst;
-	struct rt6_info *rt6;
 
 	rcu_read_lock();
 	dst = ip6_route_output_flags_noref(net, sk, fl6, flags);
-	rt6 = dst_rt6_info(dst);
-	/* For an uncached dst, refcnt is already taken. */
-	if (!rt6->dst.rt_uncached_list && !dst_hold_safe(dst)) {
+	if (!dst_hold_safe(dst)) {
 		dst = &net->ipv6.ip6_null_entry->dst;
 		dst_hold(dst);
 	}
@@ -2986,7 +3001,7 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
 			res.nh = res.f6i->fib6_nh;
 		}
 
-		nrt6 = ip6_rt_cache_alloc(&res, daddr, saddr);
+		nrt6 = ip6_rt_cache_alloc(&res, daddr, saddr, 0);
 		if (nrt6) {
 			rt6_do_update_pmtu(nrt6, mtu);
 			if (rt6_insert_exception(nrt6, &res))
@@ -4363,7 +4378,7 @@ static void rt6_do_redirect(struct dst_entry *dst, struct sock *sk, struct sk_bu
 
 	res.fib6_flags = res.f6i->fib6_flags;
 	res.fib6_type = res.f6i->fib6_type;
-	nrt = ip6_rt_cache_alloc(&res, &msg->dest, NULL);
+	nrt = ip6_rt_cache_alloc(&res, &msg->dest, NULL, 0);
 	if (!nrt)
 		goto out;
 
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 6830f7d5e066..86ab4afe547c 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -405,7 +405,7 @@ seg6_lookup_any_nexthop(struct sk_buff *skb, struct in6_addr *nhaddr,
 	}
 
 	skb_dst_drop(skb);
-	if ((flags & RT6_LOOKUP_F_DST_NOREF) && !dst->rt_uncached_list)
+	if (flags & RT6_LOOKUP_F_DST_NOREF)
 		skb_dst_set_noref(skb, dst);
 	else
 		skb_dst_set(skb, dst);
-- 
2.56.1

