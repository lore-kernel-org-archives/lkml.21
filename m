Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889129;
	b=Zkm52Gbx7dOW1LZWfoBTqE+tVYyAi44EtfPSCj7xQqJDk8KUh0YUCTejwMcrDwKCT/4P
	 GwTpJ5xAAFvmKEyBlVyOSDT48Jjxhr0+6ESZ8TdsiZVzXc6ZyGU4QI5h/9ns3YugddfxR
	 HGhI99ZOQQM2IUVTPRrMtzN2ZqcGOlK+q/aCjBhUVhTTd12AwxAYi86m9K1B//F60XqBB
	 DJu6+yFfXxkEBi0Uh+OHrOWv8M+CAv9nT5V4QHGYpdIW9GbMuFmgYDNhPrvMrxzC2GexW
	 P+ZPVh/gP8WTUHTSvalmFgnmTHbl9imOEM3ielFW4Uyyu2Xy9BwcGS3z3ybFoqj05JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0BRUnvdj/UGPgfMu8oIAvMZD4MmXAi7iNw/9XphMKuE=;
	b=WEgzrMrkBGvjkQbPikI2KiYbh7fYqXsv5+mhV/NTquxfa/SLX2dK8lrgpPBT6W1yijJk
	 XwW8SO+VXLPXqMKQaLufAy3y2H8OxfRPI85bTWxYj/fpxrvS3gH/FTin1nHq9GsXoV9ko
	 6LJTMsXFUz0T1M2+NEf+InhcEVtBgtaH7KVoxNsAOoltlKMq2eUljn5/zkIQtL6AL79oW
	 nzNdrPqb1FFOXxy33soaUM3g5v40paEqa8PBIuj9JsGhQnRP6SH1Y9d6K3d2yFSp5ORQr
	 /GS9GaDt6JincPK8+PA7/uI7bywcOvIiMiDzGNCkhpoSUYaBP+Fx+I4YscNIr2AshJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoyc3nHj;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E409B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E409B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yoyc3nHj
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b335eeb340so3618837b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889127; x=1797493927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BRUnvdj/UGPgfMu8oIAvMZD4MmXAi7iNw/9XphMKuE=;
        b=yoyc3nHj1MM3cFdZVclVq+RX9o779JCNd0zJRvpfV5G/rmemAe/MYx4lJtLz12ZYCQ
         nfVXcWziowvScmO8i1e9bi+MEt3ANVFPskZjKIypuDtyLHnkCujao4oWQHpC81XI9iGD
         aqQMGZtGqDCMdRN7B7wFq4GCXTzLoPISsBa8IE502IDFv9cQZWgBUexsS61BOhahpjMK
         PF/SPcvxn1Q1CaJB2fJC2WqzuzO3FMko/aFlpQ7yK+lZmesOJPuuiXlZWz/DrtxJXwUR
         1ZIQ9JrWFV2gA1Xd+8rRrJ+HDT33HaTAbFT6rKSvsQ9l7OT9+4E9joJMbn+zIvPKzhCh
         7pww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889127; x=1797493927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BRUnvdj/UGPgfMu8oIAvMZD4MmXAi7iNw/9XphMKuE=;
        b=U8tIacLry2YbcMljBvSQz51NEjkw8CBILxPycGlYWZwVW71PoT/AZG4fTht+btRyvc
         lzHrfvsaMtmKqJeXdh39VLMnaZbpfmUhyyShze5VbZnqeGxsd+CGIEiubtzHAialTNFc
         0c+OxsevD7pJbH58RhnF/ALKCiLlKwXc+Wxwfvu8UqiS9T1ferjvQrMYQ1OVImSRr/3I
         6mzXmmJ+q+ttEd7s0356b6B14TKTA4NwCUvFW/Lx9ox8Qqya8gUw9/IATiaGw1eZtc/L
         6G9GLdMOFrLr5RSy/5YIu7812s7fKh8mfMM28KAeRTXF7i2cbsRu/f3DR4AWGJQVGFt8
         /75g==
