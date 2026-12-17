Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535527;
	b=qhSkGaETS4WZBq8U3IvkaE1a3gqZj4alrQANlj1F5gFHFR10hTw9qXOguzKOLmUClcQ5
	 zAv22jYLyeTt7U0i6QfkZzLNJQy4QG4qWbpDCK6Lgs2ammR/eZhxMLF9VPcFeTki5tALe
	 wIxtTakPu2XwuPH2ljhzQ+4Wkwh7xVGBR17PnJZDxjwJvpN2+5FT4EmKUflhm7rfRS4h4
	 xD8a24/6mHtIplUKWPdKedb/t9xnOD3PZ57tvJrF5oe4tJ8eWbALELrJ8eT0xdOBSrRYd
	 AfzJ/Uvh90KxUYIW2T75Q2he70AoDznac9vLcv1nQcwWo0Vk1nlCFY9VifP295/rc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535527;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
	b=wSXcST3Qw5fBhljKvGbJornYHPfr9A3tsbB1J/N5v0qU6Tg+7EGquBr4aai2e58cDTcz
	 dSUgCt5IdC1dPVX+QmgkW1zpXS4abN6T8j9QK5XEsPVV1nHxAOIh+nw+48GXAHcBv0b+Q
	 o5dlixmQibMUSR+uPF718s5hgaSIzeFSkvPNRbVKDQMjhw7J2hc4RT1qv72fsT3MY+QcH
	 SvmzYE1yPMT7YkrcrbTkBwzi7wpgZHKaF1BKlIb41MgGUFQOGEKqtUFGnYT+irNyJwvSS
	 psU8wiFmi0iOMyPA3PSCHaIWVt7/co/q/hk/zgCuYTDIbKtxLHh2KSChNqRf+LnYW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Zth8tu5O;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2390B606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2390B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Zth8tu5O
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8021385ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535526; x=1798140326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
        b=Mgn50OONSlQVj8xfaS+S0BUF8NGVetpT5cvW0SdfFaFD5VUP/aaFzHoLmGmyEZ9J4x
         qYK7FwGuJ/Aa26W/00V4EsqJZQ/pED6xxXnNvkd9JqDKLUKJQtU1SqsPLDRo1VjB0KZW
         hho85bvgkfvAy+4j/KfbMaq83EGditr0ASSHapvZCNt668ummGl2YubZok6WgKQaSizY
         IrSZf8XiS6crcOKy8VTrmLEphGhiZtxZbC6xmgS4jnX2N4LhQUdnjlHeufG8EU5KZE6k
         lWqjJbMyFyVlCq3lFHHPVcrHk+ppAJ+18YCUArEVvyFEfZXlOFRDPgqFRDRSfXRjKz7Q
         01zA==
X-Forwarded-Encrypted: i=1; AL+hErHUXOHEyV2X9UaqSdI5UBKeDSyb2YqRqg9kLakWQ0XiLVkW866AghlJ9/9Qdg3klsReJdUzZeO4i+P6c2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXZJld1Z+ht1XrvV2fvr+3oTCRaW9XRKweENlQeMaoVdzKWvRr
	zNNH9Mm3Wngft4dLWCRkgDc1jTleflsv7jFvZoPWEjig4T91rZcX95gMPshdzYilVKZQu6bdIQA
	E+eipywX4GPHR8LezHpMK+n/j5e9JbCsU7DDkGk3DjJXDF1NXVCaVUHjAQRAO2rL0IXaFdFhQs3
	mMbLWymGzMLv5qtxs4bmzbLEJfsomZag1yatspxamBMrfJvdT7pLlhpDZQ4ch+q/SIeUjeFBanv
	OmCQMKddpRSMvhhNi1SKw6z
