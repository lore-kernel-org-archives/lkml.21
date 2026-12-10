Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894260;
	b=HxF2uPbEAI3yDRl8o7EF536GlnkxjYOAEmxKhX0Ch7xKWqE8aSCGhrn6ndUYiizWVb+x
	 VWfpirx4FMmHZvCZD0RSmjlb3gm1DPzCaVHSEHiW7UTTlnZ1Uu7MRUEcdRaW34IXP+bus
	 YrKZGqF/Mtg/Uj9gETCzdDXHDYQ1dU2eHDsT/mmx4Z1dvU6XMe/P0XA0fB64V+2+9vYMb
	 6bGMCzY9xUO4NuK46jC0oX2EWX77cV4rl5ME7G1caaMZJavpet4EJYAhYvqDif0u/4wl+
	 FD196pd4die3reT6mQp8nj8UzxzT6z/GcYUa0sIss5gZ8UDFNpgVZjJN6jcgtsNk6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xXr7Q497QgPjb2NbCfZbhL71iLRARNdiqNl10t1wu4=;
	b=q/iAJHhBMSE1/QYTtsucIbz19s/ZtBl03Up2vUToF7zJnHL7G9tAs5vOtkniuTgQ6PpF
	 jjx0s/sWUjGUtx4r+pV4QYU9T4GDNFocXayjj/2Qn59dRcxQeN4x7fePh3WOwuxxGWsID
	 2sWkfJeezSMq9+aA9fswK6FGkJ1Gj1RKL6S5z1sWUki+9gs3yg+S/JvM3+i7TbsK7zv+3
	 MrOOr+wdxPIcU/BEs802Ds4pY9eShjZnVX+aKwjGTIlESxmra5zB5XwYt2w06psyhdcHG
	 aaOP6GuirS1DXO2abi5SBILSOJFKFk8xj5gxTsu/ibbmsSUO2TZebQ+TEy+q0hs6KWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=RnuaMFu6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC610606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC610606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=RnuaMFu6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389b2887035so505389eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894259; x=1797499059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xXr7Q497QgPjb2NbCfZbhL71iLRARNdiqNl10t1wu4=;
        b=RnuaMFu6YzHwxQSkS9AXmFA+KC4XRuYWpkO9BPLKg0Avia137p92S6U4ca0DePiEXp
         o0ws1NVoyLVciN1cYdiygQkty5zVdkzl7vj9NJbNrDCn+iI60mdMprSu4uAnPrlpZ97o
         E1RTcbYti32hxWbTeseDIJzPvvt1Rfq4nvtutUPHMJBTQLybhtk7nZZbWXbduM7tfp8A
         /Mpzavwob6u0xtzGSrZQoyS2IuOgL4dd1huWokUmxNLZIUm7PUzs3PPqmM4kYy2rlS6G
         AdD26dwlk2M6Xv514f0BSO4LNVGzTsW8ZOVX76aQM02r25aOOpgtEH2WBxM0ZrXnhyLl
         7iPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894259; x=1797499059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xXr7Q497QgPjb2NbCfZbhL71iLRARNdiqNl10t1wu4=;
        b=a6CR47FyjTDv8QJ6MXUTyJrNNLyGK+r3xm5kMGPDn4N+GgrNzPBO4KufaveMAtH2bM
         ZCGQ1CM2drAncf4Esq8uvU59I58ASOZIGS1Q/pERs7mJle2WLDLEKjseCz/wwjylK4A1
         lsYzwK4RMzXh45dEEK5pJ3owHjOe+Jk9z3wEqzMEvQgBwIT0y3Te6zOOsLg3+CaHqQld
         SLITkXha3N+wlg/xPYNkGXZ6/sK+XOWz6d6HiHcdM4IvkrE332MnUEXvRi52t+E5hGOa
         MeGAYPhahAXx/LPW24+Gn9rI3ohzFpPKeAikHb8/uwgdvT9e4PbCf3NaQG1srHjTm/oZ
         dHSQ==
