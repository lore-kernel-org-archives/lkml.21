Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589376;
	b=bIjAAd/ShX4Ab/oG9UuM8aD+63a49eAHZKoLTTnUuUuyYuSe8VGVyKV3J9fTHzpf/EHF
	 rPKr7HkagkleeocmKW/d0Bf2pJ+QAoFgJG7qrUye/MczAK4oIjMPL490UZBk9OKHTbayn
	 LHol/lNwZZ2fy9laUaq1lcDY1b0omGXcU4ybT22VkIql0ktVjpJv0dfFA2DH9qkeVtxJW
	 xozO4npZ+ltkExoCzRrRaxgX1WC6OYgT9wu+WY5ytEzy1oMjcYVweFJ6hEXEDNrt8Mdt1
	 OR45P0uxfsrjfi7N4ZIjoISSpTP0xSOSWhca86s7xL95FrF/EX9NBZl/6S6JQokoeLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
	b=bs9ptPI37hSJKjQzvKqaj7FYp/bmGsBBsAPWikl0DlJLgM5tpueW/fBgomLDupacM5sA
	 5a8FG0HhaBSgwUAlEeVYdtm6kQPcAhwXeHGzUg28zPVmpVIWdW+trmrnwoE7DCCqDolwx
	 56QyVUEGQqZyxpcokU3lSvAKdFaA1jt7ywkMM+BH+FXGnt8lumtoJq+U7bx0L/QEUXS1g
	 4u36KKluseP9aWuuMqD2IcOJD4u7l5vlQ3dx53OLR6EFB5EsDjNeAW1JnX93d77N7WPj2
	 uSe3f5pdMxFeow4EwGax8Zyu2jNxLyvhUKQjvp5hvYRQR4X69YPXs9UNfN2TLx4s29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B9460A261A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B9460A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2426881a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589374; x=1798194174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=RzCtUxvWRoJIrGaM1ZIdpZCcCqtoxkQgVytCzcz0U+LbCsUXl5eqlLTdkjoF82WQG/
         Htibikpret2HgVPrrTH7oZcyEOlF6iUiMSPcY9nMe3bLshI4XBqqEAgVpZRx1/tIINq3
         YrYCQHST5X8c6IaFixWcvdF8ZPnGLpbzrGf1QYeVh6CnbuSY11/V05dxE7eZC+1fhtwt
         BO1wgIXYIC/XtKbcHqq11ii9ZPsgYuhSYB3X/MDWULdF6M14XCrUWvZiPpmzlWTY8fiO
         63KVlOXMFkfdWHiaQtXTLfklqCwUtPlVR1R8tJBP+7B7lzRVGhAElk86ASW0bqo7KTMz
         HBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589374; x=1798194174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=cItV+q1ZcIbPVUu3LQKONVQXwPY1tT+l78iannE+S2PcrXsywPmvJwMJd6l51qohy9
         4xHhq8e1M5/AE2xIZ033DvERFYoPfQp8H9MAarlZCa95kksVP1DxrAhCLueWrXQ1ZF/g
         pd5C1kBbLBff7C1p1UZ/TuvhCMv4FBdqWRb4XUuweQaYSJmFQTQH/7WsY0HtAjZHjfyT
         DwyFLtRRnp80Q6v1AkL7DRN0fMXm+7FamDcYiRmfx5UuS2qUlQtUo0g+cHd6yG7NL+WW
         AEidxsL/exCixDb3lpw8yy6x++T42AA9SPATvXJNxb3dWYoifatfF8KYWsVLovf6pw0y
         Dn3w==
X-Forwarded-Encrypted: i=1; AL+hErGBk8JPtyZdeo5Dn9VU2o2g7/tT7TuhMvSilYfYmfNsQhGwtP21NhEL3FnZpH4uFmdMw2it0kW71BL21lE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9iszZezQWjL7p5yBn6Gm5fLGuEqyyQsxXbElWCdtp8Ih1o0QZ
	e5Xo19+i/nqYnosbxw558EEfxzJOLY3EBy0N4iGdsc1SQAHu+jws96u8uR6P23gVxg==
X-Gm-Gg: AZFdTZepZfiMtK+R5TvZSd9Zy+KRXO0GJzQw6y6oxmgf8QBfchE3VpEGgMJdovcbXoN
	K1iU2FhGtdxKZb3r0J9xHMTQLrd8IKcwM5rt/tz0bIK2RpwfxekoNn/ShqtIUNnTSm4h9Xpxbqc
	hhiVz1T+gblcle22eNOJUQiXDK1CF4j/e1mX7eBNxh3iRENvZnowLnTmD4Y2rPhggvU1MVeaUMI
	Lx+uA1T8c4vhb63ERYqYfaWcvDrfn6itJlLnF41PP46xNYxjuwUqmt4jUeU0vZkIXPCK1MlJcHc
	nXzAAwDvHhjTf6lhEhavONwNnsQCELT0dB/lt+XzyDmttwUyzyYXM5/4pnGWu0FCvwmp2IfbSFy
	RhigH+HNNp+aYb1rlXN0fGTRHGAg4QIbG1XKkYM6pH3lE4zUoKHujiSD+qN6mrR8natOMk0e8jk
	RUb4GmIYB4Uj+gYHevhGI5nBqPKfmR01gDN65KzFcC+HsoIEUBG2vc6YR55opnlu8otopnQj/KA
	T6pqqqtUh3vXQWEHukKtDNRs9DT7fVN/kzBgrNv9KWVECuXhk0JF+z1wUnvBlH9QMoZuG7955fb
	1W1jBdE8NBDkeFY699ZDn77ycQNN78Hz6IAXfZ802cGvEo86ZZXLzSF695BwsNO5LUr/ZzoMaOp
	i10NeyWmyCZJ5hkKkBy97YSDU9aCZcK7PcdCZxwGEmNtqsu7cuEoKDPf27dpTxnd6j6ENIsUsx8
	PJFT3qxWgsBp434/EIt6jELo3OTveRRPW0H9Ze1Xt042xiceY6M2kRZVzKu44IGbT71WGfEHgU0
	7/H/t6LQCSL5EYMx39U31gMakDwBoaJTFhZIiEz4R6yPdoGCOMZ42nHIw2h3G3B9MvHnF3fR7lY
	7PySnBVPb1Th8pUkHPgZs6RSvnSxVkZXGAgxSu8BC/KrTDhwe9QJf4og
X-Received: by 2002:a05:6402:1e92:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6cb348bdfaamr2611748a12.9.1797589374004;
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 1/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:51 +0100
Message-ID: <b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it since
commit f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB
is not encrypted"). The BEET encap functions do not, so
inner_transport_header keeps whatever the skb had. For a forwarded TCP
packet that was never encapsulated it is unset, and
qdisc_pkt_len_segs_init() gets a negative inner transport offset. Since
commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
without crypto offload; before, the header lookup failed and only
qdisc_pkt_len() was wrong.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v2: https://lore.kernel.org/all/7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..b77c2dbf30e02 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -364,6 +368,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
-- 
2.53.0

