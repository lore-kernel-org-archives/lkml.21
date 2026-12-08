Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701131;
	b=r89OSUQAJP0FuPxGf9fmVMTTShVpMkkR36TIQ+DlcT32tEbMrgRp+iVMYtO3yGdJLT5W
	 rkISSE1wwPJ9cMiqxoExtTvSG4+vGrS6TxPqiK7XnddayNSuQ2mQB7HASfnQoVQqlNCtW
	 wokw6XD745nyps2UHQCSNplmkoC+u25YgdRjk+f+V18I9ks5kZZSb+e2OWcnzGQn7rF90
	 nGU+F/5IQcmmqK7yQ6+Q1vLfsgbjhWjlhwqJ469SiUzMbqWoq8IkIabOhh8xEwEVWT6pZ
	 yrRF7xY36iwCxlFPaotoz+ssljxcEypC9nXyXet9f5VkGFk9uKMmiGE5mFPQQk1z+Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fdphvjptKSrjD4RwKel+k7tParfnhZc1gMu6+nkgpbk=;
	b=e9iebnOITNlfrof0cLMtey0GUy5uav58LDlpM4hv0SBoO2W3WaYWcRyykZ7URnmIOnDC
	 PPevwV9MKNJ62qR7ymdndn6NTD5Pgnc2t2ZTl8EjzNv0xBZC4gYgUzhXLyc5J87P3VWxJ
	 w0o8hwOVO6l/XRsF37FZ0BEMkbdudfRvIi1E7SX2COYzYByJN+9+a/bpxIDOeeuF0PR7h
	 jPIHfOXJKsRz4ZkwLIZ2BJJvtlgWhhegtIWA6TixD+eicNG12drQFGx0HkWOoO5dXT7rw
	 TlQdjUREvluJFHgs9ICdigyS8B66hafQtkBPACATxhGSAmc5/P1GSBDVBmf0pRlMzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAjf1en4;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E9C606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E9C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAjf1en4
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55435ba668so68277866b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701129; x=1797305929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdphvjptKSrjD4RwKel+k7tParfnhZc1gMu6+nkgpbk=;
        b=ZAjf1en4cze7uiB6JD+7n0dTp4Z5WmzSOOfsxyj6Mvz/U9FcX1QFo69MoLJa2nKX3n
         uWjAJVMFOfUxzDlnNc0tbSjK0scVfcfgFVt0DxtsKrt03iUmaZdB1m8SayddEZk3fq8p
         jvTeolYtLp68R8q2DeqgM+NsBnrFGCRobO5orbDFxN03MD8f4xzIk1+Xy5hXLYMGOhsF
         OuR8D1O2eS5Wnb8oIj+U1gqsP2qsBaq9zHMMbPoieDyVRKaqajul/AnhRj/YfNNQeNtP
         dn9tTyZpFlkRBSlCRoAeyxsU7zscrtrD7YaZNCSmGcPUastacJ8sGu5Ht0BgEf/PVagF
         Qs0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701129; x=1797305929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdphvjptKSrjD4RwKel+k7tParfnhZc1gMu6+nkgpbk=;
        b=d2b7D4zE1btiyN/Ts6JgeeSdVGBmLUxHh7MlRW/djmLaTJ0FxKaw3FEuHZL4dKc5OA
         M2TK3YVw7fsh49ssRVE6pcg/ZICDm+3xQGckPWnRMxRVYVItCK00JoKgbahBu5mEUSXr
         TnmD3VOA2xAokDt69pgWyESCogwKhMgzHRw1W/lbeMUqhMxoc4krmGF5yzxCu+DyORzz
         KxqUCxrJMtsKAImY/qhgE81bThQwYqL3kNgr5JWTmOeq1gDfPEK4skcwPkdlUmX+lRq+
         ptSDG78ERK7ieNopHqkNFFw0ZLR/3CDxvAABFXgep8hxda8xWfaDmES8dd/F5J65+KnI
         98Ig==
X-Forwarded-Encrypted: i=1; AL+hErGG6Wt0bhWi7VQN0KpHtE3y7OaWWYUAy88sYRHjNnPIECK4I8o+AjzVXN7Mx2OvxUQW2JzoKtRsvbdrTyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lpmmy7LUbYV4/gHMW+niTD6CchGvEP9Xc3DuPa67Dv/Y0aTC5
	jpcrDYLItf6aKZoEpr69Hjb2KDDeS9yxoXMJspeT7s3QGJEGyFFCedBv