X-Forwarded-Encrypted: i=1; AL+hErFHeoNVqXBJLywhwpP6Ucf5FZjvFA5xeJ+BrVVDhK7PaCHKWPEfMw8H2U0hcbWNLJ1Uauu4VxgLoCjAig0=@vger.kernel.org
X-Gm-Message-State: AB4q+uENHh9b+JnBOsJL6ukBeluUrJozc39XJ+t0YZEQjiSJ490aqG+O
	x7tltgi4PD8b52vhrP+cQ1nlFbhTti20OiVAuW0IZwg+jALkqTeckx+DJJNzmdtuOQ4=
X-Gm-Gg: AZFdTZebJi2ROMhPGjwUOBgK3lfOTTaHjja4B9UbZNsyVah4PfWqWw6rtIv11qQqbp8
	mX+gaWl/1rMgAsYlrJcvOVtIaxMYstw6MZp3ctHjG7qSk55wEGlUJsf0ztOSCl4QrNp+EcfYYKR
	5Ex3IDhf6IeKEe6HNeVktsZmVaCnYhyZ4sGc0oexI1/RTaVm8p1EOq2MQbKINJa+jFQlKQiIFJq
	O/BkvbA9Bh7rhbDc5eyy24cXbbSwlbBl/XR4PXrq5RFkVVofjeNjdInn85NIAwkcq/3jwGMqcp0
	OrrDkP9HsZf42FTuMh7Wt8b/QzTCZX1qhBv6u9yCIw1dXNHHnW1zsyjlRbfeH6icPiaUvNYNIX8
	Gx+JiloyHwqytySjuh+urktMjYbHettc7FlNMkDgvEXKSuUDhS8kLkAyqKuBDPrIr+YzZ1Hx9WP
	KdV0cioymk6fWT49TyHhTWpZA4e2C+VzzEgjxnC7apvH3GdlPScOGWrhpyrcSwKn/VOthSrsisc
	qtBfBLjhN8IhADnGiBqQqSDHp3ZGz2BZcSWsDMjdbVS7LbCPM1XLHQXU29XQcP4vEvSzdDkQkPx
	RW4B0szIRyh7WhdVpAKU71ZyPmM3gaSoAfNXnG6cWmGqPJVCs/GUVyoDjYpR9dJe6VLdzXm90ky
	rsxeYpPWKiL4yyJqc7GBXrBc9W+g=
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr4509036eec.30.1796894258650;
        Thu, 10 Dec 2026 01:17:38 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:37 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source limits configurable
Date: Thu, 10 Dec 2026 09:17:32 +0000
Message-ID: <20261210091732.4091243-4-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210091732.4091243-1-omar@blockcast.net>
References: <20261210091732.4091243-1-omar@blockcast.net>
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

A relay caps what one gateway tunnel may hold at AMT_MAX_GROUP (32)
group records and AMT_MAX_SOURCE (128) source records, counted across its
groups, both compile-time constants. An SSM receiver uses a source record
per (S,G), so a gateway needing more than 32 groups or 128 channels
through one tunnel has the excess joins dropped, and the operator cannot
raise either limit.

Add IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES, read when the link is
created like IFLA_AMT_MAX_TUNNELS; zero or absent keeps the defaults.
Gateways drive these allocations, so the policy caps them at 512 groups
and 4096 sources per tunnel and, through strict_start_type, validates
them and any later attribute strictly. Report both in amt_fill_info().

The hashes keep their AMT_HSIZE (256) buckets: sizing them from
max_sources would push every group and tunnel node into kmalloc-8k once
max_sources passed 2048. A chain averages 16 entries at 4096 sources,
which only lengthens a lookup.

Raising the limits also raises the previous patch's bound, twice a full
refresh. A lookup that misses walks its bucket's whole chain,
max_sources / hash_buckets entries on average, so each is now charged
that many visits: one at the defaults, 16 at 4096 sources. The bound is
then about 3.0 million visits at the ceilings, 25 times the default
120,320, so cap it at what one legitimate report can cost. A host splits
its report to the MTU, so one names at most mtu / 8 groups and mtu / 4
sources. On a 1500-byte stream link that is about 440,000 visits at the
ceilings, above the roughly 357,000 of the largest legitimate report. A
gateway sizes its reports to its own MTU, not the relay's, so the cap
assumes at least an Ethernet link: a lowered relay MTU does not truncate
a refresh, and the defaults' 120,320 holds at any MTU. A report larger
than the relay's MTU, from a gateway on a jumbo link, has the records
past the bound ignored at high limits, as an over-budget report already
does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c        | 66 ++++++++++++++++++++++++++++++++--------
 include/net/amt.h        |  9 ++++++
 include/uapi/linux/amt.h |  8 +++++
 3 files changed, 71 insertions(+), 12 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index f24964831..5382c8422 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2157,6 +2157,15 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
 		amt_del_group(amt, gnode);
 }
 
