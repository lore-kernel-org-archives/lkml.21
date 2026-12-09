Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816226;
	b=U7X1D5aSek8J/9BN01OnMBQCMbDOAjDSg5Q4e+Yl+d4ZaM380oR2Q7uTSbgZRcUp5K8L
	 ccD0tJBodOn0iYvkr+GYMWxKEonGvmcl+6fLCBdNqduVPwkRYYdoPQZms50+9XEoljaHJ
	 EjKIDQ6RpGKLX0tMwIjU5J6v3E+tuHfs6/LQuqnKnC/YBPOKctrj/e28dV3ZblRBkbPrW
	 I+cKbkiQno9fR5RH+anh9d2uVNalF0TDaPGBnW/bJV10zzjbzgNcGfjEfDDlH6+Zp9B/u
	 +U9Srs7b9oSvcm69+vvvso6/+q8oEAadfdfzD8rAF0Y60godeESIADX+tkGS8eMKxUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816226;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0gSAx9qh96siOkk0ILaAYjoVjjuMLWUWGYzAA3qT9GI=;
	b=ItwM2EhqbKulJNoCPTfOKj98wVPhEbcbFhjxD9J+LAP/xHA6Z3Z4bufP0oRYfkRkdko2
	 Kin/IeNPmMBK3LThF+cHOWvkugLdx0T0+kWpBk0vd/Cqednn1ZCItWMQ6ZTPnJTvi8QOD
	 eKbPXbZHT8tJr+IV2/OiNnwA0Ol8MWqNZVpch71RwGHc1J51APA2+SDmBjOu2kGiIi1mC
	 1mjXDF0zbCMcUP2hGYORvO0qlvHztPOpA8Hh1ylEs19df84XGNU9LYMl94UvJ6RPYWA4g
	 uUfGXohc8VW23Mv52K6sX1iI94q93mVJ6X3r8Yod2alhHNNO/v5qsCaE1ehnA8+uPrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHt6T859;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28341606A31D;
	Wed,  9 Dec 2026 11:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHt6T859
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816226;
	b=AFwgA7dpzKMP0kF9zHn4vBZ04A+qN3fFq3E2o7URprQnaVYayIhMwwKhbdCZXMriFQ+m
	 aqFkLPWsix4jNy2GslFPtxeezjDPcKHJMK9q8Yv7mP6tjO3DQNG+Yl0Y6atL6Jq7X+kna
	 ie64i0vZ7QMQJuwG671GIxbV8hKLBE3DeciX9oX6Fpy7qiszNM/nXkIJA2l/XanZyUd66
	 pvMvYXhZqDGQg6PWOIwky4Y1md44SD7DOJvfUdDAHKgmIVLpLA3dmb2f1uR37OtAAvHs0
	 gSBsloD2b0dBA26RaPiZitL47v2LLN4cZGx1aayXE2ObGFn9p2wdxzlhp/uysisKSQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0gSAx9qh96siOkk0ILaAYjoVjjuMLWUWGYzAA3qT9GI=;
	b=JiLYPen4vEmFk274HkL93mVEowGwITiohLpq7zyV12Hbdz+4Od6/qEL5Ez7NvT8oxD+u
	 q/ljteBqbQw8Dhy6mdbGnBmITIpswxA+zu2YCcGI89gidbg9lgD+9aZl/P2e93Hl1prCs
	 jaW6Fq8vB5JHBg2pQjdIM5wV94/ZZY5tBWdF+er8l6KvGJbanl/IbCqxMPv3y6SGoZgZv
	 WYwPJGVoqyI1c8BHIqp5vyFYSbXzEKiHwWHB1mRstsjnqKG0pYpxDzDzaeTG12LZJUnyh
	 5qpxA9U45xElsaHv/Bpz2Ke9BZ2lZIMX8Mpa7Z9GEdk2Egj+Oyppg8vJbGEQQ+ikLgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6177E1F0092B;
	Wed,  9 Dec 2026 11:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816225;
	bh=0gSAx9qh96siOkk0ILaAYjoVjjuMLWUWGYzAA3qT9GI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bHt6T859KqaNVfymkU5Vn5h92Qq9TUR2McP0mWSb/YFF6c5gU+U3Otj9LnkWWneKS
	 xnC7DqeJ4LuNRTlvJy+1bOO9SIKUq5lWG2PxA8fn/jdS4PFM5MDAYgy2eUJ3glCI3+
	 Dq+hfNL/Qg6hixk4f3QCA/rQ1Oi10KvHRYxCKHqojbcGyTsJGtJ9dm4+Zjc2SImq8m
	 bhOoARVzcovhvIwaw2eWnqYLApKrW2NMXbT83s8YlDiDb1xHM/ATlUIZeBcMy6lhSk
	 T44tnKdXmr6qSdIbQ1Yy/W0xQMbz3xRDoK7mrGg4i5PcjcPZSQqi3OcNRvH/w72UaZ
	 lsaU+k9IGMuRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C644851893;
	Wed,  9 Dec 2026 11:37:04 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 11:37:02 +0000
