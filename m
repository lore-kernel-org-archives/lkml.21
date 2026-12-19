Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707777;
	b=4MLlvqAyvTkU2JnBSFwi2ZrZS3lhGeG0ExhnSmi+sSMoGN7OCo7s9A3UhGpe5DfncRZG
	 aNqsOWCzexPZFVE8CAPj4g9W7UayreeVL81Qi4cikHPic5vE99i9BKDgRFrWpe1cBxhg2
	 4dfzxeK0tYlz7EgqKfXXDLqaHTGBmQ0u2heoOSEMnuMjRVTr6C0jAGLYHjFLalOsOoBhZ
	 psAio+f5yM0Njxy3jrYaBVQc4Ceo54xJcnd/rW79aDrN37qT/rEfZFydeMXsfrsecCLwq
	 izkNm3rnc7y7On3Ivcr38yXSC3LQWnQYcWY5+YfOem9JByRHFvFfnXCmsnG4cLN5yoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/UlRiaoywp444mKGlfosGemIgtIDq8z1jP1VOQZezk8=;
	b=IaORQ9VZVM1f1lea6nm9oT5RUf8cT+xqXjjaP9iKZN3ZzEHyPcR6znj0Y9Rw7RR4kl0O
	 f8VVOmYorPTBv9M7Vbw0Pa1iFzYDEWROTDzCgh91mUOqkuxjegKecqe/toqONZGfS1O0K
	 FAA6xzrJrhXyCvtAuV7oyk9g1gocrJ2lDedUmlDblk8ddjf9qc3OTHtIVjuaxamwq7Wkw
	 Qi/cotXEWpqad5PK5jnGqRZIyw+x6lvxWeNKisF4vwvIewbpyVL/rnfGdOMV+2sNluyvX
	 IEBHAGTtQNsOsdcOf82uGCHpSN8uG32OQeBICla0TdyGFvio0bWdmZwl7MrLKa8Z+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFGU32gc;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16285606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16285606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFGU32gc
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94f7bb4890eso36358185a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707776; x=1798312576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UlRiaoywp444mKGlfosGemIgtIDq8z1jP1VOQZezk8=;
        b=oFGU32gct2c/s4vMKUepzcv89pxpzmd35z9EP1RMhVXyoisLNDxTx98padRv+JXKjj
         +izfAwalSsTeFd4+gW23a1O1cmrcqQKNQI/xER8vw2P93T7GgkWhg00GuBaF5vJTBpyu
         zq1plIXLcAi/NUFY/Vais60vftdQCIQs5AGRtc8X6DbB/aNWgM2+1kbbwnrpmVwdXHk4
         WePWcW4GYW9Hrex2qDhiHY7C6aUsb+AR2ld4PUANI2lVjFC2EGztAz4ogovWWzeRaLng
         WAg2VvUPNWaaVT5KkbsOQNiMjGhSXPvYkLRIH8F34bamP82Q2dFe/3TxWyEa0L+mPrwT
         +uqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707776; x=1798312576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UlRiaoywp444mKGlfosGemIgtIDq8z1jP1VOQZezk8=;
        b=M3kd8LuWqX+tjfkqk0MJAU04OilbPZJXs1G3s1hY9bWG0YrMIIyGS62hGgEcmzLbkA
         qIWjjeNQ19fjyemmBxPHH0KNPtFAez9ViLdztniI+o1h4Ku/eOHEaIVtH69oRw+Cz/mm
         9cQyLokq/1dkasIaNsZUWzwveWGnvdaQvamPWtmsNc26VaTfck4QSCuiSdUNrc3QxkgY
         vAOpPVzLNOQOnsKljRafJUDgCJB6Y9ZpBVku0YdA4iqVfAaIZ/KSXjfdV0yoiTQ+VGab
         2DH5yBZOgvxiQW/RTZw+g99m4Y8clBAs4uKbWd58qGuv9+oP13OS4Fs+nS2Qf7qYHFoG
         ErHg==
