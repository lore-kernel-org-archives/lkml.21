Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981880;
	b=O/5nLxf5wQ6yg6SiiAiKOVc2WOBKRDrlxgt7bJiLErZfwIGn4GyVk4HPDU9wVSQFvA5q
	 QJd6Fjfy1xcKpB+tnovUWAbmSxQkYs2cLmqKAKDfam3hJ8Yf2t/YaL2tEWEZ5Xvxn81SJ
	 tI/qXYeZzhdOpxKcW1+heLEhdD1B7I1N4CK7zF4BaiKaKHb0gpxVRvbL+w/Zj+vohOUis
	 uXUj0jvLukafV1LSeQbBchBhXj/+zA4Hs4UzgHaD7FVcA+qDUM29fGJtDeGyojRax+K1v
	 h3ScTwjENCs6xr2Tx4yiqn88BHA4tWnGeuEBaBPesg+5QwK6Jgckem7Vh3YBD+cfhJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981880;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=cUQJ/MqAe+MXrY62rsPljHKgm64640MQ0zqZbyTyL+Q=;
	b=jHz8vNJon0d5iSJU3Xvzwj67eRWb0PVqePzDkSXOkXsNZ452KHyXVoJjt1jvzp1FkcZ5
	 JspTkymnwPt6w25YVt9Z8RPJAeKvtiF5AWlXsb0u9HTc18IX2pHRgfhDUOfwAu02z2HPF
	 t2bQFXZiH8xN7mdvvFuO/j8qLYiGswaJJ+r0FkMgR4YvrdukwfZb/m9Y8wA4Zav0OZbu4
	 4vbJNukgfkfLowJeSdSeb/c0mDGlUM5FXq5B8Ow8Igwr1XTdfYjrZYx/bTnT5W93tfDMv
	 v+/MypCtZLiiLcxSs9DDfIYTmqpi0ktJZka9W4CL3GTnCNJK5hUgv0whEVUY+0/HFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=NqZoLFxL;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26707606A330;
	Fri, 11 Dec 2026 09:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26707606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=NqZoLFxL
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jm4Hm4QZBzLlpk;
	Fri, 11 Dec 2026 10:37:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796981876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=cUQJ/MqAe+MXrY62rsPljHKgm64640MQ0zqZbyTyL+Q=;
	b=NqZoLFxLOwqe3pGBNOSgkfyPBX2yM7I/YW3RIVXVUudXTahLzqyNhXUutjSc4qvMTAv+V7
	NpQLOxDVqPIVfCGkzjSz4uWQBpKE53knhZDWDbLf86e7sEoIdspi4guc0en++YuB6N0D92
	l9bCIPWNCqb52j9bE83kwznL56twJXcHzFFCiLRz0S82Mrph3s9o1rlQ3Ke5EYubaNkNAc
	mOZAXgIfod+lMFsc7p7lete67qvoWW87iqedE03lxErASkudKgyyJFTQy/1uP/ac+djYiy
	pT0rakGz3wC+mRxCOpgzYzJFYi/3QItQG1cl0sw5TaCzcWY6BDdChdEHuOK4kQ==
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
Subject: [PATCH net-next v3 0/4] ipv6: move superseded pcpu dsts to the uncached list
Date: Fri, 11 Dec 2026 10:37:40 +0100
Message-ID: <cover.1796977900.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jm4Hm4QZBzLlpk

Hi,

