Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584222;
	b=L9O5XE1tx0DrYjPsbXRSDlHD/XFzsdfAH3q2zLIn8BVcrbvmvqn34pB+bZ2N7UwYXsHy
	 Um6VBzcOR6lqs4BQ+ReGF0ZjToQmOH5dXPRi6fuYA6zP2WvhfvB7jm9hd3NXWFSFTdooZ
	 ZSAmxqqtk/+ZNOI6BQg/XQNMv+7E52Lp9ezmkpmrmGzqHrwZXkfOUp0xATkerrZmd1m3J
	 Nlpyo3qimx/0f6jd5QNpJ0aegAnvETUU8+9llCsnSwe9OABTv3Rtpndq83yTLxnOrVXH1
	 GtQr/yJqKNRz02idlOns5/+pWrkd3sVsij/sdR4VvccodsYdgPIw0skb0KEpzsihTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
	b=e5YfN7awv5ivGRTDbxk+Mo36tc3Uv+YREzQdSYtXaqcWcyN3xFG86n0U++1sQ+Y7+uta
	 18A1XdJBg2sefdQ1eEyjp+oWaRBRx7n7Sv1gJmf2VSuOmLAwca4wvgQnP30fPchqKMQTO
	 anbjresA3DqVoWo1f6EqIkREbaVqZ2Z/WcxMxsrL6qQh0g28dIgY/FyI8RVh/f/UxHCOk
	 O5YK8opYfYwdozVqNIKU+/yj6R7a4hEiaYtLRbIhfJArrRNSjE7go/Z9gggcUlfocsUWP
	 hh32/nkhuX7dItP+XWqOLzLPtY5QuvH2IsKj1c3iCbRSlePHv16rwoYzBu2OEk40wBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=J0VVVgIp;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09B7606A6A3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09B7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=J0VVVgIp
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso256442a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584221; x=1798189021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=J0VVVgIpt2V/+CBnws5d0XUMyxCxPKclXt51NLVsS/iud/QFgkDcypOlj/2qaUjq5u
         Lkt/qRYOpWop21EyLWGOW5k5N/7OvX7J1HCD0vluIeVRsRl1Kb6dfbMR2qZYaFKG/XgB
         33fCvo9i5iHKwKRL3XHnEM8waHSpUbTCaYlVN+F5qnaYbN62ckTTxqeVe8uWXVLlhsxh
         EHO4V5F4mxhy4AqtIhroyELENy3FpOvnpyEqeXGEZsUlqrnXKqkcAIuTKEZxdqHEFhU+
         x/Mr76Z7phMSKmkD9MedO0UVEsj+RQoKvkHySQsCu0fM0y7CbdjBEETIc3lsGbeel/vw
         Ny4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584221; x=1798189021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi80NudRor/yTVrMD/soJzBYMai8rtyVqgaHvZQB/SE=;
        b=HTeRKKqmOtBZjBlyM9gnxJS8APbP/5rozefOvzVwaGtvk4SnloCGZgisiUB5735PjE
         w2FSNAKu/3/DZXhU8EjB4CRXVGMgNDPkU4iwnv9aqS6eOxDnZZFON60SlfC4u5eNNa6z
         mYzOd1yen28Bf6sEZw989L1ZzUHEms+WC0VmS91cJ+gQzGOLjgePB6RosPNzwcJuwqPC
         1elJ5SbWxJcDptur6vzb31Zm92r+JtfBCT5A4Kz1O1+7Z9CBme1Ac7eeWTg8pJiJza4i
         JqzvryTAT8RTjHPK9ub24VU/GOPxYjxW1u9uGxHgJwfmdzMNDko/kIB7r9Dr4mtmS01c
         w8iQ==