X-Gm-Gg: AZFdTZfNTqEDSvaR00E82Dbk2JNmsExX2tY7V6JRQVYIXf+3A4N4hD2v/4hf8Dk76vt
	tYlOd5IToKPgS8hQgrcRFh0lnirRU0rGIezUkKxMua8cZfA6R/DnUKvEFUCNewGJp5ms6RG36es
	EdUGe9GMMkdsh017TLhTPlX4fDMyacqeYsV6BKONsTg7SM4WeGNy+LobxVteAmO13z2QPhKWkhG
	flrq0YLGuo27QgWqmb7hWlCRcANRInGt/4vEqr6r7cad2RuSO2BUya4KZRJ8360z4x+0Nh5JHhL
	ndBzoe0X+E3gtPhjRh3uKuBEdy+XoFPJ1/9Zdei6sHpBhs+s7m+qrVLDgdjqhfy8vYJ5gBSZhTB
	fdBR81u4Hcd6IPi2LrpqQe7d2nMQmJAslAXV2JieP5PdprVGsYRZmOS95ctvXR9Z/iusbu2ohwN
	utfzOaFSAEe/M9bIcnsCRCqMM8L4LN+LbYp51D44W8z4PAng7h94VToTRIMCBwIqL06U/ajir7h
	OWqGl5RR/dXKT4jGjeUWGJtwH9hTORfupan7rzyPX5aPS7+n8TIM2z5au8bDf/8JI+Mm/2JbeKt
	jaR9FtlYGImOfNopdnpbD3CsNBzh1iI+e99xsWCYtcoMVXj9r0SSUEKczPYNJl3HJ56T1wy+2g=
	=
X-Received: by 2002:a17:907:1b1d:b0:c50:f08a:eed5 with SMTP id a640c23a62f3a-c5262545197mr804964566b.34.1796701129039;
        Mon, 07 Dec 2026 19:38:49 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:47 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 3/5] ip6_gre: classify the inner packet once on transmit
Date: Tue,  8 Dec 2026 06:38:22 +0300
Message-ID: <20261208033824.215908-4-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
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

ip6gre_tunnel_xmit() and ip6erspan_tunnel_xmit() work out what the
encapsulated packet carries in three places, each by its own rule:

 - the length check, pskb_inet_may_pull(), goes by skb->protocol and
   makes sure of an IPv4 or IPv6 header at the network header;
 - the dispatch in ip6gre_tunnel_xmit() uses skb_protocol(skb, true),
   which looks through VLAN tags from skb->data, at a depth taken from
   skb->mac_len;
 - ip6_tnl_xmit() calls skb_protocol(skb, true) again for the hop limit
   to inherit, after the GRE and ERSPAN headers have been pushed, so
   this walk starts inside those headers.

For a VLAN-tagged frame the three disagree:

 - the check sees a VLAN type and pulls nothing, while the dispatch
   finds IPv4 or IPv6 behind the tag and reads the inner header anyway.
   A tagged frame too short for that header has it read from past its
   end and is sent, while an untagged one is dropped (the syzbot report
   below);
 - the walk in ip6_tnl_xmit() lines up with the inner EtherType only on
   ip6gretap with a 4 byte GRE header and skb->mac_len 0 or 18. With a
   key, a checksum, a sequence number, another mac_len, or on
   ip6erspan, it reads MAC address or ERSPAN bytes instead: the hop
   limit is then not inherited, or, when those bytes read as ETH_P_IP
   or ETH_P_IPV6, taken from wherever the network header points,
   whatever the frame carries;
 - skb->mac_len is no guide here: on transmit it is whatever the device
   the skb was received on left, 14 forwarded, 18 from a VLAN device
   with reorder_hdr off, 24 from an NBMA gre device, 0 for a local one.

Classify the packet once, on entry, and pass the result down:

 - a non-VLAN skb->protocol is taken as it is, with the network header
   where the sender left it and the same length check as before;
 - a VLAN skb->protocol on ip6gretap and ip6erspan is resolved from the
   frame, starting with the EtherType at offset 12 from skb->data,
   where __vlan_get_protocol() starts once skb->mac_len is ETH_HLEN.
   When the tags lead to IPv4 or IPv6, that header is pulled and the
   network header is set on it, and a frame too short for it is dropped
   as an untagged one is. For other inner EtherTypes, the helper keeps
   skb->protocol and the network header offset and runs the existing
   length check;
 - ip6gre has no Ethernet header at skb->data, so no tags are looked
   for there and a VLAN skb->protocol is a protocol like any other.

