Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600092;
	b=aB3cPlE23F9KAJX8LmzsQs01TDFWVnShV9ZASHnm054+4UWIDyLxcpB2f6yw3YPTCUO7
	 e4Zztz6gGvqBOJbw9TX/lATPfpkpO7neZwHgC/3ITIG0la2HHRikVC39xS2qoFKWmczSb
	 bhHdfLnCzXDKhFDUGQSBBCueyx8IJ+6Yzobs8X0OPPlDtxw3334t/2TTvEAO/HRIPFxWu
	 0DWDtoDM7LK/y8oIWVLY8OK16p4uFds6tX7ol8xRaWCmiI4Tpe0+01hEWT1oNosfTzxiU
	 KewW5vePSYlKO7hNu+JqO/vHz9J1/jwju8dN0PtC4o1N7KYXamGHNloxBvli++M6tXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
	b=kiZn/n7dBYk5PCRku574DUw+WqOAjA/9FsoQB6SYAjjwJe7imYc6FpaHITh/v3yaKngt
	 AXjGwiUVV2hDAmQM/T4ELIRuWX7MtKbWvkRIymM0tFUzpUJ+lo+rap6VsFHypSqqa8X7Q
	 EKQK0bQO1nqY8Mn8ciLeYqRd1RkWW9S2bfnY9oX5A4DNbuJbn89wUvkIQIhhb++vKQHt5
	 TPlRLSDPnhTDZfNjx+VzJm1Fhr86k8qfwR9vzJAAxT1xvQSMPv+D1DQ/XLkGtD2rUkLtb
	 VaEomJ8srZnZToJcetTsNW8MdrblQTKweqQsTM+YqIS+6A3tRCqWd8o1vI5h4Uzy5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A89606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A89606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5678b92ac1so285026466b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600091; x=1798204891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=mN8SkoiXXiTzLrBmSPpKb1Xf0e4XkR3jmKRLoug8xxrTCqwsXVO7N1yl/A1DOx18gp
         DHS9F5VEXCQFE3zO44Kshx5YDKgLw5+nJ02lPpSvA7koXf9gCSxm54EgJWc28K2uJo7g
         h95nvDw8F7fL83ZEMTKRaRKrq06/orKibZVH5SlsaDoQO4WOwpDXDve5gVyhwyeoGVuz
         E12jnQv2oEv/HG2rxwRZiDsXbTfgdoCSZKC3M/W0cExSfeXVAzX+THYsajVuh/g8d/Jz
         dZmoTDOvlXsc+pRr2nY0iq5A2dT4FEihNUbUa+AJLZMptxd2wJdHeCBXVyDpONmvqR8+
         exDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600091; x=1798204891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=vtHzokvkRMxqA8eur2/ad3CgL2gKKdkwRuKPoybTjr4tki6AnSr+nYYYifYa+0N9L9
         WgZ+oKODSTnXHaDurIeAxM/sRLZsZUq4UyAHYuddczasM0rmTGfafCg+yQJ4BvtKFutI
         ZyukMSbI4i/s5P7DY411ePoVC2SasP8oWE3BFdg6t/XvlwfiBAZSo3UN0ihwbI3tK9qr
         cjpjXxYfU/Ez5Elo5sw3I7aEvbdplmwJbrPtXyERg4qvRjq+bkKa9a5jIcHK3bQf1Du/
         JxKonsThQYy9u+Oca5q1Alp/8fIP8jmMyAL7wPGFLGMcAp2xpfc46tXCvI33sTXRaCoW
         JqpQ==
X-Forwarded-Encrypted: i=1; AL+hErGCPcpNz58Y9VP/EAL+IN96bm9mUWboUuqyGL2vvRLvG3sqDMBGTIhqGlWSeueR/lgB8d8v6mWBZtFpR4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/b7OJDuL9r8Zuma6JKr5hwMVAILxGhJVrrWh8YZ5bGaGthZwg
	4dZQqxoeIyxNzPYEyIZJIOH2tO6SOaTZDVCOqnCILK773TYlit8pRXTSLFdLZKns9g==
X-Gm-Gg: AZFdTZdrf9lgPPOV+S2T70mRm8czs7OiLHwGo/JqEBMAxWHMhrq6Zqp5hNbU+Btdy7k
	9K6KQwcZbmLKELzyXueyS1gNaJsRxTgpwofzXwKljTb/VauKkPNkrFSM7kH8MTfCrCuXUveFY1s
	aeckwrCEysv5/7l60bzAbUNHO6dxzlc7XaMTHDSg8zUwgMsJpQLGeQWUFcgGmdme2GauUYhEaKH
	nZozleocOBh5vetEGUBH4ATWTRRprqswCbtbTfMcVmzsx1zjhqOgz5tGLbZWp14i6ufEdQjr2h8
	Sj1/5VYaLBBhBXFU8YHad8rBUrnrA6Sc5H58vRg0sSnIAsWHErpDQn/hEV0fzsl43z7+7Ef9m+h
	U4AI5gaO0H0Y+7D2qAJ9toW3Q5C/hH3bWW1wKC7qIf8qEvddtlYGYOPmOZLG0ipTzujflUY9pz4
	BltYYKMSOC/5P8fpYtesMgk/xNeEs7JlstuwiA4gvz53bYaWTT53QSoBFk/1v43vKs4LI0xS9Iz
	01BJ5OcN4FE7NoBr4rwp+BavF/67CPFq9VXAlbnUlkYsW0JUwn6+Dwvzyns3MPAi+9CfhUsE1eU
	5moDbANDQ5+XMdSe6EX0I+NWBYcUhg6s5ObGD9KLBxVMpuwQwiXz2XeLECjRaX9w7+ug6mDgqnQ
	1+3RuyGqlrjkg3th3cIaMr1BcSh1z3RsrO0mAQoErg2cuAs1skKacEU/uoPsVM5LMtMRpJpWoV6
	Nt8OxoaSWl7/VdbBMSr7vPTecZnyxO73xicCFqO+MlONuHM0PLIaACvo0dDHWj6mC/tOJ1sPLAq
	KBZY6DE0DtaU5BFIc4C88u1WeMod2pe4Hm/ZjNCGn+FoNjzUwqnTy14HmoOSQLfNAXIa6/ABKKT
	w3M17Fw0RhW03r7l0sXU2m9Ua+8S747BMbmLQ7tpGR30582J9LCHEdmaLD3z1TA=
