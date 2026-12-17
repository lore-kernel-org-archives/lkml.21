Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500479;
	b=1e19Qt7BySy8kXyIS7OX4EAxKpig2g90/sxpnj0DDLoKHU2axECcTjVsdX17Xi4Lx4j/
	 g00DcWwji/Y09rOoqSNSUFqn2UOtMAkHv5kcKUikXQbaTEh4YBuK5mNuU8JEKLMHHdqqi
	 aogg17ystW/ej8vHvTi0OrOtzm3QkB+zO6Mc3V/qztnCDpQ8boap+n10UcZUEp9k9gQzZ
	 YN60iwZwkw3Ak0bRBgZLPwP8LEdrEsR9kOzynFsh8c5LD6vufyFWX16nxpKXdYRapJrxL
	 oseeA4JoqiGFBwJ49WK7U4Cju+sgWxfulbJiI2CYufAGR1e4KPPM6cF0mMaFlaGJxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500479;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=eXzd+qZ0FupPMTG7ViZqcMYnvrUqmaPmqRrDkoQ/M54=;
	b=Zy2FdhDgkIQZAKp7D6aE04ZY4vlm7GLnmPFgj+vBIkHcJrX43tB+JnUtTt7LzMwrEYwj
	 IbAAtKS6IlSAPIHzzl3GdUJy1qzcy3qHZoSj1/eH7NVC+sCyx8jQdFZFrsXP3pTTwq5V7
	 Urbxrvhxbl3i+OgQxTuyMa7hohm1MFF9zXh9YPE3/AX5bCfBcs7F4JtZmkhl/sVk09iH3
	 eX+5RsyM4rdLRjViu0ed5hsb4+3b/3nzuSuKvJX7msPEvEaUO+QbpIN6sNR7g+nZpY6v6
	 ckfeN2qgKPn7H2PPXmd+ltJeFE2bRVzvNfzY8HOcw7rh89CcvInUHvAWd8hnxUHzf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=OX+y5NHO;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB22606A32C;
	Thu, 17 Dec 2026 09:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB22606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=OX+y5NHO
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jqm4h56nRzKnWc;
	Thu, 17 Dec 2026 10:41:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797500468;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=eXzd+qZ0FupPMTG7ViZqcMYnvrUqmaPmqRrDkoQ/M54=;
	b=OX+y5NHOigdS98lhityyVm/oxdMnZhHlHY1XZt0coCJQLBIbIgLIRXv+pTQnZcV/Kcj+L7
	HjkiHb3IGBwN2775OWwCwVNZ6grAELft4Psxu/CelxOk98PiOyN/4WE3WsYPQbkhx44MnC
	YqxIr1CieBN4v7/SakehQrKeRSbzWGGTqEuxiVkM995ag46quKfXVSCIyojOgWdgSZ+Up1
	u0bhRUpu9FPgUuS91y2oK9VT8E1t6Xq5xLcxvp2il8CPS/gUL7v/ejzWTvDRzBQMzRUR8v
	flpKkpP8RWxaVRPaEzNfKiuqtcsMc7bL0aZ/CfILZd6cgXm+2W2W4Y9iG4r8rA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH ipsec v5] xfrm: advance the route generation when policies are removed
Date: Thu, 17 Dec 2026 10:40:53 +0100
Message-ID: <20261217094054.175616-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jqm4h56nRzKnWc

Inserting a policy advances the route generation, but deleting, flushing
or expiring one does not. This is problematic because routes cached by
sockets are checked against that generation, and the following scenario
can happen:
- a socket caches a plain route while an allow policy matches its flow;
- the allow policy is removed;
- the socket keeps sending in plaintext even though a policy requiring
  IPsec now matches.

Advance the generation in __xfrm_policy_unlink, so that no removal path
can miss it. Only global output policies affect cached routes, so skip
input, forward and socket policies on both insertion and removal.

For IPv4, advancing the generation is a simple atomic increment done
inline (ordered after the policy change). For IPv6, it walks the FIB,
which should not happen under xfrm_policy_lock, repeatedly during a
flush, or from the policy timer in softirq context. Always defer the
IPv6 update to a work item instead, and have sleepable callers flush it
after dropping the lock so routes are invalidated before they return.
The policy timer cannot sleep, so when a policy expires via its timer,
IPv6 routes are only invalidated once the work item runs.

Also, xfrm_policy_insert previously advanced the generation before
unlinking the policy it replaces, which could still match until then.
Advance it after the unlink instead.

Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
This was found while working on a separate issue on IPv6 routing and was
reproduced in a VM test setup, not in production. The selftest
reproducing it is posted separately to ipsec-next, as Steffen asked.

