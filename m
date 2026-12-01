Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086788;
	b=C6ZbtgC4tPXrpygJUqK79ZJXr5pqJnvqfNRSk2UTF3JAxoBNaWRR9XboRoNAJFJfO7rr
	 skWQ+Kt3vjzXEGULYtxNkvseFCK8I+QOUa393j5iXRYwr0sKJ0UljlOU0tA3V7Ok/DYAu
	 dD+G/uXN/pNYQ2jaQI+D2AAG21Sv+2+YfH2JII36GpsN3s8AB9SYWjs6CGkbU+gb6Hmwe
	 3AAxfJFiG28nN3mOTXOU8mpvMn0c0+6XCztILvH7IJQXPcuj1ymm2jAtnnISVA7Zel4AJ
	 rFLOCu64RQ0pVrSj2r7c0fDNmEHqn7zGwbm5/Z89PYxP+tPabNt8c6KUZdKxeTu+Q2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3U2GgjnWlSvu3gZKRiFKoz99hBK38YPJbQ3bAZKGAk=;
	b=YFmFTZv+t8Trah1IHhDzyEDSyI7cYr+N4aHqVOT+L5hBzTfQcfhGcEM7Le+E1t0xZBcP
	 PFGf5D3CawKLbaRdPaRgk73eI0yUbi6elzxZDUa+lxtaXDLr41Q2iiDeuaBQpxcV30EIN
	 dMy0MH3xiK/EyOEUVfSkzs5OzQlBMLOvSyfFj5NubxhI28pvSG+mE4iQTxGIBI/7zzgx5
	 drmchJCLrL0bm85OmOFEE/Mn3sxK25rkJVLuwfszMC8XIGXQF7aIpY2qsEYx5eX2dX21l
	 34KrHRPEyu0PqGjRrdG40+JgDLlPLcmLoahgmfwBRNUKROktx/2wcWSWc27AF3+l2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sti2Ug/d";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFA0606A687
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFA0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sti2Ug/d
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6472163e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796086787; x=1796691587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3U2GgjnWlSvu3gZKRiFKoz99hBK38YPJbQ3bAZKGAk=;
        b=Sti2Ug/doeFj0hjYA19A+vJrmF9iIjRMVSqY7+NCquvHSpYB5Jzthu23rCKUUjdb4K
         meqHKL6kxG97ZnqfPMOINn1IGhaiaDgv5tdaWzK5yIXiGqkSTc6s8GUkmLaQcai/GmQb
         WKGIktuNDp2Fu35zK28StDbTFq7oFSdGhxu4kFEbxYorHGJKlHZIrfWUNXHiriqr+awP
         pMrJ/jTu+OaRY/r0LCzRZOFxQDHDYSpgw0iF49O8uQo6Qr87UPc/Zq4UmIE45YoTx+HL
         6vIhdPtXno3Rarcq7oIXufg6dGxAwBybXxGELtGE8S3BVo/cr8f0rdZZWF4wtbzpvVMt
         HrqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086787; x=1796691587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3U2GgjnWlSvu3gZKRiFKoz99hBK38YPJbQ3bAZKGAk=;
        b=WGkVXAjatNY9AIE79xGkx7rKuv7G+Dt7MEqRGPkkx+eMld1lVal5QPYel+1jdO6K/Y
         6VuFaByMLbsDhKeBeIfM1uwvFBJ3p8UU0VIoDNm3uoj1pLkmcx84EriK6rmpmlo72CLX
         hP83GKDDF9DkJgws9JnjHdFx8KQ9MIApxOtcZFgX1DpUpTCXGU5tooxFI3mCg//Im8Ta
         QRvxNjfsI6kFqg25wUflGYEmMzLlTGHc6kwoHK1+xYTOTZDDIhnwpJVvJL/v1LYMhhCj
         95AppAb9TILOMzAvwCbbEEY14Q3cFox1Bt2VksvZX1eNEQ9TqZ28P2FfBsOGM6c8xQ4I
         jKhg==
