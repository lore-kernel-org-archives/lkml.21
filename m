Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515275;
	b=u9VIo+Ufmny+rBOyHHSx6PYEO2/CisBS1bF0HdwHtg4BH1zs4K1bN4R/eg3gLhq3ajhS
	 MeYG6hlUwEOZPXQS//1imX2w6gdAOnbDior/K7zHxnx+73Icdh9rwzxQzqTmhYJCzhnw8
	 bWeoRA2WMdXsswrLqiJERUbr6vXrlurE4cd2gaFxHkAWxwR5310uJulQt+xhXp5ifBFE5
	 buxRERZkFwZSm7aChhf5EnhRad+9Db444cBtcEFhOoiNgXWlGFAgnNRDIQxOx73B3xCTm
	 JopKY46p7obuXCM/xcYCl3i6uOy0MIJOtieszogsuGv6EO2/pzxrw2y0STQKg0EtDlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515275;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=NZ+ocVoafXqmZnli3IgOz6uEuYh2k1qhBDf8jBIGWXI=;
	b=q4xvQtJRHu0E01QHaziIlb+7TgC06oThKFSe0l5QUDKgVcay1a6Jj6X73ADhOYLzhuUp
	 2e1IQgbaiYJbin92ntxt3TirE5imNopW6RBhOTSkTtYn4LCVnNc2gsGGvHm71t9eN2a7W
	 /t17U1WFrRDpCUVHPMvmvgeMpB3reNw7arldUeGg270j2RPhAAY3JDxYJ3HBU08XElmln
	 RfDpucIrfKJlixrJDkBkw4IswfqARkJpDe/T/C5+QQSbEfA8nNRXsQMkSPA/IcdXGxWH7
	 rE8VMSmHVm4wW5Jncdvu6UwrsvugcekHeCyiYeeAnV0YYkjzLaXJKGFlAVQYXkm21Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePjpwprl;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB62606A68C;
	Thu, 17 Dec 2026 13:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB62606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePjpwprl
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jqsYF2jHfzLmgm;
	Thu, 17 Dec 2026 14:47:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797515265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NZ+ocVoafXqmZnli3IgOz6uEuYh2k1qhBDf8jBIGWXI=;
	b=ePjpwprlrnya8vrkaTVlG8KYalGk7LfnGghtpCZVKLVKWeAbkJKU9WzqsNe+5B8MBH/LMf
	5Z8OGW4dIoZLFPun/2sdPpLWzwSBWptiDD21d4jQDoInGySXrEOWpDQRKF0cN6ZV62b4V9
	U8fjtSrCd05U1c88Bofq1xqZvRLFLoYT02rTpImtZXnqfYI2dPMu4LRT3BSI6MElRnBzpu
	abCLIucW0AEarKLD93WTUEWgySOovyIcSIMWDAudewe4ZnXZbya5uLBmozuuKMxI6cYWGu
	itKf1dMSPDz1y3jgGAaqtuaeXfvmERRuACjyVsSRcxpHE94epYmLeukK84hl0Q==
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
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next 2/4] ipv6: take the netns of a nexthop-object dst from its ops
Date: Thu, 17 Dec 2026 14:47:24 +0100
Message-ID: <06beff525a923468fbcb7594b0a0ccfdc14a7c0a.1797513940.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797513940.git.ralf@mandelbit.com>
References: <cover.1797513940.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqsYF2jHfzLmgm

rt6_is_valid validates a nexthop-object dst by comparing its stored
generation (rt->sernum) with the FIB generation of its device's netns
(dst_dev_net_rcu(&rt->dst)).

Reading dst->dev can race with dst_dev_put and
rt6_uncached_list_flush_dev, which replace dst->dev with
blackhole_netdev. A concurrent rt6_is_valid can see rt->from and
dst->obsolete before the dst is detached, then see blackhole_netdev
afterwards, and compare rt->sernum against init_net's generation instead
of the dst's own netns. If the dst was already stale in its own netns
but init_net's generation happens to match rt->sernum, rt6_is_valid
wrongly treats the detached dst as valid, so packets sent through it are
dropped until the next check.

Move and reuse rt6_exception_net to get the netns from dst->ops instead.
It always returns the netns the dst was allocated and stamped in, and
never changes when dst->dev is replaced.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipv6/route.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 795a449f57b8..f0245877ce88 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1480,11 +1480,26 @@ static struct rt6_info *ip6_rt_pcpu_alloc(const struct fib6_result *res)
 	return pcpu_rt;
 }
 
+/* Return the netns the dst was allocated in, which owns the fib6 table of
+ * its route. Exceptions are accounted to it, ip6_link_failure() advances its
+ * generation and rt6_is_valid() checks nexthop-object dsts against it.
+ * Unlike dev_net(dst->dev), it does not change when the device moves to
+ * another netns or when dst_dev_put() points the dst to blackhole_netdev.
+ *
+ * Only valid for dsts allocated with the ops of a netns: those of
+ * ip6_blackhole_route() use the global ip6_dst_blackhole_ops, but have
+ * neither a route nor a sernum, so no caller gets one.
+ */
+static struct net *rt6_exception_net(const struct rt6_info *rt)
+{
+	return container_of(rt->dst.ops, struct net, ipv6.ip6_dst_ops);
+}
+
 static bool rt6_is_valid(const struct rt6_info *rt6)
 {
 	return rcu_access_pointer(rt6->from) &&
 	       READ_ONCE(rt6->dst.obsolete) == DST_OBSOLETE_FORCE_CHK &&
-	       rt6->sernum == rt_genid_ipv6(dst_dev_net_rcu(&rt6->dst));
+	       rt6->sernum == rt_genid_ipv6(rt6_exception_net(rt6));
 }
 
 /* It should be called with rcu_read_lock() acquired */
@@ -1551,17 +1566,6 @@ static struct rt6_info *rt6_make_pcpu_route(struct net *net,
  */
 static DEFINE_SPINLOCK(rt6_exception_lock);
 
-/* Return the netns the dst was allocated in, which owns the fib6 table of
- * its route. Exceptions are accounted to it, and ip6_link_failure advances
- * its generation. Unlike dev_net(dst->dev), it does not change when the
- * device moves to another netns or when dst_dev_put() points the dst to
- * blackhole_netdev.
- */
-static struct net *rt6_exception_net(const struct rt6_info *rt)
-{
-	return container_of(rt->dst.ops, struct net, ipv6.ip6_dst_ops);
-}
-
 /* Remove rt6_ex from hash table and free the memory
  * Caller must hold rt6_exception_lock
  */
-- 
2.56.1