X-Forwarded-Encrypted: i=1; AL+hErGe4Touq21A1hc8x4x8uFJLiwnUYHK4AXJi2Hkvwm9Rv9Mtv0ji1klk54lTfxGa8uDlJ2SXGcVHS3AhAnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn5abu5bmL3SRUb5hSr2GfLkMiWrcdqmB65UeBGGpUDmmNp+E5
	yTBkaKjsl3PlP9B6Z8QQMGvfpAjHV3deFcR/x/qKKo89ocLBpKnK+brGR4f7/5UFOqQ=
X-Gm-Gg: AZFdTZfM9EAbHLpt3/3K9CeOJ0ocVnc1LIntPI0M7HAcm1QlEozX1nDS7TV2/kd5gK5
	57TTr+guWXvQQ7ZWraqUdB3HKlLleqOyZ4EXiqdCVE+H7ofGJg4Pgm00ImuiMocJg2LEmMgm/9A
	3rwNnv0kp90qgYvWqTi2sTOzy4hD1H4J5mPQMPjn6SSd8xo9W/6a2yrbe1OXMvWNXjNKT0WKp/y
	+MohjNNYEAQzBJ/KLiisRNez9B16yB/8FWc8RZQLsVYkO4siAmPJVCAT714cdBMBxgs2VwKQfLl
	RU0qv3KjlWjKb2F/IAITdFXSARuMtPU04vx3e934QwmzqSEVIRCc2+JjrfAo73jz1HLMexullVC
	Sah8QLCHKurMZg6T6qsKS1b179tOmYmQY/5NA4qZJvr265CHWD5krb0VXvz3p7bZmSKHU8zLTW2
	DIX+xEo7PdaFoFtYHNejAageJWjokGRsxQ/K6P/x52xBxAovb/G6IEdEZyXRko57EEIkqe7nwuU
	AmSyP2WpAPGZadDrP6U9TKtdJsYjV93Mnzhomxtqh7m/bLGUlag0XuJL0c0bh2+2TfzAkX1Eh6i
	7ghSL2NGYb6j44bqFQ7PzHFC6jQu5D2Ri6+tPbNzD3D+g3xOREWVis2yZEgxpbErKrkHhFizcDy
	Hy2k8kfJIw6wgLhkE4aUfN+2XwxUKD7Uc+AI=
X-Received: by 2002:a05:6a21:4cc2:b0:425:61af:1d1f with SMTP id adf61e73a8af0-4295f55a830mr4727973637.25.1797584221143;
        Fri, 18 Dec 2026 00:57:01 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:00 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 04/13] net: ftgmac100: Reload nr_frags after TX checksum preparation
Date: Fri, 18 Dec 2026 08:56:47 +0000
Message-ID: <20261218085656.3904602-5-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_hard_start_xmit() cached skb_shinfo(skb)->nr_frags before
calling ftgmac100_prep_tx_csum(). When TX checksum preparation falls
back to skb_checksum_help() (which linearizes the skb, for example on
IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
shrinks or becomes 0.

Using the stale nfrags count then iterates past the valid entries in
skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
TX descriptors or hanging TX DMA.

Read skb_shinfo(skb)->nr_frags after ftgmac100_prep_tx_csum().

Fixes: 05690d633f30 ("ftgmac100: Upgrade to NETIF_F_HW_CSUM")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 8994c06cd8d2e..86aaeb0b46a1e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
 		goto drop;
 	}
 
-	/* Do we have a limit on #fragments ? I yet have to get a reply
-	 * from Aspeed. If there's one I haven't hit it.
-	 */
-	nfrags = skb_shinfo(skb)->nr_frags;
-
 	/* Setup HW checksumming */
 	csum_vlan = 0;
 	if (skb->ip_summed == CHECKSUM_PARTIAL &&
 	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
 		goto drop;
 
+	/* Read fragment count after csum prep, which may linearize
+	 * or pull fragments from the skb.
+	 */
+	nfrags = skb_shinfo(skb)->nr_frags;
+
 	/* Add VLAN tag */
 	if (skb_vlan_tag_present(skb)) {
 		csum_vlan |= FTGMAC100_TXDES1_INS_VLANTAG;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