Use payload_protocol for dispatch in ip6gre_tunnel_xmit() and pass it
to ip6_tnl_xmit() for hop limit inheritance. This removes the VLAN
walk after encapsulation. The ip6_tunnel devices pass skb->protocol
directly since they carry IPv4, IPv6 or MPLS.

At this point ip6erspan_tunnel_xmit() still uses skb->protocol for
the truncation checks, native transmit dispatch and the choice of ICMP
family on -EMSGSIZE. The minimum MTU in ip6_tnl_xmit() also still
depends on skb->protocol. The next patch switches those decisions to
payload_protocol.

What changes for traffic that was not broken before:

 - the hop limit of a tagged frame is inherited on every ip6gretap and
   ip6erspan device, not only on ip6gretap with a 4 byte GRE header and
   mac_len 0 or 18;
 - on ip6gretap, a VLAN-typed frame that arrives with its network
   header on a tag (after tc act_ife decode, a generic XDP redirect,
   or tc act_vlan push on an already tagged frame) gets its inherited
   traffic class from the inner IP header;
 - a VLAN-typed skb on ip6gre, such as an Ethernet frame forwarded to
   it by nft fwd, no longer has its traffic class taken through the tag;
   its GRE protocol stays the VLAN type, with an Ethernet or mangled IP
   header behind it, before and after.

The length check mismatch was reported by syzbot, the walk after the
push by the Sashiko review of v5, and the role of skb->mac_len by an AI
code review agent on an earlier version. All were confirmed in a VM on
an unmodified kernel:

 - with KMSAN, an 18 byte tagged ARP frame written by a packet socket
   to a keyed ip6gretap or an ip6erspan device, with bytes that read as
   ETH_P_IP where the second walk lands, goes out with a hop limit from
   past its end; with the patch it goes out with the route's hop limit
   and the reports are gone;
 - a 20 byte tagged IPv4 frame on a keyed ip6gretap is sent before the
   patch and dropped with it;
 - IPv4 packets with TTL 33 and hoplimit inherit were sent to ip6gretap
   with and without a key and to ip6erspan v1 and v2, in 35 ways: local
   stack, VLAN devices with reorder_hdr on and off, a bridge, tc mirred
   from ingress and egress, bpf and generic XDP redirect, nft fwd,
   packet sockets, act_vlan, act_pedit, act_ife, and a tun device.
   Before the patch the tagged frames that reach the device with a VLAN
   skb->protocol go out with hop limit 33 only on ip6gretap without a
   key and only with skb->mac_len 0, 64 otherwise; with the patch all
   go out with 33 on all four devices. Frames that reach with an IP
   skb->protocol are unchanged.

gre_gso.sh, l2_tos_ttl_inherit.sh, ip6_gre_headroom.sh, ip6_tunnel.sh
and the mirror_gre and ip6gre forwarding selftests give the same
results before and after.

Fixes: 3f8a8447fd0b ("ip6_gre: use actual protocol to select xmit")
Fixes: b09ab9c92e50 ("ip6_tunnel: allow to inherit from VLAN encapsulated IP")
Reported-by: syzbot+6023ea32e206eef7920a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6023ea32e206eef7920a
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 include/net/ip6_tunnel.h |  3 +-
 net/ipv6/ip6_gre.c       | 67 +++++++++++++++++++++++++++++++++-------
 net/ipv6/ip6_tunnel.c    |  9 +++---
 3 files changed, 62 insertions(+), 17 deletions(-)

