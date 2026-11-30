Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020974;
	b=Z07fdDHCUAJcM7yRc2WDHCso/oNv910xsee0RQFuYE2s+ap6cNkKaZdJ3N10RkGx1+YD
	 5UG20v47XL8gxzNkElFWpozCqQmyWgN/9X2rEHy+FWMyoJnZKR0/oFLV6ociahU5EVpz5
	 LUW2gI66yb1Mdj9z7ywAy45dm4SHDSXzurYjtwzLHjaJ/M39oq0Srfp3rL8kSv8tvdbdz
	 zghDY1+g1GiVXa5PJB4XvSj83vMFcp0H/g11k61gLMSFbIpRK4nTLUmwqc42NURAVmJc7
	 goixez6HQRKG5oFhaqN5KOqSY0MDEgo9FVdieMi80a7PDB8jWMld7oNrUvNP/RqLRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
	b=4mV5rj2bR64sdkMbloS19PRWDcdV4GjDWqGJWlHbkqDRHwh2jnml5adqKupJoXjc9Jw1
	 eQqQNTXRLdwyMha7NmM85xpc85MbpDQWPksosw58cRNnA2Xcc3Sudua4AhBhDeyDSrjK9
	 f/7sAWAoxrO2I0KQHKMn6mO4OX+yiJQtZK1y+C+un2uj8jVy3xM7koSsLiWQR9hdnvzz5
	 WKI0bfz9OW5YbMbRW/sQwBCHmP7aZ2M2SUvBnk5rCQQjTnpXYHhVnNzKRXG3EMvKlKITq
	 PmWreFAY/0DHHmGcVpkrmTNVQCkNHhkdYfDrYpdC+juIWBStDKfIX7KwzmctwVrL5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=j3c0mxwc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EA606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169EA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=j3c0mxwc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so2621048eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020973; x=1796625773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
        b=j3c0mxwcggOJZs8S+DFvuhFg2eKfAauLhtbO4Ivh2gxVwOlqGtiyRKIKzCihILQz9m
         YTc5PeOqjz7BbF4TjkEWHFk2wH+JgwvaJDAeRQwBtuW5OFtF2T/dmPwyy6A6cc4Kg8xX
         YGDF3qIvkjW1rvCj5y0qBNL5XxoOixiPpF6GvLuJ7Jsu/lZioaxQnW0+BPLuM1Sp9fL7
         2qD5YN9P5qNOgyKQSXfH/mFMk+MH+KTg8STP/iNKUo/Vg2JdSf+tJ14RxCuKyZgZg64P
         TeKCWVOUk8o7URcCcc+6f+z9ggv7x36ApnjwxK4wgxjQ+biyqnd6cFr6j4c6HF8M0eCX
         84Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020973; x=1796625773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
        b=R6GkQItMgKSo04dmjXydwzV1m61DbjcWJAIG0lHn9355bZPKL6EQjc9Q3rvA4P5Ibl
         ys4TEZgr+jvBB7+bq/f8OVCc6/k1cUXAauyzgiWFfQ1UTu4aqe07afkL/Bbsljv0lbkU
         YvyxyeG48AWYxI8WQ1w5JKcZqgf33X4MXTM9wXsqL3wJG3B+jo/PRtgaQJpEiPUol/LK
         wng4lw94GCpbcH0EVUFiMY/W9H5DJ8JgnWZsSd/t6SOYFfxlHdK4u0pc29+nObk4Fzxx
         8THvbDvn9ss4XmN5PTVFVNhzP+QO5jE3b0f4HtPhvC3V94qlKvQFnPMMBpox/eGg4bW4
         pPCw==
X-Forwarded-Encrypted: i=1; AL+hErHiQjboLVZQMr8hMTo7je17SwyimpVn06LY2dFSdk7S2DOIvamDFod74z3JtUu4ocFa8Kcn+bVdMdZAS+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VMw4lbHUKLylx16f3lEw9UaPdJ8A4z6ZhRupiS7zzdkkDQ84A
	25p4EjE7nVX1OcrB2pBG3oADGayjdq28ugx8XTfDWE60DsN65XwIvdGlmGiDtvGMwpE=
X-Gm-Gg: AZFdTZfSqPW1WJrQgB1m8TMSrxlHM+00lwRf0+rCibhXfwMRG19NOVm4NnA0UMuegPN
	UsZ8pmPLp9g3AVYLW14iQlcIUBgcXOiSm+KThvB5qQRu9a+kpiGzk1tIRJA9vuL8SANDDLu97io
	YmOY3ayZQwrFqZbC5fRHHKMizDPV8xgMJuomNhJrkDs71vn2v0TdIqlfQTuO48jQUy5+XnHG5a7
	ay4H+GUDxkwanaT9/qLvSD00XVlpw7U/V1mDCiTf8Xqkp5V34enfkRMBpqa6VBG1jWCRUrvu2FU
	Kg+HjR25tTJq72hps+/bDn9c1W0hJGF3C2Tx7UWPit7XbTQuUWNmHEaaRvhS26G9qryNaKKR/sc
	n4HE95ET8edOX9Ugaa4b7Rb8ntlwLxg/N6wywo6AStwmTWma/P/KDIFhqJKGqcqAJS9MatmygkV
	cceZQr1AmqatAwo3+0qPvemSX8GUj5BokjVVGmbhRPdLFzwnyH/fDngn56V0ppuokWbwDBrQRwW
	88Ryh/5/01EXpqkQzaLsDUWca5y5PzBTpv2+wHXXRYZb5gAzbRowsrA9yk55oO/03NRPv7TPhlv
	lenEiNvxN5kGtQvlwADEbBftcasj8zp52Ss9VYQV3BlgXGXoU9CsrgUb8jFSTIfp+S5yMMvfUHK
	2IRUQ+v7I5KGgFufqO02gGvwp/kU=
