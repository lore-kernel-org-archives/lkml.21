Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608464;
	b=z9EKPOmmReyTI+gY0ofnnsR+lqB63su3GKD1ssN945pkTncDJp9M0FeoG8eYx1EoUEV3
	 askMC66whPVAGOVHFu2M4Qq+4grCNn4O22goxi5YVkPI4aAsq4moSEpUb/Qa9i+K9RSVL
	 ekbCqvMZqa8iG60rH+EoF9WVfk07qTRsL4uDXhybkQ6h3h+cils+ZukzNIuw2DA1ar2UG
	 rGhVUKDIh9tJVsneXGWHTHuc9a8Ttx0ZrH0GdqTJvW0+erhtNOwbmdnakalKEgEjgKbnp
	 7M6u+IuiP34M3KrBf8Az2Y3HIsnxlefBoWbhiiKUWYIATsKIYQIHnEW8NHoeX8BZT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
	b=Vird69RB4gjQXDGwKBbPepwwq9Gz1AXTpT4/pVhsKpe4A7zLlxd8IQYfDKFM5eEXGSVp
	 Z2mflFoAOQi/N3TkozSBEXgAnghioy5yjnKv9LbRfE278qYiaEOokudMVjsR+P/PkByYm
	 sYS+Exfgm3abEf5J773SQWbaB0tXnym4pTVLOY9Jvslhbg973rzlZWkxOcfk3trYg9D8R
	 T3QPCWIe3fnKZeZTglDJBIi7NCfAj0yMnTzf0tEgI32fEM9udVWsUYfsMAmEyoV/426aL
	 ew6b/HeAcfUuQbd8vDCapDd318P+GK07VfX8Z8sjtaIKK1B5cGi/I63aknBVyzOxosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p1zPi/nj";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63270606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63270606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1zPi/nj
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1192860a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608463; x=1798213263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=p1zPi/nj6IUaHbvlMjgOfZBEWxYez864wDCLUpfTF8davTUm7g3jUfbrK82AFqyYvK
         WL1rxu5Jw72HWdkja9BSKfKaEN7XQXznFBVZVW4UZPY2KaxraB1ske/nmeKoc6YUstqs
         /glMZKR6ghxidBsqhQ6mmRCwkhsmpAtOGIhDGs+jEgiNelYatq2AdqvkCiidE6gI35Mz
         AEKS7XKY5aiNvJYt0woMwpl6kjcYH8KBM/i/T6ev7JhCjV+UjFxJQ1g7oyJuqY5sxIa7
         MiB+gQlY56kecbkXxzbo5uTy7j6z8bMhXvCxB9HhMZD7Y11FHWpwMMiRlT3z591aLYc2
         olkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608463; x=1798213263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEqrTqSfErJ+r+uqr8EStFiumZr6e0xpGYufXwpiJi0=;
        b=p1CFu/Y/QZ9V0HwKH90zp40VZzIPctDPhOpurlh58148KQCc/AIxCvCvssUF8ea7JH
         gaGfQdW8r36cEj85Sxja5jfW3rw+evAvoLucJLzJR65ZDcT5lj09RwNdYa5sbuxUKjRd
         nGpKvRcufYYGDQyTXyEh35tR1lb+hRQYzxr5JKOLft4cjAeR5ikYL/fI3HQpPUp4BmaZ
         yCOKXJGyq/sCpI+/Z8HOz0ZO594+86m0J8S7v+2yXAkreqzu35dMeBmC0CzdPG9sHyGA
         WQodzs72yAMuM9RZi3319trScPm6ItTeoqPouIyIroOCsyJEafoL1gLNXOJWXLVQZio0
         /+eg==
X-Forwarded-Encrypted: i=1; AL+hErH5F0JeIKJDMCwvDX5Re2IqM+FZ3+DoZVrO3Ic6mH3GcgfegIUr/uGUj/7ZFd3ABW+VUizt0IhVlsfhbC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH9wgl7OS+5rEMMYocSsP1zD0csUqVEXPeHBRi1e+Y5UyvWjDf
	nHUDyr7W02apovf2/05LunsxHC1UfD51V/WdjGku7uHGMBY3bM760xx2
