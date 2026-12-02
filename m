Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199301;
	b=gLfoz6xTQWORJ1gcl2jCSQ9Mi9mGjcau6fHW2cPbYLeVrm2Lm6vyZnTgrMrA/Csl3+uB
	 jykR04XwKAHf2kOwjKTv0UYbR412P10V6CZfR2zwOqByoFHKqwbBwcw+ig8O2dK5QFXV8
	 HmUCEadCxTH/JeynHwrQm2y0chK9EsniIxJxmndc20wQld571lcoL0ULW57wi6u6Vsjd9
	 4qDPQqi59Vdx+cSn3XQU64erwxM1NLvIo77F36F2dMV5RLQL5ccmQyDFOBevy1Kv39Jt1
	 G08Jkaby6+GCYav9iEOQMo+bwn8FwM7CcsgEzAGlrnuVlxecBdQAKqTllP1X2HQ55Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199301;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=dX6CH/K1h2peai2Tr519lK8lfa+oJWt0nXVAe+YMmcc=;
	b=mKnqnHyxEgCvI+vHUsMseABZmr+19sORTwZYsI9FYy5EVFBwzPu5I/LBK6MHx2nqoSrx
	 m/xxvq71Y/qvkAFmaZv82G8F0Vy/aghMdEBzZ0fgSlpkYTjfrzfKZC//abFgwLuo/PdzN
	 YKXwVQbS/Gy75S8UghLPMZeRVx+PyyV/8qAy8riMe1Iht3uzlDQ7bsbUWqYw/dr1+vdFQ
	 w7QBzVyeHAOhYn5cALra1/mw7yS6tceMici/ZsmPKOLoH2mYOASYNKZHASubHlpBOXgje
	 aDsi4CZ9h1bLAVMcuCpuPmHM7b6sz7091FQRf6ES65uY6exGF57nrjqjzcCMAxDh+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQpX+S3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C100E606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQpX+S3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AA11F00919;
	Wed,  2 Dec 2026 08:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199301;
	bh=dX6CH/K1h2peai2Tr519lK8lfa+oJWt0nXVAe+YMmcc=;
	h=Date:From:To:Cc:Subject:References;
	b=CQpX+S3qKC/l4j+K87KdXHTlKSrPI+Hdr+z/XSUsESVIs8jjKyVd62Dx5pJFgCtHe
	 PvumV+iGfgT8aqMr/Di1xn6XK7i7+7uZi00tmo/q8j5OY2qc0Z1c5Q9TW4OUNT0GBc
	 5Z+0g4iuUcn9foMNEAhjmEPofy2pvu9Pq/uArSv1gpjuRLDrjsftUsom5dX06Vlr6J
	 A8g0ma8kmQiJr5mErH1v6oucWcR4elJDy3gGlFBCtDyj8mj3BWkKv/KzkwYARPxwb9
	 sPpkDfnVrGn4GiJwX7MHB4e1Wwuc3uCLEoWkkq42yTPvuFINMFqntmnrhetJCaRF1t
	 KSeDk/v+pjd1g==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfUS-0000000AFDa-47OS;
	Wed, 02 Dec 2026 03:15:00 -0500
Message-ID: <20261202081500.807432532@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:14:42 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Berg <johannes.berg@intel.com>
Subject: [for-next][PATCH 6/8] net: drop_monitor: use drop_reason_lookup()
References: <20261202081436.100375310@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Johannes Berg <johannes.berg@intel.com>

Now that we have drop_reason_lookup(), we can just use it for
drop_monitor as well, rather than exporting the list itself.

Link: https://patch.msgid.link/20261119155133.355849-10-johannes@sipsolutions.net
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 include/net/dropreason.h |  5 +----
 net/core/drop_monitor.c  | 20 +++++---------------
 net/core/skbuff.c        |  6 +++---
 3 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/include/net/dropreason.h b/include/net/dropreason.h
index dc4a60130c09..537428c72642 100644
--- a/include/net/dropreason.h
+++ b/include/net/dropreason.h
@@ -38,12 +38,9 @@ struct drop_reason_list {
 	size_t n_reasons;
 };
 