diff --git a/include/net/ip6_tunnel.h b/include/net/ip6_tunnel.h
index d1f0a427e9c8..50caf745a61b 100644
--- a/include/net/ip6_tunnel.h
+++ b/include/net/ip6_tunnel.h
@@ -144,7 +144,8 @@ int ip6_tnl_rcv(struct ip6_tnl *tunnel, struct sk_buff *skb,
 int ip6_tnl_xmit_ctl(struct ip6_tnl *t, const struct in6_addr *laddr,
 		     const struct in6_addr *raddr);
 int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
-		 struct flowi6 *fl6, int encap_limit, __u32 *pmtu, __u8 proto);
+		 struct flowi6 *fl6, int encap_limit, __u32 *pmtu, __u8 proto,
+		 __be16 payload_protocol);
 __u16 ip6_tnl_parse_tlv_enc_lim(struct sk_buff *skb, __u8 *raw);
 __u32 ip6_tnl_get_cap(struct ip6_tnl *t, const struct in6_addr *laddr,
 			     const struct in6_addr *raddr);
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 51f4311bebfa..cc3aa76e37a3 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -730,7 +730,8 @@ static struct ip_tunnel_info *skb_tunnel_info_txcheck(struct sk_buff *skb)
 static netdev_tx_t __gre6_xmit(struct sk_buff *skb,
 			       struct net_device *dev, __u8 dsfield,
 			       struct flowi6 *fl6, int encap_limit,
-			       __u32 *pmtu, __be16 proto)
+			       __u32 *pmtu, __be16 proto,
+			       __be16 payload_protocol)
 {
 	struct ip6_tnl *tunnel = netdev_priv(dev);
 	IP_TUNNEL_DECLARE_FLAGS(flags);
@@ -797,7 +798,7 @@ static netdev_tx_t __gre6_xmit(struct sk_buff *skb,
 	}
 
 	return ip6_tnl_xmit(skb, dev, dsfield, fl6, encap_limit, pmtu,
-			    NEXTHDR_GRE);
+			    NEXTHDR_GRE, payload_protocol);
 }
 
 static inline int ip6gre_xmit_ipv4(struct sk_buff *skb, struct net_device *dev)
@@ -821,7 +822,7 @@ static inline int ip6gre_xmit_ipv4(struct sk_buff *skb, struct net_device *dev)
 		return -1;
 
 	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu,
-			  skb->protocol);
+			  skb->protocol, htons(ETH_P_IP));
 	if (err != 0) {
 		/* XXX: send ICMP error even if DF is not set. */
 		if (err == -EMSGSIZE)
@@ -860,7 +861,7 @@ static inline int ip6gre_xmit_ipv6(struct sk_buff *skb, struct net_device *dev)
 		return -1;
 
 	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit,
-			  &mtu, skb->protocol);
+			  &mtu, skb->protocol, htons(ETH_P_IPV6));
 	if (err != 0) {
 		if (err == -EMSGSIZE)
 			icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, mtu);
@@ -870,7 +871,8 @@ static inline int ip6gre_xmit_ipv6(struct sk_buff *skb, struct net_device *dev)
 	return 0;
 }
 
-static int ip6gre_xmit_other(struct sk_buff *skb, struct net_device *dev)
+static int ip6gre_xmit_other(struct sk_buff *skb, struct net_device *dev,
+			     __be16 payload_protocol)
 {
 	struct ip6_tnl *t = netdev_priv(dev);
 	int encap_limit = -1;
@@ -887,11 +889,54 @@ static int ip6gre_xmit_other(struct sk_buff *skb, struct net_device *dev)
 						t->parms.o_flags));
 	if (err)
 		return err;
-	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu, skb->protocol);
+	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu,
+			  skb->protocol, payload_protocol);
 
 	return err;
 }
 
