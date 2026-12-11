Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981888;
	b=wi06v7joplxohYSAAeHoIVob0mI39L5y362KXwcwFDmr7+0RrvkLsTCEeYQgI2OegWxw
	 m2jEh9o9YUxM7dv8c/Bh38/6QC944ZBmVJJM+uBqgAjuWAQXCaJsOMthHIy3URv9aItLo
	 9lirf8wzeJP7wnw8xqCX4WUNzc4Q3+Ywgd0eoPQSsWuwC6cAVE4BXA9efshk7PbQMJ+tU
	 UEJlzO0r+qjRsSdIpDLL8G/mKtddQLCdrrj4yQWkVuSCo/gavibWSNsw6XDRB610BXKWT
	 mEuglPypQS5UzcZ4/sv5iY2EEb6E9w+iHQfIj0lIha3R3spIQwNFnUVctjwfN/Pji8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981888;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=u3fW4kAJE5trRBZi350HJ4KhYnBZjbGOR+hdjg4Bmj4=;
	b=hQSosBPLONByxsWOXaQ/RQHBfGlxwGkm2dKNL0ZSMWeKBk/wi+z01KzG2k8FyqBM/kBc
	 gferjD1Sysz8HNd4jNdIWBzbB28qju/kUmClXm8GBj/8cOMVBcu0XUzDv3L4i//5SU0VP
	 +F8sVWpweJyRZtDFGJzM8S/1ckB4+OSjidAjjBn3Rb8B+aIuvvUt0L0MgLfAFnv/K61rh
	 1GeH2L3r2G9zRO4m3tyxqIVKZ6ctagdIYdaYNmEli98TYAr3DunvagDyiUaaNrk0qlgYY
	 O869ZX/qVHnZfoPWIX2Oum8PShq+JEKwOv9EZe+w2IG6Z2DN6Y2GUvKPdxp+MCQ5PgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aiC2Ogwo;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA965606A6A3;
	Fri, 11 Dec 2026 09:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA965606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aiC2Ogwo
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jm4Ht6kJXzc4;
	Fri, 11 Dec 2026 10:38:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u3fW4kAJE5trRBZi350HJ4KhYnBZjbGOR+hdjg4Bmj4=;
	b=aiC2OgwouWwpdDuVWFafraLqgOYk44GdzaFLAcaePaHCKEty46MUf/9bwKXXosi0SmwQUk
	wQVbjnlw/G0yVZfTIGP88WIQVg9GpBLEJyCWZjmN4fgUF8qiKx90D/Wf/IRS6cOeGS8Lzz
	dQpEwG+XHOClr8ZUcUe1x9FMPaxyB9KR4zwPOVs6Nf/Gb6yGgzYSGIyrrsw0WQcFsguet7
	X1+SkH06+cnNf3MqPFsjp3ZBFwoiXcuqfC60qZUIIU+t73D+eIaoNh65w2T2CMcwqgK0hU
	MRQH4jH46PiAusJN+KRs2JtxcI0UOn24BQMGe+mj0fglFk2w5LVmB0fWlh24tg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: [PATCH net-next v3 4/4] ipv6: keep a superseded pcpu dst working until its holders notice
Date: Fri, 11 Dec 2026 10:37:44 +0100
Message-ID: <76117ed025ec6c2e2d6ec287803709ee7a8e69ee.1796977900.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796977900.git.ralf@mandelbit.com>
References: <cover.1796977900.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm4Ht6kJXzc4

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
unregister like any other uncached dst. Release its reference to the
route right away, as dst_dev_put() did, so that a holder of the retired
dst does not keep a deleted route and its nexthop alive.

Only retire the dst that was found stale. With PREEMPT_RT,
local_bh_disable does not keep another task on this CPU from replacing
it between the read and the exchange, and the fresh dst would then end
up on the uncached list too, where removing its route would not reach
it.

A later change to dst validation replaces the per-CPU dsts of all
routes the same way.

Reported-by: Ralf Lici <ralf@mandelbit.com>
Closes: https://lore.kernel.org/netdev/20261124204623.45969-1-ralf@mandelbit.com/
Signed-off-by: David Ahern <dahern@nvidia.com>
Link: https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/
[ralf: only retire the dst found stale, release rt->from when retiring
 it, drop the comment and the Fixes tag]
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/netdev/4798d3d7c1c63a045ca2e36514367aa1a03bf31b.1796746099.git.ralf@mandelbit.com/
- Only retire the dst found stale, release its rt->from, and drop the
  slot's reference with dst_release as before. (Sashiko)

No changes since v1 https://lore.kernel.org/netdev/f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com/

 net/ipv6/route.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index c77c209afef2..03ecb26c1f9d 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -1495,14 +1495,16 @@ static struct rt6_info *rt6_get_pcpu_route(const struct fib6_result *res)
 	pcpu_rt = this_cpu_read(*res->nh->rt6i_pcpu);
 
 	if (pcpu_rt && pcpu_rt->sernum && !rt6_is_valid(pcpu_rt)) {
-		struct rt6_info *prev, **p;
+		struct fib6_info *from;
+		struct rt6_info **p;
 
 		p = this_cpu_ptr(res->nh->rt6i_pcpu);
 		/* Paired with READ_ONCE() in __fib6_drop_pcpu_from() */
-		prev = xchg(p, NULL);
-		if (prev) {
-			dst_dev_put(&prev->dst);
-			dst_release(&prev->dst);
+		if (try_cmpxchg(p, &pcpu_rt, NULL)) {
+			from = unrcu_pointer(xchg(&pcpu_rt->from, NULL));
+			fib6_info_release(from);
+			rt6_uncached_list_add(pcpu_rt);
+			dst_release(&pcpu_rt->dst);
 		}
 
 		pcpu_rt = NULL;
-- 
2.56.1

