Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745240;
	b=iqThwQ3rdk5jDuB+AevZnav5E/wu957wcSoCgX1wUqdzSa+WYPtEiGL6d1+NaPSTubrM
	 hPqX8J5vAT6uPSnF+cTxnUrpTOM3e+hPcaDpbYwO32Y8ESFUeMXNAq1osgtVl5qDhJxn6
	 y2RZUEQBBuyV8RRYR4ww8BAca+IapGa1J/yq22VYn5qe4fhQfAxcynFoupYR+0U7riCTX
	 Zpczx9Ja8a1AsYWau3xbwP1sTeHuU/LRXadMwxL0G6eUSTYP1aBMTHztcjnIb4QRm0elM
	 +vpIFtoqdJTiYik0nLjcBhCMAP5yXAjhk5T1Cky+IfF5npPdZkCrslXXabh3FgSFdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745240;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=3v5s+Ltk0Snh6dew46vlltNiYPZhwgJRFxibNDw6zDc=;
	b=xlUxbaYw+xy5ZpoMtZo5q2NycL0SkJtk8haLebaojwq8+AyZhYuVuIGKrXXJsMkhTb9c
	 kb1lfj+GLKDfn04ct/znI3hc8vi0xdnJ46f5u8NXMhySAl+L6aJ+DLypgBe00HcEr0kvK
	 RC1z6WYojE+LM795fBBLoWbem0c7WvElbnxYpUAKESyib3ZiupQXPkKcmK0LdjJ/eI04w
	 Y7o6Bo4GxxxEzxSULhdmAS8eM9v2d9J+g/+D7Ea5pVZq2XNOiU4bxEaxFkkGd+08FYN2t
	 Xt5UPPeI9k4RIB76NxC/RWtCF4t0lMeSaR0afKN7dUJWqt6ow/2aPwz5aPXZcVL0MNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=iPT8UfGh;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF90E606A335;
	Tue,  8 Dec 2026 15:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF90E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=iPT8UfGh
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jkNms5M34z9tj4;
	Tue, 08 Dec 2026 16:53:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796745229;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3v5s+Ltk0Snh6dew46vlltNiYPZhwgJRFxibNDw6zDc=;
	b=iPT8UfGhYqgwkGPCbVjb6MX30EYlp4m7SShLkL15ogquZpqxGLCgBqGMRzhXsz7HGf/qXO
	x1KZ4WVZQE7Q2s2P7BCOl860D6+OnpIqwt+SIu4s2Ex1W1FIkSd0l4LmkZ1OHqNdMp490l
	00zZPnIKjGvNJKmFiONJ8xvcVZlZbtgxLg3z2+pLzYZ0Xndbi1GUqTn4QHo+WUwSqf8G4d
	/GKT6MuFgp9jRSsCDN/xgw+L5wIMQheTW9Tp6U96org/vD4y3KeQGnApWXFqLG2IgbDjF5
	lKBaj3KausqRTEy1QW/ydvzShWavmAd45Ix5/Mulaccvv+YxZQ0zLugPIljq3w==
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
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next v2 0/2] ipv6: keep fib6 node serials from going backwards
Date: Tue,  8 Dec 2026 16:53:36 +0100
Message-ID: <cover.1796737684.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkNms5M34z9tj4

Hi,

Two writers can give a fib6 node a serial older than the one it had,
or one that fib6_new_sernum never allocates: ip6_link_failure writes -1
into the node of a default route, and fib6_flush_trees allocates its
serial before walking the tables, so it can overwrite a newer serial
stamped by a concurrent route change.

Validating dsts by comparing serials by age, as Ido suggested [1],
needs node serials to only move forward, so both writers have to be
fixed before the respin of "ipv6: tie dst validation to the lookup that
returned the dst" [2].

Patch 1 stamps the default route node with a fresh serial on link
failure, and patch 2 allocates the flush serial under each table's
lock.

[1] https://lore.kernel.org/netdev/20261203153447.GA3201592@shredder/
[2] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/

Thanks,

Ralf Lici
Mandelbit Srl

---
Changes since v1 https://lore.kernel.org/netdev/cover.1796382778.git.ralf@mandelbit.com/
- Drop the fib6_table check in ip6_link_failure. (Ido)
- Keep the previous table's flush serial if the counter has not
  advanced, so that a flush still advances the generation once. (Ido,
  Sashiko)

Changes since v5 of "ipv6: tie dst validation to the lookup that returned the dst" [2]
- Send 1/4 separately, without the Fixes tag. (Ido)
- Add the fib6_flush_trees fix. (Ido)

Ralf Lici (2):
  ipv6: stamp the default route node with a fresh serial on link failure
  ipv6: allocate the flush serial under each table's lock

 net/ipv6/ip6_fib.c | 14 +++++++++-----
 net/ipv6/route.c   | 17 +++++++++--------
 2 files changed, 18 insertions(+), 13 deletions(-)


base-commit: e183d19afbcce1846e2ae2b3055c7f084c81cda3
-- 
2.56.1

