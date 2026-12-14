Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243072;
	b=c2TkoUMBZvcmfTX0Uqfe3BUYO8LFOGY1VIaxpgs7WZAGazV0ga+frr7sNPnzV35vYiPh
	 65kdAyU42sr/auYk5nr8d0HLsX+AgzQHmvXgqmvcjKsH9MP4A4f1RBwHxFGUjW0XvupMo
	 xyE93PePH9V+JT7/6zns6mMN5JkMsgzWVUBUPo8WxeAQlDOEVta6joUIG1zfQff2RkWBJ
	 rsP/q2ceMqtgqQy+zWW1rDZNlCvlK9fnLzLsjvCuv4A1Bj19HlZkIFb/w3ghl/tA2tBJv
	 Nf/JUrfL6yznRAwxRYWEeFucHPBavMIajlVky3y8m7hCEBY875ILeo4rUtVZVb4aG7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243072;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vsf91hiKBu9ultalGQRv1M8Pot2HLM3+RgjBjmfKyCg=;
	b=BT3VL3VWjEqB+IVSgja9/h9Tyue4E2QPxic/+zMdBGoJ7h8FAoIaYSyyjsP/E5zhyUH3
	 MXapkDCNpfEDWZEqNFyKFtlWkz3w7hUfR1wv9OdxhZGLw+mckJKng4YuNHLMLAbBai7p9
	 Jm5xrBODSekS+TFwE0noMYENNkAWgXiDNyA7EV5muF9+QmFQ9D+yJjcjPY+bFfTjB21pg
	 3dLz3lDzNtPOEKYeGmJdPjZMnSGRFkvc8+D3reZlbNIl7kyRZZ/yRiPM3H/wTBIj6gHiG
	 Nsr1xm283iH4RAgy0drIUop9IDT12Jk5C4fYDYniwWvrPiW1fGUS3hcO/O+GRrYgBRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWf7xCh5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303E6606A31D;
	Mon, 14 Dec 2026 10:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWf7xCh5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797243072;
	b=bcbJnDydjWTUciPVERaW+AtD6vVCwFwtz2Sehcv92J66/M4PMWNwrUNDbjmACwsP5OCM
	 yEivkon33ng3SlHvHz5hsJH+1l2j1Xp9ahuq6Upff9TGUMwv5fqSz7qZKEpKofCzdqZs5
	 N7Qrry11DavUIcNIGq4aqcFtjU1y5kZBPayXBcQmyBPdJ6X0UpKz2iqlwA+v8jVD9NTCs
	 VkKFGliw8smrZezCKDmLtWJSNolzz+RRpr79Pe08JmPDURYAQ++LHaI78i638P19o+ysY
	 ui8KuyWKfMvn5tsVGJVPaXN/QuSp/TaUjArQKHz4vfZURMKrKKfL5glCNFSwWNaOQEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243072;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vsf91hiKBu9ultalGQRv1M8Pot2HLM3+RgjBjmfKyCg=;
	b=ODQMt7Iq2M8Ga+uXFvzOl3mEOJgyt79Gn3jNj/Vn5aIonfy7KDoJatU60x6q6TAYaEza
	 W8Kbb49V10gQ3fpClWMox3Y5qb5k6N5xf1Wd0nK16xccQk8Ia/0KndkPPzRMKOEpsdeI4
	 penua1K/o4Se7YJJbb9Mhbm68Egzgoz3s4/2h17hvdiLXnaeF4t8S+fnDYbop8y7sOkhh
	 IOW88MHbqYPSIZomrPMaVKICZlczl6WmQONZ+2bSI/2z6WRheLZAGIhOSiMu2jfQKk0n8
	 1a5+C4fdATxZ0MkY+tddaIIEpvAbVv6mOV5By3h1BJJbty8XvN6hrH6H4fDY9EPCM+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D91A1F00936;
	Mon, 14 Dec 2026 10:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243072;
	bh=Vsf91hiKBu9ultalGQRv1M8Pot2HLM3+RgjBjmfKyCg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BWf7xCh5StKoCEtDvU22kSkk69BuJmOzeCJ9eHVLgAc+qqk/WQsg7WjkH4M3FTF/p
	 LEy0DasL48Um6fK5fqeEYC7N2pfseRyXHj6MrOHbYVHU/+uMkywbb5SI10Ia5qobb4
	 6ncdbQx7MTTbV2AjL8tTFrjejC74Eo+uO0Y6wTdUGV1eZFVHRPgriyZ3bFyzOdf5T5
	 M7/uaMuxg7eHUhmpnAOGmKwUiXtrwEIIMhAp1vW8IGvtXzQZofPlTODwCe3q4dbJUO
	 9Lj/DUY1DOzNxnwT2qjZfZHy5AsZQ0MLhYTeHnQkOjpINa9MCMEH6g8nejb5otufqX
	 M4K+xVwiwH+zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B08A153AE7;
	Mon, 14 Dec 2026 10:11:10 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Mon, 14 Dec 2026 10:11:03 +0000
Subject: [PATCH net-next v4] ip_tunnel: handle a tunnel MTU below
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
Message-Id: <20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW7CMAwG4FdBOc8oTtq02WnvMe0QWgcCa4qSN
 IBQ353QXTgMxM2W/X/2lUUKjiL7XF1ZoOyiG31pqo8V63bGbwlcX3omuFAouAR3hDR5T7+lygo
 G52FIE/QWmrrVyliNupGs5I+BrDsv9jfzlMDTObGfv0mcNnvq0p2+7+5cTGO4LG9kXBJvXMwIC
 GSrTYW1RjT1194MFKM5XSisu3E9HZZ7WTyK+pUoilgL3gsphKna5pkoH0Tkr0RZxFbZVhH10nD
 +nzjP8w2CaCAligEAAA==
X-Change-ID: 20261203-ip-tunnel-ipv6-min-mtu-df-75896af91973
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Willem de Bruijn <willemb@google.com>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243070; l=6643;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Bcjof4+qc7v8hxMt4UYxPX9rG5CVBCSldQZkQVQXjAA=;
 b=lhH+3TD4k+yVu7hzxID3dkEtVMBlnPGZfRbPhjsQGG9Vxso1MsWRTqQgsO8LabUz9raCud7bK
 NX+4qH9K0HCC9GFLKmhkbv+HbZLEVtme92siBQU5lACDWF9ASnrjOQN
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
Changes in v4:
- Leave locked underlay PMTUs alone (Sashiko on v2). For a locked route
  MTU iptunnel_xmit() already clears DF, so before this patch IPv6
  payloads up to the device MTU went out with the outer packet
  fragmented; v3 turned that into a PTB of 1280 and a 1280 metric on the
  per-cpu route. Measured, locked 552, 1400-byte UDP over GRE: v3
  EMSGSIZE + PTB 1280, v4 delivered 3/3 with no PTB, as unpatched. The
  unlocked case still gets PTB 1280 as in v3.
- Ido, I dropped your Reviewed-by because of the code change.
- Link to v3: https://patch.msgid.link/20261210-ip-tunnel-ipv6-min-mtu-df-v3-1-86f86eed3a00@jamessawyer.co.uk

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
index c73a53df07dc..4f0aafac6a80 100644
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
+		    mtu < IPV6_MIN_MTU && !ip_mtu_locked(&rt->dst)) {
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


