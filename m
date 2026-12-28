Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467888;
	b=cNUdcztIG2+3A/tt6+Ln88e4a/VkbHT6n+9DGWlbeYDub8seKW5dvipg2yLch4n1UN9P
	 n+r4M3Y5wYEiMOnbP7AwL+gf9N711Sb05TZl8VO3xRadU6Lg7g5tlwShzacHG6P0OFtYO
	 vPROm7qsqrZ4B2sXC3gQmw47OwYA8laxiBGqfQuADh69mV2wNZlUdm/L8Z+x5WXppbrrA
	 bgxjLn8NR9ihn+JBRpIDQlmf5XF6ZKGAUV0LvMtJGwK6gZQwFGql2uZK4wiFq4jfX5xB8
	 s0uhix1VE7iBppSs8Gar+QhkdtrHf1AJx7z6tyUc7DnEDFCvnGFrDeYn0Nb4oXVONvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
	b=lx4Q1Y6IFKB8SgYbW6pswQ/cH2UQi2ciIKqPNecTpadiDUO8EmtHWNkYUVwf4ayIuKlr
	 kbc9O0rz15TRJSHa8B21H+L36LQa3Y2FW4ZxDCEBWfO3B9KzGXFQ1TaOSffUFCqExDLhR
	 po/DedVHu6zLAHpEK8fv8oW8/Dj2poZWy7TFxjMopbIHzlrNqD5lNxx/EdYdmuCilZDLg
	 16oxDr3SCeNA3tzpuVNdUCwQFHF58THx5hsof+izAKlCpPdUz395BvoYZwfULOu/tBnvO
	 6QEFx91qdIGEWgFyn9ZoDY+Klx3tNfhhGx44upovTQeH0RPRf+echCMxdboekGdQCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1554F606A695
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1554F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso5565615a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467886; x=1799072686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=mqeAVlFSM71WmW2CA2e5r57NJEW1kwyX7QxdvZ83nOqwm4kN9tB2RHNc4hp6h1dDCi
         Q608i8o5OXmJygkbLsgGSR9uZVOQBppBN6tfiOQzyB2bcBXeNAONsB/tyRdNOAVl80fc
         Ebk/loHZ0YF7rAMQwxrzxBukh1GCGATbDrrYM/o8o6ouWPiwY8UYFI6L1t2zlBzQql0E
         weu5RS+RX3Gq49zSWcXIh7TZm3+B4ltN6q5Cz11lw4oCKdcaAGXUCjj1Y+KbUmgPScx1
         RZ5bONjGRIvH6WfVfsYQjOoQvSEO2AD88tHl/m52Lxar/Sod/PdX788gtZZIMdL6E900
         32eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467886; x=1799072686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=wqyWFuDLhb6sq2Fu9UzMfm8xJfjQse7UIBuxVUV8h2VknRpl3TllB7sleLUDNG0YJk
         46Ryjnlw981+jB4rrj8ArpMqoVxe0BjsY3tXH69rlPxyKzz1w23ZeyZKmsunbG3h76RM
         MWhl1Ak4g0yV7HwouGhX+GXjTIpVbEWcMOBUYLtSE6y0UnIQI6DhX7tvuSJloIkFCftl
         vlC/I50uAlr1ZaZAJ2j9JrI+zYM3HFrlrUB/M0DLNvaj2ebSc39JnR/S4Ht2hwoAW1tc
         RHA9GpgrDXMHC6Bs4s2CiKFpoo7uj8OtCvLvdDBYEL4YHWnKf8TtNCqhuswGI1bIifvQ
         xDuA==
X-Forwarded-Encrypted: i=1; AL+hErF44eIHQ0fFhtMi+es03Ov+XKu2Z4ljh+EOxgb4SJZGUW75P0nEt+G01Wj0j0fKU8w/9o8OH+bc6pR96T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQjDMAyafw+bU+V0VF5kgMrls++mPtdE+jQpSv0PxoCv9q7FvF
	ZjEQxKV+3MF9NL38iVN9T9cHQiOjHu6YMpGCMUr1mfUWVxNWpehn9/Vl6uQHxsrE+A==
X-Gm-Gg: AZFdTZdxPIpT178A4DT8L2Yw11L0SmxKCO49HFpX8xpeuBlRuKQWyW2oMTWrnXDrOrX
	9W3Mz8FvXJCATu6ybdMm6RPWbQozPvM6sWhs5G8YspkajCA6bXkVfUf9ZrW+YSolgkjD248Emur
	Ra3eKJCuxzPsmdvhT38Klc6ehtNn6wWASOlKHnCTA5wPSceMQmhvemmF3BVWswj16Ko9KH5Q+oY
	aiYDqiErC+nPu/mCcpSl6oxL6584r9LhLnGB1e82zkAo/Mq+tOBMePts2tzNyBbJ/yOKbpZxGBD
	KAi1+4toKx0/EgaHGyTJBARCkj1pXwARKv9lKavD1HU9Xrruc2vvwxIr1Eg5M/sXjjjJs0ha4Xm
	5pHcAyF9i82PI7CHwzECDbCyz4rsuYEh4TjAybT7sjeG5b2e+u0WcyYRYaQ+qsGRHbDbKeCTH6n
	0Nr5F2VusHMiieiYSWJ6Q7VIcKa2+1Tf+/qnrfH8efnJ1yaZvWUEb4Fv0DyjDsnoUwAkBzsXHuH
	nVsaWU9OjrJKtceT00IxhbACyeSZR7r4QqczBDJvqdbqxrv1y+gf9mf81DAb223nO/uJQqq6kD9
	HSDQtd2g2xOQpo7Ym9/SFr5ASkjwS2SofhLb8Qh4e09QM0SVmm9u+AznsIbHige0hyzt7vgAzCS
	4U3CIW25b5uGf8HDhV79NSGsMqsgczN2aAhz01WUVD11jisbDQjmTMkC/dsTPWsKvo+ZVvGE8+7
	Q61TV4gdIgQRFG0144GHp3/r2FQXsBhxcQ/de6eUBYTE3eU5IhXb94lApjzZ/QCrLIGrqT7zqd0
	NBimdnHA2JRHQaUaqzrpbggc8u03gQvtEioSPsWPt4nSSHi/FIIosLrAlO+CmFA2o15/rTOwcZN
	Dm/DYCE0igA0d0iPAdAQqYebkuy+XW+s2K2z97i2Q9tgj+Lgx8QyMadaqt2kELinEkEjRO4XQWr
	Biiafg+LG
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr9033287a12.40.1798467886379;
        Mon, 28 Dec 2026 06:24:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:45 -0800 (PST)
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
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 1/3] xfrm: set the inner transport header in BEET mode
Date: Mon, 28 Dec 2026 15:24:39 +0100
Message-ID: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

The bug was found while chasing GSO drops on forwarded tunnel traffic and
confirmed in QEMU on an unmodified kernel with the BEET cases of the
selftest that this series extends, with which the fix was tested as well.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: message says how the bug was found and tested; the call moved below
the option length, clear of the check that ipsec adds to
xfrm6_beet_encap_add().
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v3: https://lore.kernel.org/all/b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..3a0e8ab44b388 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -235,6 +235,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdrlen += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdrlen +
 			       (XFRM_MODE_SKB_CB(skb)->ihl - sizeof(*top_iph)));
 	if (x->sel.family != AF_INET6)
@@ -369,6 +373,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdr_len += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdr_len);
 	if (x->sel.family != AF_INET6)
 		skb->network_header += IPV4_BEET_PHMAXLEN;
-- 
2.53.0

