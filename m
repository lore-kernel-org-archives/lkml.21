Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745241;
	b=JQbRZp5ReFnle2xfkNoaFJxGHM2fLbPznZv3O8uiSq8F1EnaAMWWV+KtnvKYx26uWzpj
	 qjNUkXl1doVlzRrZfdtQVUc9dZkRtJeRO+wsKikV0X54VV9XJeBv8/Z0Fh4+aip7xwLgY
	 L63i/Sz7WuSaMtbecqDJqPl10S8FM9jqN7p2q5ICuVjcByE1FbS+oQxEKfW3o4BwvUCls
	 9E0Arolvo9Qv+IN8T+GCXYfplaqYgsFaKfQKSbsXjAaJ08pbZvaE5yH+GJDJuvppIftdh
	 qNycwYr5Kd6sKss7CgnPpiNFy18X0vVxX9IAaE1yhyo6st3sou0B8+F79E1pdQbxUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745241;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=D+gYkbMNf1ar9pO/imsVC8+B3kKPUOe7Mg29+5AFxNs=;
	b=0bP10id8nHY7JC3WbF/RyhWRzKk6l7aBwFzoV674pF0U+yMJ5SlhQsdJoLeNIxruyFrr
	 pY8L5knNDFzdlCJvqacyE6oC/g1UgYkwNnEq1bge+UprIQNr1LhwEfM9EqdSsDIoNF9K4
	 Pc58jr6I7Bm1kzMkK0hU748Ro6fGp68H1nKNgcEafk0bLV6WJfmxHz0fLXEYQIgSV80fF
	 wW14Bv7m8YxYoNr01FkyamzkaeOQ3dwKCztdbGTG92OPv3oH/yt83/YkuqAHsQ1SirpUz
	 /0PuSNwGjcQDDb7+jU7/E7G4kvoguu04D3p35ST+q33Ebv1jAEf1TSmh/SGLEFgMBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PebrmhyH;
	arc=none smtp.remote-ip=195.10.208.46
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE880606A32D;
	Tue,  8 Dec 2026 15:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE880606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PebrmhyH
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jkNmt4BZpzNlKB;
	Tue, 08 Dec 2026 16:53:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796745230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D+gYkbMNf1ar9pO/imsVC8+B3kKPUOe7Mg29+5AFxNs=;
	b=PebrmhyHMYdh//iPz76y4SOlXHEGQhYkFc0gEU+EJrmw/GNwjUTqHwbjUwl2gdOGt9EFxy
	CSaR214IWl86jwVLchCNo/Z1AZVhvN+WOGnxhqIFOi71O6Y793wxRhqOMMDnl4+Fzfav7l
	aJOnNncCt/roJHnt3L4UbDby0IJpiF5mlRZp1G466vKSQa/q/hsUdpntwhgqJ2Pl61W9qM
	SGZI40WCAM2U4uMFf+4xTd49NsJPMp3+RC82oD5yZCggxbtwQk8kvy6jfaQ5sZTUOaI9DY
	j/Hx46wNDcBYjjbzDNtwcsomfbZe1CqoMVfp/KPsXpaNelsECOeEfjI9D1uBGA==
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
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next v2 1/2] ipv6: stamp the default route node with a fresh serial on link failure
Date: Tue,  8 Dec 2026 16:53:37 +0100
Message-ID: <6b9d3777898764fe065d87be4aeb42e89dcd4b32.1796737684.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796737684.git.ralf@mandelbit.com>
References: <cover.1796737684.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkNmt4BZpzNlKB

ip6_link_failure invalidates the cached dsts of an RTF_DEFAULT route by
writing -1 into the node's fn_sernum. Once the node already holds -1,
another link failure leaves the serial unchanged, so dsts cached with
that cookie can survive subsequent failures. The assignment also leaves
net->ipv6.fib6_sernum unchanged, and -1 is outside the range that
fib6_new_sernum allocates from, so the serial cannot be ordered against
the namespace generation.

Use fib6_update_sernum under tb6_lock to allocate and stamp a fresh
serial instead.

Advancing the namespace generation also invalidates unrelated dsts using
nexthop objects, which are validated against that generation. This
happens once per ip6_link_failure call: once per queued skb when the
neighbour of the default router fails, and once per packet on the
tunnel transmit error paths that call dst_link_failure, some of which a
remote host can trigger with ICMP errors. These are error paths and add
no cost to the fast path.

This is a preparation for validating dsts by comparing serials by age,
which needs every node serial to come from fib6_new_sernum.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v1 https://lore.kernel.org/netdev/9b0213020e4e2965acea95513181eba738a54a38.1796382778.git.ralf@mandelbit.com/
- Drop the useless from->fib6_table check. (Ido)

 net/ipv6/route.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d3c77941d2cf..7abf78b62338 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1532,9 +1532,11 @@ static struct rt6_info *rt6_make_pcpu_route(struct net *net,
  */
 static DEFINE_SPINLOCK(rt6_exception_lock);
 
-/* Exceptions are accounted to the netns their dst was allocated in.
- * Unlike dev_net(dst->dev), it does not change when the device moves to
- * another netns or when dst_dev_put() points the dst to blackhole_netdev.
+/* Return the netns the dst was allocated in, which owns the fib6 table of
+ * its route. Exceptions are accounted to it, and ip6_link_failure advances
+ * its generation. Unlike dev_net(dst->dev), it does not change when the
+ * device moves to another netns or when dst_dev_put() points the dst to
+ * blackhole_netdev.
  */
 static struct net *rt6_exception_net(const struct rt6_info *rt)
 {
@@ -2874,13 +2876,12 @@ static void ip6_link_failure(struct sk_buff *skb)
 			rt6_remove_exception_rt(rt);
 		} else {
 			struct fib6_info *from;
-			struct fib6_node *fn;
 
 			from = rcu_dereference(rt->from);
-			if (from) {
-				fn = rcu_dereference(from->fib6_node);
-				if (fn && (rt->rt6i_flags & RTF_DEFAULT))
-					WRITE_ONCE(fn->fn_sernum, -1);
+			if (from && (rt->rt6i_flags & RTF_DEFAULT)) {
+				spin_lock_bh(&from->fib6_table->tb6_lock);
+				fib6_update_sernum(rt6_exception_net(rt), from);
+				spin_unlock_bh(&from->fib6_table->tb6_lock);
 			}
 		}
 		rcu_read_unlock();
-- 
2.56.1

