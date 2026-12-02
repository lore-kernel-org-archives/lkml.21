Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185936;
	b=PKL9J/+NVAk9xZ3Jh1588Ee4RaxNiTpR/VhTlM3lJKXXJpD6bXUgCcqvVQIlokDcQJRl
	 eIfDbB4TqOcUFbCxJy5ZVVUHw7tVeB8nwBVxPKMZ9F7Jk56OuwEcXogMJ9uiiaYibAfl6
	 VA2fivX68tDoY+mJyLuNyLSFuKPaZYkB0Q0Lye1qL88gUiO8wKBi3xpUIZQJ+PvxGSu+T
	 Hs81ZV6CEtlU39P0MfkcgxtwpIWIQ0+vyZao0XDVlTKnEaXZTtK/C3dZe/uY7ZVyKUUc/
	 7biwc6qZ3rYbT7cEC2WEB8ZNGZEk2Pajh+fU/pNmoniCbyr8ENGhTsykT8XueTf6hrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
	b=vUISnGgNRPpVR48tvBsA5ufagyHorhz2RAUuIXAM6TMC/der4+hIMI3okxPn9O6S4ZOV
	 1y6CpPL/W/4ZZnz9Vmur+Go5+Uagl+RaGI1vQuFaIcNre5zt8UWM07AofMRF3vQ5phk6a
	 G6lCWrCLBUf9yf611K5nKEHR9q6ePiI3PMjDb8evvYrWOosNJ2d2xGX9VGBjWCd8VhK0t
	 W3khwPEU7BUPbWVOlWEC3l0/Cyahjx3xnjjp4aVMDa4FEjAOb3MI1qGz6g3yVIadHNJz3
	 63o1cTnJelDlX6vei7RQOlpdQbBKp3qto7LZDqqrlORcB8ooLSoekXgtFvb8XQqvYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="C/B+kE1V";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D22606A6B4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D22606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=C/B+kE1V
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-380c28f9e35so13250866eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185935; x=1796790735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
        b=C/B+kE1VPhWdeqPSnp7I7OYBfVurfMWsPY6nzQh6Oxt2OVwsiCpGOqqfsDJ+rrxLh7
         kp+cs6NAqD3TTg8YkfjrbZAinz5G/XkxpJSN7FtSBkx4mE5eIUfKdh1X2yFVm0h3QZhq
         A07ROqfOPOrGfgzT7W5lImJAyEv/tEcZKfVeC52rB1mCsN7rle+NJzcTwVckYqYksXk6
         mnYsrHgJcbMR4vUlfh99disLU6FAo+SGVMMFzpxs8BKUnOG8wzFS+bIGQ6xSY/mUqntM
         m8wSKEnJA948IZKHakDz2tjVDw8SeodtjObpC5YXFKWwEOCNNY/uKsDTcEuzxKaO7RHn
         +7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185935; x=1796790735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P0RwrQfPHnswi9Id16QeAGDIuHpZyf6hDk6exaxp9DI=;
        b=abOXa5fDhJ7yN4IDrS/U9TAEA0hHps7KMkR4RWcnOEyHHf6a+KMd+8sUACUxmcyyJA
         cEN4j/499gFhW1526r7N7qHW/XaegTC0kJGNvG8zCJx03rQzsnn+sqzcyaEgmIuqAZy2
         Huf0p1xImsDvXg/z3mI5DbUQLoH7WELH5amhPfi18LlhsrWAt0fqMrrI1onFgy4h4wYL
         44geSbtetZBhBBLUSrFpXvYOXEJtpcXTowBW4FUYTRBRHI6iXI1JojSecjrbOQk14HEg
         jThLfO9qVqD132HJWjXGpJiGnjwGJ2upEwsYqmadL3YGiDMy2Y8+7K2qz3h6gS4Odut3
         LyHw==
X-Forwarded-Encrypted: i=1; AL+hErEPapbHN+1hmIBWNnM0kCtja3st1/iQY54geBBjUn6L0r8+KrCzuqnQAqur8gyrC1PSvBcDpjP4gm7QgT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z90IMy/y2VtCJ/DivDksVOgRDcea2DUQJiNBgpy13pQloio2LuD
	jg/5xpKvvpBJ1gdc3pSRABnzszO5yMYnKHAxW+FXpd3y+v/jdTQTtK6LMWXbFEwSE+c=
X-Gm-Gg: AZFdTZcnSEqZ1wpI30089/f9xcDSNCs4FqdcneaWhJvgZlsDshJfMKPZpLQVuDC0/HB
	66K5tnaZWiiDC32ARGtRlu4wG9duJMX5esAzVZIOcXxOAljHSMJw13ES9cTsiZ+Hh3Tpm9JdnVR
	Fc58T7xOhOjrOQtn4h/kJCqPjj8fTPtnXJJgWj7/HqXkym9nS7GJTu9IyKrWuo7AYmWvll55tMH
	RGBk246/Z4cwgyhtQ1mqLHJ2AYpgQri7pjneXneuLAZ4u7NlmcWcEp0xXHJWQbotOo+qH5uOgU0
	vtI2flFmnrqa1t/+LJiot1e5QrUoC7Ai6AdBsicmS3uMg9UFHVE1GMoxjK03GrSJVRTnfTkt9M+
	leaimcil7K4N8cF6NEyJzq2xjuImvECAuABmtytv/462sOSNFWGFz3psJbOcfMWdQedttTuztr2
	QpAQKnr21gittxfsGR7WMGvDE9JsurTwXh2961LgPxnojUYoE30RyNS5WRxCTPhHtHYT4OrIFXY
	4J9RTHGZo2ExSW7W/9vjzdoYpjNrbdfqZBYtTv3BrRj0hDUJX9waENWrSQ+lujtTRIcATpiMyaU
	M7zY2qC+V5viG+mCGOjGMw7DCKiJKmmHjoNmXRCy9qmssZarYcj6Yucwt07avvcU9AY+7Ocn9K8
	0GTDpbXzJGlvluRky5lmFue/fCVY=
