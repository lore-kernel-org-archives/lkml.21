Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380801;
	b=XnPpZ3F/G5FdiWXpcgd6/Dk5nYBKo0KckXNgSojm/Yd31nS2ei6v5XwHkjiHCPXaXpry
	 DGjPtzs/VDWc9SGrMmIoFPPxz6oC7/idNBhN54PlorNZsrsdeNpBGeYry6SneHP3FvuhJ
	 E64l2VnamUV7T177HIi4l4NCos2ufRU3ch4sftxPrglOhN/iHzhl5R7t/B6VoLyss6zUf
	 4r6OlGmpUcdNULZ5uJNz51uFv33DpEoLTNvjc4I74FQr2gAZv1+8m75OL4H60GFQtTdPx
	 q4Gq/ALN9SxpzDA3GT0bwBwV+EKD0F4oRCXkhkZagOvfhpLOlbYSTEWHIUWdbzbt3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380801;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i7JZyXlrS1aO3AU82qj8cT9Jt8ZUCFjrdcRv0L+9e/c=;
	b=yqofD7Qs4czaCobOJqze6P5QnI1D9alguS3sGlvx6cSq+9sfMArjkCWvISgj/rAwcU1W
	 0j07LK2Wb7OpUH6nC/+8lb9lHcJU8GmD5qEdTMFdYEQjnyq/zDheHUo3kTfd/EEPsdYgR
	 vVGpaTp/IBYrNkeuTxSMEqZ87FiKzIs4d7ohchKyFu6lo9RMTF2VI6y12NPXW62A1FfVR
	 PyDKT7qU17qxsHhsGVPaAJ7RnNglffc4tSCnzjEuku0aM1OrrEx6qvZHUWjEfhsuYnd+c
	 GcmILz61/v9/HwZiIYsMo2/VgmULiRuKuc6pXcHDuEHbVEoAw9iLn5V1xLTVauIcS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fgp3+8bP;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F34606A322;
	Fri,  4 Dec 2026 10:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fgp3+8bP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fgp3+8bP787t8CWvX/r/qHSgiWX0deDq/2oF3a56vyq7R+ZjN38Yp9qL9D2XcYEZENJ4oq1FXo3sj
	 jk3PEsSXHf+kY3Ar9uuZPoYvM8L0OxwMK1dmgzQ/2Y9XvuA0w9mCzRTTEPQ+u9yR95eYy1WIsYSBCX
	 Mno0R8lQJSmMThIw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b12987cc85-46bb3;
	Fri, 04 Dec 2026 18:39:57 +0800 (CST)
X-RM-TRANSID:2ee46b12987cc85-46bb3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b12987bf45-962d7;
	Fri, 04 Dec 2026 18:39:56 +0800 (CST)
X-RM-TRANSID:2ee96b12987bf45-962d7
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8] net/rds: check the loopback address directly
Date: Fri,  4 Dec 2026 18:39:54 +0800
Message-ID: <20261204103955.790-1-chenaibing@cmss.chinamobile.com>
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
rdma_cm's handler_mutex, so the check either takes that mutex again
through the IB transport's ->laddr_check()/rdma_destroy_id() or holds
rds_trans_sem under it, which lockdep reports as circular or recursive
locking once a connection is established.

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
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
Note for stable: this uses ipv6_chk_addr(), so stable trees where IPv6
can be built as a module need "depends on IPV6 || !IPV6" on CONFIG_RDS.
---
 net/rds/connection.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623..e4143907f 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -35,6 +35,7 @@
 #include <linux/slab.h>
 #include <linux/export.h>
 #include <net/ipv6.h>
+#include <net/route.h>
 #include <net/inet6_hashtables.h>
 #include <net/addrconf.h>
 
@@ -169,6 +170,42 @@ static void __rds_conn_path_init(struct rds_connection *conn,
  * For now they are not garbage collected once they're created.  They
  * are torn down as the module is removed, if ever.
  */
+/*
+ * Check whether addr is a local address without going through the
+ * transports: this runs from the rdma_cm handler path, where asking a
+ * transport's ->laddr_check() would take rdma_cm's handler_mutex again
+ * or call into RDS transports under rds_trans_sem.
+ */
+static bool rds_conn_addr_is_local(struct net *net,
+				   const struct in6_addr *addr, int dev_if)
+{
+	bool ret = false;
+
+	if (ipv6_addr_v4mapped(addr)) {
+		if (*(u8 *)&addr->s6_addr32[3] == IN_LOOPBACKNET)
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
 static struct rds_connection *__rds_conn_create(struct net *net,
 						const struct in6_addr *laddr,
 						const struct in6_addr *faddr,
@@ -179,7 +216,6 @@ static struct rds_connection *__rds_conn_create(struct net *net,
 {
 	struct rds_connection *conn, *parent = NULL;
 	struct hlist_head *head = rds_conn_bucket(laddr, faddr);
-	struct rds_transport *loop_trans;
 	struct rds_conn_path *free_cp = NULL;
 	unsigned long flags;
 	int ret, i;
@@ -249,9 +285,7 @@ static struct rds_connection *__rds_conn_create(struct net *net,
 	 * can bind to the destination address then we'd rather the messages
 	 * flow through loopback rather than either transport.
 	 */
-	loop_trans = rds_trans_get_preferred(net, faddr, conn->c_dev_if);
-	if (loop_trans) {
-		rds_trans_put(loop_trans);
+	if (rds_conn_addr_is_local(net, faddr, conn->c_dev_if)) {
 		conn->c_loopback = 1;
 		if (trans->t_prefer_loopback) {
 			if (likely(is_outgoing)) {