X-Forwarded-Encrypted: i=1; AL+hErEFD7KmIBE/hoyFG3vSjceA3ko71n8b9jdXFp64vt/PvyJi/IwPJKt4SEAcv2hHnlcSN8sn+jMFW1DXxaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vyMIkH+/8Y8qitrUue+528tqgDUFjX3TK08gcIDmKY18//SJO
	swrA0Sodctr8rVhdcchZG+uUnM3Eqg+Ka8ZklJFtHUL/TuVh1eJM5Oua
X-Gm-Gg: AZFdTZfn0+Yf4yR+/+DPqautD7NOsf0TWbsUp5cfe1KMPiOK+9aeNeAzRe5OnixKTBs
	0vdiX/mf6nwnkwng1mh0WUr/vAEHn+e9VrwDLBI64gFK0R2XOn7iyXd13VNkbxM9yhK+ssQxRW3
	8M9HUD7U80ga964kfusG2EdOgeIupnsDCMEO2NW+BLkNBgO9HPvKh0ZYzojO2bOZSZvSLH7W7Jg
	adml5/cg6i/jDr42R46L89kPlSFr7Zb9LRX1LH1yxmxFmZjAFcrTL0o7lX0ZZrA1BhZCphWbUk3
	t+tGLb0gJBiNSFSHEjVjFIlT4XRTshMDis4xeXOC1Mlra7XcgU7JDHSUqvXaOIgAhrLANoyMSfH
	UKHQWZOLBYND4jWI2CDkVK9CpN9wWGsoN0/z6a5J6D8+MisEO1kvrrGOb5XrjMJr11eTeCNCH4F
	pgjoPk/IOsPZaSlT+bvsvkg+xfFGRs9FjMVLp+A05ZSPoNfcreZRfcR5pMM631MJGp3J9NgvG/o
	ook0LbkydYB1D8c6wKbt4s6S8pn3UQ9uDACUpuVTaHeD0y8muJmnOH8HRfoJWrVwbukQXDu9y/q
	z89cca2m2Dr1gHVsEjpK7NhN6VURlV7Jp7Sf//p1yFhZzzMq9gvZtQL5w5M1gR+JFgygCBKWfWh
	gP5uUr5vnFINRKAw=
X-Received: by 2002:a05:6512:ba0:b0:5c1:4cad:c31a with SMTP id 2adb3069b0e04-5c1bc8f4219mr11311164e87.63.1796086786665;
        Mon, 30 Nov 2026 16:59:46 -0800 (PST)
Received: from dau-home-pc.megasoftware.org ([94.28.149.75])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd040a9bsm8895709e87.48.2026.11.30.16.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:59:46 -0800 (PST)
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
Subject: [PATCH net-next v7 2/5] erspan: take the COS from the mirrored frame, not from the tunnel family
Date: Tue,  1 Dec 2026 03:59:38 +0300
Message-ID: <20261201005941.1536429-3-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201005941.1536429-1-littlesmilingcloud@gmail.com>
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com>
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

erspan_build_header() and erspan_build_header_v2() take the TOS for
the COS field from ip_hdr(skb)->tos when the tunnel is IPv4 and from
the IPv6 traffic class when the tunnel is IPv6. But is_ipv4 describes
the tunnel, not the mirrored frame, so

 - an IPv4 frame mirrored to ip6erspan gets its COS from the IPv4
   version/IHL byte and the high TOS nibble: always 2, whatever the
   DSCP;
 - an IPv6 frame mirrored to erspan gets its COS from the low nibble
   of the traffic class: 4 instead of 5 for EF;
 - a frame that is neither gets its COS from whatever lies at the
   network header offset, which for a short frame is past its end.

Pick the IP version by the frame instead: by skb->protocol or, when
that is a VLAN type, by the version field at the network header. Read
the two bytes that hold the TOS or traffic class with
skb_header_pointer(). Return COS 0 if those bytes are unavailable or
the protocol is not recognized as IPv4 or IPv6 by this rule.

Keep the existing DSCP-to-COS mapping. This change bounds the reads
and removes the tunnel family from the interpretation of the inner
IP header; it does not introduce a new QoS policy based on VLAN PCP, MPLS
TC or skb->priority. The latter is a queueing priority, not necessarily
a three-bit class of service, and would need an explicit mapping.

