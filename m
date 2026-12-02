Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185931;
	b=QVLqyflOmbzr6JcKPJN03hhX4ZlrDymIXqBCotT8AIrhhD3c/BEcvLopNJ58suZzuoU6
	 wznlPkd3wlLWJvZa6JP3ZZ38dJrD2sp/dfkO8SNYp3jf2fbIBRBKPWKyVdwAOiEOsHFqY
	 Hj+yxZXQAc1Lc0qZs87OS3bVy4NFEZOkbid3CA5BblcZF0R+tXtJePk/g9d0mcmg8Wweh
	 JOo1yHnCYiiGDAhtzFPDtyKfHJrDCH6oFdAzjDMIPgmN15PT6TpqS/92iGAyghetwlbha
	 QREDzBiC1I9LTpKNxzhf+LU/JHxmzoMM0u6VNv9CqAhxpz8ztDV66k/ArH8ZxATGomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
	b=reXaLbRE9QqPAA8oIPeVy9OFzbUoW6+yaVaKiLwgjQXo+MUiDDqyXEikqdu1UNg338qd
	 oZ4vH8XP1V1xtXGV3ow2xZTECQDf3pbSTA7qIjEBC/hUPkm9/CJxQ6R9u72cUL0k/27OL
	 2SZcAoGadAG04Ug1rzAuZeuEp4aKweQNfql5kLTMNjeAlbBOfNBTCpGKyFK2b3yrykd+B
	 WxXqPDXPuBudaqG0n5XMIJV+o/hl+RBqILG9uHP1KqJRMs2dlEkOFJbtR2bmD7ZFmNVO1
	 TZkZOQYziKrbvwtbxHVYbr3g6WM+3A8qB/EWcB+OMXtSxlV2ruzle+W+KloTXuPcQLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=c+u0Pr84;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1122B606A69E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1122B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=c+u0Pr84
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso11935333eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185930; x=1796790730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
        b=c+u0Pr84GQeTUTBaT8ZKmWHQqo71k+9v04dFqUREHg0YQBheRbLRip9tYycbDUQJAy
         UlyGoV1DbpByjd+Xy2EBdFYCyLtg8DI0+c0F3Qz9F+CbJSPPqBbFD8ne6gQ9LfJg1cvX
         d8I2Tl7vqopjGzrZsC7A7/UI8Ed0E1MWtyRWqnb0GEQlwKDWHNlzUkjJ9i0M7c+1jSlH
         7a4xwXU/91yXS/VuCmmJvnq7xaKAvRWmHhzhkLdeMc/7l+RE6BuVKmFWNKjJYHUMSJb2
         DysB4reF4msSngAqPGHLvFtLdBi3WxEhXJAjdAwYjaMLfwEsfw778f+AC143rhsUzZN9
         VxsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185930; x=1796790730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Crp93P1zBqQ92dAIDL8xrDda/o8z6zU/V9yszf/rq4=;
        b=KMGpld26jOFbl677zru8xVXV6+6HMHN7Ij0NAaSltsMKH0fsC/zBuADmhL9sZNs7Pn
         IgvuCyw9OxEav/aVV8DlHnWFK+z7eqRXaUcIIu+ASCmLY59Yj4wZcYGjZ7RVevTT7MuP
         4XkmiaqHQq1WJomfIwGyX9EL/Jogv91sCwPRwyAUTqxPDbMFtwI7ZntZSrk+P7evMz/e
         pec2Mq77s+5UXMWjQbI+LybVOzWE4DEtGTmpBVOF/Jv0P3JyUzs8nH4akuONOqhzrfDE
         udETFbCQLwr/QISQZ/YADVxTcHwVLiOlwfCpEFFqu6fqzjy18gLhwnSbe7fDTzdw/J64
         I7dQ==
X-Forwarded-Encrypted: i=1; AL+hErG6X9JGUnbHmWJKQnhryJp2yx+txgs798ZPtQAtH/S1u3o1cKzGDdJuRvPHxgxZnJyvfdu90nzxx532xyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0JLrrgWlVPiM5berThfS/jk2yFo1UkkQJoOiQdVkizPN1WgwH
	3RFOV7p0WmqMn79z2aTCl7Oht7orZG1K8FunOmQUD71VZq3m8OvJaKWOWzUo7s+iQeI=
