Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701123;
	b=CbStA5H/rdRWRa20/OTlWSJXHvxaCBVTGpy6VyOw/XZUs0nkxcZJcIonVJ55oy8U1JsH
	 Y92TPNWbX+2bfcyCK75v2qOAblHvKp0qRTLFt/wI5YlWMSH6UJe1KMZijdkO2CqsSNfnn
	 xXzXH4am/x5tuAQznMxZIw19vyi4hXFswi3SsYJA4V8QBwdk2AUaGi5FATxOc/KNe3pMX
	 fFXAQBLnjAu7QgsNpUXxFeor+zBeJzQoC7y7yHR9C/hdrGGenYP5NLwbc6oD0Lr9zXC4p
	 3v5xreS//kb2qwwow9koEDRERPFjbB/DNFUrPGtNiZK9cP+i41gROigoVYQe7jbfrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
	b=GzQZ0MnFhJi4CcCVniabkTdypZDAzyFDcs1jpp28PW7mOMgfCGHG3SEuwMAehimKp44K
	 ahdYVVKnI4FwGiJZ+pm/kF06DezLcwhGCpVBGWyGlRY151AzMDeM/FZuTWsB98mc2A25r
	 n2uJwS6lTObcoiFdyC5XCPpAJBbxhC15pjPs++dumPgAkoxPFIXMrmMiVpIZDQ+rOQfPc
	 xrU9z/1UYb16mtJziMNTXUmini4WhOfq3TkNZpvySQBdQnCJMCUUKq0lTLK85n3SaQt/F
	 VPdLcT6qjAelUL2ITbzixrFjnR0FqCy1jkdQxK9eMBO9DHPhiMdiB8cSrayGaTghPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVQGwAGZ;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E80606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E80606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVQGwAGZ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5572d0ab22so102369766b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701121; x=1797305921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=dVQGwAGZN2GwnCYW5A9yPWdZcgQF8/XVIxE3ra2sk/IZw/V1gqtKDM/x2D1KH7A68Z
         /sGmaBaz1OwR1m7w61guOA9X14S0o+8mIJ1gs1xq2VorS+k7TXaIM47HfQeLgbYF5bag
         3xfT2cMPe1NWFI/zkch1f6ZBIM6pnEmTaY2E8HBnJ4Axb4sGv99bJrqSDZonXGg8N5F/
         ulEecl0gHeLotzHzLEowZGOm+IfooiZmSrdsEKFIoyDf721eoPWzH6T2EFifkWg4MbE+
         c4w69e1O1ACQT3wBC8WUkNFy04+QIyVQykyP0qONV17ErD4K7YmA7Rt5PkeUUd3NpOaj
         ofww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701121; x=1797305921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=qiuD+GSn/3o9AEHr/yoxL7wO+1JWVdIdq3ZD7yAO/4KfEcVgS5cZl0m6GtuSkn03IF
         hjfcQmhnju0PHrdVmxSUFGwkK2OcSC8nePrPvZD9iv6p0opuzmGLEsDOG9h66eBe0TDU
         m7lNaIGDjK+lrk7IZyrE2sSuq/mxx48DWtuWJJ6/x3pY9c66dSNdKnJ1JUPAe6zedK4U
         EDhUY9pZrWB+madmnFaoMzTX86p82AW1KP6v+5Dm+kgkcYCPWi8o3iEoBLMwJYBIeU+Z
         lBkRlq1ARINBxR7diwhClYW8JL9I+z0l10HDMzMRdkTdLMkSmzF8HgTjB537r0Qcc+lf
         K+kA==
X-Forwarded-Encrypted: i=1; AL+hErHNv8rSmfzcmFKYO0MlbqotKOc98NBPANT8dGz3jXR+hcZ5Hry8dakiTdYYLFyumFvSSt+UVnor3xZVqdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcpxgncnKorEkks7bjnGJHsc6HvKAqaS6q06XRr7KtQhF8bUAq
	M/OED1XVhhKyN1yTVLuGF1/H2FecdI+CFsY1BGaKAdrLhMfVDyrq8UNH
X-Gm-Gg: AZFdTZe0rYuFP9vk3+N/L4YoXQp9lW8BJc7a+TUvII45LzxLD/yvYUMgLSpZ3WNxMar
	4O/9+NGpbwDNH2gTxSsfn53JUZZlp+UzKgkgfpQoP7vnTXkin1xnbnzpOTotQ8Ddbd0YRDBK2U6
	sUS2ACEVJMmAIE3EMaMagIJB+ox7dHdW9+nsO3/A2w45mZeBouObDZzTkBQVugQ/bsIk659EMQV
	IpSJEaW7QaFZPGMf2kfr2SS2veWNaGPV3d0UE70CDp+IH/zAcSJoPZK17/eIkkvZQ2rGUrRWGQK
	Aekz0qKD5hTd6AOhLy/fYJMrTCPjuu9xudJiO9+Ii5UBKbmlJXtzChNj/7Mlz1Bldz3dlI1vXNX
	CpEcWvLat3Rx13G7di9eMJiXF8muetXPYOesv+uh+Z1YJ5CGPbyrE3I0vqNzjh/hFlLY2LERbM8
	0a6JkNuX9Gqi0JW+v9Q5aVIR/AKx+EQ0gi5ZKDC/yik/erTBy6IEanZ9IP5iMM2EI0p8HY85Hzq
	k+T2U09xQwAsSvymIorKkkPVNTiAjBdeOTzaKwVEj+ku8olt8FoM3JRomjiKJaK7dr9Jci6hnJR
	xtUj0akXjQZyIlXaVKkd+KM80S8H+qHc9Xu7IOVCrsxV2ZDMquTZuoCvHFyDR4AeFzIhwI+K2A=
	=