X-Forwarded-Encrypted: i=1; AL+hErHCkXcCFun7x/ZEe7wbkOI6H14zDdzcRT14y3JMZN5Q5T90ZwbOIYGVjcnSZHz7P42op/0kTCuWHfXMRWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hcJ9U3Sq/2xMBAq2JUgQsFqwNCzVjAHViIfJmyUW02ORvcAb5
	mnKaPkkMuwA0yOfh8oRsCcA9WJmXydQPI2tzbv3br2rvwuXpxwjlekHP5hro63J/f4E=
X-Gm-Gg: AZFdTZcOAkIgD5srEZeYX5+mLsp26mwamFswOKXiCVKJMyPEGxD5dRY+3Xomvl5/zB2
	xSfvUfIa+vVoDZYqqUb3HqlsNxgwDNGTS1YmHQrgi8cJ/glMOwRVNRD1IfO0MG5hxcakjKxmkpR
	qOhvA7mRK0d/RauY6uzTNRn0zQGEr7EKCoBpcioJfd+7pDlOFKl8lF4F3IMbRd70rcfh3Qn/lMb
	uMoKp4JyWxSIqgUssUrwNE5s1yGQ8gJtnXfY6hNaKzICvQzkZjZ3JDhqrAVL2JUpDG+1UsgNzxv
	nmSWF5ixu9D9T35T6aZOg4BzMwCx5WtT+XabqbnnU4jfGkTox1XYg4TFkawn87ytfTmhgbLizVW
	5xQI8CWkFsDIOmDJ/PAlz+0t9qg0RLfiO6KH2MA7rDhTbq5weBSSSZplksmwL7UsD7s1ovH0hOm
	5FqC/gzawAZ8LFzruC1hVNNSK7ZUnpiDgXEPzabYj3M9p/gH+YKR/8xtygQNe9dlvibY4GojIjr
	L4IdUAxaDsz0dUHzWn0ezi5frBMeF0kDUJq3rm+DMxQ9i3C0cYRJ5jm/7epWjMOzxyPMMqHhwEo
	GVHCjXJgID4cxgbKceaoLH0Du29pzKzW2++WARhT/JxqPXwuUaD0nw==
X-Received: by 2002:a05:690c:f8b:b0:8b4:e6b0:920b with SMTP id 00721157ae682-8b7358e4ff7mr23871117b3.6.1796889126954;
        Wed, 09 Dec 2026 23:52:06 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm21237717b3.6.2026.12.09.23.52.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 23:52:05 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net v4] tcp_metrics: use SipHash to fix remote infoleak of client addresses
Date: Thu, 10 Dec 2026 02:52:01 -0500
Message-ID: <20261210075201.78370-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The tcp_metrics bucket is derived from a fold of the peer address.
For IPv4 the fold is ipv4_addr_hash(), which returns the address
unchanged. For IPv6 it is ipv6_addr_hash(), which XORs the four
32-bit words of the address. net_hash_mix() is only XORed in after
that fold, so two addresses of either family with the same fold share
a bucket in every netns.

A remote attacker with an IPv6 /64 can thus compute, without knowing
net_hash_mix(), addresses that collide with a chosen IPv4 or IPv6 address:

  w3 = w2 ^ p0 ^ p1 ^ target    /* p0, p1: prefix, w2: free */

A bucket holds six entries and the seventh insert replaces the oldest.
tcp_init_metrics() seeds the initial RTO from the cached RTT, so the
attacker can tell whether an entry it planted was evicted.

This primitive can observe whether two folds share a bucket. Each answer
rules out values of net_hash_mix(), the only unknown, and since XOR and
multiply is not a PRF a few hundred answers recover it. The attacker can
then fill every bucket and observe evictions, each leaking 14 bits of
the client's address. Intersecting multiple observations from 3-5 hosts
recovers the full addresses.

Remote net_hash_mix() recovery followed by remote bucket eviction
observation was tested under different levels of legitimate traffic and
with the attacker machine and victim server being in different
continents:

 legit      attacker    evictions         false or
 conn/s     conn/s      detected          misclassified
 -----      ------      ---------         -------------
 1          944         214 / 214         0
 10         927         2146 / 2165       0
 100        864         22356 / 23576     0
 999        1239        167213 / 286754   0
 2974       1412        118665 / 809618   0

Note that while the attacker must send about 10 times as many
connections to capture all evictions, these cause negligible load on the
victim server. Observing connections made by a specific address does not
need net_hash_mix() recovery and costs about 1 conn/s.

