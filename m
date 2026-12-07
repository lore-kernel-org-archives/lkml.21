Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653038;
	b=nTTW9DHJBL76UK46QEq1x1deSsxQEfHalfJuvxoN8nCeTt27oQderbfW1utjkKRypFAt
	 OSwb4zmDd+mVNUpa0Dga3D7PsYqIG/3Czo7uhKXpRgfsHfyBQf2lYc3ykT8UzNSVHeYWk
	 /tlpDAfuvS0voE4kVDCI4GEZUIPMUdB1aMX5uSaySKF7OBsHAJmm8PxHXJ3SXO3EuW5Rg
	 yjPIUT5gR9P8kNtmgYhpOwsDQq1WHQqrg1CwxD+E7IoN6uqxONXOKZC55MglsWO8l+GTz
	 niEgdIeZYT+y/ReE/6COz2BoY6vQvYYckvs2bJiuvrSf/zhKmsHjTH30i2YDCfTYYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
	b=QO5lJSG+V57HSj4OiYjP57Ldp3SNAAaW4suagknE5dJn77gT04DMYtfI9MipXa9UK0tN
	 VKO/QPKOO5c9ukJfR4cuVNdnkBh1w/WJs8p2SfeQEYaG0GFPgK5GHHHNpe5/3QEAyyFwv
	 yTfHqjeO0Ai93LpJlzXvdiIJsMYYvQseTnxtGLUu0fqYRggVbXSlsiZNrIO4w8YdlpD3B
	 EKc4OgJuN2V+C3ivZvH98aDhn0Y3SgTBmIjsTGGcXDs4lM7EE4AwANSdEYC7HbBC9WOJV
	 4s59jKIZWuk+SIf5BDDnKHuTizH32/3GTsQy56w0KaqP8SugcYGpiXedhjdU5b/97iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=DZYvBHcK;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5541F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5541F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=DZYvBHcK
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1448806a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653037; x=1797257837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=DZYvBHcKx778rfFiHXQUaCpX35ZZeapb0m+aHD9zzW263PMoKNxXmIr+tSWsM87PkC
         qCsDF1LZCXYEMsU1SToEEc5HB1gS1BcZ5k1qfG/YrsGSsFdWqS6rcbDuqrNIH3r2hNMy
         W7EXPR3+sr0U4vBuD4UN2W4pizSUpnaK8MqGG3puSGFrAojpijHoby2T+KpIR2HDzLCj
         CkjVIL5eDdM718YgEmbEsF8JPk7D5Kdy+6h1DjohrvAxF+E/2c2oLEbJIIDL+34MtZol
         O0xYQtn/F54maunkboMBaZgfxPQo0y9TbX+KYhzRtftr9eBBAa0Obytfwz0VzStgb5wJ
         G6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653037; x=1797257837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=bLOhFs1aje19ExdbKsfdpPZO/kQZud243tmJv2ZYSmS5l8k3EWnRvFLraK+8jAlvpg
         1Ns6P9Nfmr/L9iTTMRMew0u8ThMi61nQ+tpQtcEQmVjWrrfeakBt7jrRghzyrjwE49L1
         HtcckCbdXJCafEWm+SUiOuUkxcTi1JLyMUOdsc/gzI5sMoS3nB38eKoGtlx96uiQY/Yu
         j3n+xZnRSm5n6SYA7gXeo1b0lHNrKV1XFzGjTqK2A6DRiBQBa416sdV4ICX4yrPr7CJV
         po91dsORY1vjxNkk6/Wncs6I434PZ/sush8LpEV6Qx+D7b8w1SrNFlslMHtIct5PZZSX
         4MyA==
X-Forwarded-Encrypted: i=1; AL+hErEADQgkKgC0XMVdm+C/2HMvtzl0x65ivuIgl6MH6m0rA7WgtuxAy02QcEOLN94wCAB/DGvdWJezWOoWDVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGuJLCSZe7yHnYhzxKdUNARN6l74OCzpumiV8eeCFQ759r0OET
	xvrWPwS8EjLHC2BqhXdu8LP72aKDbbLYql08UOA1vqyQqHMVfyDJqpJwSoh5DkYtmGI=
X-Gm-Gg: AZFdTZdb7vutY6kVwVD/9DvypEvoyeaoGTTf3R4lqIjBQJ+RpaIVrgesw0hxQM9hncZ
	j8TrcRklbY6Ia+wN9IuGWQCbCPHFvtNKcgO+gbtJoymSScacAI1iSka8gbGRKrxigZO4IjxbeDO
	3X8pIAqrMgIAlmES+qffFy9ZOuA6D/pFfy1YU+VT6w4V6XkWEit8Z3JRfGgnZ3AImHk+8ECcBuZ
	q7Y4QzuR8ML2NMbjs6xb9A+umt84LGTLvjNeE9Bfvr4XwlAt1Mvm6G7uJnJINdRHmioGAI+rvwJ
	sKVKZ2biB4reioOzxvLRUMY7HmOAVF16zywlutoS9XhAoVhLAxg3d7S0r5iB6j6YaBFvFJzg/4D
	pMdTPKQFCcSK+NGsaGX9F8NlROQIkPofvV2sb6Vl4UfjC8HzhLl854uQDAtn7qk71btL9hMLX8W
	0KcHZ4XMk+3CPbnjpPWUwoPzxsKvCW+gn8g8F/q49mkmM2XGtJjNqNJ2oReMzvevUh6F3xyuna1
	ij3mDjgcc12JiW6TvJ6a26Xd6cN5JTb7vMyIP/wpP9wydyyBrfl0Qy4eEhA/ibEeBxukC2zeY5O
	7RmP7fKLXwLjMd34to8fg8xdS/FWvQXM5EeY2UMVhNAt3gFZb6B0cbzOGO2p
X-Received: by 2002:a17:90b:5607:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b5e064cb69mr9849513a91.38.1796653036635;
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
Received: from rmustafin-laptop ([118.69.61.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22889307a91.6.2026.12.07.06.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
Date: Mon,  7 Dec 2026 21:17:07 +0700
Message-ID: <20261207141707.927138-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

__xfrm6_output() decides how to report a too big frame by looking at
its sk argument, but xfrm_local_error() reports to skb->sk and
dereferences it unchecked.  The two differ for a UDP tunnel: vxlan,
geneve and other udp_tunnel6_xmit_skb() users pass the tunnel socket as
sk, while a frame they forward has no skb->sk.  When such a frame takes
an IPv6 tunnel mode xfrm bundle and exceeds its MTU, xfrm_local_error()
oopses:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Commit 1620c88887b1 ("xfrm: Fix the usage of skb->sk") changed both the
IPV6_DONTFRAG test and the local error test from skb->sk to sk.  Test
skb_to_full_sk(skb) in both, as xfrm6_tunnel_check_size() does.

A frame without a socket then goes to ip6_fragment(), which sends an
ICMPv6 Packet Too Big, also when the tunnel socket sets IPV6_DONTFRAG,
where it was dropped silently.  For callers that pass a NULL sk, such as
ip6_tunnel, the error goes to skb->sk again, as before 1620c88887b1, and
a request or timewait socket that vrf passes as sk is no longer read as
a full socket.

Found by an AI code review agent. Reproduced on an unmodified kernel
under KASAN with a frame forwarded through vxlan over an IPv6 ESP
tunnel, and verified in virtme-ng; the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 7e1392a42ea2: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it.  Through ip6ip6 over
    the same ESP tunnel, a too big frame is dropped as before; ping now gets
    EMSGSIZE on its error queue instead of a Packet Too Big.
    
    Not touched here:
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..d38311645908 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