X-Gm-Gg: AZFdTZcuAD+91LH0pQDJwoKtbi4/mqjM8Vem+2pXglTWDykDYDTDLuS45doGXBfLVDc
	CuG9XFQ9HrfLG82udyecclwDcpzdCJgoyyLEYNL55z+qFSUUSsvynw8sfpPWUtsOPA8rGb2pAvs
	O/yuflGa93lGuBzbeV8CgHvezh4bt1HVFqUEu2xR2soDpkfGZjxSOPW5dVyju67L1zb3riBZ9nf
	zOWTdTo3tEvVb1NuMxm6P2Sno92uRTxs/34NBw+L1JesIR1lQ7eyOVAf6xnNUC1RU0JeQtkxiC1
	ds9e5lFBmeUfTQlgYjSfUYE4y5XElT/WWmzrc9bb19my00NUDsmnZfjh69Xy0zr6pDofk9tGPQy
	bAgY7H6iA6H/7V3UWukszqCNtZCW4VMw34zZsTRQr/vxMUh/8jfe4qWcIWDsvwqzy3NRi8EYmKG
	NDQjL5CtonmmARJC7cj89SIF7snYnf/+0mh+mgRc0+ttgj3sHFH1nCt4EscaS+WoCtxWFOGvKUL
	Sf059QTn2fsPGH7A71hpk7v8WcrEywGr0wZSgTggn9B47k+LC1oy5W/E4/tKoiQyoPzygx0RvvX
	VUqT8xV2mpm89uHPua3H1FS06SUC1Oke7tJEXWn/3Lvt77tUgzxj6dK6qA1fYwQtVi1Lr0sHknf
	xvbF62m/vbRoE3Cncb23UUZ/w27k=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr24983896eec.2.1796185930067;
        Tue, 01 Dec 2026 20:32:10 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:08 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 04/12] amt: send the Membership Query over IPv6
Date: Wed,  2 Dec 2026 04:31:52 +0000
Message-ID: <20261202043200.286260-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

amt_send_membership_query() routes and sends only over IPv4. Move that
step into amt_udp_xmit(), which takes an skb that carries the AMT
message, a union amt_addr destination and the ports, and sends over the
device's family: ip_route_output_key() and udp_tunnel_xmit_skb() for
IPv4, amt_route6() and udp_tunnel6_xmit_skb() for IPv6, both with
AMT_TOS.

iptunnel_xmit() scrubs the skb but udp_tunnel6_xmit_skb() does not, so
the IPv6 path calls skb_scrub_packet(); otherwise the inner packet's
conntrack entry would stay on the outer one. The Query has none, the
Multicast Data and Membership Update sent through this helper later do.

amt_send_membership_query() sizes its headroom with amt_ip_hlen(), and
the IPv4 route lookup now runs after the header push; on a route failure
the caller still frees the skb. amt_send_igmp_gq() and amt_send_mld_gq()
take the gateway's endpoint as a union amt_addr. The v6 argument still
selects the inner protocol, independent of the outer family.

amt_v6() is still false for every device, so the only effect is the
order of the IPv4 route lookup.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 122 ++++++++++++++++++++++++++++++----------------
 1 file changed, 81 insertions(+), 41 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index bfdce6897..1f4914a63 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -96,6 +96,11 @@ static bool amt_v6(const struct amt_dev *amt)
 	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
 }
 
+static unsigned int amt_ip_hlen(const struct amt_dev *amt)
+{
+	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
+}
+
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
 {
@@ -999,16 +1004,16 @@ out:
 
 static bool amt_send_membership_query(struct amt_dev *amt,
 				      struct sk_buff *skb,
-				      __be32 daddr, __be16 dport,
+				      const union amt_addr *daddr,
+				      __be16 dport,
 				      __be32 nonce, u64 mac,
 				      bool v6);
 
-/* The destination is passed by value rather than as a tunnel: a Request is
- * unauthenticated, so no tunnel state is created or changed for it - see
- * amt_request_handler().
+/* A Request is unauthenticated, so @daddr is the caller's copy of the
+ * endpoint and no tunnel state is touched; see amt_request_handler().
  */
-static void amt_send_igmp_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			     __be32 nonce, u64 mac)
+static void amt_send_igmp_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			     __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1097,8 +1102,8 @@ static struct sk_buff *amt_build_mld_gq(struct amt_dev *amt)
 	return skb;
 }
 
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1114,8 +1119,8 @@ static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
 	}
 }
 #else
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 }
 #endif
