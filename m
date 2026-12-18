Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=xZZpLVxJ5E36E6BNgwpAt9lWq8uJXel71F4KfkgRvI3EdK7bHarag7OYEXu+on1TvKA5
	 wXlsxhr3VVKfq06XkYZjRuDtP6ENgyWCF9ytUOVV/5XUZciARyYAsn2HOACIA6CTGCBzI
	 QLg/dIeJa4pLBQA+whFelggXl5Q6swyZ2QZb0S1CL8r4h5nBHJ6slpx+TwjV6uQ6fTvsU
	 AN3vA6P1PIRmuj7LZFkS+CDn9yKJYlC4g2Hx/DIHlW/5yF8lWo55l97Zf88AdlUhLJOEP
	 QpjYSBQMsR8sKH69UcUMRfszuOptNOMwhgTiT4PQ7ghZSY7YV8OjtUqcmMgJg9xBtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
	b=fHXu90Nynrng9GjttK5fFv9phOU9iLGFYzEXqgjZ8NoXIG76+yuztc1XGOTR/cG5Gsm+
	 BXxjkF3UGMQco4FAL8BOS6MzwNcYUIYEkikPsU7RI2oWgKSeiIXj+aY6p4NTl8D2MqZma
	 7eOIuuqRhahLzRgcF+4+5upqsK2MgcDj2RIXtwx6h9zF+M+JomlogSLp5GZ4I05fH5hX7
	 r0mC5kwtV3sEZsljKKYboOI98AymX0NJ0+BBb1RczloOlpsFOivg3ZraEsPhdGD9Kw6cn
	 DwW9bNS1SGDtkIvJu97k4DqBt9iW3TyWkoAW904SW7VUnIs0M9jyc9cVnoKwWLy7tFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49BB606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49BB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso729608a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589365; x=1798194165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=NIJjcBSgVPROLY0hymsY4wHNay0R+0uhP4fNkdirLJeiV/UcGOszkd1qG49pIIwTe7
         N/ZQSpQPCrPaeh8DGvgSN/RBVSomqZKb/NLeRQ4DRFJbjrfQzHooI7Kk0IPnmpsZ3/l7
         UmV5PD4/nJ333b8AmcMKkLTajLQenk/E3UCkQ2KjA8+/N9aMFcpqvNCP9aInwkF9b8Ll
         u3jRSJG4yBuHsU6JkCYT3jzw7dGf7xD7ooyYKhQP/HHrakonGzVPEN6bhYH8w5RIAEPt
         DyIilLpsQgHv0n12h8RaFwe+1fxXU+PvcQZXNLo+KAFjFJEUzErK3PozlXI/jMklRo7l
         u+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589365; x=1798194165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=KytQB7dicllwUx8l50umTd5MRRSUyvHNOfPn8o2mXXqIMOw8AWx1qVW9Fsz9nn+f4w
         vb8ne9K+DS5ccjghPuB6NQw+sxMPusCWYE1vECsK84KL/A5/gnx8SKX8AdPYimTpid3F
         wkMO679gASCRulkcYQjRfiyk7CQm3anJufbAwv/EgDxjseJgrQTS1Av+zFRB+tu2kA/Y
         ik3vc95ld3YdUsHl5+zRxOqvJOB1D5Vebyf9pUBZAxir/AUGVY4QzTtCuBWCLunY/Rof
         RimAR2XFCqvFn3TXLPmWAGK2/jbaOile/OTR9W44eAkX+E/Ptac/jPDwe9FvLR7gQ+du
         uaCA==
X-Forwarded-Encrypted: i=1; AL+hErHp6BLq16SkXzBC2lkNudWd7XSzx4+s0J5ASBj8aaziYdYtEwbbqTaAX1IXjCzphQ+kbQWrvp1ol3j6zpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZOBehbSGHxxQmnXWgaRFdYjWl2iNoF0dNBBbpXrMGYqXa1Q+t
	xq52bx/BI1/tGudu4GDJ10SvjY7ryAXqIog59tGqds0BKynqsWdGo+OIUvNlrB4mNQ==