X-Forwarded-Encrypted: i=1; AL+hErF+erMNYvsbzVlMljIQSU1bhd3AuHkjLEq1DHoq4YMwjRIqKe+dD4HjvwdHSrdK/gJEbU08tnzxUB8Ng+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6PGxSPnhjllMYJiJGg3IjKgQKHQxFjIB+AO6ws9YkRP0KIcR/
	71/eGre6qWf55PZutD2+D4sxMFEU44zWxaaYnxqpD/6Ef/uWpiRM8Fk5PkvtSEyllZfy
X-Gm-Gg: AZFdTZcV+lktBOTgj8N/Kl/3nFYa+THroxyN6aO9gFLamXCbd5haKWoznZuRAvZN68e
	6xcF2zwajF2ZDoh3Fq1Q63SfdG/mUwt2jNDAdxlQvv3mof3gi04v28XayKp0bgL/uLKhbJlHJUb
	nhxHpZA5yjtfcCJ7kvooe+qIJv3yNsBP0i9fxfrLk1si2uQH3SP3Oz5zGec0Tv3NeuGt+3ZidRO
	cCxNzejYuHP3KzUBD7cAlMyhJz6EMiaXrisO2P52Eo3+T3aT5gm3Dkmymbgv888Bdhh1ne32tjO
	bJFtaeeproFnapZJQSYysnKkXfFJBDQfwG3krQsElxqIW9VGaol5Pvc84XkDUIowQokBasD3DLB
	3d4Sq/yxldUTBu90YfJuc5BdLCvTlHCOCPFvMSzBCxO795IQrD+xrNOd4zlUEZvjNIbwuDMJfJt
	BpFd7U8MUg3FKWO7Up148SWoVOk53JlUeIreitMzD3tfmI88qKdnTl1V1m9upnFALgOzDEh19jE
	Yp071pQ2UJmwc8q22Tpchbd3/7p5EnD1vXFF4yoyjQEwQdwwtRVkxocCnNHvspFON06+qG0Jyhc
	faTWs0BzGU9hec1fb3KMksmH6XKLJEI=
X-Received: by 2002:a05:620a:a50d:b0:94e:55f:763e with SMTP id af79cd13be357-951deb5d452mr457277485a.5.1797707775837;
        Sat, 19 Dec 2026 11:16:15 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm184028385a.13.2026.12.19.11.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:14 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ipv6: mcast: fix UAF in mld_query_work() and mld_report_work()
Date: Sat, 19 Dec 2026 19:16:12 +0000
Message-ID: <20261219191612.148848-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

mld_query_work() and mld_report_work() lock idev->mc_lock for the
inet6_dev that owns the delayed work, but their helpers
__mld_query_work() and __mld_report_work() re-resolve the device via
in6_dev_get(skb->dev).  If the original inet6_dev (idev_A) is torn down
via addrconf_ifdown(dev, true) (e.g., MTU < 1280 on a non-loopback
device) and a new inet6_dev (idev_B) is installed on the same
net_device before a surviving work item runs, __mld_query_work() or
__mld_report_work() operates on idev_B->mc_list, ma->mca_work, and
ma->mca_refcnt while only holding idev_A->mc_lock.

This can be reached through two paths:

1. mld_query_stop_work() uses non-sync cancel_delayed_work() under
   mc_query_lock, so an already-running mld_query_work() that has
   dequeued skbs and is waiting on idev_A->mc_lock survives
   ipv6_mc_down() / ipv6_mc_destroy_dev().
2. By code inspection, a concurrent igmp6_event_query() or
   igmp6_event_report() can pass the unlocked idev->dead check before
   addrconf_ifdown() sets idev->dead and re-arm mc_{query,report}_work
   after ipv6_mc_down() returns.

Concurrent unsynchronized updates to idev_B's ifmcaddr6 entries cause
refcount_t corruption and slab-use-after-free in igmp6_group_queried().

Fix all parts of this race together:

