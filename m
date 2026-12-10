Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890369;
	b=Rhkjv6roc3T6MO0xoT6djkqhgTYyDMPOZaYxdK8nuCeY9MhGqr/bjS/SAALUTfGZW7F8
	 qejJjSys479j7phFhpB5kLHUS7yDSyoLDNXkX02i3wUiBTtgw+FfPIgqQd+hGapO9XOPC
	 jn8e+fGJdXwR0qlj4ioamM+B6jYmlAbta7M1TdjsM9/2QusIxHCwUN5E6DOfbjzow3pM5
	 XtvRrG7vKy52TLOINCETrRk1OSpkczBxskq+QzTOGUXb6M4+OYV5vevUhB7wbvb93Nk1V
	 v+hSSSHPmkfNs4SXmhUi2XV9X/3LmpkdO3Yk6brZcO3dZdB6SYVSnamMOQlugc8l80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
	b=UbIDVyBRtRkD4+QhK2SDLo+UF98IV1yY1OAt4lYbddtw5IHtO1UIavh9OG8CBym6Fzfs
	 DfcbwIHjf7Rrj0K2I/f1wSFLrhV6ndDpCol1H4jm4jfh85pmZxtx22AZGjseZSl9Kj8I+
	 MSBXC9dkKO6J/iN7ANl5Cwm5TEaHotDJC0gqtdgSr+5u5b3VjAiQUkc7ns2Z1tc/z2cWn
	 /eo0lFRxFJvtoGI2nPMYiNAkADNE+OtdTZU+QjRIP6AK89N6sWHacsbNlWwqju0lfKJzw
	 9eg0IAu+LLgdTcTNTe3waGZJE8Qy3+WyO5NOxaUJ8mzoIXiStuZqwQ8d/5oRoFl1Olw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzhsfZja;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBDF606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBDF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzhsfZja
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e2ec4b42so2022617b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890367; x=1797495167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=jzhsfZjaX8w4y/8QPtEP+wAXGfI7AnyeUCYgaV7e3tXu2X9/p77OgMvNzLdbmFo/9i
         E0aG5uMxePlPrsU9O+epihWbcHMuQO0SV7hFblIkBAMeWaAatl71OBKcWGpcCdQnQklW
         YHBbHCYxc4yEFpV22ByXPKGD7IiVdikasHXivhHy18HXIewzh2kVy91YXONK7iLB2PYe
         fQbNoJBzAvTVqAWE+PuPFahw+El8OQcl6lgqO74w9CcxJB+UbWeotufauz9U6XBQSLgM
         IlacL04A4NoKFqBANmlCNP/WSFkG+we/EjNyhe9cMM1iN6VjRSdOlgFxjcJYzTLFsCrJ
         xTtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890367; x=1797495167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=FeOnXL2n+TqXTSE+KxD0eRb3U3mHDefwmL4+uGgnebub5uzBV0AuSapy4esKsaSqk8
         bTmsvcD6Kj/Bj0rBMxtQ4HKb+adqLrLPfwvi7+TLwvp32HSXmpCkYdsq49qra98Esklt
         nvgoJegCaQaKq28oA9JppMd6HnWT12CYx3xAFBPOJjJIim6VaTTNYKabPbwJ0+8ZSy8U
         2q4baf34bJFUlVG4QtpksNLf0g7DSDCr45KUoh8NnMyyukxPblbEH9s2aN2Qp5S1dc9x
         ElJ73FmGnpE9UeR9LQkHrz2F7JuJNp1YkrRh5UUF02eoDognmk1s8PmQ/FoZWg2M3GjL
         UjwA==
X-Forwarded-Encrypted: i=1; AL+hErGcs0ghKIPtoJ7wLeLNUGljwz4Na+YBb0iar8MVu0TTuS44SF/Qk+gmIhKIqCVcB0UK3MK61aLaUv0GW9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z83F6sHa64aSWVaRdQrSXIZD+1/icjMRN8FidV3Svbxv8MzoOQL
	5zrOSMCkBqkslnthnzpMDzGliXZLTsYEWqy032SvZxdKk5006RIurWj5