@@ -1232,6 +1237,63 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
+/* Route and send an AMT message to @daddr over the device's family. Over
+ * IPv6 @dst may hold the route already looked up; it is consumed.
+ */
+static int amt_udp_xmit(struct amt_dev *amt, struct sock *sk,
+			struct sk_buff *skb, const union amt_addr *daddr,
+			__be16 sport, __be16 dport, dscp_t dscp)
+{
+	struct rtable *rt;
+	struct flowi4 fl4;
+
+	if (amt_v6(amt)) {
+		struct dst_entry *dst;
+
+		dst = amt_route6(amt, sk, &amt->local_ipv6, &daddr->ip6,
+				 sport, dport);
+		if (IS_ERR(dst)) {
+			netdev_dbg(amt->dev, "no route to %pI6c\n",
+				   &daddr->ip6);
+			return PTR_ERR(dst);
+		}
+		/* Unlike iptunnel_xmit(), udp_tunnel6_xmit_skb() does not scrub
+		 * the skb.
+		 */
+		skb_scrub_packet(skb, false);
+		udp_tunnel6_xmit_skb(dst, sk, skb, amt->dev, &amt->local_ipv6,
+				     &daddr->ip6, AMT_TOS,
+				     ip6_dst_hoplimit(dst), 0, sport, dport,
+				     false, 0);
+		return 0;
+	}
+
+	memset(&fl4, 0, sizeof(struct flowi4));
+	fl4.flowi4_oif         = amt->stream_dev->ifindex;
+	fl4.daddr              = daddr->ip4;
+	fl4.saddr              = amt->local_ip;
+	fl4.flowi4_dscp        = dscp;
+	fl4.flowi4_proto       = IPPROTO_UDP;
+	rt = ip_route_output_key(amt->net, &fl4);
+	if (IS_ERR(rt)) {
+		netdev_dbg(amt->dev, "no route to %pI4\n", &daddr->ip4);
+		return PTR_ERR(rt);
+	}
+
+	udp_tunnel_xmit_skb(rt, sk, skb,
+			    fl4.saddr,
+			    fl4.daddr,
+			    AMT_TOS,
+			    ip4_dst_hoplimit(&rt->dst),
+			    0,
+			    sport,
+			    dport,
+			    false,
+			    false,
+			    0);
+	return 0;
+}
+
 static bool amt_send_membership_update(struct amt_dev *amt,
 				       struct sk_buff *skb,
 				       bool v6)
@@ -1362,17 +1424,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
  *
  * No per-source state is read or created: the gateway echoes the nonce and
  * the keyed MAC in its Membership Update, where the MAC is recomputed, so
- * everything this needs is passed by value.
+ * everything this needs is passed in: the nonce and the MAC by value, the
+ * endpoint as a pointer to the caller's copy.
  */
 static bool amt_send_membership_query(struct amt_dev *amt,
 				      struct sk_buff *skb,
-				      __be32 daddr, __be16 dport,
+				      const union amt_addr *daddr,
+				      __be16 dport,
 				      __be32 nonce, u64 mac,
 				      bool v6)
 {
 	struct amt_header_membership_query *amtmq;
-	struct rtable *rt;
-	struct flowi4 fl4;
 	struct sock *sk;
 	int err;
 
@@ -1381,23 +1443,11 @@ static bool amt_send_membership_query(struct amt_dev *amt,
 		return true;
 
 	err = skb_cow_head(skb, LL_RESERVED_SPACE(amt->dev) + sizeof(*amtmq) +
-			   sizeof(struct iphdr) + sizeof(struct udphdr));
+			   amt_ip_hlen(amt) + sizeof(struct udphdr));
 	if (err)
 		return true;
 
 	skb_reset_inner_headers(skb);
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = daddr;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_dscp        = inet_dsfield_to_dscp(AMT_TOS);
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &daddr);
-		return true;
-	}
-
 	amtmq		= skb_push(skb, sizeof(*amtmq));
 	amtmq->version	= 0;
 	amtmq->type	= AMT_MSG_MEMBERSHIP_QUERY;
@@ -1411,18 +1461,8 @@ static bool amt_send_membership_query(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->relay_port,
-			    dport,
-			    false,
-			    false,
-			    0);
-	return false;
+	return amt_udp_xmit(amt, sk, skb, daddr, amt->relay_port, dport,
+			    inet_dsfield_to_dscp(AMT_TOS));
 }
 
 static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
@@ -3241,10 +3281,10 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
 	mac = amt_relay_mac(&saddr, udph->source, amtrh->nonce, &key);
 	if (!amtrh->p)
-		amt_send_igmp_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
+		amt_send_igmp_gq(amt, &saddr, udph->source, amtrh->nonce,
 				 mac);
 	else
-		amt_send_mld_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
+		amt_send_mld_gq(amt, &saddr, udph->source, amtrh->nonce,
 				mac);
 
 	return false;
