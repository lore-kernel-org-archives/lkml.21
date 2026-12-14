Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272020;
	b=j8xCm9fbKjEhXmHjkmTH+4IyLo5EFDpePPb7yvgFY+49p5U6H2yI2ekRrW/SIzcuXZaG
	 NApgUFlbt+4y6pNgOIwcb24/8D8tl0x8ONkbbuv2v+LQ0Zn/DbnQu3vyC/fI87/Mvs0Lc
	 Vr8U+I2q2O2b6oZsgMpqYHiel4R3b8aNuHhCnmccvjNnonBErxTjY/+iHrxydgSbPAoZM
	 AylkoiDpOOEai8/1EUQqw8V1PGs28T9zansYyPnwW/RTcCAjfWJ0hO4JiyiVpyQmS/Q8f
	 qb3mXANIIxxMfMdIT+2wTVOy2/sx/pqsWjnKGwTYq97WJEdqeL1Kv2021OjyLANPTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
	b=GUwLmwd3i9LhjftpGtFATSCF2IEcyU7q4VXCoX9zo2XNboNRzP42X6QpVeZ4KzTonLl4
	 iUSdC1ipeLUdlOH5sZ0cC0Kw3Viv+uu4IqHpu5rkmEYpeSi8AjaMVlp5xJt6OUpGKyYuI
	 FlLR0XR2ZQmDHUozGN/KFwMCzI3fV0Zx3YDKKuTntDf+jZbu2v+AKysrdbDeHCgV17gTW
	 F8exb7+Es+dZuY50nLqOPHWVv0JiUwUJIJL370LM0lfRIByHDIZ9EYrYV2mjdrDKWuf4w
	 plkEE5nD6LCuwFVqtQ18TFINFs0NO5AunutEDNS31/X8gPfvO4xNNqIvT6HloZVkv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A85B606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A85B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5207306eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272019; x=1797876819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=iIa9NhfTSPp1OAPtVni1BorbEjGe1u9YI7fFPhO6z/M0XsOerIPyEGE1ptadC3FIeE
         lxQGP9Uv2MU7+bZSFaQcIXDnMTtZa2mgqNhKQGVHaAXFB2MTiQEpZ4s8grhXq7dQfiJG
         Ind6X/76SADj72b8kCdB2K/90JfA1dSaSJ0Nuv+a6b8q1FnzJJFHEN2JefSzeVkmKXVE
         wzPiFv3KoLFPswa0i70GX6LwYAkanBSnWDjjyVLpARDObDOMRCQvmK+LPkncCTgxS7BQ
         g2MezBSL+YgZPkZpZEum80wL4zneRzYKm6QxYRI2lNf8JZpd0wGmlaN6XI5on7l/zabk
         AL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272019; x=1797876819;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=jeA4S4d9/tIIhgS0o8OmHFe71MjOhIfn2vaXkC1PtXU5J2FN1eyyA+h/yGhxr3gXyA
         Okbvmn2Q6XbPpB5+Tc1onZtutTwvl83YmLILEoBrNWsYHo8W7QIeQPccvKyHbFtK4KEs
         Tb+s4EK5zpQ/LPjvig2ufYV6mPnWnDOY0mKgFmv5J0MG42OPbpgNHI3yBL5iaNvNAVMn
         hlQSOkp+9Rb5Bu1cUkjkjNzTvZDPT6deFQewAary/SsXb7W/z3z5FZp+sRCjaXjBkkMu
         tkC/TlUrQ30launFTvFY5Druk3BcrbXvj1pe6uHJqgyP6Y4tJVx/sdh/BF3G3GzM68+J
         GG9g==
X-Forwarded-Encrypted: i=1; AL+hErEooRQdoeDCxHdQXJjIe9k5gDcxpslWxx32rDhQOwvwoBM3dS0HkD+1WxCf2omGYeZigP/P3GBHcqwhyrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE14SrUyYCMaH9BcDJJGOgHofTKaRG83kWu5dpqlyfx6lNpw/qE
	mGUFzALwsBaiVJ5fFDvcEht0X0SqR2x7zFRzLRIxZoJaVs1uM9Nmwi1W5UmMthN05+8Yu03fsU6
	eIkB8I0HBPg==
X-Received: from dyaz16-n1.prod.google.com ([2002:a05:693c:6390:10b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ec09:b0:386:b950:6ed
 with SMTP id 5a478bee46e88-389f6479526mr10271522eec.38.1797272018832; Mon, 14
 Dec 2026 10:13:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:36 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181336.532457-1-irogers@google.com>
Subject: [PATCH wireless] wifi: mac80211: Don't enqueue skb on stack queue
 before checking sdata
From: Ian Rogers <irogers@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ieee80211_encrypt_tx_skb(), `skb` is linked onto the local stack
queue `tx.skbs` via __skb_queue_tail(&tx.skbs, skb) before checking
`if (WARN_ON(!sdata)) return -EINVAL;`. If that error path is taken,
`skb->next` and `skb->prev` are left pointing to the dead stack object
`&tx.skbs` (and `info->control.hw_key` has already been cleared).

Resolve and validate `sdata` before initializing `tx`, clearing
`info->control.hw_key`, and enqueuing `skb` on `tx.skbs`.

Fixes: ad3d4d3d897f ("wifi: mac80211: Fix a kernel panic in ieee80211_encrypt_tx_skb()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on an x86_64 allyesconfig
build; Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling ieee80211_encrypt_tx_skb() with skb->dev=NULL, vif=NULL, and
hw_key!=NULL: before the patch, it returned -EINVAL with skb->next and
skb->prev pointing to the dead stack queue (object_is_on_stack() ==
true) and hw_key cleared to NULL; after the patch, skb->next/prev remain
NULL and hw_key is preserved.

 net/mac80211/tx.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 77d03251f613..c04c9f1860c2 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -5592,13 +5592,6 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (!info->control.hw_key)
 		return 0;
 
-	memset(&tx, 0, sizeof(tx));
-	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
-	/* NULL it out now so we do full SW crypto */
-	info->control.hw_key = NULL;
-	__skb_queue_head_init(&tx.skbs);
-	__skb_queue_tail(&tx.skbs, skb);
-
 	if (skb->dev)
 		sdata = IEEE80211_DEV_TO_SUB_IF(skb->dev);
 	else if (info->control.vif)
@@ -5607,6 +5600,13 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (WARN_ON(!sdata))
 		return -EINVAL;
 
+	memset(&tx, 0, sizeof(tx));
+	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
+	/* NULL it out now so we do full SW crypto */
+	info->control.hw_key = NULL;
+	__skb_queue_head_init(&tx.skbs);
+	__skb_queue_tail(&tx.skbs, skb);
+
 	tx.sdata = sdata;
 	tx.local = sdata->local;
 	res = ieee80211_tx_h_encrypt(&tx);
-- 
2.56.1.987.g2ec0ab4260-goog