Subject: [PATCH net-next v2] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/41OSw6CMBS8CnlrH6HlJ668h2FR4FWKUkhbEEK4u
 wUv4G4m893AklFk4RZsYGhWVg3aE34JoG6FfhKqxnPgEc8Yj2JUI7pJa3p7NGfYK429m7CRmKf
 XIhOyYEUeg8+PhqRazu4HaHKoaXFQ/hQ7VR3V7qg+vK2ybjDreWNmZ+KPxZkhQ5JJlbC0YEyk9
 070ZK34rGTCeginF5T7vn8Bb2nCx+YAAAA=
X-Change-ID: 20261203-ip-tunnel-ipv6-min-mtu-df-75896af91973
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Willem de Bruijn <willemb@google.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816224; l=5537;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=pD/xrP6Ah0DgD6uzcM78vW6a7T9dcHybVk0WRhFY72c=;
 b=Tm+JUIEqf7hwhrz80pkeul7tmcnV4roIxd2GlxXLReM8xrWWUZaI9hmRMRpROm0Q+zCJX33Wk
 9VjZT52hJ02D4myrLSNyIVb/tym1ez95sYzsyur9hktiBKGpW2AOqjB
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

When the path MTU to the tunnel peer leaves less than IPV6_MIN_MTU for
an IPv6 payload, tnl_update_pmtu() computes an MTU that IPv6 cannot use.
__ip6_rt_update_pmtu() ignores it, the rt6 metric update and the Packet
Too Big are both skipped because they require mtu >= IPV6_MIN_MTU, and
the outer DF stays set, so ip_fragment() drops the encapsulated packet.
IPv6 over GRE then silently blackholes every packet larger than the
remaining MTU and the sender gets no signal at all.

The underlay path MTU can be lowered to such a value by an ICMP
fragmentation-needed message for the tunnel's outer packet. With plain
GRE (24 bytes of overhead) any value from 552 to 1303 triggers it; values
below 552 are stored locked and iptunnel_xmit() already clears DF then.

sit handles this case in ipip6_tunnel_xmit() by raising the MTU to
IPV6_MIN_MTU and clearing DF. Do the same in tnl_update_pmtu() for IPv6
payloads, before the MTU is used, so the existing paths behave as in
sit: the inner route PMTU becomes 1280, a packet larger than that gets
a Packet Too Big (1280), and a packet of 1280 bytes or less is sent with
the outer packet fragmented. tnl_update_pmtu() now takes df by
reference.

Collect-md tunnels are left unchanged: there df is set only when the
tunnel key carries IP_TUNNEL_DONT_FRAGMENT_BIT, which is an explicit
request for DF that geneve also honours, so it is not overridden.

This issue was found and the fix written with AI assistance.

---
Notes for reviewers (not for the commit):
- Found and fixed with AI assistance. Measured by me in a lab; a
  reproducer is available privately on request.
- Tested on x86_64 net-next 984c1923938c (QEMU/KVM), IPv6 over GRE,
  underlay PMTU lowered to 1000 by an ICMP fragmentation-needed. Without
  the patch, UDP datagrams with 1232 bytes of payload (a 1280-byte IPv6
  packet) and 1400 bytes of payload are dropped with no ICMPv6 to the
  sender. With it, the 1280-byte packets are delivered and the larger
  ones get a Packet Too Big (1280). W=1 build of ip_tunnel.o is clean.