Fix this by hashing the address with SipHash and a random key, as commit
2ee66e948717 ("inetpeer: randomize RB-tree node comparison using SipHash")
did for inet_peer. net_hash_mix() is fed into the SipHash input, as
inet_ehashfn() feeds it into its seed, so each netns gets its own bucket
map. hash_32() is kept to reduce the result to the table size.

Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v4:
    - update subject, shorten and reword changelog.
v3: https://lore.kernel.org/all/20261120211711.75786-1-juanagusnicco@gmail.com/
    - add testing numbers to changelog (Eric)
    - fix patch formatting issues (Eric)
    - feed net_hash_mix() into the SipHash input instead of XORing it
      in afterwards to protect from potential local attacks (Sashiko)
v2: https://lore.kernel.org/netdev/20261117041029.80543-1-juanagusnicco@gmail.com/
    - use siphash_1u32() for IPv4, a4.vif is always zero in tcp_metrics
      (Kuniyuki)
    - call tcpm_addr_hash() once after the address family branches
    - changelog: explain more clearly why net_hash_mix() and addresses
      are recoverable
v1: https://lore.kernel.org/netdev/20261112064624.15245-1-juanagusnicco@gmail.com/

Reproducer: github.com/agusnicco/tcp-side-channel

I was asked not to share reproducers in public. The one linked above is
the same that was already on v3. I have a version that can push to 10k
conn/s, is more effective, is invisible to HTTP level logs, and keeps
the 0% false positive rate (flagging evictions that never happened or
flagging evictions caused by itself as foreign). I can share that one on
request.

The patch was tested on a QEMU guest. Addresses built to share a
fold no longer share a bucket, in either netns. Entries are still
found when a peer reconnects and by "ip tcp_metrics show/delete".

The patch cherry-picks cleanly to all stable branches.

I discovered this bug during an LLM-based code review.

 net/ipv4/tcp_metrics.c | 49 ++++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index ae551546422f..fc976f61217d 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/tcp.h>
 #include <linux/hash.h>
+#include <linux/siphash.h>
 #include <linux/tcp_metrics.h>
 #include <linux/vmalloc.h>
 
@@ -95,6 +96,25 @@ static unsigned int		tcp_metrics_hash_log __read_mostly;
 static DEFINE_SPINLOCK(tcp_metrics_lock);
 static DEFINE_SEQLOCK(fastopen_seqlock);
 
+static siphash_aligned_key_t tcpm_hash_key __read_mostly;
+
+static u32 tcpm_addr_hash(const struct inetpeer_addr *a, const struct net *net)
+{
+	u32 mix = net_hash_mix(net);
+
+	net_get_random_once(&tcpm_hash_key, sizeof(tcpm_hash_key));
+
+	if (a->family == AF_INET)
+		return siphash_2u32((__force u32)a->a4.addr, mix,
+				    &tcpm_hash_key);
+
+	return siphash_3u64(((u64)(__force u32)a->a6.s6_addr32[1] << 32) |
+			    (__force u32)a->a6.s6_addr32[0],
+			    ((u64)(__force u32)a->a6.s6_addr32[3] << 32) |
+			    (__force u32)a->a6.s6_addr32[2],
+			    mix, &tcpm_hash_key);
+}
+
 static void tcpm_suck_dst(struct tcp_metrics_block *tm,
 			  const struct dst_entry *dst,
 			  bool fastopen_clear)