X-Received: by 2002:a17:907:928a:b0:c51:51f7:c9e3 with SMTP id a640c23a62f3a-c526224f660mr846293066b.34.1796701121073;
        Mon, 07 Dec 2026 19:38:41 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:39 -0800 (PST)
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
Subject: [PATCH net-next v9 1/5] erspan: bound the VLAN tag read in erspan_build_header{,_v2}()
Date: Tue,  8 Dec 2026 06:38:20 +0300
Message-ID: <20261208033824.215908-2-littlesmilingcloud@gmail.com>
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

erspan_build_header() and erspan_build_header_v2() decide whether the
mirrored frame is VLAN tagged by reading the EtherType at offset 12
and, for ETH_P_8021Q, the TCI at offset 14, without checking that the
frame is that long. Shorter frames do reach them: the transmit paths
check the length with pskb_inet_may_pull_reason() on IPv4 and
pskb_inet_may_pull() on IPv6. These only make sure that the IPv4 or
IPv6 header announced by skb->protocol is there. A frame
that announces anything else gets through, whatever its length.

syzbot reported the EtherType read for a short frame redirected into
an erspan device by bpf. It does not take bpf: a 10 byte frame
redirected into erspan or ip6erspan by tc mirred from a tun device
gives "KMSAN: uninit-value in erspan_build_header".

The TCI read has the same problem two bytes further on. A 14 byte
frame that ends right after the 0x8100 EtherType gets two bytes from
past its end copied into the VLAN field of the ERSPAN header, and KMSAN
reports them when the packet is received on the other side.

Read both fields with skb_header_pointer(), so that a frame too short
to carry a tag is treated as untagged.

The TCI read was found by an AI code review agent, in a review of
another series that touches these functions. Both reads were confirmed
in a VM on an unmodified kernel built with KMSAN, with the two frames
above. With this patch and the next one, which bounds the remaining
read of this kind, the same frames give no report on erspan.

Fixes: 84e54fe0a5ea ("gre: introduce native tunnel support for ERSPAN")
Fixes: f551c91de262 ("net: erspan: introduce erspan v2 for ip_gre")
Reported-by: syzbot+9e27778c0edc62cb97d8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9e27778c0edc62cb97d8
Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 include/net/erspan.h | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/include/net/erspan.h b/include/net/erspan.h
index c6209e7b6c96..6bda757b6da2 100644
--- a/include/net/erspan.h
+++ b/include/net/erspan.h
@@ -174,13 +174,12 @@ static inline void erspan_build_header(struct sk_buff *skb,
 				u32 id, u32 index,
 				bool truncate, bool is_ipv4)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
 	enum erspan_encap_type enc_type;
 	struct erspan_base_hdr *ershdr;
 	struct qtag_prefix {
 		__be16 eth_type;
 		__be16 tci;
-	} *qp;
+	} *qp, _qp;
 	u16 vlan_tci = 0;
 	u8 tos;
 	__be32 *idx;
@@ -194,8 +193,8 @@ static inline void erspan_build_header(struct sk_buff *skb,
 	/* If mirrored packet has vlan tag, extract tci and
 	 * preserve vlan header in the mirrored frame.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
+	qp = skb_header_pointer(skb, 2 * ETH_ALEN, sizeof(_qp), &_qp);
+	if (qp && qp->eth_type == htons(ETH_P_8021Q)) {
 		vlan_tci = ntohs(qp->tci);
 		enc_type = ERSPAN_ENCAP_INFRAME;
 	}
@@ -268,13 +267,12 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 					  u32 id, u8 direction, u16 hwid,
 					  bool truncate, bool is_ipv4)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
 	struct erspan_base_hdr *ershdr;
 	struct erspan_md2 *md2;
 	struct qtag_prefix {
 		__be16 eth_type;
 		__be16 tci;
-	} *qp;
+	} *qp, _qp;
 	u16 vlan_tci = 0;
 	u8 gra = 0; /* 100 usec */
 	u8 bso = 0; /* Bad/Short/Oversized */
@@ -288,10 +286,9 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 	/* Unlike v1, v2 does not have En field,
 	 * so only extract vlan tci field.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
+	qp = skb_header_pointer(skb, 2 * ETH_ALEN, sizeof(_qp), &_qp);
+	if (qp && qp->eth_type == htons(ETH_P_8021Q))
 		vlan_tci = ntohs(qp->tci);
-	}
 
 	bso = erspan_detect_bso(skb);
 	skb_push(skb, sizeof(*ershdr) + ERSPAN_V2_MDSIZE);
-- 
2.47.3