- Not changed by this patch: the rt6 metric update in tnl_update_pmtu()
  writes RTAX_MTU on the forwarding route's per-cpu copy, so it does
  not expire and "ip -6 route flush cache" does not remove it; only a
  fib6 change does. This already happens today for any tunnel MTU from
  1280 up (an underlay PMTU of 1330 leaves 1306 on that CPU in both the
  patched and unpatched kernel). With this patch a value of 1280 can
  also be stored there.

Changes in v2:
- Target net-next and drop the Fixes: tag; it is not a regression
  (Ido Schimmel).
- Drop the code comment (Ido Schimmel).
- Raise the MTU to IPV6_MIN_MTU as well as clearing DF, before the MTU is
  used, so the inner route PMTU, the rt6 metric update and the Packet Too
  Big run as they do in sit: packets larger than 1280 get PTB(1280) and
  only packets of 1280 bytes or less are fragmented. v1 cleared DF only,
  which left the MTU below 1280 so none of those paths ran and inner
  packets from 1281 bytes up were fragmented silently (Sashiko).
- Leave collect_md tunnels unchanged, so an explicit
  IP_TUNNEL_DONT_FRAGMENT_BIT keeps DF, as geneve does (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261203-ip-tunnel-ipv6-min-mtu-df-v1-1-ef4b415911a5@jamessawyer.co.uk
---
 net/ipv4/ip_tunnel.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
index c73a53df07dc..e247bcd15254 100644
--- a/net/ipv4/ip_tunnel.c
+++ b/net/ipv4/ip_tunnel.c
@@ -525,7 +525,7 @@ int ip_tunnel_encap_setup(struct ip_tunnel *t,
 EXPORT_SYMBOL_GPL(ip_tunnel_encap_setup);
 
 static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
-			    struct rtable *rt, __be16 df,
+			    struct rtable *rt, __be16 *df,
 			    const struct iphdr *inner_iph,
 			    int tunnel_hlen, __be32 dst, bool md)
 {
@@ -537,9 +537,14 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
 	pkt_size = skb->len - tunnel_hlen;
 	pkt_size -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
 
-	if (df) {
+	if (*df) {
 		mtu = dst_mtu(&rt->dst) - (sizeof(struct iphdr) + tunnel_hlen);
 		mtu -= dev->type == ARPHRD_ETHER ? dev->hard_header_len : 0;
+		if (!md && skb->protocol == htons(ETH_P_IPV6) &&
+		    mtu < IPV6_MIN_MTU) {
+			mtu = IPV6_MIN_MTU;
+			*df = 0;
+		}
 	} else {
 		mtu = skb_valid_dst(skb) ? dst_mtu(skb_dst(skb)) : dev->mtu;
 	}
@@ -650,7 +655,7 @@ void ip_md_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 
 	if (test_bit(IP_TUNNEL_DONT_FRAGMENT_BIT, key->tun_flags))
 		df = htons(IP_DF);
-	if (tnl_update_pmtu(dev, skb, rt, df, inner_iph, tunnel_hlen,
+	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, tunnel_hlen,
 			    key->u.ipv4.dst, true)) {
 		ip_rt_put(rt);
 		reason = SKB_DROP_REASON_PKT_TOO_BIG;
@@ -838,7 +843,7 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 	if (payload_protocol == htons(ETH_P_IP) && !tunnel->ignore_df)
 		df |= (inner_iph->frag_off & htons(IP_DF));
 
-	if (tnl_update_pmtu(dev, skb, rt, df, inner_iph, 0, 0, false)) {
+	if (tnl_update_pmtu(dev, skb, rt, &df, inner_iph, 0, 0, false)) {
 		ip_rt_put(rt);
 		reason = SKB_DROP_REASON_PKT_TOO_BIG;
 		goto tx_error;

---
base-commit: 984c1923938c745ae5f286c48af047a589ffcaa1
change-id: 20261203-ip-tunnel-ipv6-min-mtu-df-75896af91973

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