- Pass the work-owning idev directly into __mld_query_work() and
  __mld_report_work() instead of calling in6_dev_get(skb->dev), and
  check READ_ONCE(idev->dead) under idev->mc_lock before processing
  skbs (purging the local batch and clearing rework if dead).
- Use cancel_delayed_work_sync() outside mc_query_lock in
  mld_query_stop_work(), matching mld_report_stop_work().  ipv6_mc_down()
  unlocks idev->mc_lock before stopping both works, no mc_lock holder
  takes RTNL or flushes mld_wq, and mld_wq (WQ_PERCPU, max_active=1 per
  CPU) attaches the cancel flush barrier directly to the executing
  worker without consuming nr_active.
- Switch both igmp6_event_query() and igmp6_event_report() from
  mod_delayed_work(..., 0) to queue_delayed_work(..., 0).
  mod_delayed_work_on() returns false both when queueing an idle work
  and when skipping a work temporarily disabled by
  cancel_delayed_work_sync().  Using queue_delayed_work() avoids
  introducing an idev reference leak in igmp6_event_query() and also
  fixes the same pre-existing leak in igmp6_event_report() against
  mld_report_stop_work().
- Check READ_ONCE(idev->dead) under mc_{query,report}_lock in
  igmp6_event_{query,report}() and move mld_clear_{query,report}()
  before ipv6_mc_down() in ipv6_mc_destroy_dev().  For a published
  inet6_dev, addrconf_ifdown() writes idev->dead = 1 before calling
  ipv6_mc_destroy_dev(), so the queue spinlock release/acquire ordering
  guarantees concurrent RX handlers observe idev->dead == 1 and cannot
  enqueue or re-arm work after teardown.  On ordinary NETDEV_DOWN
  (unregister == false), idev->dead stays 0 and the queues are not
  purged; any skb queued during cancel_delayed_work_sync() drops its
  temporary idev reference cleanly and stays bounded by MLD_MAX_SKBS
  until a subsequent event (while below MLD_MAX_SKBS) or eventual
  destruction (matching existing mc_report_queue behavior).

Discovery, validation, and testing:
This issue was discovered with AI-assisted static and dynamic analysis,
and AI assistance was also used during patch development and changelog
drafting; all changes were reviewed and verified by the author.  Path 1
was reproduced on an unmodified Linux v7.4-rc7 KASAN kernel (no kernel
modifications or error injection) by an unprivileged user in a user and
network namespace via concurrent MLDv1 queries, multicast group churn,
and MTU transitions across IPV6_MIN_MTU, producing:

  refcount_t: decrement hit 0; leaking memory.
  BUG: KASAN: slab-use-after-free in igmp6_group_queried+0x263/0x2b0
  Read of size 8 at addr ... by task kworker/1:2/120
  Workqueue: mld mld_query_work
  Allocated by task 123: __ipv6_dev_mc_inc+0x37b/0xab0
  Freed by task 117: ipv6_mc_destroy_dev+0x477/0x6d0
  refcount_t: addition on 0; use-after-free.

Per Documentation/process/security-bugs.rst, the reproducer is omitted
from this commit message and is available privately to maintainers on
request.  This complete patch was built with W=1 (0 warnings) on v7.4-rc7
with KASAN, PROVE_LOCKING, DEBUG_MUTEXES, DEBUG_ATOMIC_SLEEP, and
NET_DEV_REFCNT_TRACKER enabled, and verified in QEMU/KVM across 13,500+
rounds (167k queries / 42k MTU churns) of the private unprivileged userns
reproducer with clean teardown and no KASAN, lockdep, or refcount-leak
warnings (kernel selftests were not run).

