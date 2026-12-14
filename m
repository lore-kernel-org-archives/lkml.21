Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291307;
	b=qQrsXyD2bnveQG/OfI1Ir4KRNinbooz2rSVjEHNRQkYCEBrg0vWAa9o6zjHDmvyCW9CP
	 +1ujIQmfN7gc1C8lnhoawgv8baoCf9pbHnCkR3ji1BEHKsCy+C2jTVvQO5yo6UOz50oIi
	 7zcif04ZEzmvFmiGShOBW6Ou8Q/Q0hlU7fY0aO4L2i9AO6oZQbBD0yxfGMew8PFUBof1g
	 826mjK6pL1H6hIgiRaOW6grwTwCsYHNy7qv94TKM6easezIoY4aOexeeBqXQ9X+sJUXuW
	 2bFFlGRWARQWm/co+h0OjSWTCXgisJxM8CI1QtjNK40G/gN14btZIPBHtblsuOBZnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
	b=dt/1mZeL73F/jG2doeoV4fj197E/+SDs8lgejGPjunsPBbZbLC/pe9dtwKqgJ6/nK47r
	 ER8C+Xfk+PkmYbiYld8Ch32zKkX5jkNGXj72SIdyu+z4F/Evlc2G1/A576n9a8HIB95X4
	 4Ke9+MhOYIUQEPLbbPx/rQNTJUNYrKURgR8VJe/p0VU45vlHTtq0YL6gsotkQPk4Hfepz
	 u63SOEV4rPqJtKk0uW2EywsDnsIiTSaW27ZqZTuv0rmgIzQEf02EOyiLnhDJ7UEu63TKu
	 m718B97Wgm+t99kyKdWHlSXqFUkPisHeE/IvUa/BMmaRM/klj6Azj3tSKPRwdEHiKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=earlPVLC;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FE660A2601
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FE660A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=earlPVLC
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so226298eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291306; x=1797896106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
        b=earlPVLC0QMenjaWr4lM0qw5qs6r+94b3P2En1cSriccYek7exNolgmLdokllqalBN
         lT9hehIAvoB5jHSuoM7C9ZSDNPS5HOq7dpBFVdpwPzL379OVNxQm0WRjKMTbZ7WJM2X/
         l3qaWr2gf3NH5QBF8vKS+vAceLheGugBjTZQdX5ew9/g+bfjnwMZ23EyruGKj4g6bLn4
         ZYm+piYQJXcQZ60CQ9690amp5LpZg3e1ieDJ3iVGPmFm5rqp3u8VhOOJQaf7hSceMUF7
         nBFr7sOYZLNURHB9FPtjW+YbhVRbXOHSc/vo9Qs7uIi9QhA3121Q20JdFJ6WhL6P1MW4
         WxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291306; x=1797896106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nASrU/otpsFVgGQRLB9ksTUsTX7iit8617tmpipdOg=;
        b=iAbaXXpvQqfwprx1GHjCKyTvxGy1whCLQqb60d8px1LixxEfrOjoPcagrJraOEhVh5
         p/q/MK6IML4dijHKKYayiXaNnTxUywDDGZxDBtjzqcZQ++bI+qbndi+lwoVJNsvkHb5G
         VYuYi9HvNjJJf8gty6jHyoaJx+S0Nf4owaM16BwKsapW/SZfMOPduZxKU62lCq0swIxT
         5ksC/OnTPuD+9IbbIR3aAPiLGIlGh/MELti/K9tvXXw6GNbdEqn0VehnI34ojYdzBk6f
         1sEwKcqP0w3k1FkX+7kByCbFjCEZ771xfGAZs7+DY7chKTHJt15iCoJ726RbJPwAphbq
         /uQw==
X-Forwarded-Encrypted: i=1; AL+hErE2Wf0XFDf0ZiQw64VmgOrTU00yOIB3drAUIdZyaw8j0vfOFQ8x/FuR4vl1/7CaP/ee/XHMA91NAplnM6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pkupynDfLUoGK4/s0j/RpczKuRh5IBQSZ/A6ZI5hMJI5Yk56p
	jX4j38yDSABHW9S5hPvCAcrRlftO/PVXq6D4IGn1QrAKX5i28MIhA86CYMCgfWcJ+Dg=
X-Gm-Gg: AZFdTZfakah5H2RsUjY92aXGpJZbE+hYl6gcAAbwq54ppfNFuEk2+jVTvnkvZGmdc/T
	XZy22d02GL2p+HnfI5smVECqz2DB+KiKhMLS71NfGu2F5VeuSPHe6BZNcxsu22JCApC/eeJyjXx
	rJRNGZz5OYiNUArxaYAzZNFFpHCpaSy9IZ/HBDYWDzncQfSWRXCrdQMj/pbrWCexfSEbvUFfOgC
	SG1gAQXNi5Tulqy7BOvrNO/whqkyXXMdbtHb6A8a136On8+zaqTS8Yu6wYtaYgm5Q5GeW6sF1MI
	xHMasuhx1wYTOVw0yx/3VpAek32KKLHH2rdjEtowKvukfNPO7ytBqWQj5DfTllJdYiAiEWw1J9c
	eNT3kgNk1SHkckIoNlflqntu/WAdtjlidLRYoWuyGzW0GvB8FYe65qt0KIOUF1Z+e84yJtbFPHv
	bO7h2qlC6xClqs+5gIj7B3+esJaBMtz6AaNMrhyiUQUHx0jhGGe3AKKEtb/DTZXzAMqRElQZPdg
	HLe0bg4Rxq8G0HECKWJiMK8kdf7iyOCx6xhNZGHzCzxRe0fTzlG0O30d4SdzGZNtOOzCaioSzOy
	X21ZA7x+K/OeA+mhFQZzS6Th5ZZwPG6h2UShgbM0VlajVLjbb8jR1hIuF9HzdaM+jHhECRj6ZuL
	X0s+WqBg5dtG9LNP1PN2kKNdh778=
X-Received: by 2002:a05:7300:114f:10b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a3963e6e0mr1127245eec.9.1797291305949;
        Mon, 14 Dec 2026 15:35:05 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:05 -0800 (PST)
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
Subject: [PATCH net-next v7 04/12] amt: send the Membership Query over IPv6
Date: Mon, 14 Dec 2026 23:34:46 +0000
Message-ID: <20261214233455.666983-5-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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
index 29e518687..537557c66 100644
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
@@ -1002,16 +1007,16 @@ out:
 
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
 
@@ -1100,8 +1105,8 @@ static struct sk_buff *amt_build_mld_gq(struct amt_dev *amt)
 	return skb;
 }
 
-static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
-			    __be32 nonce, u64 mac)
+static void amt_send_mld_gq(struct amt_dev *amt, const union amt_addr *daddr,
+			    __be16 dport, __be32 nonce, u64 mac)
 {
 	struct sk_buff *skb;
 
@@ -1117,8 +1122,8 @@ static void amt_send_mld_gq(struct amt_dev *amt, __be32 daddr, __be16 dport,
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
@@ -1235,6 +1240,63 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
+/* Route and send an AMT message to @daddr over the device's family. @dscp is
+ * for the IPv4 lookup only: IPv6 always routes on AMT_TOS.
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
@@ -1365,17 +1427,17 @@ static void amt_send_multicast_data(struct amt_dev *amt,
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
 
@@ -1384,23 +1446,11 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -1414,18 +1464,8 @@ static bool amt_send_membership_query(struct amt_dev *amt,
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
@@ -3244,10 +3284,10 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 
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