For skb->protocol carrying a VLAN type, the version field is only a
heuristic, not validation of the encapsulated protocol. A non-IP
payload such as an MPLS label can begin with the same nibble as IPv4
or IPv6 and still produce a nonzero COS. Its COS can also differ from
the old tunnel-family-based result. Classifying arbitrary non-IP
VLAN payloads is outside this change; no COS 0 guarantee is made for
them. The two-byte read is bounded regardless of that classification.

The TOS is still read at the network header. That is where the stack,
tc mirred and packet sockets leave the IP header, also for frames that
do not start with an Ethernet header and its tags, such as a packet
mirrored from an L3 device or a frame behind a switch tag mirrored
from a DSA conduit. Where the network header is not on the IP header
the COS stays wrong, as do the other fields read there; one such case
is a tagged frame written by a packet socket under an IP sll_protocol,
whose network header is on the tag.

Drop the is_ipv4 argument, and with it the stale forward declaration
of erspan_build_header() in ip_gre.c, which would have had to follow.

The wrong COS and the read past the end were found by an AI code
review agent, in a review of another series that touches these
functions, and confirmed in a VM on an unmodified kernel:

 - EF (DSCP 46) frames mirrored with tc from a veth give COS 2 for
   IPv4 over ip6erspan v1 and v2, COS 4 for IPv6 over erspan v1 and
   v2, and COS 5 in the other four combinations. With the patch all
   eight give COS 5. So do the same frames with the EtherType at
   offset 12 overwritten by tc pedit as a switch tag would, sent
   through a VLAN device, and IP packets mirrored from a tun device:
   48 cases in all;
 - a 14 byte non-IP frame gives a KMSAN report when the packet is
   received on the other side; with the patch it does not.

Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 include/net/erspan.h | 53 ++++++++++++++++++++++++++++++++++++--------
 net/ipv4/ip_gre.c    | 13 ++++-------
 net/ipv6/ip6_gre.c   | 10 ++++-----
 3 files changed, 52 insertions(+), 24 deletions(-)

diff --git a/include/net/erspan.h b/include/net/erspan.h
index 6bda757b6da2..c272b3fb9bfd 100644
--- a/include/net/erspan.h
+++ b/include/net/erspan.h
@@ -58,9 +58,11 @@
  * GRE proto ERSPAN type I/II = 0x88BE, type III = 0x22EB
  */
 
+#include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <net/dsfield.h>
 #include <uapi/linux/erspan.h>
 
 #define ERSPAN_VERSION	0x1	/* ERSPAN type II */
@@ -170,9 +172,46 @@ static inline u8 tos_to_cos(u8 tos)
 	return cos;
 }
 
+/* TOS of the mirrored frame, for the COS field, read at the network
+ * header.  The IP version comes from skb->protocol or, for a VLAN type,
+ * from the version field there, and not from the tunnel family.  The
+ * bytes are read with skb_header_pointer(), so a frame that does not
+ * have them gets 0.
+ */
+static inline u8 erspan_frame_tos(const struct sk_buff *skb)
+{
+	/* Align the two-byte buffer as struct iphdr, since
+	 * skb_header_pointer() may return its address as iph.
+	 */
+	__be16 _prefix __aligned(__alignof__(struct iphdr));
+	int offset = skb_network_offset(skb);
+	__be16 type = skb->protocol;
+	const struct iphdr *iph;
+
+	if (offset < 0)
+		return 0;
+
+	/* Version and DS field fit in the first 16 bits of either IP header. */
+	iph = skb_header_pointer(skb, offset, sizeof(_prefix), &_prefix);
+	if (!iph)
+		return 0;
+
+	if (eth_type_vlan(type)) {
+		if (iph->version == 4)
+			type = htons(ETH_P_IP);
+		else if (iph->version == 6)
+			type = htons(ETH_P_IPV6);
+	}
+
+	if (type == htons(ETH_P_IP))
+		return iph->tos;
+	if (type == htons(ETH_P_IPV6))
+		return ipv6_get_dsfield((const struct ipv6hdr *)iph);
+	return 0;
+}
+
 static inline void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4)