X-Received: by 2002:a05:7301:2b5:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-386b8a7a885mr29232347eec.2.1796185935243;
        Tue, 01 Dec 2026 20:32:15 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:14 -0800 (PST)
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
Subject: [PATCH net-next v6 07/12] amt: send the AMT gateway control plane over IPv6
Date: Wed,  2 Dec 2026 04:31:55 +0000
Message-ID: <20261202043200.286260-8-omar@blockcast.net>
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

A gateway builds its Discovery, Request and Membership Updates for an
IPv4 outer header only, so on an IPv6-only access network it cannot
reach a relay.

Send the Discovery and the Request from amt_send_discovery_v6() and
amt_send_request_v6(). They are a few bytes, so they are built on the
stack and sent with amt_send_ctrl_v6(). The Membership Update carries
the IGMP or MLD report, so amt_send_membership_update() keeps its skb,
sizes the headroom with amt_ip_hlen() and sends through amt_udp_xmit().
struct amt_dev gains the IPv6 discovery address and the IPv6 relay
address a gateway learns; nothing writes the latter until the next
patch.

amt_send_ctrl_v6() holds rcu_read_lock_bh(): a gateway sends from its
event worker, and udp_tunnel6_xmit_skb() reaches ip6tunnel_xmit(), which
increments and decrements a per-CPU xmit recursion counter that a
migration in between would unbalance. IPv4 never touches it, and the
relay sends from softirq.

The P bit of the Request and the inner protocol of the Update follow the
inner family, as for IPv4. amt_v6() is still false for every device, so
none of the IPv6 code runs yet and IPv4 behaviour is unchanged.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 79 +++++++++++++++++++++++++++++------------------
 include/net/amt.h |  4 +++
 2 files changed, 53 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 79702b002..40481b0f9 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -791,8 +791,9 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* ip6tunnel_xmit() counts xmit recursion per CPU: BH must be off. */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -824,10 +825,36 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
+static void amt_send_discovery_v6(struct amt_dev *amt)
+{
+	struct amt_header_discovery amtd = {
+		.type	= AMT_MSG_DISCOVERY,
+		.nonce	= amt->nonce,
+	};
+
+	if (!amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->discovery_ipv6,
+			      amt->gw_port, amt->relay_port,
+			      &amtd, sizeof(amtd)))
+		amt_update_gw_status(amt, AMT_STATUS_SENT_DISCOVERY, true);
+}
+
+/* The inner family @v6 sets the P bit, independent of the outer one. */
+static void amt_send_request_v6(struct amt_dev *amt, bool v6)
+{
+	struct amt_header_request amtrh = {
+		.type	= AMT_MSG_REQUEST,
+		.p	= v6,
+		.nonce	= amt->nonce,
+	};
+
+	amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->remote_ipv6,
+			 amt->gw_port, amt->relay_port, &amtrh, sizeof(amtrh));
+}
+
 static void amt_send_discovery(struct amt_dev *amt)
 {
 	struct amt_header_discovery *amtd;
@@ -841,6 +868,11 @@ static void amt_send_discovery(struct amt_dev *amt)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_discovery_v6(amt);
+		return;
+	}
+
 	rcu_read_lock();
 	sk = rcu_dereference(amt->sk);
 	if (!sk)
@@ -931,6 +963,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
 	u32 len;
 	int err;
 
+	if (amt_v6(amt)) {
+		amt_send_request_v6(amt, v6);
+		return;
+	}
+
 	rcu_read_lock();
 	remote_ip = READ_ONCE(amt->remote_ip);
 	sk = rcu_dereference(amt->sk);
@@ -1335,9 +1372,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1346,23 +1381,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		return true;
 
 	err = skb_cow_head(skb, LL_RESERVED_SPACE(amt->dev) + sizeof(*amtmu) +
-			   sizeof(*iph) + sizeof(struct udphdr));
+			   amt_ip_hlen(amt) + sizeof(struct udphdr));
 	if (err)
 		return true;
 
 	skb_reset_inner_headers(skb);
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = remote_ip;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_dscp        = inet_dsfield_to_dscp(AMT_TOS);
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &remote_ip);
-		return true;
-	}
-
 	amtmu			= skb_push(skb, sizeof(*amtmu));
 	amtmu->version		= 0;
 	amtmu->type		= AMT_MSG_MEMBERSHIP_UPDATE;
@@ -1374,17 +1397,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->gw_port,
-			    amt->relay_port,
-			    false,
-			    false,
-			    0);
+	if (amt_v6(amt))
+		remote.ip6 = amt->remote_ipv6;
+	else
+		remote.ip4 = remote_ip;
+	if (amt_udp_xmit(amt, sk, skb, &remote, amt->gw_port,
+			 amt->relay_port, inet_dsfield_to_dscp(AMT_TOS), NULL))
+		return true;
 	amt_update_gw_status(amt, AMT_STATUS_SENT_UPDATE, true);
 	return false;
 }
diff --git a/include/net/amt.h b/include/net/amt.h
index 726026259..967acaf38 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -385,8 +385,12 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the Advertisement; :: in v4 mode) */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; :: in v4 mode) */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