When rt6_get_pcpu_route finds that the per-CPU dst of a route using a
nexthop object is stale, it calls dst_dev_put on it, so the packets of
holders that have not checked it again yet are dropped. IPv4 fixed the
same problem by putting such routes on the uncached list in commits
5018c59607a5 ("ipv4: fix race condition between route lookup and
invalidation") and ae89f2724db1 ("ipv4: route: don't blackhole in-use
routes when retiring fnhe routes").

In IPv6, membership in the uncached list also tells the callers of
RT6_LOOKUP_F_DST_NOREF lookups whether they own a reference, so patch 1
bases the ownership on the flag alone, as Ido suggested [1]. Patch 2
validates nexthop-object dsts under RCU and rejects them once their
route is gone, which also covers a stale dst flushed from the uncached
list, and lets the lookup replace such a dst in its slot. Patch 3 makes
dst_destroy release the route at the end of an xfrm bundle after a
grace period, so that a lookup without a reference cannot lose a route
that a table released right away. Patch 4, from David's series [2], then
puts the stale dst on the uncached list.

These are needed by the respin of "ipv6: tie dst validation to the
lookup that returned the dst" [3], which replaces the per-CPU dsts of
all routes this way.

These issues were found by code inspection while working on that
series, with LLM-assisted review, and Ido pointed out the ownership
race. The drops that patch 4 removes were reproduced in a VM on the
equivalent eviction path of an earlier revision of [3], where a corked
UDP datagram was lost, and IPv4 hit the same problem in production. The
flushed dst that validates again was reproduced by Andrea [4] and is
fixed by patch 2. The other races were not triggered at runtime.

These are long-standing bugs rather than regressions. Fixes tags on
net-next patches are for problems that only exist in net-next [5], and
the review bot's requests for them on net-next patches should be
ignored [6], so the series carries none.

fib6_nh_release_dsts keeps detaching the per-CPU dsts of the members of
a replaced nexthop group with dst_dev_put. Moving them to the uncached
list there is left for a follow-up, as its teardown caller has to keep
detaching them.

[1] https://lore.kernel.org/netdev/20261202161942.GA2800642@shredder/
[2] https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/
[3] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/
[4] https://lore.kernel.org/netdev/20261208192722.f316f07c1d74f17f9424d7d8@uniroma2.it/
[5] https://lore.kernel.org/netdev/20261202160249.GA2795090@shredder/
[6] https://lore.kernel.org/netdev/32654b3f-76ba-4830-b351-1bfcf93cf740@redhat.com/

Thanks,

Ralf Lici
Mandelbit Srl

---
Changes since v2 https://lore.kernel.org/netdev/cover.1796746099.git.ralf@mandelbit.com/
- Allocate the uncached FLOWI_FLAG_KNOWN_NH clones with DST_NOCOUNT,
  so that they are not counted against gc_thresh. (Sashiko)
- Check rt->from in rt6_is_valid, so that a per-CPU dst whose route is
  gone is replaced rather than handed out again. (Sashiko)
- Replace the deferred release in fib6_nh_release_dsts with a change to
  dst_destroy, which releases the route at the end of a bundle after a
  grace period. This also covers exceptions. (Sashiko)
- In patch 4, only retire the dst found stale, release its rt->from, and
  drop the slot's reference with dst_release as before. (Sashiko)

Changes since v1 https://lore.kernel.org/netdev/cover.1796382820.git.ralf@mandelbit.com/
- Use call_rcu_hurry for the deferred release and mention the extra
  callback per clone in patch 1. (Sashiko)
- Add patch 2, which validates nexthop-object dsts under RCU and
  requires their route. (Sashiko)
- Add patch 3, which defers the release in fib6_nh_release_dsts.
  (Sashiko)
- Move David's patch last, after the patches it relies on.

Changes to patch 4 since David's v3 [2]:
- Only retire the dst found stale and release its rt->from.
- Drop the comment and the Fixes tag. (Ido)

David Ahern (1):
  ipv6: keep a superseded pcpu dst working until its holders notice

Ralf Lici (3):
  ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
  ipv6: check nexthop-object dsts under RCU and require their route
  net: dst: release a bundle's route child after a grace period

 include/net/ip6_route.h |  7 ++--
 net/core/dst.c          | 12 +++++--
 net/ipv6/route.c        | 71 ++++++++++++++++++++++++++---------------
 net/ipv6/seg6_local.c   |  2 +-
 4 files changed, 57 insertions(+), 35 deletions(-)


base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
-- 
2.56.1