+				u32 id, u32 index, bool truncate)
 {
 	enum erspan_encap_type enc_type;
 	struct erspan_base_hdr *ershdr;
@@ -184,9 +223,7 @@ static inline void erspan_build_header(struct sk_buff *skb,
 	u8 tos;
 	__be32 *idx;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
+	tos = erspan_frame_tos(skb);
 
 	enc_type = ERSPAN_ENCAP_NOVLAN;
 
@@ -265,7 +302,7 @@ static inline u8 erspan_detect_bso(struct sk_buff *skb)
 
 static inline void erspan_build_header_v2(struct sk_buff *skb,
 					  u32 id, u8 direction, u16 hwid,
-					  bool truncate, bool is_ipv4)
+					  bool truncate)
 {
 	struct erspan_base_hdr *ershdr;
 	struct erspan_md2 *md2;
@@ -279,9 +316,7 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 	u8 sgt = 0;
 	u8 tos;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
+	tos = erspan_frame_tos(skb);
 
 	/* Unlike v1, v2 does not have En field,
 	 * so only extract vlan tci field.
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index b9754272b1c9..d31252090d87 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -111,9 +111,6 @@ static struct rtnl_link_ops ipgre_link_ops __read_mostly;
 static const struct header_ops ipgre_header_ops;
 
 static int ipgre_tunnel_init(struct net_device *dev);
-static void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4);
 
 static unsigned int ipgre_net_id __read_mostly;
 static unsigned int gre_tap_net_id __read_mostly;
@@ -630,14 +627,14 @@ static void erspan_fb_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	if (version == 1) {
 		erspan_build_header(skb, ntohl(tunnel_id_to_key32(key->tun_id)),
-				    ntohl(md->u.index), truncate, true);
+				    ntohl(md->u.index), truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (version == 2) {
 		erspan_build_header_v2(skb,
 				       ntohl(tunnel_id_to_key32(key->tun_id)),
 				       md->u.md2.dir,
 				       get_hwid(&md->u.md2),
-				       truncate, true);
+				       truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		reason = SKB_DROP_REASON_UNHANDLED_PROTO;
@@ -790,13 +787,11 @@ static netdev_tx_t erspan_xmit(struct sk_buff *skb,
 		__clear_bit(IP_TUNNEL_SEQ_BIT, flags);
 	} else if (tunnel->erspan_ver == 1) {
 		erspan_build_header(skb, ntohl(tunnel->parms.o_key),
-				    tunnel->index,
-				    truncate, true);
+				    tunnel->index, truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (tunnel->erspan_ver == 2) {
 		erspan_build_header_v2(skb, ntohl(tunnel->parms.o_key),
-				       tunnel->dir, tunnel->hwid,
-				       truncate, true);
+				       tunnel->dir, tunnel->hwid, truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		reason = SKB_DROP_REASON_UNHANDLED_PROTO;
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 726636d7815b..d8e239a96841 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1019,15 +1019,14 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 		if (md->version == 1) {
 			erspan_build_header(skb,
 					    ntohl(tun_id),
-					    ntohl(md->u.index), truncate,
-					    false);
+					    ntohl(md->u.index), truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (md->version == 2) {
 			erspan_build_header_v2(skb,
 					       ntohl(tun_id),
 					       md->u.md2.dir,
 					       get_hwid(&md->u.md2),
-					       truncate, false);
+					       truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
@@ -1053,14 +1052,13 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 
 		if (t->parms.erspan_ver == 1) {
 			erspan_build_header(skb, ntohl(t->parms.o_key),
-					    t->parms.index,
-					    truncate, false);
+					    t->parms.index, truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (t->parms.erspan_ver == 2) {
 			erspan_build_header_v2(skb, ntohl(t->parms.o_key),
 					       t->parms.dir,
 					       t->parms.hwid,
-					       truncate, false);
+					       truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
-- 
2.47.3