Note for stable backports: this patch builds on in6_dev_hold_safe()
introduced in commit 9b26518b6896 ("ipv6: mcast: Fix potential UAF in
MLD delayed work"); older stable trees should backport that commit
first or use equivalent nonzero-reference acquisition semantics.

Fixes: 63ed8de4be81 ("mld: add mc_lock for protecting per-interface mld data")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 net/ipv6/mcast.c |   66 ++++++++++++++++++++++++++++--------------------------
 1 file changed, 34 insertions(+), 32 deletions(-)

diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index bce7287ae709..ce8f37aa4d5f 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -1166,10 +1166,8 @@ static void mld_dad_stop_work(struct inet6_dev *idev)
 
 static void mld_query_stop_work(struct inet6_dev *idev)
 {
-	spin_lock_bh(&idev->mc_query_lock);
-	if (cancel_delayed_work(&idev->mc_query_work))
+	if (cancel_delayed_work_sync(&idev->mc_query_work))
 		__in6_dev_put(idev);
-	spin_unlock_bh(&idev->mc_query_lock);
 }
 
 static void mld_report_stop_work(struct inet6_dev *idev)
@@ -1430,14 +1428,15 @@ void igmp6_event_query(struct sk_buff *skb)
 	struct inet6_dev *idev = __in6_dev_get(skb->dev);
 	bool put = false;
 
-	if (!idev || idev->dead)
+	if (!idev || READ_ONCE(idev->dead))
 		goto out;
 
 	spin_lock_bh(&idev->mc_query_lock);
-	if (skb_queue_len(&idev->mc_query_queue) < MLD_MAX_SKBS &&
+	if (!READ_ONCE(idev->dead) &&
+	    skb_queue_len(&idev->mc_query_queue) < MLD_MAX_SKBS &&
 	    in6_dev_hold_safe(idev)) {
 		__skb_queue_tail(&idev->mc_query_queue, skb);
-		if (mod_delayed_work(mld_wq, &idev->mc_query_work, 0))
+		if (!queue_delayed_work(mld_wq, &idev->mc_query_work, 0))
 			put = true;
 		skb = NULL;
 	}
@@ -1449,11 +1448,10 @@ out:
 	kfree_skb(skb);
 }
 
-static void __mld_query_work(struct sk_buff *skb)
+static void __mld_query_work(struct inet6_dev *idev, struct sk_buff *skb)
 {
 	struct mld2_query *mlh2 = NULL;
 	unsigned long max_delay;
-	struct inet6_dev *idev;
 	struct in6_addr group;
 	struct ifmcaddr6 *ma;
 	struct mld_msg *mld;
@@ -1462,7 +1460,7 @@ static void __mld_query_work(struct sk_buff *skb)
 	int len, err;
 
 	if (!pskb_may_pull(skb, sizeof(struct in6_addr)))
-		goto kfree_skb;
+		goto out;
 
 	/* compute payload length excluding extension headers */
 	len = ntohs(ipv6_hdr(skb)->payload_len) + sizeof(struct ipv6hdr);
@@ -1479,11 +1477,7 @@ static void __mld_query_work(struct sk_buff *skb)
 	    ipv6_hdr(skb)->hop_limit != 1 ||
 	    !(IP6CB(skb)->flags & IP6SKB_ROUTERALERT) ||
 	    IP6CB(skb)->ra != htons(IPV6_OPT_ROUTERALERT_MLD))
-		goto kfree_skb;
-
-	idev = in6_dev_get(skb->dev);
-	if (!idev)
-		goto kfree_skb;
+		goto out;
 
 	mld = (struct mld_msg *)icmp6_hdr(skb);
 	group = mld->mld_mca;
@@ -1565,8 +1559,6 @@ static void __mld_query_work(struct sk_buff *skb)
 	}
 
 out:
-	in6_dev_put(idev);
-kfree_skb:
 	consume_skb(skb);
 }
 
@@ -1594,8 +1586,13 @@ static void mld_query_work(struct work_struct *work)
 	spin_unlock_bh(&idev->mc_query_lock);
 
 	mutex_lock(&idev->mc_lock);
