Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515274;
	b=MzdDCuMl86M52Cs0pqC5hSANiwJ0tWPy+8n/6ZYNko2YvnUp0SLK6DH1DYAKR9hMp6Ho
	 WvwfayKgkkRZJiN8j8tc820WrJUZkDSTw7OUt8Bsr9WWPOtKpGtXYLfkjrfo877YPnm9S
	 TzULStdHXrZY3QLQR2g4TTcAKc5HFhdc3jXUGJdUJDBfWdKG3tTA0Z4ugIvKVdq7IQSBd
	 hnpHZQkKpi9zkynr0hkvuBJmFRCm9SRarP7Ofb1HfTT2vmT91BgIMnlW1QkKvTOo4D6eC
	 Qnv5BCWMLJGKQ3XpP9YT8qIJZcY6ML1v9vuM9kbHWrI6YBY9OqXgeqdL3vxRGD9fHtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515274;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=2vV/XFbgfhlWsTfKAUZ27+3S+OOMfoExNHIE1J+x378=;
	b=WVbWFjW5comfVLSSxbBq234TkXr+R9sa717niXIAzbxlX1AL5A4TgQysnXfW5981L84r
	 ylS+ykCp31TTCBCHotovwG0nKSk9dZpsSXrrqBmfaNyANJq62c8zf091uGR3phgDiYW0a
	 V46J6aRjWi8P+U5uA6hrH+JMVmTrNCyDWk6w9f0EyNEvtL6+0EC/LQ4O0VBVM4tH/eGBq
	 9d/Tki8+sSN7zJ2/R0ACo/PsSuZVK5f1QgqLzRpm/p/vU+0I/GMzEiZr1ZHx1no7Y8T+0
	 F+lkRJB2ZoG3/87c78q26AAXG6c5r+GkomUNJOkhkj6ehJdvBUd9BSJxSo3LcslHOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ANnjbmAQ;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5493606A32E;
	Thu, 17 Dec 2026 13:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5493606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ANnjbmAQ
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jqsYC3jfDz3y4F;
	Thu, 17 Dec 2026 14:47:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797515263;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2vV/XFbgfhlWsTfKAUZ27+3S+OOMfoExNHIE1J+x378=;
	b=ANnjbmAQhoMtzE7f3DbhTtb7VaciskdhIyNw2998hKMlEhw8RIVnjmtiej0LAHqC2e3r5J
	/4Vi5xhCZEpXbW5IGddcsCex/u71AkSzId6GULRoyOAZqM/wsV8QL7hZF8p6XqJLybuj6Z
	hTrCq3XKJCz0qchZ8aaEO2P19y5HyyTZZlZ9S1bNOhuhUa1MxFCeae4m8LmGsZJ3clSj8F
	DOzYjHEHyvwVU5ZCq/3Xc5fYoJ3766pBRmERhAvOcIUztWy0z0BCW9c7zMpRGNAOJsBMyK
	N5lFEW+kYeESCT68kdP2v4EYKvlOrxjFEBWWQN/mQlGwCSriJ4+e3rBAuUb7dg==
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
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next 1/4] ipv6: advance the generation when a nexthop-object route is deleted
Date: Thu, 17 Dec 2026 14:47:23 +0100
Message-ID: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797513940.git.ralf@mandelbit.com>
References: <cover.1797513940.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqsYC3jfDz3y4F

Routes that use a nexthop object share the nexthop's per-CPU dst cache,
so a single cached dst can be used by sockets that matched different
routes. That dst is validated by checking that rt->from is still set and
that its sernum matches the netns FIB generation (rt_genid_ipv6).

Because rt->from can only point to the one route that allocated the dst,
deleting any other route using the same nexthop leaves rt->from intact.
Adding a route advances the generation, but deleting one currently does
not. As a result, a socket that cached the shared dst through the
deleted route keeps sending traffic through that nexthop until some
unrelated FIB change happens to advance the generation.

Advance the FIB generation in fib6_del_route when the deleted route
uses a nexthop object, matching IPv4, which flushes its route cache when
a route is deleted.

Suggested-by: Ido Schimmel <idosch@nvidia.com>
Link: https://lore.kernel.org/netdev/20261215085143.GA1449774@shredder/
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 net/ipv6/ip6_fib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 7a13e813ea44..9215faf5f8c8 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2079,6 +2079,9 @@ static void fib6_del_route(struct fib6_table *table, struct fib6_node *fn,
 		fn = fib6_repair_tree(net, table, fn);
 	}
 
+	if (rt->nh)
+		fib6_new_sernum(net);
+
 	fib6_purge_rt(rt, fn, net);
 
 	if (!info->skip_notify_kernel) {
-- 
2.56.1

