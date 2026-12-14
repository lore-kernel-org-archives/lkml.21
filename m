Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291313;
	b=3/UrBbtpnxPxdHkM7fHr6OwEFbU9K9CVIZ6f0yZu0IE3pZZwK35bXYhO9EUzz8VzwyPr
	 t+Tyl+XYLWA9x6NR++OiEpK+lgZuHnw7A0BoEu6AaqRFzE+ftgwIlyiPG2ud6FRdSNivl
	 zeV3YWAW3H3BPvP5Senn6h3kvEhODWICwJIPUhFDl38pqA6Wo4h0c7xDus6+BC5YoTMfi
	 DFUMJ05bs+IdPJ94NE3XH8R42n0HLMuLTDHUg9Sx83GaB9a4IFJNomWAT1hxwU52ziTuC
	 211yJxca2LwucDn5GgPpxJP7fDUhMMx4TsnOm9FxGoQv3WTeM1YxqfSlzMZmowAIBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
	b=V+C2BxPhvf9TJRCMybl5POFAraj2IWyxew6Ez7C7oGiojrnumoaOjdIS4I2/zhLACXhD
	 TFZrIPjUViA2/GGqqDOtaIM08Y+fWZQVfxJSqg8+k+NKOX0RerabjoP7NjQKqL+dJniFx
	 FTRDd7zlKthdY3S8tU93rNHxXeZaTAYaM9k0M9ywSrekcq/sPW7vDAae5lIfXJBzi/Z02
	 InlOqbrMTlq/vEZ7Y/nCf1mNG5NsBa8qMwTTLiAbh/80kaQ/QUCkjszUlSY9AUkijcpPb
	 S5T43wetWXLmvxiaeWD9vQBDaOnbfzSYFS2JUPapt8DJDrOhlznzm9tCgW7OmXQXtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82B960A263E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82B960A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Slace0sq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so201241eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291312; x=1797896112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=Slace0sqN16DuqT3wlnkA9JfFsprfa5fu1KXCVtKcifXcwzLRVXae5/pMIGGvDNuTD
         pD+FIyK93OOq/FHETv/X5LyUtEIFuDwxtjt/Z5UQ8ecnlWDaRO4nxXGBgqp00hHNJsGn
         VKG0U9cGWvp2IRDyl3SDsOArQFfwRAnfORzSqFOk/LTKU73pUYn/cQ4LmGZTlOdeF5sq
         CjyxthWPFxRhNuOfoRPyPSsR+sIpAjH1cI+LQCR/exWr7Lheo9OpZh5hxBhiM5W5ZFcw
         6T6nd33Epqp3EBGJ5m4vKhQN681YMXJvbNZHnxNNqNn7n8yX6m1jjiXkMPYAnHv2jYGL
         0bNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291312; x=1797896112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRsSzrWQYqogiKeTpwnzIEBHpF6EFgr+gxS/cxnPzks=;
        b=IU07K5Gu2K1r08KO+efe2RhCz3Zbvg+JFAmKfKlZnQY5UKMF+Ldv4egBoWn4e7rsh3
         JWDq4VaepAS93cyiLu1Dcjc9rjittSaZsAFHIodysQ4SiGudTMn+t0VqgWF0uUMiA0r8
         jTi+xMA4tknblpMrLwEIduhRA+GluZUag/7h0P4nGZxiWrLyrd8+BGncwdsSmFd0mCsN
         jIwZ1n5x7n88rFAlZM2fNTx6uevq915tlJOTWPKAYEdjcVSw+Nl+8ySjdD5npvtNXH2X
         QAalaj+dKbRrEiJp918F1+jxtxcFz8wfZbIFPU4BIiP6odL59t9kAeAsMC6o+54M0VUl
         q3OQ==
X-Forwarded-Encrypted: i=1; AL+hErG49kdA3oZiezkTLWKZqIOjGNvyRdYEqhTmZpy+Gbaxx40J6jINdD17skHajvvmqSBUqCWtL29AyJFbdjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJsrlTTAmEOD8DlS+2TAVAjMLGp8XCu8SnssdrwJmVOkWemrv3
	XSZ/zOJMWgoxfEegp6CY50Thh5eF4fZLp6osf8vLrLa4Y+edOSNwRpFeAUIeCyeUDiI=
X-Gm-Gg: AZFdTZcwHpGgRM1/LLQ0XHtp3+DrtGLiBr2+2LaJSfJyuy0w7cR1JX2YAJJ5cTaP3PH
	3eqxoVxQlaq+GpgDw6GqcFy2E/bGx/OyPekkXCud3VCtLfDEH0qNQZVAgVDJQZwus7Xfrmw2ueq
	vA6p4OYuiR3FTQTFMIYYEg1Ne6W2ZC6I0gXJxmWGnk9ID9et/myy5ugZ4+rU8VB+8ScsxXAUdo9
	ILH9Uo5ZLcLB5VrO98nJ8gwBMb+/e/H2SmUN5jjXFzrZs99FdJSAXdxoPgGSvwaYDoXkOK0lkC1
	fYw/9QqA2SS3W7+0WM4GqNT6EypgFhOnyVv7cr4fJtB5N8sJaUoZbhkXMcddhEZREJTQvgFPS0U
	a/+nbKZk9CRDR62jxnNOBZCTwP8lwiTCbupYd2k4WNYHuD2taeMapV09pY84h3DYZqc/H3bz22G
	nmAv8X9WVPFffT6Zms+jTR8JoGruVDVcyrcLQTJwcBK5Cb5nG7CISSgsguotLmKf2m1s+f5QId9
	CXyblkg/qMABBQA8mH8pVkdWWek4FUXbAR1J5YDqC6M64m5HP2tNnDBqY6KX0wMjlQ2GfRDHEJU
	pkFlErc9I9HvhCjfgD5KhNJnPrzncdJeTAh6Ax5cHNfl9RMiCSJtXmdeNXLnZPEx/2jDQF9iiR1
	LSlA2nd7TuePHeJtt8uBKpiqY6wAO0INnboWmvRXEGyNAtWPH
X-Received: by 2002:a05:7300:1909:b0:386:119b:731c with SMTP id 5a478bee46e88-38a40b6b8afmr307422eec.35.1797291311847;
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:11 -0800 (PST)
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
Subject: [PATCH net-next v7 07/12] amt: send the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 23:34:49 +0000
Message-ID: <20261214233455.666983-8-omar@blockcast.net>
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
index aeb768ce0..40c58ed0c 100644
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
@@ -827,10 +828,36 @@ static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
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
@@ -844,6 +871,11 @@ static void amt_send_discovery(struct amt_dev *amt)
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
@@ -934,6 +966,11 @@ static void amt_send_request(struct amt_dev *amt, bool v6)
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
@@ -1342,9 +1379,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 {
 	__be32 remote_ip = READ_ONCE(amt->remote_ip);
 	struct amt_header_membership_update *amtmu;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
+	union amt_addr remote = {};
 	struct sock *sk;
 	int err;
 
@@ -1353,23 +1388,11 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
@@ -1381,17 +1404,13 @@ static bool amt_send_membership_update(struct amt_dev *amt,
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