Changes since v4 https://lore.kernel.org/netdev/cover.1796810617.git.ralf@mandelbit.com/
- Advance the route generation in __xfrm_policy_unlink, so that no path
  that removes a policy can miss it, with a kdoc stating that callers
  that can sleep flush the IPv6 work. (Sabrina, Nicolas)
- Always leave the IPv6 bump to the work item, also on insert, so that
  the FIB walk no longer runs under xfrm_policy_lock, and flush the work
  in process context, including after a hard XFRM_MSG_POLEXPIRE.
  (Sashiko)
- Only advance the route generation for output policies, also on
  insert. (Sashiko)
- Drop the comment in xfrm_net_pre_exit and rewrite the commit message.
  (Sabrina)
- Drop Nicolas's RB tag since the patch changes substantially from v4.
- Move the selftest to a separate patch for ipsec-next. (Steffen)

Changes since v3 https://lore.kernel.org/netdev/cover.1796200887.git.ralf@mandelbit.com/
- Mention that an IPv6 socket can still send through a route cached
  under the removed policy until the deferred bump runs, also for a hard
  XFRM_MSG_POLEXPIRE. (Nicolas)

Changes since v2 https://lore.kernel.org/netdev/cover.1795797791.git.ralf@mandelbit.com/
- Leave the IPv6 route generation bump in xfrm_policy_delete, which also
  runs from the policy timer in softirq context, to a work item, which
  coalesces the expiries into one FIB walk. (Sashiko, Nicolas)
- Order the policy unlink before the IPv4 bump. (Sashiko)
- Drop Nicolas's Reviewed-by, since the delete path changed.

Changes since v1 https://lore.kernel.org/netdev/20261126111516.317545-1-ralf@mandelbit.com/
- Add a selftest. (Nicolas)
- Cc ipsec@lists.linux.dev.

 include/net/netns/xfrm.h |  1 +
 net/xfrm/xfrm_policy.c   | 62 ++++++++++++++++++++++++++++++++++------
 net/xfrm/xfrm_user.c     |  1 +
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/include/net/netns/xfrm.h b/include/net/netns/xfrm.h
index b73983a17e08..56dc62c0c148 100644
--- a/include/net/netns/xfrm.h
+++ b/include/net/netns/xfrm.h
@@ -55,6 +55,7 @@ struct netns_xfrm {
 	struct xfrm_policy_hash	policy_bydst[XFRM_POLICY_MAX];
 	unsigned int		policy_count[XFRM_POLICY_MAX * 2];
 	struct work_struct	policy_hash_work;
+	struct work_struct	policy_genid_ipv6_work;
 	struct xfrm_policy_hthresh policy_hthresh;
 	struct list_head	inexact_bins;
 
diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4db9a..74532903336b 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -1569,6 +1569,31 @@ static struct xfrm_policy *xfrm_policy_insert_list(struct hlist_head *chain,
 	return delpol;
 }
 
+static void xfrm_policy_genid_ipv6_work(struct work_struct *work)
+{
+	struct net *net = container_of(work, struct net,
+				       xfrm.policy_genid_ipv6_work);
+
+	rt_genid_bump_ipv6(net);
+}
+
+static void xfrm_policy_bump_rt_genid(struct net *net, unsigned short family,
+				      int dir)
+{
+	/* Only output policies decide which routes get cached */
+	if (dir != XFRM_POLICY_OUT)
+		return;
+
+	if (family == AF_INET) {
+		/* Order the policy change before the new generation */
+		smp_mb__before_atomic();
+		rt_genid_bump_ipv4(net);
+	} else {
+		/* Walks the FIB, so leave it to process context */
+		schedule_work(&net->xfrm.policy_genid_ipv6_work);
+	}
+}
+
 int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
 {
 	struct net *net = xp_net(policy);
@@ -1589,16 +1614,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
 
 	__xfrm_policy_link(policy, dir);
 
-	/* After previous checking, family can either be AF_INET or AF_INET6 */
-	if (policy->family == AF_INET)
-		rt_genid_bump_ipv4(net);
-	else
-		rt_genid_bump_ipv6(net);
-
 	if (delpol) {
 		xfrm_policy_requeue(delpol, policy);
 		__xfrm_policy_unlink(delpol, dir);
 	}
+
+	/* Advance the route generation only once the replaced policy is gone */
+	xfrm_policy_bump_rt_genid(net, policy->family, dir);
 	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
 	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
 	policy->curlft.add_time = ktime_get_real_seconds();
@@ -1606,6 +1628,7 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
 	if (!mod_timer(&policy->timer, jiffies + HZ))
 		xfrm_pol_hold(policy);
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
+	flush_work(&net->xfrm.policy_genid_ipv6_work);
 
 	if (delpol)
 		xfrm_policy_kill(delpol);
@@ -1702,8 +1725,10 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
 		__xfrm_policy_inexact_prune_bin(bin, false);
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
 
-	if (ret && delete)
+	if (ret && delete) {
+		flush_work(&net->xfrm.policy_genid_ipv6_work);
 		xfrm_policy_kill(ret);
+	}
 	return ret;
 }
 EXPORT_SYMBOL(xfrm_policy_bysel_ctx);
@@ -1742,8 +1767,10 @@ xfrm_policy_byid(struct net *net, const struct xfrm_mark *mark, u32 if_id,
 	}
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
 
-	if (ret && delete)
+	if (ret && delete) {
+		flush_work(&net->xfrm.policy_genid_ipv6_work);
 		xfrm_policy_kill(ret);
+	}
 	return ret;
 }
 EXPORT_SYMBOL(xfrm_policy_byid);