+/* What one source lookup can cost: a miss walks the whole chain of its
+ * bucket, which holds max_sources / hash_buckets entries on average once
+ * the tunnel may hold more sources than the group has buckets.
+ */
+static u32 amt_lookup_cost(const struct amt_dev *amt)
+{
+	return DIV_ROUND_UP(amt->max_sources, amt->hash_buckets);
+}
+
 /* The work one group record can cause: AMT_REC_WALKS passes over the
  * group's buckets and sources, which add_srcs may grow by nsrcs, plus
  * AMT_REC_LOOKUPS lookups per record source.  A record for a group the
@@ -2173,21 +2182,43 @@ static u64 amt_rec_cost(const struct amt_dev *amt,
 		return amt->max_groups;
 
 	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
-	       (u64)AMT_REC_LOOKUPS * nsrcs;
+	       (u64)AMT_REC_LOOKUPS * amt_lookup_cost(amt) * nsrcs;
+}
+
+/* The work of a report naming @recs groups and @srcs record sources:
+ * AMT_REC_WALKS passes over each group's buckets and over the sources the
+ * tunnel holds and the report adds, at most max_sources each, plus
+ * AMT_REC_LOOKUPS lookups of amt_lookup_cost() entries per record source.
+ */
+static u64 amt_report_cost(const struct amt_dev *amt, u64 recs, u64 srcs)
+{
+	return (u64)AMT_REC_WALKS *
+	       (recs * amt->hash_buckets + 2 * (u64)amt->max_sources) +
+	       (u64)AMT_REC_LOOKUPS * amt_lookup_cost(amt) * srcs;
 }
 
-/* The most work one Membership Update may cause: twice what refreshing
- * every group the tunnel may hold, with every source, costs.  The packet
- * length used to be the only bound, and a report that names one full
- * group many times costs far more than one that refreshes the whole
- * tunnel.
+/* The most work one Membership Update may cause.  The packet length used
+ * to be the only bound, and a report that names one full group many times
+ * costs far more than one that refreshes the whole tunnel.
+ *
+ * Twice what refreshing every group the tunnel may hold costs, but never
+ * more than a report as large as this device's MTU can legitimately cost:
+ * a host splits its report to the MTU (RFC 3376 s4.2.16, RFC 3810
+ * s5.2.15), so one report names at most mtu / 8 groups, IGMPv3 records
+ * being the smallest, or mtu / 4 sources.  The second bound is what limits
+ * the work at high IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES; at the
+ * defaults the first is the smaller at any MTU.  A gateway sizes its
+ * reports to its own MTU, not to this device's, so the second bound
+ * assumes at least an Ethernet link: it covers at least 187 groups.
  */
 static u64 amt_report_budget(const struct amt_dev *amt)
 {
-	return 2 * ((u64)AMT_REC_WALKS *
-		    ((u64)amt->max_groups * amt->hash_buckets +
-		     2 * amt->max_sources) +
-		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
+	u64 mtu = max_t(u64, READ_ONCE(amt->dev->mtu), ETH_DATA_LEN);
+	u64 srcs = min_t(u64, amt->max_sources, mtu / sizeof(__be32));
+	u64 recs = mtu / sizeof(struct igmpv3_grec);
+
+	return min(2 * amt_report_cost(amt, amt->max_groups, amt->max_sources),
+		   amt_report_cost(amt, recs, srcs));
 }
 
 static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
@@ -3578,6 +3609,7 @@ static void amt_link_setup(struct net_device *dev)
 }
 
 static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
+	[IFLA_AMT_UNSPEC]	= { .strict_start_type = IFLA_AMT_MAX_GROUPS },
 	[IFLA_AMT_MODE]		= { .type = NLA_U32 },
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
@@ -3586,6 +3618,8 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
 	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
