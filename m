Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807288;
	b=o/82jecanVN8OfFXBF8cJRzTIV6y9nEb7i5bSpVLIl1azjmzYJQRm5NsjKoYEunGuNhI
	 l15V9K+NuEFrEvnymX+jSEHO+QTMjq592fnABsROebJEbFYxDZJOzq1vG6ZxKluiC9TQ+
	 IbgsPjjhgfWEDNeiRM+MSw58SsfaJPoNSsDjwr4y/AdEu/6BJ0hB5yPg1ugtsxs/rVWU3
	 amat86TxN4YSA2vrg226rG8F5nygUJghWnAKc09jKwVqOk8Ygp0bzi5XNeXQ+wmYr9b13
	 k0S2aXim3wjhANCDwywuuW9h9todI7GMMTBWGJ8/1ozoeE7kEG6b2++/DNbiV9R/GsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807288;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=piNOQ8ZruVHaU7Y2Dfz6qMpYKzS3eRddwsjQfEcD1sQ=;
	b=KD6M/80MFnINqXA0t7FI8qnnru/OKHu5cm/ndY9bFSkCae7PGRmGNMsQH6Xbxn/14pjD
	 9pAfa++ptksapijPcuWoS3MCwLvpicZySn9/JQogcYM1wuHtw2ZUoJDy5gsqHBKrMSAMF
	 1F4LKOo/2OqPrm9B3oZsWBJN8iaCI08SA6s99hYBGWSRX36aDCfK/Xc4aHsnjEQVTpXfX
	 aCHAAS/8MhDV51QCsdwavVxJgpxJSTF9Zzbu1nEhOyaPqTXI0c9iMkmlFvJtwG5PuMUn9
	 /4rfhvVfiijYRZUQaDfG2xLXf7MLKa3bXIDHPn/i2aJtR69uC18QFUNZeIISV6L3RVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ef32r4KU;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F8A7606A31D;
	Wed,  9 Dec 2026 09:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ef32r4KU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ef32r4KUHff3RuvtuNfq5c5TfslGTCaISldpw30YSK/UNI+N6n7G+kXtqmy2f9sHWxOB5H6g01cby
	 o4fy7moC6MwYlsNqWBuNDzfYv6Y/Zu/Kn5qBmG3OWgATYBnsQGllpn52iEWedFTLTNLOqSAKbj4hR5
	 8uo36xdEDnnmbobQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b191a70af4-70d2d;
	Wed, 09 Dec 2026 17:08:02 +0800 (CST)
X-RM-TRANSID:2ee46b191a70af4-70d2d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b191a6fd67-d94a0;
	Wed, 09 Dec 2026 17:08:02 +0800 (CST)
X-RM-TRANSID:2ee26b191a6fd67-d94a0
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v9] net/rds: check the loopback address directly
Date: Wed,  9 Dec 2026 17:07:59 +0800
Message-ID: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

__rds_conn_create() decides whether a connection is loopback by calling
rds_trans_get_preferred() with the destination address.  That runs from
the rdma_cm handler path, where cma_ib_req_handler() already holds
handler_mutex, so the check ends up locking the probe id's own
handler_mutex, a different instance of the lock class that is already
held, or takes rds_trans_sem under handler_mutex.  Lockdep reports these
as recursive and circular locking, but neither is a real deadlock since
the probe id is private.

All the decision needs is whether the destination is a local address, so
check that directly instead of probing every transport: compare against
the loopback network for IPv4-mapped addresses, inet_addr_type() for
IPv4 and ipv6_chk_addr() for IPv6.

This is the same answer rds_tcp_laddr_check() gives, without taking any
transport lock in the rdma_cm handler context.

Reported-by: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
Suggested-by: Allison Henderson <achender@kernel.org>
Link: https://lore.kernel.org/all/6f68f3e15dcbe159ccb4503f27329de05c125047.camel@kernel.org/
Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
Cc: stable@vger.kernel.org
Reviewed-by: Allison Henderson <achender@kernel.org>
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
v9:
- describe the handler mutex accurately (the probe id has its own
  instance of the same lock class; neither report is a real deadlock).
- update the helper comment and the loopback check comment.
- move the helper above the comment that documents __rds_conn_create().
- use ipv4_is_loopback() instead of casting the address.
---
Note for stable: this uses ipv6_chk_addr(), so stable trees where IPv6
can be built as a module need "depends on IPV6 || !IPV6" on CONFIG_RDS.
---
 net/rds/connection.c | 49 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623..8ecd22cb7 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -35,6 +35,7 @@
 #include <linux/slab.h>
 #include <linux/export.h>
 #include <net/ipv6.h>
+#include <net/route.h>
 #include <net/inet6_hashtables.h>
 #include <net/addrconf.h>
 
@@ -161,6 +162,43 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	cp->cp_flags = 0;
 }
 
+/*
+ * Check whether addr is a local address without going through the
+ * transports: this runs from the rdma_cm handler path, where asking a
+ * transport's ->laddr_check() would take the probe id's own
+ * handler_mutex, a different instance of the lock class that is
+ * already held, or take rds_trans_sem under it.
+ */
+static bool rds_conn_addr_is_local(struct net *net,
+				   const struct in6_addr *addr, int dev_if)
+{
+	bool ret = false;
+
+	if (ipv6_addr_v4mapped(addr)) {
+		if (ipv4_is_loopback(addr->s6_addr32[3]))
+			return true;
+		return inet_addr_type(net, addr->s6_addr32[3]) == RTN_LOCAL;
+	}
+
+	if (ipv6_addr_loopback(addr))
+		return true;
+
+#if IS_ENABLED(CONFIG_IPV6)
+	if (ipv6_mod_enabled()) {
+		struct net_device *dev = NULL;
+
+		rcu_read_lock();
+		if (dev_if)
+			dev = dev_get_by_index_rcu(net, dev_if);
+		if (!dev_if || dev)
+			ret = ipv6_chk_addr(net, addr, dev, 0);
+		rcu_read_unlock();
+	}
+#endif
+
+	return ret;
+}
+
 /*
  * There is only every one 'conn' for a given pair of addresses in the
  * system at a time.  They contain messages to be retransmitted and so
@@ -179,7 +217,6 @@ static struct rds_connection *__rds_conn_create(struct net *net,
 {
 	struct rds_connection *conn, *parent = NULL;
 	struct hlist_head *head = rds_conn_bucket(laddr, faddr);
-	struct rds_transport *loop_trans;
 	struct rds_conn_path *free_cp = NULL;
 	unsigned long flags;
 	int ret, i;
@@ -245,13 +282,11 @@ static struct rds_connection *__rds_conn_create(struct net *net,
 	}
 
 	/*
-	 * This is where a connection becomes loopback.  If *any* RDS sockets
-	 * can bind to the destination address then we'd rather the messages
-	 * flow through loopback rather than either transport.
+	 * This is where a connection becomes loopback.  If the destination
+	 * address is local then we'd rather the messages flow through
+	 * loopback rather than either transport.
 	 */
-	loop_trans = rds_trans_get_preferred(net, faddr, conn->c_dev_if);
-	if (loop_trans) {
-		rds_trans_put(loop_trans);
+	if (rds_conn_addr_is_local(net, faddr, conn->c_dev_if)) {
 		conn->c_loopback = 1;
 		if (trans->t_prefer_loopback) {
 			if (likely(is_outgoing)) {


