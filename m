Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712098;
	b=KtqNjjNu311Xvi7rYeVX0yx2rDniUGxXUbIC/5FGHN3btENfsuR6/xDfnsw4D5AN0VhH
	 Vw6Xhy1sCLIGzhItZ66/pyO/ZGJNlJNxlJ/gr9Pox2sdfYN5df5mUkx+LoOVAJr9FVi+4
	 9eQtwUgXUKmqkEOSLS6myiOc2AG4pP72K7rf38Sn9Sp5uqjnJzioHzshDioHO30UFDX1Z
	 10VbIuhll25VD578SN0+Kp7ApWILXdASNi2NkEuvfFRaE22rSTabHWkFpKX6UPC72L59s
	 NaACWCDCr+VsZSJhjR5eOLJpcAopqmYoSx4aB2knqUull7DhN71waWelPTZLtc319nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712098;
	h=DMARC-Filter:DKIM-Signature:From:Date:Mime-Version:Content-Type:To:
	 Cc:X-Lms-Return-Path:X-Original-From:References:Subject:Message-Id:
	 In-Reply-To:X-Mailer:Content-Transfer-Encoding;
	bh=74/qOwZWC5WGRVGwp3tqjNLd4knWpJEbsKke1v1QqBg=;
	b=y5oM1PjPN1H7m5tIIumwcnEoVnqXJeJkX4LpeyxEat8uiyOPnBqs/FYVOS9jOvjfvlA/
	 hKvUqnHE6sUfMa4wC3hid8TP938TLHTVC+0lYlNsqjk2Ndq3e3Mi+bmG7dUZzIySUgein
	 0pZG06yrzrLca2kPl+a+uRuKQTFYbUGYSLV9oEvDQhDtVFhr9QtIYX0SVkl+1J7ns6cBy
	 ze+vCx5H10FLucKTrkGasN+6MyvmmrtdUzkBM47V/P5isGiy3TsGPUezcS3bw1urZcDpg
	 ZZbry5FFCcNRwTAGegEmwRGLaWT/sPMD+Zb6H4wBH9v8IhacD1IjAd4EXdzhsyteFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=KrDvZf0X;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03754606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03754606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=KrDvZf0X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712086; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=74/qOwZWC5WGRVGwp3tqjNLd4knWpJEbsKke1v1QqBg=;
 b=KrDvZf0XdoHHM/8UuA5CucT9VFeP9PMf2DOnwcmWxMFjmq0BoOI/MCntsUndYlRHCvGKEP
 Kx82CBx/bUBja2IsuVURXucDAWa6zLvjspX1PpjlYvdpaqXPm05+yoKxWysibJfzqxBVeF
 HRXyjZn1jZvhABMwrpDo4/Sn2EN5sPskJDRNyS9bXxARCRJlmLatRWl6C5eHO7Wtlg+n5L
 svJN7y3ZqFARfrWSfjEKsrDik1LeYgjhxN/gvhavPyG/6s3BSQJoUbii6/Prh+0sLTci5K
 WMe4p2GtD3b8DKl2tkW8DSOOh4X5Jr0FH9Ay9vvX6+qqbKoF8Qwd2t5KHGIJDw==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Tue,  8 Dec 2026 14:40:39 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Lms-Return-Path: <lba+26b17a694+c7466d+vger.kernel.org+zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Subject: [PATCH net v2 1/3] tun: reject oversized skb head allocations
Message-Id: <20261208064041.21819-2-zhaogongyi@bytedance.com>
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit

tun_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head without checking the resulting allocation size.
If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
can trigger a warning and panic when panic_on_warn is enabled:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
  Call Trace:
   kmalloc_reserve
   __alloc_skb
   alloc_skb_with_frags
   sock_alloc_send_pskb
   tun_get_user
   tun_chr_write_iter

Reject requests whose aligned head, including headroom and
skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
allocation.

Fixes: ce7c7fef1473 ("net: tun: change tun_alloc_skb() to allow bigger paged allocations")
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/net/tun.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 95bda80bed255487c58bf40574b9a70910c9ac90..fa2780424e32af3afad823ac29a9a0854b9b1322 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1570,6 +1570,9 @@ static struct sk_buff *tun_alloc_skb(struct tun_file *tfile,
 
 	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
 		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
+	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE))
+		return ERR_PTR(-EMSGSIZE);
+
 	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
 				   &err, PAGE_ALLOC_COSTLY_ORDER);
 	if (!skb)
-- 
2.39.5 (Apple Git-154)