+	[IFLA_AMT_MAX_GROUPS]	= NLA_POLICY_MAX(NLA_U32, AMT_MAX_GROUP_LIMIT),
+	[IFLA_AMT_MAX_SOURCES]	= NLA_POLICY_MAX(NLA_U32, AMT_MAX_SOURCE_LIMIT),
 };
 
 static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
@@ -3652,8 +3686,10 @@ static int amt_newlink(struct net_device *dev,
 
 	spin_lock_init(&amt->lock);
 	seqcount_spinlock_init(&amt->key_seq, &amt->lock);
-	amt->max_groups = AMT_MAX_GROUP;
-	amt->max_sources = AMT_MAX_SOURCE;
+	amt->max_groups = nla_get_u32_default(data[IFLA_AMT_MAX_GROUPS], 0) ?:
+			  AMT_MAX_GROUP;
+	amt->max_sources = nla_get_u32_default(data[IFLA_AMT_MAX_SOURCES], 0) ?:
+			   AMT_MAX_SOURCE;
 	amt->hash_buckets = AMT_HSIZE;
 	amt->nr_tunnels = 0;
 	get_random_bytes(&amt->hash_seed, sizeof(amt->hash_seed));
@@ -3769,6 +3805,8 @@ static size_t amt_get_size(const struct net_device *dev)
 	       nla_total_size(sizeof(__u16)) + /* IFLA_AMT_GATEWAY_PORT */
 	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_LINK */
 	       nla_total_size(sizeof(__u32)) + /* IFLA_MAX_TUNNELS */
+	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_MAX_GROUPS */
+	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_MAX_SOURCES */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_DISCOVERY_IP */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_REMOTE_IP */
 	       nla_total_size(sizeof(__be32)); /* IFLA_AMT_LOCAL_IP */
@@ -3799,6 +3837,10 @@ static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
 			goto nla_put_failure;
 	if (nla_put_u32(skb, IFLA_AMT_MAX_TUNNELS, amt->max_tunnels))
 		goto nla_put_failure;
+	if (nla_put_u32(skb, IFLA_AMT_MAX_GROUPS, amt->max_groups))
+		goto nla_put_failure;
+	if (nla_put_u32(skb, IFLA_AMT_MAX_SOURCES, amt->max_sources))
+		goto nla_put_failure;
 
 	rcu_read_unlock();
 	return 0;
diff --git a/include/net/amt.h b/include/net/amt.h
index f4ccc871c..f1a2293bf 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -392,6 +392,15 @@ struct amt_dev {
 #define AMT_GC_KICK		2048
 #define AMT_MAX_GROUP		32
 #define AMT_MAX_SOURCE		128
+/* Upper bounds for IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES. Gateways
+ * drive these allocations: at the bounds one tunnel holds about 2 MiB of
+ * group nodes (each a kmalloc-4k object with AMT_HSIZE bucket heads) and
+ * under 1 MiB of source nodes, and max_tunnels multiplies that.  The work
+ * one Membership Update may cause is bounded separately, by
+ * amt_report_budget().
+ */
+#define AMT_MAX_GROUP_LIMIT	512
+#define AMT_MAX_SOURCE_LIMIT	4096
 /* Per group record, an upper bound on the passes the mode handlers plus
  * amt_cleanup_srcs() make over a group's buckets and sources, and on the
  * hash lookups they make per record source.  The handlers need at most 5
diff --git a/include/uapi/linux/amt.h b/include/uapi/linux/amt.h
index 2dccff417..a106d7a07 100644
--- a/include/uapi/linux/amt.h
+++ b/include/uapi/linux/amt.h
@@ -54,6 +54,14 @@ enum {
 	IFLA_AMT_DISCOVERY_IP,
 	/* This attribute specify number of maximum tunnel. */
 	IFLA_AMT_MAX_TUNNELS,
+	/* Maximum number of group records one tunnel may hold.
+	 * Zero or absent means the default of 32.
+	 */
+	IFLA_AMT_MAX_GROUPS,
+	/* Maximum number of source records one tunnel may hold, counted
+	 * across all of its groups. Zero or absent means the default of 128.
+	 */
+	IFLA_AMT_MAX_SOURCES,
 	__IFLA_AMT_MAX,
 };
 