X-Received: by 2002:a05:6938:e051:10b0:c56:bff3:774b with SMTP id a640c23a62f3a-c56bff37cc7mr122996266b.28.1797600090653;
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] net: gso: give every fraglist segment the TTL of the forwarded packet
Date: Fri, 18 Dec 2026 14:21:24 +0100
Message-ID: <8ec915f93f8e41423054391dd002a300b983e933.1797599766.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797599766.git.julius@bairaktaris.de>
References: <cover.1797599766.git.julius@bairaktaris.de>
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

GRO with rx-gro-list chains the packets of a flow into one
SKB_GSO_FRAGLIST packet whose members keep their own headers. Forwarding
updates only the header of the head: ip_forward() and ipmr decrement its
TTL, ip6_forward() and ip6mr its hop limit, and the DSCP target or a
qdisc that marks CE change only its TOS or traffic class.
skb_segment_list() copies just the MAC header from the head to the other
segments, and the TCP and UDP handlers copy only addresses and ports, so
every segment but the first leaves with the TTL, hop limit and TOS it
arrived with. An IPQ8074 router that routes a UDP stream with rx-gro-list
on its LAN port sends part of the datagrams on with the TTL the sender
set.

GRO chains only packets whose TTL, TOS and DF, or hop limit, traffic
class and flow label, are equal (inet_gro_flush(), ipv6_gro_flush(),
ipv6_gro_receive()), so copying them from the head gives every segment
what forwarding set. Do it in inet_gso_segment() and ipv6_gso_segment(),
which already rewrite the network header of every segment: this covers
TCP and UDP, and inet_gso_segment() recomputes the IPv4 header checksum
afterwards.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Reported-by: Eric Dumazet <edumazet@kernel.org>
Closes: https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/ipv4/af_inet.c     | 18 +++++++++++++++++-
 net/ipv6/ip6_offload.c | 18 +++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..d8920b2831424 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1364,8 +1364,9 @@ void inet_sk_state_store(struct sock *sk, int newstate)
 struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 				 netdev_features_t features)
 {
-	bool udpfrag = false, fixedid = false, gso_partial, encap;
+	bool udpfrag = false, fixedid = false, gso_partial, encap, fraglist;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct iphdr *iph0 = NULL;
 	const struct net_offload *ops;
 	unsigned int offset = 0;
 	struct iphdr *iph;
@@ -1409,6 +1410,8 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	if (!skb->encapsulation || encap)
 		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		segs = ops->callbacks.gso_segment(skb, features);
@@ -1424,6 +1427,19 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	skb = segs;
 	do {
 		iph = (struct iphdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its TTL, TOS and DF, which GRO required to be equal.
+		 */
+		if (fraglist) {
+			if (iph0) {
+				iph->tos = iph0->tos;
+				iph->ttl = iph0->ttl;
+				iph->frag_off = iph0->frag_off;
+			} else {
+				iph0 = iph;
+			}
+		}
 		if (udpfrag) {
 			iph->frag_off = htons(offset >> 3);
 			if (skb->next)
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 01642900c0fa3..74767f15e201a 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -108,7 +108,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	unsigned int payload_len;
 	u8 *prevhdr;
 	int offset = 0;
-	bool encap, udpfrag;
+	const struct ipv6hdr *ipv6h0 = NULL;
+	bool encap, udpfrag, fraglist;
 	int nhoff;
 	bool gso_partial;
 
@@ -139,6 +140,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 		udpfrag = proto == IPPROTO_UDP && !skb->encapsulation &&
 			  (skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet6_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		if (!skb_reset_transport_header_careful(skb))
@@ -156,6 +159,19 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 
 	for (skb = segs; skb; skb = skb->next) {
 		ipv6h = (struct ipv6hdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its hop limit, traffic class and flow label, which GRO
+		 * required to be equal.
+		 */
+		if (fraglist) {
+			if (ipv6h0) {
+				*(__be32 *)ipv6h = *(const __be32 *)ipv6h0;
+				ipv6h->hop_limit = ipv6h0->hop_limit;
+			} else {
+				ipv6h0 = ipv6h;
+			}
+		}
 		if (gso_partial && skb_is_gso(skb))
 			payload_len = skb_shinfo(skb)->gso_size +
 				      SKB_GSO_CB(skb)->data_offset +
-- 
2.53.0

