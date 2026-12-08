Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746333;
	b=h7+1/mIJste5xdsAumMr+Ku0omzSXrNiKRj40aXMC5TbSdgusifY5wXONoKsDDAmFm5t
	 7fvgrBLVLiKCeeRRVoCOpEl4ZMNVZNyTgcuubKLgmT95HcoReMNeUuIXo5MkSHiCGbzLo
	 dc0F7gQBaMW5Nng2o5II9Ts+Srli4Cvci/MJ4SuHuZrWRfOJ1YqyHc99Q6p3KoXNJouYD
	 /oUfDfVHabjb2shAuoqDxAML1JyZPQ1LkK1THselJK1nfol8k2BsrOcbqJ/sO4w/nSzPN
	 kftelIMsCdn/J6cbpXSWEcTSHFQ8aRzY6IWFrJvrqRdhJxdCPcb0vQsVWiUXuA+yIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746333;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=BDZuzU06VrgynRIkPycrUNQrUskyWso7FnZ9DjhXg2Q=;
	b=RUI4DP1DHWBrIRgb17l8ij/TBlZKfCLiXFBa16VwKedAg1R3hkQWnIFY96SgZHyRs3n1
	 SWkQ1h/CQCvJVFTwWC/lUsHUvnAkP2A02Y9SElOv/9+/o/ua3jnBfKRe7Ob2q5Yx+UCX9
	 ho3Qdy/WdBLgYFN6L8H4o90vUf8/7Zux0s04gS6pmOmX+58Gx4fYzKaWD+UY1vuowv7Qp
	 P4nsxqUGeYO2PmoyF1zml3rz9WeHZbmUtoBNqYjH6YEMg3ux4QTaIkuUshcqAALopoPuP
	 w55Vb7X256wNI4ZvpEPu0rS0b3SwqKLOHtfRJY8okh0MQF1isXUe7/Oiu4El6QUtpNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cu8fa5O6;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9753F606A6AB;
	Tue,  8 Dec 2026 16:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9753F606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cu8fa5O6
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jkP9t6SRNz5wpJ;
	Tue, 08 Dec 2026 17:12:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796746322;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BDZuzU06VrgynRIkPycrUNQrUskyWso7FnZ9DjhXg2Q=;
	b=cu8fa5O6kRxkZao6Nvuv1U2SfSFwD7rYA8zX68zstDsrmoV559R+2zeaBtv54gUIy+CxGI
	ZEi8MZpFOzRN9BiaACWJMHl5uO4yME5bqhz2zfXaRV7cSKB1IEWIYpT1AUG7iMIURSwV5x
	fsI9/8yNgjsLNrW/tMFcmLWwaFCDEo/oi9OSJDGYNOe9+seDlP6JYR911Ehvchl70m6k4h
	7F/y8fnJN6ZKgNocQMfvP1N8bNyvzm4YcsbyYHdAssBTCFESA10bW8U+yrb3c3MZYmpZhb
	t8+ECxJkm/1nuoefIqR+GBZ+BZtnlogBuDvX6jsl7FKRWVRtA2U14igfsCY/kA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next v2 4/4] ipv6: keep a superseded pcpu dst working until its holders notice
Date: Tue,  8 Dec 2026 17:11:41 +0100
Message-ID: <4798d3d7c1c63a045ca2e36514367aa1a03bf31b.1796746099.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796746099.git.ralf@mandelbit.com>
References: <cover.1796746099.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkP9t6SRNz5wpJ

From: David Ahern <dahern@nvidia.com>

When rt6_get_pcpu_route() finds that a pcpu dst of a route using a
nexthop object has been invalidated, it takes the dst out of its slot
and calls dst_dev_put() on it. That points the dst at the blackhole
device and makes its output a discard, although the dst may still be
held: by a socket, a tunnel dst_cache, an xfrm bundle, or an skb that
has not reached dst_output() yet (a queued or NFQUEUE reinjected
packet, async crypto). Those packets are dropped, where the holder
would have noticed that the dst is stale at its next check and looked
the route up again.

The dst does have to be detached from its device when the device is
unregistered: it is no longer reachable from the FIB, and a holder
such as an idle socket can keep it indefinitely, which would hold the
device. Put it on the uncached list instead. It keeps working until its
holders let go, and rt6_uncached_list_flush_dev() detaches it on
unregister like any other uncached dst.

Drop the slot's reference after a grace period too. A lookup with
RT6_LOOKUP_F_DST_NOREF may have taken the dst from the slot without a
reference, and when the only other reference is the child reference of
an xfrm bundle, dst_destroy releases it with dst_release_immediate and
frees the dst under that lookup.

A later change to dst validation replaces the per-CPU dsts of all
routes the same way.

Reported-by: Ralf Lici <ralf@mandelbit.com>
Closes: https://lore.kernel.org/netdev/20261124204623.45969-1-ralf@mandelbit.com/
Signed-off-by: David Ahern <dahern@nvidia.com>
Link: https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/
[ralf: drop the slot's reference after a grace period, drop the comment
 and the Fixes tag]
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
No changes since v1 https://lore.kernel.org/netdev/f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com/

 net/ipv6/route.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 286b867f4055..715f3fd631f9 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1499,8 +1499,8 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
 		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
 		prev = xchg(p, NULL);
 		if (prev) {
-			dst_dev_put(&prev->dst);
-			dst_release(&prev->dst);
+			rt6_uncached_list_add(prev);
+			rt6_dst_release_deferred(prev);
 		}
 
 		pcpu_rt = NULL;
-- 
2.56.1