X-Gm-Gg: AZFdTZcPCN4nF88NXI2G5ZyLHHjSXuCoFtfqDUM7PSv8zk33c1JxjIWnfTcXmWk4NWV
	cR4DGYRZOk6Sk1Pw4OBH3ipa3BHDFk3Ge9ftiv8S46Vo4BHwnEjvA+CWfUDUCGXva6DaPZmHiZB
	qx5e6osSJRZWJP169QeTtymzdiG7yckO/AJgr3p0tj38PD/CGKxhHYVt+W25FMKvl50pnbRjG71
	/O4Ex3W/wmY/oHGFCYHBLNa9tnP/fOAx7GqMnN/vJpTDByIx+Hx+IirRAkGfQg7q6qwm9ntB2UF
	TvITDYg1EVqqKk+d3DJsiw5ULnOsBnbbqDT3Y6Vf5h7yyvWltM/M8pcH7xyQRw4uXs1rzTb1uwm
	nqL7+7WccxSanYicrvtw7uwyV/VmPwJr9FAifoV9LQP14yEpwpvVyViFLxuZoHlc/H1A4Rgh0rt
	gHuoFmZ+driEf0lDyEgDwjYmwiQyKUmYRhfflxIgTdAzidUjnKYBaUEgv4V3TpJZH+P8yopU2zR
	SpL8WM3Vl5f/wC7rTCtSajcGLoFfJ+5Gmn8qAvQCQQQrwYfcH4ga/eC/LReKev9jiEiI7/jgq/w
	Dq5nX/8HbvfcRqdtSiPg0Xi7XkD/R5bZWmIV8EduMLJz2m0/e5YFgUHaqYmZJWsIZWvZ5Hz6HXm
	4CTB8M9hu0Q9Pw0UJ39XovVj4VQbp2os+aDPbgjJW0/jcLUSRS/Q4QIwJBWaGy8viF4p4N9Q3+P
	jADdUBY2v1VAVOYh0KkFHsFPaROKY2UPDHGNA9g9pwwgWUedsOYEP4IEUUzdoosjYBaWT+acK6b
	cBOhuQ7kqGcliRDaHx+uuX6JzjdMmdqgNmDf2b+gWBr9UBzGwT1nj69BAx8Nsh063tQMp/uA2jd
	xVWeWaBMRSE+fLVL5dLEWsxgstdrT1CiTxU=
X-Received: by 2002:a05:6402:13c7:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6cb352938fcmr2875544a12.10.1797589364949;
        Fri, 18 Dec 2026 02:22:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 1/3] xfrm: make the head private before the output path writes to it
Date: Fri, 18 Dec 2026 11:22:39 +0100
Message-ID: <20261218102241.3268842-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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

xfrm_output_one() writes into the head of the packet it transforms: the
BEET mode output writes the new IP header over the start of the old one,
the transport mode output moves the IP header towards the head to make
room for ESP, and ESP writes its header behind it. xfrm_output() also
ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
xfrm_skb_check_space() expands the head only when headroom or tailroom
is short, so a packet that arrives header-cloned is rewritten under its
clone.

An xfrm interface hands the packet it transmits to dst_output(), and a
packet socket on the interface has taken a clone of it in
dev_queue_xmit_nit() just before. A packet forwarded into the interface
keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
nothing unclones it on the way. With a BEET mode SA, a packet socket
without a ring then reads IPv4 and IPv6 headers that start with the
outer destination address and the ESP header.

Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
before every mode output, type output and offload encapsulation, for
every mode, family and transform of a bundle. Expand the head of the GSO
packet of the crypto offload path with xfrm_skb_check_space() before its
gso_type is changed, after the xfrm_output_gso() return, which segments
the packet and frees it; xfrm_output_one() then finds the room made and
does not expand the head a second time.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space() instead of skb_header_unclone(), so that a
  header-cloned packet short of room is expanded once, not twice
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..fc3825b5500a4 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 		- skb_headroom(skb);
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
-	if (nhead <= 0) {
-		if (ntail <= 0)
-			return 0;
+	if (nhead < 0)
 		nhead = 0;
-	} else if (ntail < 0)
+	if (ntail < 0)
 		ntail = 0;
+	/* The mode and type outputs write into the head: make it our own. */
+	if (!nhead && !ntail && !skb_header_cloned(skb))
+		return 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
 }
@@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/*
+			 * The GSO type is in the shared info. Make the room
+			 * of the first transform as well, so that
+			 * xfrm_output_one() need not expand the head again.
+			 */
+			err = xfrm_skb_check_space(skb);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
-- 
2.53.0

