Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020984;
	b=XHT3yXN4KBgZ/yiPQttp0JSafIUaUa/inJkbNowq7vaXZAYjkxQPDappnV1q5bPytTd/
	 paN+8mRlrwXJNlX3pTWS24AzfLEYNYTZ3czGNnM1dOyfLCFriAGKr4BYlB+T7TYBn+KQU
	 GT7pEtGKE42dUu2GWJMBneo8V9yEG3J+gljQe7rlIx6QdUJeXzwYYhcMrkIjTYz638yom
	 5wk1dqyjvZbRi8kRTmiPeURq9vaQaAWtgxqyCmvVFogjSbxeUaC2Ms1qU/FA0EKhJp533
	 jl9o+twznmIa/dB+cQZ0sZvj9A4u8gwcj8hsQa7PQWSCvnmRETIdt1iPICtSPBcsDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
	b=F9esDQuGlXZPDquwncCmTqquuBO9i1T8fydpdpHJiuwJIxS1vWiVV3/MFgd++Mu58tey
	 /OiGw6fVW4d8xqulTfF3NAHuv+QPlsDb/Z3NPlVdNNF7ThQiY761PN7vWnJvGIldz079C
	 rtk46RWQxBed+SVwM+Qpeeb8l0qJqO+69I53ZRyilWlcLD+xU6Or+EUbzf8mhvpmqs9Rd
	 k+qTQGgkyn0QtEjSVpJ9TvbfX5dbmiIITzg13GWHK89D/QBxXxuBnsZtktgw1xNEPF7XN
	 I79d5r+fMrRVc5+CTQ4LbbyCoGWubHoXxB9gFCa4wbYMix18vIZT0+Rrou9mkioK0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZYySnCWZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BC160A2627
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BC160A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ZYySnCWZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-380c28f9e35so11033076eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020983; x=1796625783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
        b=ZYySnCWZjtqSKHoOD8msS47XYxFlhxW0IVoWY/blJ2sRg68MwDTOVziYNKpQ8NirPl
         LC7Rmlz3vnYynkgwFMOJmPbGL/vAfa1GeB8BoqYpv9l0vlKMHciD7FU+TLltIB75efGp
         u3IUb3ajjS5IhLdpVpJ2lfkmHYBLFIZjbCKS9/+S6060jWHQnirSe7rhVXYlbamk4HN9
         dkAVXG6rggoqt5mBs+YKJyd0ejp4Jf9v0pZzoryJpHS2A87zm70JKT107PkcavDaueeg
         ONA9PncUmta5BILrn1CzEY50GVKA2K5ewVGCLwOlE5TKoqAS2bs1gKF5yfpZ5RVTiZ4I
         fKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020983; x=1796625783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKby9eLum13ri3QaIII7bSiywk9IRMF7xknZeL9AiDc=;
        b=V5gFh/uWXM0nNdcYqmAlAF2t4e8EG1SZeQm/rQZO4mO6Y62rh3tB5HxKC1c6I3PKLS
         9y4wG6o+L2u9Me+FhpQ9vNvjKbUhqXjTsZByKaZ+bRy4J4U4344g9O+I8KnCMD0Q8yTe
         PmmIGJxTkl8Du453Kx3ScKoJXNQLSW6NAqEWqj2oIN4QPV9qYeKbcZURSjk6iOTbj4CL
         veX5z+5wvGNmPGL8xwmy0Jf0g6CZ/aEwXLfZRkOfoWUc8q6JIGOT2ZmwOax8XV9BN4Yz
         fAY394dNvhtwETt0440luALlJLHtJvwjXJeb8uo/MzQRaAOIcYZ/lLGC3RaR8WbLsw4e
         1gcQ==
X-Forwarded-Encrypted: i=1; AL+hErEplq/qo4/c0whNEumsce2ECABTVrke1zygYm2RtR/SGQr87xconF+sQnECbxAhAm9ge69YGwJRuKGdXvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uaGdpWIj1NaUu/tQeAUXuTlwuqPam2vuGivq1QroOxDAbJZYy
	6XcxiloM13bzNFxdvHXjhBNhHvFmnVnlqfcBnZTjvpo3HEwubOGR6yPl4ZO1S+VZkj5kGALo2rr
	E3FESD+4=
X-Gm-Gg: AZFdTZc82+JRniZPXyO+wf85pJaXbyh/IRCY1pIggwiu4WPJIE7IpFM+k6tGxMouVnU
	J9I3lRvKIPZr0mc2sisGBAhBwbr+D2vjCe0UsyXjPC8LODlc9KuGbQfOTeQPXvYHOJARYKCkmJY
	xoPaJPveUviBty2chZglDMnSTMlYQ3YHSFZ0SCgijZiOeRe8TsL50dgFIZ3yNaMtzAa9Cu6upM5
	jCCI7K6n1uMPWITcCjLvmsaNtW8vX3LsQc19nTgueRn5NP9iwsiyo48wiByZ/fOYyQNhIT3AN0l
	/y60qkE8+H0AnLzTy1z4qY+I2Hkf2gKRTJ/ZXriWEwOMmhi/nCJPwdAmmrIQzcb9n1REGPYKpfT
	vCkb5qQqLlIgZTIjy8XiewynjriOaEGg1eqP9Vy3dj2XMi2wK8yeD+T2X8/YPUofA9P+Yjq4V8M
	LXTkL6tOzzfdeEnZnbCozzARziOlLJMM61YTP+eeh17SY7kVP7KcjjNf53WFXGlcREgeRckDUIG
	S3pna9Yt15bdXZuX3zGn0DIyhWADE4j1kDz9GXobUoSas0EU67pFhWjr6j/yZA9yjYNDh8kzy6R
	Wfe7dQHKkKnQtJwijoSV1JgvUS/hcqdk7zxsm5KQPb0SGjiCKzoCALDKsDIepXoXaYw95VBI9oM
	HEYEEsotjkgdN/AyRNEf7dehOVXQ=