-/* Note: due to dynamic registrations, access must be under RCU */
-extern const struct drop_reason_list __rcu *
-drop_reasons_by_subsys[SKB_DROP_REASON_SUBSYS_NUM];
+const char *drop_reason_lookup(unsigned long long value);
 
 #ifdef CONFIG_TRACEPOINTS
-const char *drop_reason_lookup(unsigned long long value);
 void drop_reason_show(struct seq_file *m);
 #endif
 
diff --git a/net/core/drop_monitor.c b/net/core/drop_monitor.c
index edc660778408..5aa7692c5df2 100644
--- a/net/core/drop_monitor.c
+++ b/net/core/drop_monitor.c
@@ -611,9 +611,8 @@ static int net_dm_packet_report_fill(struct sk_buff *msg, struct sk_buff *skb,
 				     size_t payload_len)
 {
 	struct net_dm_skb_cb *cb = NET_DM_SKB_CB(skb);
-	const struct drop_reason_list *list = NULL;
-	unsigned int subsys, subsys_reason;
 	char buf[NET_DM_MAX_SYMBOL_LEN];
+	const char *reason_str;
 	struct nlattr *attr;
 	void *hdr;
 	int rc;
@@ -631,19 +630,10 @@ static int net_dm_packet_report_fill(struct sk_buff *msg, struct sk_buff *skb,
 		goto nla_put_failure;
 
 	rcu_read_lock();
-	subsys = u32_get_bits(cb->reason, SKB_DROP_REASON_SUBSYS_MASK);
-	if (subsys < SKB_DROP_REASON_SUBSYS_NUM)
-		list = rcu_dereference(drop_reasons_by_subsys[subsys]);
-	subsys_reason = cb->reason & ~SKB_DROP_REASON_SUBSYS_MASK;
-	if (!list ||
-	    subsys_reason >= list->n_reasons ||
-	    !list->reasons[subsys_reason] ||
-	    strlen(list->reasons[subsys_reason]) > NET_DM_MAX_REASON_LEN) {
-		list = rcu_dereference(drop_reasons_by_subsys[SKB_DROP_REASON_SUBSYS_CORE]);
-		subsys_reason = SKB_DROP_REASON_NOT_SPECIFIED;
-	}
-	if (nla_put_string(msg, NET_DM_ATTR_REASON,
-			   list->reasons[subsys_reason])) {
+	reason_str = drop_reason_lookup(cb->reason);
+	if (unlikely(!reason_str))
+		reason_str = drop_reason_lookup(SKB_DROP_REASON_NOT_SPECIFIED);
+	if (nla_put_string(msg, NET_DM_ATTR_REASON, reason_str)) {
 		rcu_read_unlock();
 		goto nla_put_failure;
 	}
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 47292611dd27..3510fbbaf047 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -149,13 +149,11 @@ static const struct drop_reason_list drop_reasons_core = {
 	.n_reasons = ARRAY_SIZE(drop_reasons),
 };
 
-const struct drop_reason_list __rcu *
+static const struct drop_reason_list __rcu *
 drop_reasons_by_subsys[SKB_DROP_REASON_SUBSYS_NUM] = {
 	[SKB_DROP_REASON_SUBSYS_CORE] = RCU_INITIALIZER(&drop_reasons_core),
 };
-EXPORT_SYMBOL(drop_reasons_by_subsys);
 
-#ifdef CONFIG_TRACEPOINTS
 const char *drop_reason_lookup(unsigned long long value)
 {
 	unsigned long long subsys_id = value >> SKB_DROP_REASON_SUBSYS_SHIFT;
@@ -172,7 +170,9 @@ const char *drop_reason_lookup(unsigned long long value)
 		return NULL;
 	return subsys->reasons[reason];
 }
+EXPORT_SYMBOL(drop_reason_lookup);
 
+#ifdef CONFIG_TRACEPOINTS
 void drop_reason_show(struct seq_file *m)
 {
 	u32 subsys_id;
-- 
2.53.0