X-Received: by 2002:a05:7301:152f:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3857093c38bmr36126991eec.23.1796020973225;
        Sun, 29 Nov 2026 22:42:53 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:42:52 -0800 (PST)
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
Subject: [PATCH net-next v5 01/12] amt: create an AF_INET6 encapsulation socket for an IPv6 outer address
Date: Mon, 30 Nov 2026 06:42:38 +0000
Message-ID: <20261130064249.1874523-2-omar@blockcast.net>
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

The amt device binds one AF_INET UDP socket on the relay port, so a
relay and its gateways can only talk AMT over IPv4. RFC 7450 defines
the protocol over either IP version: the Relay Advertisement carries
an IPv4 or an IPv6 relay address, and s5.2 selects the form from the
IP version of the outer header, so an IPv6-only access network needs
an IPv6 outer transport to reach the relay at all.

Add the outer IPv6 local address to struct amt_dev, and amt_v6(),
which reports the device's outer family from it. amt_create_sock()
binds an AF_INET6 socket for an IPv6 device. The socket sends and
verifies the UDP checksum, which RFC 8200 s8.1 makes mandatory over
IPv6, and it is V6ONLY, so that it does not also claim the IPv4
wildcard port, which an IPv4 amt device in the same netns may hold.

The socket is also bound to the underlying link, IFLA_AMT_LINK. The
IPv4 paths pass that link as the output interface, and an IPv4 route
lookup then only uses routes through it. An IPv6 lookup that has a
source address, as every AMT send does, treats the output interface as
a preference unless the socket is bound to a device, so without the
binding the outer IPv6 traffic could leave through another link while
the device's MTU and headroom are derived from this one. The binding
also keeps packets that arrive on other links away from the socket. A
link-local address is unique only on its link, and relay tunnels are
keyed on the gateway's address, so two gateways on different links
with the same link-local address would otherwise share a tunnel, and
the replies would go out the wrong link.

The new socket also hands ICMPv6 errors to amt_err_lookup(). This relies
on amt_parse_type() pulling the AMT header behind the transport header,
as "amt: pull the AMT header behind the transport header in
amt_parse_type()" in net makes it do, since on the error path skb->data
points at the quoted IPv6 header.

Nothing sets local_ipv6 yet. The netlink attribute that does is added
at the end of this series, once every path can use it, so there is no
functional change here.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 36 ++++++++++++++++++++++++++++++------
 include/net/amt.h |  2 ++
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca..3f3205d2d 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -90,6 +90,14 @@ static struct in6_addr mld2_all_node = MLD2_ALL_NODE_INIT;
 static struct mld2_grec mldv2_zero_grec;
 #endif
 
+/* The outer transport family is fixed when the link is created: an IPv6
+ * local address selects IPv6, otherwise the device runs over IPv4.
+ */
+static bool amt_v6(const struct amt_dev *amt)
+{
+	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
+}
+
 static void __amt_source_gc_work(void)
 {
 	struct amt_source_node *snode;
@@ -3310,19 +3318,35 @@ drop:
 	return 0;
 }
 
-static struct sock *amt_create_sock(struct net *net, __be16 port)
+static struct sock *amt_create_sock(const struct amt_dev *amt)
 {
 	struct udp_port_cfg udp_conf;
 	struct socket *sock;
 	int err;
 
 	memset(&udp_conf, 0, sizeof(udp_conf));
-	udp_conf.family = AF_INET;
-	udp_conf.local_ip.s_addr = htonl(INADDR_ANY);
+	if (amt_v6(amt)) {
+		/* Bound to :: by the memset, and to the underlying link: a
+		 * bound socket makes every IPv6 route lookup strict about
+		 * the output interface, as the IPv4 lookup is, and receives
+		 * from that link only, where a link-local peer is unique.
+		 * V6ONLY keeps the socket off the IPv4 wildcard, so an IPv4
+		 * amt device can use the same port in the netns. The UDP
+		 * checksum is mandatory over IPv6.
+		 */
+		udp_conf.family = AF_INET6;
+		udp_conf.bind_ifindex = amt->stream_dev->ifindex;
+		udp_conf.use_udp6_tx_checksums = true;
+		udp_conf.use_udp6_rx_checksums = true;
+		udp_conf.ipv6_v6only = true;
+	} else {
+		udp_conf.family = AF_INET;
+		udp_conf.local_ip.s_addr = htonl(INADDR_ANY);
+	}
 
-	udp_conf.local_udp_port = port;
+	udp_conf.local_udp_port = amt->relay_port;
 
-	err = udp_sock_create(net, &udp_conf, &sock);
+	err = udp_sock_create(amt->net, &udp_conf, &sock);
 	if (err < 0)
 		return ERR_PTR(err);
 
@@ -3334,7 +3358,7 @@ static int amt_socket_create(struct amt_dev *amt)
 	struct udp_tunnel_sock_cfg tunnel_cfg;
 	struct sock *sk;
 
-	sk = amt_create_sock(amt->net, amt->relay_port);
+	sk = amt_create_sock(amt);
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
 
diff --git a/include/net/amt.h b/include/net/amt.h
index 9ba097127..ca35782f8 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -361,6 +361,8 @@ struct amt_dev {
 	__be16			gw_port;
 	/* Outer local ip */
 	__be32			local_ip;
+	/* Outer local IPv6 address, :: unless the outer transport is IPv6 */
+	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
 	/* Outer discovery ip */
