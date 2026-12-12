Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093002;
	b=AH/Qd+HW452bevF29mtIFx3z7LCy2siNNpdragujiw7N5shbsZTMg+HnrQs5ePd+E9Yy
	 yWOrxM6DfKKVyFPC2SJXGSlLcVKigRVoK4cxzq4THMqB+VfMcv1KPp4qJHk+L4sfxRSpQ
	 A1UpoSCc1/XUCzu5GiicnivuKahOWoiWk7LkLuGPu+/nqPKdMRdCJyvXGfMum6DgXZNng
	 3Ar3TTxyuI7Im9k0mVL5MPmIzsLWkeazWhzuAlGrSCovrIEZCKwNcIcuUbKiHBNU/+Qwd
	 /2QPoyqcwuZKILfadJIuxRTLtK10K7OCAIpfXbVVoeJ/tdh0ojX9c8GrCTeWgwWsRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
	b=HtZqfIvpg8f3FTx19zhs8rgpyAXHS3/lbBO4odC8visaVHtGMql123mBpDLcng5BA2SA
	 hDJvlN330uzwRR0f7AkBY1IjZmpum/WhxmzKxS1IOHvntHpBVkVOJILSvu9rmuQ6N5IV+
	 kYmtXn0yIScV12ZaHyZLa4tscQGPgVR0UmJrAmZN90LoccHsrrZ9rHdSMvk8DpLZZrZ0B
	 JmZJrWV/A22xJS+mvpWGgNNpTj3mFJoU5hojsFA1N3IsJmVBVY/hlQ+RzjC82GENoYh7W
	 GrV107oaSqsBaUUfFrjqp7SnnGYn5uKVa/tlrk/pva+dBcTJ6le1stxJ2merujFwByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80B2606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C80B2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso149727466b.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093000; x=1797697800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=Gn1xLniozUydX4A8xUxvGiXWwhDlbCRry/tBA5CdBu4hNV48LIoFoD545IbAu+c4fa
         XkQYQ6A3cdYf9tEJt0quT3WLsxb1tZudcFPD9Vv6On29jHeQfLnOj00c15Sdvf903NTx
         BLTQnUezw2R5AHjn/8aL0942oen6Y1Vz9YGODb7rnIakrSyWjhoqMbICplPtSTGjdLhS
         UtK+sYWMYotgElY3fPOYWEd419V6/6YsLCsXf/B4tAtd5jaOv6PhIwHNYQzSgZeuLMke
         ughCmcn5FGg3cZLHGjWca7wJAKNC5yl0yhDHuLIFu0XYb8hhofw2JCCv+uxAT0n2U+0Y
         9jhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093000; x=1797697800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=P4jF3DzO24tk8NL7+i7TFn9n8ALAMIJLErWB/iP/48owDwwrWfrgzJPZoLgCawVYDf
         F6Kb6ZW1P841mgNRjBNT7Qr8R3uJSHAYz38rVv5/ZkWUgH/Y1q1HPqjxmPshzzDPz2lj
         H64b4Topiss3ayiL3N9VkUVfGDAL1V6H/Ri/xI/hJjTXDsg8NuGZkFfHzUKnY1ITepQO
         jbsMkO5eEoKZevbU16TrL4QkKYaBtI6kVhoGFcPLetRhnZngRSSEftgf1so1SEyNW3NU
         U2nDU7eKRBRxqx/CRXwgpfoeRqmEjsKSUA1BFFrOJSMiZ7YtG7jBx4iLHQvMx3HMQfWP
         77Jg==
X-Forwarded-Encrypted: i=1; AL+hErF2jSgtdk0fdDVkRWRKMIB6qSh1Fv0/xTYpxmrjNOTjKAENxI2GrFb3AQPtTAGf+XBhxeDt9SJIWwGWJ6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+k4zI36bBdygmsnctSr+N5nYpRVG55NGFaM/7lnA9QEVLPrRPd
	wI3MbtSaNqgvsAivG3LGslKx4fwduTy+HdBI3uXY3k3AHuuxFXa3ifneeGQi9hrJ5A==
X-Gm-Gg: AZFdTZfwipxDBh/ftwsbzHUzITNX1/V8XjgmDkVRoSe51+1fFdzep/VW/YKzXfgugeb
	NiEAmOxXmxn3RuuP5y/+5v3WP9TKIuS9K24Ha5aieQ/4QjQ+HoHbwI4J8gv8tJgkOlTId8PBzp/
	LeilOrrZbXgzMFCrtQhjzpi5kRrlGtG0/r0g1QfNszbbCZMwfEfvYyvklqNKTlAtFkqYcIWAC5j
	ymxFEtbvxZRaMEkIAu4iOJkk5VvrvZNeplxiQ0nEVVSxLHX4iaU5OIvOXzvH3WqVgFOhQnZKjLM
	hVi/3OSEQocb+0gx57E4hgn5Z5axeoMrkqGUkVKXWkx2quMAedmmRv1PcdQSLuiCZqA/U+0Zx1G
	pYmYg9mY+6m4S6TU8QlpzWsMkZxEoxr/YoUsdsN/TdVpMwqpCo3OLTKRb4dPJAbJwqUjAjxQBRb
	0svIJx/wnPa/Xg+2qvHddZnVVAyhG6Far9fduul2VKoUCFVx+Kgk7Ghdx2qRR1GCfcBbnjemT4O
	Gvb9jQxsejY6vmMMiNVBJ5rFTtAi65RIqK1i2XOjSSW7UJNGe/nJ5GmAC4YRbnLP6FybdptBZc8
	kiyaYWN19UbO4AH99g0shOyeqKrm3ZuMriw9laOBPsLQJ/bhXlKrRqoe02Lr5eF54TbBqC22FUJ
	lCkuQKKt5f0oZX0DepDQGLTMUUp+1M4tGztOGdrczkfSglEj63g7arV9kNVGifQUeNk+LAUrOco
	CsC4BOlDP86I7pic4fCsv8fcl/2B1SDZzTYvhFcmgegtJDBjRA9YGfz9Lyl2KPsrTB7ECQhZU7f
	dWuUpb8mCEGXiX8QShDWmKGefTrHNU4zccnNwSZfsBywT5xwN5zOecH0nJucMIUyZc74SWLmNA/
	ack1CHQnqmg=
X-Received: by 2002:a17:907:b41a:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55f39c7690mr92787266b.43.1797093000191;
        Sat, 12 Dec 2026 08:30:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 1/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:52 +0100
Message-ID: <7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).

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