+/* On success, an IPv4 or IPv6 payload_protocol means that the fixed
+ * IP header is linear at skb_network_header(skb).
+ *
+ * For a VLAN protocol on an Ethernet device, walk the tags from the
+ * frame's EtherType. The incoming mac_len can belong to another device;
+ * use ETH_HLEN to start the walk at the Ethernet header. If the tags
+ * lead to IPv4 or IPv6, pull that header and set the network header
+ * offset to it.
+ *
+ * Otherwise, keep skb->protocol and the existing network header offset
+ * and use the usual length check.
+ */
+static enum skb_drop_reason
+ip6gre_xmit_classify(struct sk_buff *skb, const struct net_device *dev,
+		     __be16 *payload_protocol)
+{
+	enum skb_drop_reason reason;
+	int depth, nhlen;
+	__be16 type;
+
+	*payload_protocol = skb->protocol;
+	if (dev->type != ARPHRD_ETHER || !eth_type_vlan(skb->protocol))
+		return pskb_inet_may_pull_reason(skb);
+
+	skb->mac_len = ETH_HLEN;
+	type = __vlan_get_protocol(skb, skb->protocol, &depth);
+	if (type == htons(ETH_P_IP))
+		nhlen = sizeof(struct iphdr);
+	else if (type == htons(ETH_P_IPV6))
+		nhlen = sizeof(struct ipv6hdr);
+	else
+		return pskb_inet_may_pull_reason(skb);
+
+	reason = pskb_may_pull_reason(skb, depth + nhlen);
+	if (reason)
+		return reason;
+
+	skb_set_network_header(skb, depth);
+	*payload_protocol = type;
+	return SKB_NOT_DROPPED_YET;
+}
+
 static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 	struct net_device *dev)
 {
@@ -900,7 +945,7 @@ static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 	__be16 payload_protocol;
 	int ret;
 
-	if (!pskb_inet_may_pull(skb))
+	if (ip6gre_xmit_classify(skb, dev, &payload_protocol))
 		goto tx_err;
 
 	if (!ip6_tnl_xmit_ctl(t, &t->parms.laddr, &t->parms.raddr))
@@ -909,7 +954,6 @@ static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 	if (t->parms.collect_md)
 		tun_info = skb_tunnel_info_txcheck(skb);
 
-	payload_protocol = skb_protocol(skb, true);
 	switch (payload_protocol) {
 	case htons(ETH_P_IP):
 		ret = ip6gre_xmit_ipv4(skb, dev);
@@ -918,7 +962,7 @@ static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 		ret = ip6gre_xmit_ipv6(skb, dev);
 		break;
 	default:
-		ret = ip6gre_xmit_other(skb, dev);
+		ret = ip6gre_xmit_other(skb, dev, payload_protocol);
 		break;
 	}
 
@@ -941,6 +985,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	struct ip_tunnel_info *tun_info = NULL;
 	struct ip6_tnl *t = netdev_priv(dev);
 	IP_TUNNEL_DECLARE_FLAGS(flags) = { };
+	__be16 payload_protocol;
 	bool truncate = false;
 	int encap_limit = -1;
 	__u8 dsfield = false;
@@ -950,7 +995,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	__u32 mtu;
 	int nhoff;
 
-	if (!pskb_inet_may_pull(skb))
+	if (ip6gre_xmit_classify(skb, dev, &payload_protocol))
 		goto tx_err;
 
 	if (!ip6_tnl_xmit_ctl(t, &t->parms.laddr, &t->parms.raddr))
@@ -1073,7 +1118,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 			 htonl(atomic_fetch_inc(&t->o_seqno)));
 
 	err = ip6_tnl_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu,
-			   NEXTHDR_GRE);
+			   NEXTHDR_GRE, payload_protocol);
 	if (err != 0) {
 		/* XXX: send ICMP error even if DF is not set. */
 		if (err == -EMSGSIZE) {
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f8..931911b5e8a8 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1107,6 +1107,8 @@ EXPORT_SYMBOL_GPL(ip6_tnl_xmit_ctl);
  *   @encap_limit: encapsulation limit
  *   @pmtu: Path MTU is stored if packet is too big
  *   @proto: next header value
+ *   @payload_protocol: protocol of the inner packet; ETH_P_IP or ETH_P_IPV6
+ *	only if that header is at the network header, in the linear area
  *
  * Description:
  *   Build new header and do some sanity checks on the packet before sending
@@ -1120,7 +1122,7 @@ EXPORT_SYMBOL_GPL(ip6_tnl_xmit_ctl);
 
 int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 		 struct flowi6 *fl6, int encap_limit, __u32 *pmtu,
-		 __u8 proto)
+		 __u8 proto, __be16 payload_protocol)
 {
 	struct ip6_tnl *t = netdev_priv(dev);
 	struct net *net = t->net;
@@ -1132,13 +1134,10 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 	unsigned int eth_hlen = t->dev->type == ARPHRD_ETHER ? ETH_HLEN : 0;
 	unsigned int psh_hlen = sizeof(struct ipv6hdr) + t->encap_hlen;
 	unsigned int max_headroom = psh_hlen;
-	__be16 payload_protocol;
 	bool use_cache = false;
 	u8 hop_limit;
 	int err = -1;
 
-	payload_protocol = skb_protocol(skb, true);
-
 	if (t->parms.collect_md) {
 		hop_limit = skb_tunnel_info(skb)->key.ttl;
 		goto route_lookup;
@@ -1424,7 +1423,7 @@ ipxip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev,
 	skb_set_inner_ipproto(skb, protocol);
 
 	err = ip6_tnl_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu,
-			   protocol);
+			   protocol, skb->protocol);
 	if (err != 0) {
 		/* XXX: send ICMP error even if DF is not set. */
 		if (err == -EMSGSIZE)
-- 
2.47.3

