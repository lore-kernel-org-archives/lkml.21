Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981883;
	b=00mMIHU50dBPwSkx7JK0/Mzh1jmjeQAor026X4duLXayS+rGUmSPpJKva0Ae1/puBIO+
	 9OHmaxD9DgWjHislw/89LV2kYFDJgPBCE4huWY+frYXptMSvpwh+u/DPNBBU3TuZ/6uIC
	 IWeNFu1Ef5VvSol16LRCgzrZEu/XRimAAzq5HKpgY57lHTf/o2F2otqnO3kzqMheW3L31
	 RZa32VICxO4BvsvR1LmRhr1H19V98V0bqMA8eqhb55XWeeskNFiuAuNaq3a5R6zNIhAw/
	 hgy2W9dtu0Sg7NQ74nV61bBCjDeDU4tAHeJC7Wknq3ZfdeNybHeIl5RcMcXa8XkfVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981883;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=RKfZuhOR456B6EQoWwGe8HrbiwvWI6S+r79kK6n/mSk=;
	b=FB1UopDikTGH3YvLfD1HXpS85IDr3YEPJr5OKlCcGBsCv6TD6ts+vLNelmuq6By3SLVB
	 h9F/nthrqTCN8JLSxB6eN+FpOfldmyHLhwMaTzbg7Xh8wGBpR4d4sjCD9Ko/ks4NPo5xv
	 VVPGCxMCCWtsOWUWIJA/6rIt0kcl4Tvtw5h+ldCwC+qYTY9wsf6vDVwwEkmuCFYHzTTjL
	 TWToQ5fCsEqAvgWLa5tNONeldJYs81E4t5nvRjlLZXCRxNZFDOZoA0Rxg/RHn8+63aZYh
	 VCCJEXpvDX76NR6VeNsKptvmepreClgytTQrjlqf+R2Ga5oVYH1Ozo9Z62PHAAmlBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=a0RqewTt;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0702606A325;
	Fri, 11 Dec 2026 09:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0702606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=a0RqewTt
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jm4Hq6V0SzLmhD;
	Fri, 11 Dec 2026 10:37:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RKfZuhOR456B6EQoWwGe8HrbiwvWI6S+r79kK6n/mSk=;
	b=a0RqewTt3B/gbucRGN7yxLIoknQV9GiLgdWCE9JORXDtaIs9KqfdJ7KQjUDQU6EuL+dsxG
	ii53ffO4yX22UHPhzyVCIFnE4MatcPthP9GMU+lXvxlNo2bANTKANqof2jp9IaTKM9PbV+
	HysmpG58/tJeAc3K1YRgLIq+w2+wjkN6swx5WiG/VpicGw9T0ikqdcmaV57s77VrZIuTkM
	hE7Za53FsSLvhDAMenACzShG8O0NvPCRUcwNEiwNYoVaEa+8yVSSr8jd1XckamHz8EN/nV
	0OVRU9p9XCHMn4ZkGK9dcDakOfHWpqnUF+RNTKbc8dFnQ91Y2yIry3m6leKZsA==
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
Subject: [PATCH net-next v3 2/4] ipv6: check nexthop-object dsts under RCU and require their route
Date: Fri, 11 Dec 2026 10:37:42 +0100
Message-ID: <369e06d51f803dcc77718bd6c298ab4edc1a0c7c.1796977900.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm4Hq6V0SzLmhD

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
the dst is compared with, so its holders keep using it, and the dst
stays in the per-CPU slot of the nexthop, which other routes may share.
The same will apply to a superseded dst kept on the uncached list: when
its device is unregistered, the flush clears rt->from and points the dst
to blackhole_netdev, whose netns generation can then match by chance.

Check rt->from in rt6_is_valid, which now runs under rcu_read_lock in
ip6_dst_check and reads the netns with dst_dev_net_rcu. ip6_dst_check
then rejects the dst, as it does other dsts without a route, and
rt6_get_pcpu_route replaces it for the routes still using the nexthop
instead of handing it out again.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/netdev/7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com/
- Check rt->from in rt6_is_valid, so that rt6_get_pcpu_route also
  replaces a per-CPU dst whose route is gone. (Sashiko)

Added in v2.

 net/ipv6/route.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 56040f874c62..c77c209afef2 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1482,8 +1482,9 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
-	return READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
-	       rt6->sernum == rt_genid_ipv6(dev_net(rt6->dst.dev));
+	return rcu_access_pointer(rt6->from) &&
+	       READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
+	       rt6->sernum == rt_genid_ipv6(dst_dev_net_rcu(&rt6->dst));
 }
 
 /* It should be called with rcu_read_lock() acquired */
@@ -2832,9 +2833,6 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
 
 	rt = dst_rt6_info(dst);
 
-	if (rt->sernum)
-		return rt6_is_valid(rt) ? dst : NULL;
-
 	rcu_read_lock();
 
 	/* All IPV6 dsts are created with ->obsolete set to the value
@@ -2842,16 +2840,20 @@ INDIRECT_CALLABLE_SCOPE struct dst_entry *ip6_dst_check(struct dst_entry *dst,
 	 * into this function always.
 	 */
 
-	from = rcu_dereference(rt->from);
+	if (rt->sernum) {
+		dst_ret = rt6_is_valid(rt) ? dst : NULL;
+		goto out;
+	}
 
+	from = rcu_dereference(rt->from);
 	if (from && (rt->rt6i_flags & RTF_PCPU ||
 	    unlikely(rt->dst.rt_uncached_list)))
 		dst_ret = rt6_dst_from_check(rt, from, cookie);
 	else
 		dst_ret = rt6_check(rt, from, cookie);
 
+out:
 	rcu_read_unlock();
-
 	return dst_ret;
 }
 EXPORT_INDIRECT_CALLABLE(ip6_dst_check);
-- 
2.56.1