-	while ((skb = __skb_dequeue(&q)))
-		__mld_query_work(skb);
+	if (!READ_ONCE(idev->dead)) {
+		while ((skb = __skb_dequeue(&q)))
+			__mld_query_work(idev, skb);
+	} else {
+		__skb_queue_purge(&q);
+		rework = false;
+	}
 	mutex_unlock(&idev->mc_lock);
 
 	if (rework && queue_delayed_work(mld_wq, &idev->mc_query_work, 0))
@@ -1610,14 +1607,15 @@ void igmp6_event_report(struct sk_buff *skb)
 	struct inet6_dev *idev = __in6_dev_get(skb->dev);
 	bool put = false;
 
-	if (!idev || idev->dead)
+	if (!idev || READ_ONCE(idev->dead))
 		goto out;
 
 	spin_lock_bh(&idev->mc_report_lock);
-	if (skb_queue_len(&idev->mc_report_queue) < MLD_MAX_SKBS &&
+	if (!READ_ONCE(idev->dead) &&
+	    skb_queue_len(&idev->mc_report_queue) < MLD_MAX_SKBS &&
 	    in6_dev_hold_safe(idev)) {
 		__skb_queue_tail(&idev->mc_report_queue, skb);
-		if (mod_delayed_work(mld_wq, &idev->mc_report_work, 0))
+		if (!queue_delayed_work(mld_wq, &idev->mc_report_work, 0))
 			put = true;
 		skb = NULL;
 	}
@@ -1629,9 +1627,8 @@ out:
 	kfree_skb(skb);
 }
 
-static void __mld_report_work(struct sk_buff *skb)
+static void __mld_report_work(struct inet6_dev *idev, struct sk_buff *skb)
 {
-	struct inet6_dev *idev;
 	struct ifmcaddr6 *ma;
 	struct mld_msg *mld;
 	int addr_type;
@@ -1656,10 +1653,6 @@ static void __mld_report_work(struct sk_buff *skb)
 	    !(addr_type&IPV6_ADDR_LINKLOCAL))
 		goto kfree_skb;
 
-	idev = in6_dev_get(skb->dev);
-	if (!idev)
-		goto kfree_skb;
-
 	/*
 	 *	Cancel the work for this group
 	 */
@@ -1675,7 +1668,6 @@ static void __mld_report_work(struct sk_buff *skb)
 		}
 	}
 
-	in6_dev_put(idev);
 kfree_skb:
 	consume_skb(skb);
 }
@@ -1703,8 +1695,13 @@ static void mld_report_work(struct work_struct *work)
 	spin_unlock_bh(&idev->mc_report_lock);
 
 	mutex_lock(&idev->mc_lock);
-	while ((skb = __skb_dequeue(&q)))
-		__mld_report_work(skb);
+	if (!READ_ONCE(idev->dead)) {
+		while ((skb = __skb_dequeue(&q)))
+			__mld_report_work(idev, skb);
+	} else {
+		__skb_queue_purge(&q);
+		rework = false;
+	}
 	mutex_unlock(&idev->mc_lock);
 
 	if (rework && queue_delayed_work(mld_wq, &idev->mc_report_work, 0))
@@ -2880,13 +2877,18 @@ void ipv6_mc_destroy_dev(struct inet6_dev *idev)
 {
 	struct ifmcaddr6 *i;
 
+	/* For a published inet6_dev, idev->dead is already set; purging
+	 * under the queue locks ensures concurrent igmp6_event_{query,report}()
+	 * observe idev->dead and cannot re-arm work after ipv6_mc_down().
+	 */
+	mld_clear_query(idev);
+	mld_clear_report(idev);
+
 	/* Deactivate works */
 	ipv6_mc_down(idev);
 	mutex_lock(&idev->mc_lock);
 	mld_clear_delrec(idev);
 	mutex_unlock(&idev->mc_lock);
-	mld_clear_query(idev);
-	mld_clear_report(idev);
 
 	/* Delete all-nodes address. */
 	/* We cannot call ipv6_dev_mc_dec() directly, our caller in
