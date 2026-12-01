Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086787;
	b=JkX94NDjfN1sAwMND9ZaMYrFS/j9rlZaKg4IGJzxWmR+J5eS/hUN6fUTLPqsQ3pBeG2+
	 rEqUJpCAG5cYpYK6Sy8bBDEQFBTD/ZsbFCBq3uKtAgdOKlQ9BKus8IIKr2ugv1jNJ1SLi
	 JUM1sO9s5bWhrxeRKlcoMYnwNpEYuaxwdk4IIVxJoEgpm5AhdewNVm4wmmPYYVrbCJwMu
	 Hg1YES5Pmx20IqRblsJ33oRqi/2p48RLJ9B5pzV2jD6DE39TvxlW3qPO66izCCPOFKBKh
	 qQe/Yg9AGVh5Tjc95p1wtusQUM457ejTwkjBk15Lbbpm3M3Flho0KmOx7/VAY+vn+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
	b=XAcjk91BXUrniN3ZwsCq97tdOLVoh/COsUoSTLuOYb7tAqRNU96SCYAMwvXH3jIjprqk
	 7WfrFVFekVynseN2JjIYa0+FC1xHGmCtPmrLGyWz2eZM9EG9HAoetX2Kmz66QGiuv5T2g
	 BuLMEtN/lVsBmQ6yPySUdZ6L5fzL1Nr12fX+y9UZuVfSvt/iMoIl1SlGiJyWRTat2zSGY
	 XQatZnlYJnWZnzw2TZWX70DrSM9DvFKalxGHJhKPPrzSwRiJEmKRpIaAohqVrsbT+7a88
	 dbNerYXH9WogCAzws/6wJWfpd3cLKSsg9grFzvIad9RV7s/N7STopvqk7rRMwWPRXPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu9zcm4P;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD3A606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu9zcm4P
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso599971e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796086785; x=1796691585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=eu9zcm4PrPwKrzr3y9Epl5SYl0k421wxly1HNhP8PYhxoBTz2kU8bWty4wDUK6FgGt
         IAD6HPcxr9+bT6w8LTAXSM7/h3FrfzfBEKJQfu1ON55qjL51rA1NzCSs99bivCyuoNpo
         tY8XCP9po88y4vDt4GovzOdxuEfD+iAmXcdYWHP2I4Na7hkN+W2kUPbLvW3h+P8K8JQ+
         KDaf/J/+rG5FQik5pbQJ6yOvJPIsrVVmTBqit8KLEYNfFWerhxdgg1fJ6j/u2t+CAblc
         DQZlnRjLcDBbaEaZub2ldV7BBcBFkVEQ8exN0t3AEKv2azvdOdhJ2s/1KvGxevETMCq9
         Rf8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086785; x=1796691585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tAaoCixZy5GRXccPe1zkKorN4wQ5BUMlw71Tsl4uIXk=;
        b=WsHf18uBA3PZmXQdLWa9OhYOBzDDrBkemdUIGxtWlYf+TKJoJY8hNrfqh84+jAnaZ1
         TUmwb+BHlhnFlf+C1qpmg3hRdVBsnaDq3unHlLcqDDg7rHYNXSax15NA9N5zsekpLVtk
         8kKSJz/pKJqwKH+MwnsBa5hzXvCiAK5uYN2nfjLd7Y6rSDHI2/8YF3dGLUkOXcJhQbBz
         RHK+34bz2wJZhw/r7d8Rw0CHmPACmNGT+5TXu2esqlZe3b0XVCebIpHZVY4iuABwg8nr
         M/xsqY41HAeZgCpLinn7Zg4vldn+2OII98fV3BaSQsaNwz027ZJnlvGLwGlxwFU/nOwV
         RsEA==
X-Forwarded-Encrypted: i=1; AL+hErFnmaD4QbcckVQHP1cPnCygWGhTy9kRagMCNqc5gs7ukH3NJ+o70JbtjeDmXo/wbrEUl7PXiTPX9kuCOh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VgYXCnxAKDfv6Bf2xWVx2Bg2uG6wxvnyt949FeSFdHQ53KeDn
	gP0JsDuPDW1PXyoAydhZ1g/B1CcfOgUyBS+8beJsWHtdAfJwZX2+mHr5
X-Gm-Gg: AZFdTZehmqBHzcob8mI6wJUShCJGllFg+fw65hI7yIz2ETyYyhH6xcojPoi2nVuxhpU
	zSfH+iM6Xi7zoTaA+B+3SmTJy1KOMejtDY0jqln8GBp4AptwZFRy7DY7Ks87uurZL0879uDiEUL
	cIutrDylLc+kI4jB3osrolyXw1BRcIyHoFXx485JvW4apouScWTIWg0gIYkZIOKVvjbuXsL5OOV
	L6hiYmiWi3aaRTOCLSWZ4qyvdCXLRdZUo90ssL7ZRJ2h7zS9itj6d1NLHOFitInva4Maux30Lz2
	tJxbSbyq6TfAYf4txt4O29WJXwzpZeEmtF5aiYS1WbpJ1rh6KXjSBjeH7QspIBap3HwG+ZtYtz/
	pG7kZMOOWp6IOJiVSxnf6IVqqyrnf4cqfREzLTY6Zts5ejXELa77ffEhAIXcA5KGb0p0jts9KH8
	a4Be9neDVxH8TPw0DmKcdNpDLIR+F3xJK7Knyns0SlQihT1UGiweKhjqhje7rm/AH/y5Vscb4Hw
	GlPu1LeUZm2F0rgnI82+F96ZLgdGYLVzqPtcsrAy3cuoSJwZxfszeZn69UTJPBbDIBVQ+zR/UMb
	i01asc7g3hyXytlBtofSQpJrmSlKMXt83ID2MGuUGyczrlSbbHexGYasR0/govmh3oX91ZqMC6B
	DLOt6So7dU0DNtuuZ3ijraYJ8QfeT4zKWD0UYig==
X-Received: by 2002:a05:6512:39d4:b0:5bf:b994:65ab with SMTP id 2adb3069b0e04-5c1bc844788mr10124629e87.40.1796086785173;
        Mon, 30 Nov 2026 16:59:45 -0800 (PST)
Received: from dau-home-pc.megasoftware.org ([94.28.149.75])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd040a9bsm8895709e87.48.2026.11.30.16.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:59:44 -0800 (PST)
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
Subject: [PATCH net-next v7 1/5] erspan: bound the VLAN tag read in erspan_build_header{,_v2}()
Date: Tue,  1 Dec 2026 03:59:37 +0300
Message-ID: <20261201005941.1536429-2-littlesmilingcloud@gmail.com>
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

