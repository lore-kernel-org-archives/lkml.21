Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904155;
	b=0WrZ0NmQmJhle6CEHQp/dqxgONgeNP363IPHYXiYn+6lS7yIJJ0mNVY5OjzXY3vaa7zJ
	 RTvcODyV37fGdH9Z4BSIbivtHu5ka9rAnAmqCk9JNocVKhhnKKqMp43SbBYei5mSqOWoB
	 D0mXtg4DubWqziVL3fZ3ncB6AbaY6Yp34PHkldes2KSXe8lhaTr5Wvnr6wSRCNhJlZMJL
	 H8UY7Q5P1KNnKrdwo3HQ+tT1/Xs7K7P3W+LCKFhmmYquy6rPsq20p6U4f6PQo5BQv6UFp
	 5LlAV1+qDClMvDbYy5Djh7OUTqU5b+gMS0Nw4SQcwj7pHtyJmpppZOrVUNx33cwvGYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904155;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HnBTZHq7QqDgY1CI8RBVDJAEN90J+yeHPf4teByWYk=;
	b=bm5oWl1gybkQbjtJl5XP7GXuzcKOz3vKTH9eoszGvi19pM9pytZOEfxT7eQkGpzWqqzu
	 4LElcYfE+CKga3p9bLZQx/tec8sw+5jy1LMUeiS4geZBOxXYvoa1fLV4MmFB0d1OJrU+e
	 Ymi9nf5BnovV+UUlNC8DWI2buo1vPrCwQ/ZxzB7a4RorlNISLh30xTGuuJ+B//fJceVmh
	 UO394D+4dSxGVfPJ1sT+FFg/ff8yBkAwxepXjR4NJCFXJjqXIMQCyzWyAH9h3nvf3Hd44
	 gqSZyqZJ5ZtXL5GhjoLeZ5QHV+ZLd+FMxB9JfDnf6fE507B5O4dK3g8SAJr5mi1U2Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkJNzidI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055FC606A33E;
	Thu, 10 Dec 2026 12:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkJNzidI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796904154;
	b=iSfkfzc7v+dVbm09QizUwdyjiFxJWcgZTCZf0VVUzJ2dHeKyOJfGnM/PgaQvFMjuOXcI
	 fo578MjR/nAbDyZIT3BdYcpgkXhPArvA8JuPz2hV8/F3L1H4A0l/GsT7aR0DAkFoq1Ijk
	 bfwSlY4JaDZ7dLkVyguFmXq/Z4Piobv+HLR2DQyNoHVswGElZLzJxJL4H9WKmWYZ+lE2B
	 8yPKA1sKNw5jTbz5Y6dHSI1wnCi8dMtk4hY/B3Hv34AfvRyNgSkBmFhJzOoldTukUxCsq
	 ovFZIbTfCTSIb7L9N3vIbN9vROER1W37ldKAlDFz8O98CHMw0MQ7rY2iX4bMewkI0zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HnBTZHq7QqDgY1CI8RBVDJAEN90J+yeHPf4teByWYk=;
	b=dP81DPh8Cv4ug3/pcwzeJLlBQ0+WyNAOw2Qpqs0nS/GjD1sxtWBBhD+YaMMjijvRJfiG
	 w6zU+/YE3JnLJfJUE7+GuOVhbAv9YrgASmSqI8V/TqM61xMhVuye3dLuW2/MFq1fDoKw4
	 2v5mZoYKG04OQwt+y+ypeIMmj5m7W60lin3UnY9H/uaY8/s5ndzRSEHab0Y4DjVHw7b+K
	 IHdeVOYmCCnIY9+PxwFV98BkF7aLuaGPSODCVQ95THPuJi8bAEixiqmQYU54ieRXBD1kK
	 Cu2y+72WuHGwx6JKL6tdljCsEgb1FlAVide6zQXano97nf7IXsQEOixTWfDWMNHNv+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33A051F00936;
	Thu, 10 Dec 2026 12:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904154;
	bh=3HnBTZHq7QqDgY1CI8RBVDJAEN90J+yeHPf4teByWYk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UkJNzidIVghfg3P55qVi2+JwA2e6HUHp+FSMGdPJomzOw/bnncz+gnoXQqMuySEW4
	 NASiivUFfWPHsWSHjLeiMWyymtTfkrv3KWB+XJYlk93UfFDHK1bJANz7c5SD24u9aT
	 DgbR+52Eydqz+x7b5lKl2LDmgezxmDFkCjCVfZx2UrFm4nLmiefoiUEfCwP/+y/KeM
	 yb8eSRS+m0MWujip8t3O+4O2el2GcHYJB9DWB8LAl1WxYsKUdHfYLjO659Q4orWRqK
	 kTpGwzdgs8alZUd9Iee7qJU1gXw7HV8YuYVnamRya9jpmaj8jlN95dnhPdl2xU6ixq
	 kdT4qT1a7Ps0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAB6951FC6;
	Thu, 10 Dec 2026 12:02:33 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 10 Dec 2026 12:02:31 +0000
Subject: [PATCH net-next v3] ip_tunnel: handle a tunnel MTU below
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
Message-Id: <20261210-ip-tunnel-ipv6-min-mtu-df-v3-1-86f86eed3a00@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OzQ6CMBCEX8X07Bq6/NaT72E8FFi0KIW0pUIM7
 27FiwdjvM1kdr7ZB7NkFFm23zyYIa+s6nUw8XbDqovUZwJVB88wwoxjFIMawI1a0y0on0GnNHR
 uhLqBPC1EJhvBRR6z0B8MNWpa2UemyYGmybHTO7Fj2VLlXujX7UVZ15t5fcPztfHHoufAgZqkT
 HgqOJfpoZUdWSvvM5ld1e/G67rn8ZMofhExEFOMaowRZVLk34jLsjwBdBYVaTgBAAA=
X-Change-ID: 20261203-ip-tunnel-ipv6-min-mtu-df-75896af91973
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Willem de Bruijn <willemb@google.com>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796904153; l=5958;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=QD4rx2Ys4FZiIIkPKHsb9eZ5DJcHptRi1rYVnvBo6gs=;
 b=OZmyHv41gTl9VX090zczr8niExM4ZwPz4rRiHSycw6IbcJHgv/AXaVp2JJ8O9c4bzkf3EzxWV
 FTjsmmJDXc+BdLWbYXdIUwXBZTar46Y0M07ulfWl38/zLTKr5U569zU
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

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Changes in v3:
- Add the missing Signed-off-by (Ido Schimmel). No code change.
- The rt6 metric write noted in v2 will be removed in a follow-up
  once this is applied, as Ido suggested.
- Link to v2: https://patch.msgid.link/20261209-ip-tunnel-ipv6-min-mtu-df-v2-1-520d2322a487@jamessawyer.co.uk

ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit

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


