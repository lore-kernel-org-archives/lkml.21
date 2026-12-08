Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712122;
	b=RMdSyFGxqsRg0ReQeWHLnx7GUdrVVszjamKX2I32J+4MvsKouG0hxzT4XrQPUaW0B1tb
	 +ULof9I/SiemlC4QWAtMKataSY6pWpRiJ/GFfKxCkhVfwHFKj8kH7ltzxjKh9I5cdJX33
	 MJLFUq+PQIiwkjudY1HiM2POD3EQFu8ya+qBEISm1u6wNaVO8A2P1/UfJpbBl69+q7rBp
	 AHAUXlpMArHPfz+THEMtOKtl23jn9D8JDnX1T9DGdoIiBwR2a8evZFr9/IK4KmbfoXU9E
	 ZSHkpvJ4cogsCBCGMN+MIE7rIAxMjGTfZUsHswQ4MyQL5wnRbF2AqrlvyCBhCTh5UXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712122;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:Mime-Version:
	 Content-Transfer-Encoding:To:Cc:References:X-Mailer:From:In-Reply-To:
	 Date:X-Original-From:X-Lms-Return-Path:Content-Type;
	bh=WtCiZ+EzwWZwGQvOdc0b3QkMP2N2iNPDuy8F1TBjgcg=;
	b=W+vxMpWdeRhsmPNdDA4x3DKyGSOuxsrBJBLsVNx9giKF4dKcqwZzVKRNsvqvlnjy6G6V
	 yqT3ldkKBupavR7LksRCZhr8aLlhp0XRiJ0UKnI7ys8GI0uHwccPKXwigCF1V0BXwQTjv
	 qmsGnfz0/cXc2im7C7miWSPnA/CZKqwht0Ahl+Rb2U8Ae7q13oGzpK7W0d5EpVNvAGLcw
	 AknXehTw54VOombpwI3tHtcJuF3xElY7j1YD1j/fHk6qRfUBUnEr/XcC7vJSI3CDcmROU
	 2ge9jHmGDBK4AdDgZ0CngCkhZkOjkAv9Nxg0fIonZFpqsZHK6UGUwb/zWdJDrXDSRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VEsZbBjg;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F92606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VEsZbBjg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712116; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=WtCiZ+EzwWZwGQvOdc0b3QkMP2N2iNPDuy8F1TBjgcg=;
 b=VEsZbBjgLbQbMKVelLni0um9b4v21g+8Q9lsZlbI7bKo+qTfusiaSeUoXJmbFMXjvchTpt
 GpVMn4Ug6D7VY09f9idXFacRTFQjp+17qwQHRqgLepO/hzNRC53tiNpC83yLQnqpzE4+Ya
 pw6rnHQ6nbkiZJQbCyo3DFkKCbDDvt5CZs5gFrfDzyCRwRsc6RgkPGNj2V0mTirNRGN0fO
 GzjGjVkoLVZL9ORbmnMQsj4f/hqPzkECklm7DonEEVvrfsyEf1YMloBq6izIGuM6tWgWzo
 VsMyJJFdph0A9penAD9EihqDQkcqteovEOH4BkskfgRhb7wANcj2vilG8StkHg==
Subject: [PATCH net v2 2/3] tap: reject oversized skb head allocations
Message-Id: <20261208064041.21819-3-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: <netdev@vger.kernel.org>
Cc: "Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, 
	<linux-kernel@vger.kernel.org>
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Date: Tue,  8 Dec 2026 14:40:40 +0800
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b17a6b2+9f843c+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

tap_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head. If the resulting allocation exceeds KMALLOC_MAX_SIZE,
the retry in kmalloc_reserve() for pfmemalloc reserves can warn.

Check the final aligned head size, including headroom and
skb_shared_info, before calling sock_alloc_send_pskb(). Return
-EMSGSIZE through the existing error path for oversized heads.

Fixes: 37dfe5b8ddeb ("net: tap: change tap_alloc_skb() to allow bigger paged allocations")
Suggested-by: Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/net/tap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 86af3b926c2a5b0c617beadb1994f607417ddbbb..a18ac782d11d86e589569e2fc1a80a572f7921e7 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -559,6 +559,11 @@ static inline struct sk_buff *tap_alloc_skb(struct sock *sk, size_t prepad,
 
 	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
 		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
+	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE)) {
+		*err = -EMSGSIZE;
+		return NULL;
+	}
+
 	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
 				   err, PAGE_ALLOC_COSTLY_ORDER);
 	if (!skb)
-- 
2.39.5 (Apple Git-154)