X-Gm-Gg: AZFdTZfc8EJ34uOXxymg0XqvdCMfmKAKICzKC+t3pO/I9GZ01smtDuad75QjfDD7iTj
	T34Su2AhiOASxg2EifnXyKDY7wUvzfJ+oFFEK8IVxdnA/ptuu7MjXV1Pb2xSvU0UN3te2dd999T
	0BjfDBgiL9ocoHbcnQ1pXEYvPC1bRtT4Yi4xIiRlm7KqphXHvyrlxEwusFs0qkjJRHBeeqEg2qM
	b3j0G4EPTo+b6aPwOuXYMuj8zbCS1KCXBIGA4pVVED+Ypzh5rmMvRjvFcXVOD/aiFmo+HcGwslo
	BQJCEzXTgySYVUN/K83aCC7DpzJWXQDuJp9vMMPhHMdbovDZ+5cSGIPsFImuXJrSZxb0u19qyaP
	a/KUWnq/K8a8gp59hLQ5sOp62KFb2QhP9pUrkJcEQ0iID5AeoZKwf481Ibbdp7z/uf51CPNjHgN
	xVKWK8fif8Cx/MzBa23CuGJMqt7ZQV6BXkxwoDT7ReKvmgHcozpvM=
X-Received: by 2002:a17:903:2c0d:b0:2f5:612b:15a5 with SMTP id d9443c01a7336-2f5612b17e5mr11877365ad.51.1797535526485;
        Thu, 17 Dec 2026 11:25:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509ba5ed7sm3949125ad.43.2026.12.17.11.25.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d32919a3so25931386d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535525; x=1798140325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ1iXCVDjaGzmRBcqWBdtJQ4KibPPRSR5C6dYK5qY3o=;
        b=Zth8tu5O+ciEE4JPGZl4GHsIgtRwVJGVgiQtis0XZu2c2azSbdiMMcBmJrw3KwX64f
         IS2RCdk9mKzn4jT4AVNyl7Xvu8IIZ2sQB+OfLje9LD7y8UsfYHwFhWHAiMqgukWzu4cJ
         1GV5ykUDWGRB++dBy7W6vHjC7sPhQW2lu3VcE=
X-Forwarded-Encrypted: i=1; AL+hErGGDxic9j7KNiHUoEcuudzoT49C27tjhEeD9ibQlhPrjq28N3TbI2PnCK6H6ta9Jyg/knbxYxGb9FbANWg=@vger.kernel.org
X-Received: by 2002:a05:6214:4112:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-924533a4786mr55409536d6.46.1797535524813;
        Thu, 17 Dec 2026 11:25:24 -0800 (PST)
X-Received: by 2002:a05:6214:4112:b0:921:23fa:2c05 with SMTP id 6a1803df08f44-924533a4786mr55408446d6.46.1797535524134;
        Thu, 17 Dec 2026 11:25:24 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	olteanv@gmail.com,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 3/8] net: flow_offload: allow drivers to validate and invalidate cached paths
Date: Thu, 17 Dec 2026 11:24:52 -0800
Message-ID: <20261217192457.2164510-4-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A classifier can lack the mark, DSCP and output-interface context used
to select its forwarding path. Provide optional owner validation and
invalidation callbacks so an accelerator can validate the actual cached
routes and Ethernet peers without mistaking a partial FIB lookup for
proof that a software path is stale.

Retain direct-path dst references for hardware consumers and mark those
held only for driver validation. Keep the existing automatic route-check
policy for direct, neighbour, tunnel and XFRM paths. Validate without
creating a neighbour; missing or unsupported context is unavailable
validation rather than a stale software owner. Optionally return the
authoritative peer MAC from the reverse direct Ethernet path.

Invalidation marks the owning connection for teardown. Owners retain
cookies through an RCU grace period after DESTROY and drivers stop new
callbacks when rules are destroyed. Keep conntrack ownership until the
asynchronous deletion completes.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase onto the new net-next baseline and the updated standalone
    flowtable ownership prerequisite; retain cached-owner API semantics.

Changes in v3:
  - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
    cache validation, and bridge STP accessor preparation. Keep this patch
    independent of bridge, netevent and network-namespace changes.

 include/net/flow_offload.h            | 14 ++++
 include/net/netfilter/nf_flow_table.h |  8 ++-
 net/netfilter/nf_flow_table_core.c    | 12 ++--
 net/netfilter/nf_flow_table_offload.c | 97 +++++++++++++++++++++++++++
 net/netfilter/nft_flow_offload.c      |  6 +-
 5 files changed, 128 insertions(+), 9 deletions(-)

diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
index 70a02ee143080..ab5c0677debb4 100644
--- a/include/net/flow_offload.h
+++ b/include/net/flow_offload.h
@@ -697,6 +697,20 @@ struct flow_cls_offload {
 	bool use_act_stats;
 	unsigned long cookie;
 	struct flow_rule *rule;
+	/* Optional owner notification when a rule no longer represents the path.
+	 * Call under RCU; the owner retains the cookie and callback until a
+	 * grace period after DESTROY. Drivers must stop new calls at DESTROY.
+	 * The callback must not sleep or call back into the offload driver.
+	 */
+	void (*invalidate)(unsigned long cookie);
+	/* Optional cached-path validation, called under RCU during REPLACE.
+	 * Return 0 for a valid path, -ESTALE for a demonstrably stale path,
+	 * or -EOPNOTSUPP when validation is unavailable. Do not sleep or
+	 * call back into the driver. The callback does not invalidate its owner.
+	 * If ingress_mac is non-NULL, also return the peer MAC from the cached
+	 * reverse Ethernet path, or -EOPNOTSUPP if it is unavailable.
+	 */
+	int (*validate)(unsigned long cookie, u8 *ingress_mac);
 	struct flow_stats stats;
 	u32 classid;
 };
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 9bb46457c1920..e2889918ceaa9 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -154,7 +154,8 @@ struct flow_offload_tuple {
 					encap_num:2,
 					needs_gso_segment:1,
 					tun_num:2,
-					in_vlan_ingress:2;
+					in_vlan_ingress:2,
+					dst_validation_only:1;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -305,7 +306,7 @@ nf_flow_table_offload_del_cb(struct nf_flowtable *flow_table,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route);
+			     struct nf_flow_route *route, bool keep_dst);
 
 int flow_offload_add(struct nf_flowtable *flow_table, struct flow_offload *flow);
 void flow_offload_refresh(struct nf_flowtable *flow_table,
@@ -313,7 +314,8 @@ void flow_offload_refresh(struct nf_flowtable *flow_table,
 
 static inline bool nf_flow_dst_check(struct flow_offload_tuple *tuple)
 {
-	if (!tuple->dst_cache)
+	/* A driver-only reference must not change direct-path/GC semantics. */
+	if (!tuple->dst_cache || tuple->dst_validation_only)
 		return true;
 
 	return dst_check(tuple->dst_cache, tuple->dst_cookie);
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 1cd12a7722f8b..adc6b38c06639 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -96,7 +96,7 @@ static struct dst_entry *nft_route_dst_fetch(struct nf_flow_route *route,
 
 static int flow_offload_fill_route(struct flow_offload *flow,
 				   struct nf_flow_route *route,
-				   enum flow_offload_tuple_dir dir)
+				   enum flow_offload_tuple_dir dir, bool keep_dst)
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
@@ -127,7 +127,9 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
+		flow_tuple->dst_validation_only = keep_dst &&
+			!route->tuple[!dir].in.num_tuns;
+		if (keep_dst || route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
 				flow_offload_dst_cookie(flow_tuple);
@@ -162,10 +164,10 @@ static void nft_flow_dst_release(struct flow_offload *flow,
 }
 
 void flow_offload_route_init(struct flow_offload *flow,
-			     struct nf_flow_route *route)
+			     struct nf_flow_route *route, bool keep_dst)
 {
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL);
-	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_ORIGINAL, keep_dst);
+	flow_offload_fill_route(flow, route, FLOW_OFFLOAD_DIR_REPLY, keep_dst);
 	flow->type = NF_FLOW_OFFLOAD_ROUTE;
 }
 EXPORT_SYMBOL_GPL(flow_offload_route_init);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 11434cfb105b7..f814f599d19d2 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -7,7 +7,10 @@
 #include <linux/netdevice.h>
 #include <linux/tc_act/tc_csum.h>
 #include <net/flow_offload.h>
+#include <kunit/static_stub.h>
+#include <net/arp.h>
 #include <net/ip_tunnels.h>
+#include <net/route.h>
 #include <net/netfilter/nf_flow_table.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_conntrack.h>
@@ -885,6 +888,98 @@ static int nf_flow_offload_alloc(const struct flow_offload_work *offload,
 	return 0;
 }
 
+static struct flow_offload *nf_flow_offload_cookie_flow(unsigned long cookie)
+{
+	struct flow_offload_tuple *tuple = (struct flow_offload_tuple *)cookie;
+	struct flow_offload_tuple_rhash *tuplehash;
+	struct flow_offload *flow;
+
+	tuplehash = container_of(tuple, struct flow_offload_tuple_rhash, tuple);
+	flow = container_of(tuplehash, struct flow_offload, tuplehash[tuple->dir]);
+	return flow;
+}
+
+static void nf_flow_offload_invalidate(unsigned long cookie)
+{
+	flow_offload_teardown(nf_flow_offload_cookie_flow(cookie));
+}
+
+/* Look up the next hop of a cached IPv4 route without creating an entry:
+ * a neighbour which was garbage collected does not make the path stale.
+ * Must be called under RCU.
+ */
+static struct neighbour *nf_flow_offload_neigh(const struct dst_entry *dst,
+					       struct net_device *dev,
+					       const struct flow_offload_tuple *other)
+{
+	KUNIT_STATIC_STUB_REDIRECT(nf_flow_offload_neigh, dst, dev, other);
+	return __ipv4_neigh_lookup_noref(dev,
+					 (__force u32)rt_nexthop(dst_rtable(dst),
+								 other->src_v4.s_addr));
+}
+
+static int __nf_flow_offload_validate(unsigned long cookie)
+{
+	struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+	unsigned int dir;
+
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+		struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
+		struct dst_entry *dst = tuple->dst_cache;
+		struct net_device *dev;
+		struct neighbour *neigh;
+		u8 mac[ETH_ALEN];
+
+		if (!dst)
+			return -EOPNOTSUPP;
+		/* This is the actual route selected with the packet's policy
+		 * context, including mark, DSCP and the reverse lookup's oif.
+		 */
+		if (!dst_check(dst, tuple->dst_cookie))
+			return -ESTALE;
+		if (tuple->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			continue;
+		/* A stacked path may have a different final Ethernet neighbour.
+		 * Do not mistake that unsupported context for a stale owner.
+		 */
+		dev = dst_dev_rcu(dst);
+		if (tuple->l3proto != NFPROTO_IPV4)
+			return -EOPNOTSUPP;
+		/* Without an entry the path is not proven stale. */
+		neigh = nf_flow_offload_neigh(dst, dev, other);
+		if (!neigh)
+			return -EOPNOTSUPP;
+		neigh_ha_snapshot(mac, neigh, dev);
+		if (!(READ_ONCE(neigh->nud_state) & NUD_VALID) ||
+		    !ether_addr_equal(mac, tuple->out.h_dest))
+			return -ESTALE;
+		if (dev->ifindex != tuple->out.ifidx)
+			return -EOPNOTSUPP;
+	}
+	return 0;
+}
+
+static int nf_flow_offload_validate(unsigned long cookie, u8 *ingress_mac)
+{
+	int err;
+
+	rcu_read_lock();
+	err = __nf_flow_offload_validate(cookie);
+	if (!err && ingress_mac) {
+		const struct flow_offload_tuple *tuple = (void *)cookie;
+		struct flow_offload *flow = nf_flow_offload_cookie_flow(cookie);
+		const struct flow_offload_tuple *other = &flow->tuplehash[!tuple->dir].tuple;
+
+		if (other->xmit_type != FLOW_OFFLOAD_XMIT_DIRECT)
+			err = -EOPNOTSUPP;
+		else
+			ether_addr_copy(ingress_mac, other->out.h_dest);
+	}
+	rcu_read_unlock();
+	return err;
+}
+
 static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 				 __be16 proto, int priority,
 				 enum flow_cls_command cmd,
@@ -896,6 +991,8 @@ static void nf_flow_offload_init(struct flow_cls_offload *cls_flow,
 	cls_flow->common.extack = extack;
 	cls_flow->command = cmd;
 	cls_flow->cookie = (unsigned long)tuple;
+	cls_flow->invalidate = nf_flow_offload_invalidate;
+	cls_flow->validate = nf_flow_offload_validate;
 }
 
 static int nf_flow_offload_tuple(struct nf_flowtable *flowtable,
diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index 530e20c7fd457..a234d9b611f07 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -118,7 +118,11 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!flow)
 		goto err_flow_alloc;
 
-	flow_offload_route_init(flow, &route);
+	/* Hardware admission may validate the route used to build a direct path.
+	 * Keep its reference and cookie instead of reconstructing a lookup with
+	 * incomplete policy-routing inputs in the driver.
+	 */
+	flow_offload_route_init(flow, &route, nf_flowtable_hw_offload(flowtable));
 	if (tcph)
 		flow_offload_ct_tcp(ct);
 