@@ -1841,6 +1868,7 @@ int xfrm_policy_flush(struct net *net, u8 type, bool task_valid)
 		err = -ESRCH;
 out:
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
+	flush_work(&net->xfrm.policy_genid_ipv6_work);
 	return err;
 }
 EXPORT_SYMBOL(xfrm_policy_flush);
@@ -1881,6 +1909,7 @@ int xfrm_dev_policy_flush(struct net *net, struct net_device *dev,
 		err = -ESRCH;
 out:
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
+	flush_work(&net->xfrm.policy_genid_ipv6_work);
 	return err;
 }
 EXPORT_SYMBOL(xfrm_dev_policy_flush);
@@ -2329,6 +2358,19 @@ static void __xfrm_policy_link(struct xfrm_policy *pol, int dir)
 	xfrm_pol_hold(pol);
 }
 
+/**
+ * __xfrm_policy_unlink - unlink a policy from the policy lists
+ * @pol: the policy to unlink
+ * @dir: its direction, XFRM_POLICY_MAX + dir for socket policies
+ *
+ * Unlinking an output policy invalidates the routes cached for its family.
+ * For IPv6, the invalidation is left to a work item, so callers that can
+ * sleep must flush net->xfrm.policy_genid_ipv6_work after dropping
+ * xfrm_policy_lock to have the routes invalidated by the time they return.
+ *
+ * Context: Must be called with net->xfrm.xfrm_policy_lock held.
+ * Return: @pol, or NULL if it was not linked.
+ */
 static struct xfrm_policy *__xfrm_policy_unlink(struct xfrm_policy *pol,
 						int dir)
 {
@@ -2345,6 +2387,7 @@ static struct xfrm_policy *__xfrm_policy_unlink(struct xfrm_policy *pol,
 
 	list_del_init(&pol->walk.all);
 	WRITE_ONCE(net->xfrm.policy_count[dir], net->xfrm.policy_count[dir] - 1);
+	xfrm_policy_bump_rt_genid(net, pol->family, dir);
 
 	return pol;
 }
@@ -4296,6 +4339,8 @@ static int __net_init xfrm_policy_init(struct net *net)
 	INIT_LIST_HEAD(&net->xfrm.inexact_bins);
 	INIT_WORK(&net->xfrm.policy_hash_work, xfrm_hash_resize);
 	INIT_WORK(&net->xfrm.policy_hthresh.work, xfrm_hash_rebuild);
+	INIT_WORK(&net->xfrm.policy_genid_ipv6_work,
+		  xfrm_policy_genid_ipv6_work);
 	return 0;
 
 out_bydst:
@@ -4318,6 +4363,7 @@ static void __net_exit xfrm_net_pre_exit(struct net *net)
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_SUB, false);
 #endif
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_MAIN, false);
+	disable_work_sync(&net->xfrm.policy_genid_ipv6_work);
 }
 
 static void xfrm_policy_fini(struct net *net)
diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 784b2e42a0ed..9ba7bbacb62d 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3048,6 +3048,7 @@ static int xfrm_add_pol_expire(struct sk_buff *skb, struct nlmsghdr *nlh,
 	err = 0;
 	if (up->hard) {
 		xfrm_policy_delete(xp, p->dir);
+		flush_work(&net->xfrm.policy_genid_ipv6_work);
 		xfrm_audit_policy_delete(xp, 1, true);
 	}
 	km_policy_expired(xp, p->dir, up->hard, nlh->nlmsg_pid);

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.56.1