X-Gm-Gg: AZFdTZfVPwnNJQuwFJfqhBpnAPlQYUD+wRSSGHLOvuZME8E44FHSPdJgakl/6RbuE8u
	n3kdH/UtR8INifWNmZ8DA8HSKpQsiC+v31BvCSk7xkQ7l9R4FGMO5jfDslBPYzGhwhO5soH17Ps
	HRktsBoZBmWMmbuffJk2DsoKd0HdliUoRzAQfhzSnQB3lIkmuJo+ro/YHLOGFdgXYYl7QFcyLT7
	NKRGordGRTVovDpd+EDAd8pAHIz66vaCWh5a8jdpOOkDAoYcOP+fwG+jJ9cMEKfNS/DKHoEZ0y9
	x/yQH4yPaZiXpdJoHF76UCMqLIA8tvaRKRoIxtZcvKO/8FNUOcu7TYwOAvSnza7ySwaEqdeJJSs
	F7Pxl2AxwJtgIdvYhEyIW0/yH9rXDQpJ2C8biYagQniqqSvwIXmwDdv1fHazuaiD/MUyNevOMfh
	64NriX4T4V6oDrOSikFxB4Vxns0E2FSOMzUq/bGS9f1IhGnnj3FawHOQJvc9AiTHFgzQKzkIx8v
	b5LItwMBa74vKCy8hGF8EWsy4z2THq8ycqom877q91q/lTNkhjudSFwhDd7kkD0wGjbfBtSgmrL
	OqSmfy8l+RhDL9a/GFwnEbNKRsUix4v/Hm8ZsfD1Y++HyQL2yO74gb3cQNpQwkdhu0b/Y8VQaB+
	L
X-Received: by 2002:a17:906:7956:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5990f42a66mr22012066b.11.1797608462507;
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c089cd56sm64587766b.44.2026.12.18.07.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:41:02 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next] wifi: brcmfmac: flowring: return an invalid flowid when no ring is free
Date: Fri, 18 Dec 2026 16:41:00 +0100
Message-ID: <20261218154100.558614-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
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

brcmf_flowring_create() returns -ENOMEM, as a u32, when every flowid is
in use or the ring cannot be allocated, while its caller,
brcmf_msgbuf_flowring_create(), checks only for
BRCMF_FLOWRING_INVALID_ID. It then queues the creation of a ring with
flowid 0xfffffff4, whose worker writes the DMA address of the new ring
to flowring_dma_handle[0xfffffff4], and brcmf_msgbuf_tx_queue_data()
queues the frame to flow->rings[0xfff4], as brcmf_flowring_enqueue()
takes a u16 flowid. Neither index is inside its array.

Return BRCMF_FLOWRING_INVALID_ID in both cases, the value its caller
checks for. brcmf_netdev_start_xmit() then drops the frame.

Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    Compile-tested only: the mainline driver does not run my BCM43684 (it
    needs the BCA host interface, about 60 patches that are not upstream).
    My tree has carried the same change since November, as part of a lock
    for the ring table; I did not fill the table on purpose to see it.
    
    This does not depend on the v3 of "wifi: brcmfmac: delete the flowrings
    of an AP that stops or goes down", which also touches
    brcmf_flowring_create(); the two apply in either order.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
index 35cbcea0abc9..b75b18f29e33 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/flowring.c
@@ -143,11 +143,11 @@ u32 brcmf_flowring_create(struct brcmf_flowring *flow, u8 da[ETH_ALEN],
 				break;
 		}
 		if (i == flow->nrofrings)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		ring = kzalloc_obj(*ring, GFP_ATOMIC);
 		if (!ring)
-			return -ENOMEM;
+			return BRCMF_FLOWRING_INVALID_ID;
 
 		memcpy(hash[hash_idx].mac, mac, ETH_ALEN);
 		hash[hash_idx].fifo = fifo;

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.1