X-Received: by 2002:a05:7300:50fa:b0:383:9f52:e54d with SMTP id 5a478bee46e88-3856ff52e83mr34215938eec.8.1796020983343;
        Sun, 29 Nov 2026 22:43:03 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:02 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 30 Nov 2026 06:42:44 +0000
Message-ID: <20261130064249.1874523-8-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

A gateway sends three control messages: the Relay Discovery to its
discovery address, then the Request and the Membership Updates to the
relay it learned. All three are built for an IPv4 outer header only, so
a gateway on an IPv6-only access network cannot reach any relay.

Send the Discovery and the Request of a gateway with an IPv6 local
address from amt_send_discovery_v6() and amt_send_request_v6(). Both
messages are a few bytes with no payload, so they are built on the stack
and sent with amt_send_ctrl_v6(), the helper that already sends the
relay's IPv6 Advertisement, rather than with a copy of the IPv4 skb
construction. The Membership Update carries the gateway's IGMP or MLD
report, so amt_send_membership_update() keeps building on that skb: it
sizes the headroom for the outer family and sends through
amt_udp_xmit(), like the relay's Membership Query and Multicast Data,
which avoids an IPv6 copy of the function.

struct amt_dev gains the gateway's IPv6 discovery address and the IPv6
relay address it learns and sends to. Nothing writes the latter until
the next patch, which also adds its synchronisation.

amt_send_ctrl_v6() now holds rcu_read_lock_bh() instead of
rcu_read_lock(). The gateway sends the Discovery and the Request from
its event worker in process context, and udp_tunnel6_xmit_skb() reaches
ip6tunnel_xmit(), which increments and later decrements the per-CPU xmit
recursion counter with __this_cpu_inc() and __this_cpu_dec(). With
preemption enabled the task could migrate in between and leave both
counters wrong. The IPv4 Discovery and Request go through ip_local_out()
and never touch the counter, and the relay's Advertisement is sent from
softirq, so neither is affected.

Nothing can set a local IPv6 address until the netlink attributes
arrive, so none of the IPv6 sender code added here runs yet, and the
conversion of amt_send_membership_update() to amt_ip_hlen() and
amt_udp_xmit() changes no IPv4 behaviour.

The P bit of the Request and the inner protocol of the Update still
follow the inner family, so an IPv6 gateway requests and reports both
IGMP and MLD, as an IPv4 one does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 84 ++++++++++++++++++++++++++++++-----------------
 include/net/amt.h |  8 +++++
 2 files changed, 62 insertions(+), 30 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index c46d73464..13cf36332 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -808,8 +808,11 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 	struct sock *sk;
 	int hlen, err;
 
-	rcu_read_lock();
-	sk = rcu_dereference(amt->sk);
+	/* The gateway sends from its event worker, but ip6tunnel_xmit()
+	 * counts xmit recursion per CPU, which needs BH disabled.
+	 */
+	rcu_read_lock_bh();
+	sk = rcu_dereference_bh(amt->sk);
 	if (!sk || !netif_running(amt->stream_dev) ||
 	    !netif_running(amt->dev)) {
 		err = -ENETDOWN;
@@ -841,10 +844,39 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
 			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
 	err = 0;
 out:
-	rcu_read_unlock();
+	rcu_read_unlock_bh();
 	return err;
 }
 
+/* IPv6-outer variant of amt_send_discovery(). */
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
+/* IPv6-outer variant of amt_send_request(). The inner-family @v6 sets the
+ * P bit (IGMP vs MLD) independently of the outer transport.
+ */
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
@@ -858,6 +890,11 @@ static void amt_send_discovery(struct amt_dev *amt)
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
@@ -948,6 +985,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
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
@@ -1357,9 +1399,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1368,23 +1408,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
@@ -1396,17 +1424,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
index 1a8f0dbb4..9d27bc6a3 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -390,8 +390,16 @@ struct amt_dev {
 	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
+	/* Outer remote ipv6 (learned from the v6 Relay Advertisement;
+	 * in6addr_any in v4 mode, mutually exclusive with remote_ip)
+	 */
+	struct in6_addr		remote_ipv6;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
+	/* Outer discovery ipv6 (v6 gateway only; in6addr_any in v4 mode,
+	 * mutually exclusive with discovery_ip)
+	 */
+	struct in6_addr		discovery_ipv6;
 	/* Only used in gateway mode */
 	__be32			nonce;
 	/* Gateway sent request and received query */