X-Gm-Gg: AZFdTZfJvZbLaJ2Nt9xBMSs/7BIMtxINJsAb90+SgVz1kwS1KKvx2RPo0FYLvzqcGLH
	RGutK5FMokOQYp5Z4+FA8HIts0ExOgX7FLC1qT37LcBB8HQ/48nbdutuZOYU/ME3iLy3z1X2bys
	+4wjDokK8JZVCNHEcHssmPRkQ5yJiphie2teLx0wfyXxQ0IYZAyCMdjUssd7W9FBpLnK81dibyX
	orC2wBPL/r7Z+E1dNZM73RZJwKx9jJeODK6WDgiBrVtzVF72AE3EjjGlUfJFCJNESUaDSi9sSBY
	5PlCOfVtJkG/i1AwnfrHd+7sua+X/JlKbmqRXS3hLOCtk6TuKZOek2SWLktvLiqtN/rkAPYiETo
	pUpoGwrNNfAPeyS7hIOzcG7ii4Cn1xjPK4IEdyzBbs8DQfYpi1GgALb5vi7IdwxVxdfdlIrmJKs
	0wxR0rEVamxwr1tFYi+IiIR5QNaZlUfQz5CLtoJd2sfGtXYhWWMahOUXc/ebKK5VIrIDG52eYuz
	A07zq4mSPe7z83/GkWi9NvAUPuR8ufcNYtW+hhpntI2+vl3xIaqjjiRyGz+P16DCSvL5IsE9ued
	WPdxAQD3CxdY8KVhxBBXK+vL3F6lKzHUNkl6bGzJBqFkfZjzRRyTfkazYWidVkRzA0+jpFqZBZH
	QGqIfYGzkmbcUbE1Hlyb1O9exOTWWQ8o+fh8QPaJuJ+/O2lm2CjiXDZJSD9t2UI5NMToYWWYvOi
	YkT/Km2LbowCOGGiMsihJOyxmhLfwpzhGk3banEytuIdMdiWB3EpjtLMNUXJIq3bfkSE0YT4u5z
	g0ulHPTi75LWmG6lORiFtXxFoXv3RxcdMzLRg==
X-Received: by 2002:a05:690c:6991:b0:8b3:90df:3952 with SMTP id 00721157ae682-8b735af2540mr22984027b3.30.1796890367215;
        Thu, 10 Dec 2026 00:12:47 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm21281797b3.8.2026.12.10.00.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:46 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Thu, 10 Dec 2026 03:12:07 -0500
Message-ID: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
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

When ESP encryption completes asynchronously, esp_output_done()
calls xfrm_dev_resume() which accesses skb->dev to pick a TX
queue and transmit.  No reference is held on the device while the
packet waits in the crypto layer, so if the device is unregistered
and freed before the crypto completion fires, xfrm_dev_resume()
uses a freed net_device.

This is reachable from an unprivileged user+net namespace using
software ESP states with asynchronous crypto (cryptd).  No offload
hardware is involved.

Fix this by taking a device reference with dev_hold() in
validate_xmit_xfrm() before calling the offload xmit that may go
async, and releasing it with dev_put() in xfrm_dev_resume() once
the device is no longer needed.  On synchronous completion or
error in validate_xmit_xfrm(), the reference is released
immediately.  On the error path in esp_output_done() (both IPv4
and IPv6) that frees the skb without calling xfrm_dev_resume(),
the reference is released before kfree_skb().  When
xfrm_dev_resume() re-queues the packet to xfrm_backlog because
the TX queue is busy, the reference is kept until the backlog
retry successfully transmits.

The receive side already handles this correctly: xfrm_input()
takes dev_hold() before the async decrypt call.

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Fixes: 95bff4b580e7 ("xfrm: Allow to use the layer2 IPsec GSO codepath for software crypto.")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 net/ipv4/esp4.c        | 1 +
 net/ipv6/esp6.c        | 1 +
 net/xfrm/xfrm_device.c | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index ae701561d9f1..e3b1dc584b1f 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -229,6 +229,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index d654f0f44238..ea31eed136a2 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -266,6 +266,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index f153bf695b9d..bc33fdba7561 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -179,15 +179,18 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xo->flags |= XFRM_DEV_RESUME;
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb, esp_features);
 		if (err) {
 			if (err == -EINPROGRESS)
 				return ERR_PTR(-EINPROGRESS);
 
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			kfree_skb(skb);
 			return NULL;
 		}
+		dev_put(dev);
 
 		skb_push(skb, skb->data - skb_mac_header(skb));
 
@@ -203,10 +206,13 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xfrm_outer_mode_prep(x, skb2);
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb2, esp_features);
 		if (!err) {
+			dev_put(dev);
 			skb2->next = nskb;
 		} else if (err != -EINPROGRESS) {
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			skb2->next = nskb;
 			kfree_skb_list(skb2);
@@ -495,6 +501,8 @@ void xfrm_dev_resume(struct sk_buff *skb)
 		skb_queue_tail(&sd->xfrm_backlog, skb);
 		raise_softirq_irqoff(NET_TX_SOFTIRQ);
 		local_irq_restore(flags);
+	} else {
+		dev_put(dev);
 	}
 	rcu_read_unlock();
 }
-- 
2.56.1