@@ -270,13 +290,11 @@ static struct tcp_metrics_block *__tcp_get_metrics_req(struct request_sock *req,
 	case AF_INET:
 		inetpeer_set_addr_v4(&saddr, inet_rsk(req)->ir_loc_addr);
 		inetpeer_set_addr_v4(&daddr, inet_rsk(req)->ir_rmt_addr);
-		hash = ipv4_addr_hash(inet_rsk(req)->ir_rmt_addr);
 		break;
 #if IS_ENABLED(CONFIG_IPV6)
 	case AF_INET6:
 		inetpeer_set_addr_v6(&saddr, &inet_rsk(req)->ir_v6_loc_addr);
 		inetpeer_set_addr_v6(&daddr, &inet_rsk(req)->ir_v6_rmt_addr);
-		hash = ipv6_addr_hash(&inet_rsk(req)->ir_v6_rmt_addr);
 		break;
 #endif
 	default:
@@ -284,7 +302,7 @@ static struct tcp_metrics_block *__tcp_get_metrics_req(struct request_sock *req,
 	}
 
 	net = sock_net(req_to_sk(req));
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	for (tm = rcu_dereference(tcp_metrics_hash[hash].chain); tm;
@@ -310,18 +328,15 @@ static struct tcp_metrics_block *tcp_get_metrics(struct sock *sk,
 	if (sk->sk_family == AF_INET) {
 		inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 		inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-		hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 	}
 #if IS_ENABLED(CONFIG_IPV6)
 	else if (sk->sk_family == AF_INET6) {
 		if (ipv6_addr_v4mapped(&sk->sk_v6_daddr)) {
 			inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 			inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-			hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 		} else {
 			inetpeer_set_addr_v6(&saddr, &sk->sk_v6_rcv_saddr);
 			inetpeer_set_addr_v6(&daddr, &sk->sk_v6_daddr);
-			hash = ipv6_addr_hash(&sk->sk_v6_daddr);
 		}
 	}
 #endif
@@ -329,7 +344,7 @@ static struct tcp_metrics_block *tcp_get_metrics(struct sock *sk,
 		return NULL;
 
 	net = sock_net(sk);
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	tm = __tcp_get_metrics(&saddr, &daddr, net, hash);
@@ -811,15 +826,13 @@ static int tcp_metrics_nl_dump(struct sk_buff *skb,
 }
 
 static int __parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			   unsigned int *hash, int optional, int v4, int v6)
+			   int optional, int v4, int v6)
 {
 	struct nlattr *a;
 
 	a = info->attrs[v4];
 	if (a) {
 		inetpeer_set_addr_v4(addr, nla_get_in_addr(a));
-		if (hash)
-			*hash = ipv4_addr_hash(inetpeer_get_addr_v4(addr));
 		return 0;
 	}
 	a = info->attrs[v6];
@@ -828,24 +841,22 @@ static int __parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
 
 		in6 = nla_get_in6_addr(a);
 		inetpeer_set_addr_v6(addr, &in6);
-		if (hash)
-			*hash = ipv6_addr_hash(inetpeer_get_addr_v6(addr));
 		return 0;
 	}
 	return optional ? 1 : -EAFNOSUPPORT;
 }
 
 static int parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			 unsigned int *hash, int optional)
+			 int optional)
 {
-	return __parse_nl_addr(info, addr, hash, optional,
+	return __parse_nl_addr(info, addr, optional,
 			       TCP_METRICS_ATTR_ADDR_IPV4,
 			       TCP_METRICS_ATTR_ADDR_IPV6);
 }
 
 static int parse_nl_saddr(struct genl_info *info, struct inetpeer_addr *addr)
 {
-	return __parse_nl_addr(info, addr, NULL, 0,
+	return __parse_nl_addr(info, addr, 0,
 			       TCP_METRICS_ATTR_SADDR_IPV4,
 			       TCP_METRICS_ATTR_SADDR_IPV6);
 }
@@ -861,7 +872,7 @@ static int tcp_metrics_nl_cmd_get(struct sk_buff *skb, struct genl_info *info)
 	int ret;
 	bool src = true;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 0);
+	ret = parse_nl_addr(info, &daddr, 0);
 	if (ret < 0)
 		return ret;
 
@@ -878,7 +889,7 @@ static int tcp_metrics_nl_cmd_get(struct sk_buff *skb, struct genl_info *info)
 	if (!reply)
 		goto nla_put_failure;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	ret = -ESRCH;
 	rcu_read_lock();
@@ -947,7 +958,7 @@ static int tcp_metrics_nl_cmd_del(struct sk_buff *skb, struct genl_info *info)
 	int ret;
 	bool src = true, found = false;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 1);
+	ret = parse_nl_addr(info, &daddr, 1);
 	if (ret < 0)
 		return ret;
 	if (ret > 0) {
@@ -958,7 +969,7 @@ static int tcp_metrics_nl_cmd_del(struct sk_buff *skb, struct genl_info *info)
 	if (ret < 0)
 		src = false;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	hb = tcp_metrics_hash + hash;
 	pp = &hb->chain;
-- 
2.53.0

