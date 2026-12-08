Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712148;
	b=0yQXUiB5UIGuOsTHZjIGVOfkjqft8RbF0fhZ7IM/5kOZiWMms1VfQDgdEuOUCC+iNKah
	 72O9jWW13QSFoItXt9e/dJGDn0iSjV02m+W8kEfQ/lBmRSK0GQpMA4Q3V3Vv+6iM551hk
	 zphclFjMuCPlHUzpjfq6L3wt01ueyv8qvIOTx2XHwZ2RfL+hDqIYEgWD4BmHdn5K8LYSJ
	 Rfjr0CiijewNeN36v0Zhiuxkej3aYOmZkIKCK4uZsnEcW9HiITzbaZemqy5r64H3EQAQA
	 FoMirpF4ML9CANaxRt+R29t/r1Lbq2KU9DjBB34IuhoXrMkDtM3OgqZRzMc+qzPdyOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712148;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:X-Original-From:From:
	 Subject:Mime-Version:Content-Transfer-Encoding:X-Mailer:References:Cc:
	 Date:To:In-Reply-To:Content-Type:Message-Id;
	bh=XZrPwKCqWdHNJ+3UZLyiXbpp7NzkC+hwjqaNL06LRMo=;
	b=HmhI2IenIO0FQQyhmII8v8U58oxj8FTp8XQKcf4ElWeXt5LeR20LYhDW6t7LBoedxabt
	 ZYVSruDBJD1uGLBZYJx75cbYJZTaKLwOPBMkWOQbwknAiueuZl7CPv7lscdg1uFSPU89+
	 Ul4IWXtik4Q/EJ5X6ghwxol+7o+99RESd/GeT/JqQ8g5vNpxLqNH1lsQHJ8+tRGUN7l7x
	 13la+eOVL1wTvnQbpYb27Uu/hqyawdYiJG5Q0Uz4z1yJXTUH+KAE4LO5hDiNsV2Kb46wg
	 idgyjsOZwfdxQihersMKOOsV0PaNyLUu4Hw67K7SjNjAaZELTHLCmuhfXIReggSZU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PvAFOUze;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0C9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PvAFOUze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712142; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XZrPwKCqWdHNJ+3UZLyiXbpp7NzkC+hwjqaNL06LRMo=;
 b=PvAFOUzeFwMjj0Mz+tXfKyG5aITZmfHm7EkY+Uju+zaYq2pnoodht9iQmJ9KdWUKwJRWmL
 ++xl1Ps5H5uJkCnNqEEpkOthWjW83L/7ESG0EUoNFJvn2DmqFf01pB2oyksnJ3igPOgcy8
 sb0jQLkDUmkYQao3UgB6RkTgCvVOeerp5jcBAJqO4+UhFnfQYATB21KdLAsv4E8Nc4735F
 8w/zjPjUjIXTVYj1vS7KlDl0g1+4lmLBIacxqs1z8fMDTZUnGDP6nGJyai0EL02XGVEz5L
 8j40eAzARCHiPwbQmH54T8ab+VrASWKo+LRr3SfRoUyLSlDEy5nu/yF/dMkHbw==
X-Lms-Return-Path: <lba+26b17a6cc+d749d5+vger.kernel.org+zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH net v2 3/3] net/packet: reject oversized skb head allocations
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
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Cc: "Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, 
	<linux-kernel@vger.kernel.org>
Date: Tue,  8 Dec 2026 14:40:41 +0800
To: <netdev@vger.kernel.org>
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261208064041.21819-4-zhaogongyi@bytedance.com>

packet_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head. If the resulting allocation exceeds KMALLOC_MAX_SIZE,
the retry in kmalloc_reserve() for pfmemalloc reserves can warn.

Check the final aligned head size, including device headroom, tailroom
and skb_shared_info, before calling sock_alloc_send_pskb(). Return
-EMSGSIZE through the existing error path for oversized heads.

Fixes: ae6db08f8b56 ("net/packet: change packet_alloc_skb() to allow bigger paged allocations")
Suggested-by: Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 net/packet/af_packet.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e0ebd0627509f7636289f1624ad29749e1457ac1..7adbfb36b569df2f3a42431cff9103ea8abddf9b 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -3020,6 +3020,11 @@ static struct sk_buff *packet_alloc_skb(struct sock *sk, size_t prepad,
 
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
