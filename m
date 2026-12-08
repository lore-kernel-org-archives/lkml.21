Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746322;
	b=IdKszbOlEjcHNpR6eskLgQUI+Z0WBiIhD+qJ5tj3vY29RNpgUQ2Ig48aPRo4QljzyiVX
	 rtGw3z4DBFS9ni6jjaAUdA2FCTUJAWFOAGFs9c8ZZbF3AB6hp80cJZOdRGGIdykJEaJSg
	 h/H1BoC3wHOdRmniOKtNLYxTaVrvn7m3bgHO4/XTyfbMjkE98MHc0IV2Kiv2HXjowS/jp
	 2KT1kA19sB0rf9bN+gcV9JJuH29xFY1HbC2TrlegAx65JDWkrclAZJE7oeAbZxr5/MU+Q
	 YV/vQq+k/+vbnRR5km3jBxU2jkBY4jtNiF0OtdpFfleYX2lsKB7uL8XOkDKwJlTJLXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746322;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=JwzCKXzR2TvsiKp1D7F+S4TD0RSqTNX/ugKk6Cok1ak=;
	b=ivYiG7S1d60jgmCxZTqD4OxE2L4u1rIrEGOxukhDYgttj267TOuCcX9pyAV+liuwCWV5
	 aWuKz0lslIzaDI/0DM7pKUqpllfwidap69BiDe9uT60jUB/gnLDcMHkrKPEXhoFXWaKvE
	 +CWrZUF78lyVwzGGKXOtEZGmW+c6DJQsL73FrxBxmDLb2Tet94OfmUfm8LUiQ33Yl6xr2
	 +sGBJrfiihdSAYvXD1gBB2ny5k0AriquZVMVEI6cKawafjuoS33sse4WILDvQdGKjHPwd
	 jYXxqxUXABEL7q7EWWqxqngxHtQAo9Ha86l2NfUr2ehBZcWnq19670ItEaFZ4cAdh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=p48qN8kC;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521B9606A336;
	Tue,  8 Dec 2026 16:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=p48qN8kC
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jkP9m5bFdzMJ;
	Tue, 08 Dec 2026 17:11:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796746316;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JwzCKXzR2TvsiKp1D7F+S4TD0RSqTNX/ugKk6Cok1ak=;
	b=p48qN8kCekN1JTmG4KGhccZ29qZb3NUEhWgXubgIXSDPDWgvhm4bgMIGffAB3J82N0A7o1
	1ctL5GVMvWvFKDUE5WrDHQHcHZkuQsYYsGUxIlFCh1xzQ5b9jRFJEYM5UkrQUtZNY90tS6
	4MpV38hfSHdrYI6+jrcz8alPdZBhUV7UuW+MroUZlVIgY+Op+Lna77dzrcFqOq6kODy/ln
	DQuAoNrmFVRDCLMmHC+K+5TL3f8UzaT1Get254KSzJW6VL0HkzwvX6MgATQpVo1dExE+Tk
	kD0iulGZD+C80idFtA11jgjJjX/vkbOmUo/940uj2qrmQL86ukoCs2AbUopj6g==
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
Subject: [PATCH net-next v2 0/4] ipv6: move superseded pcpu dsts to the uncached list
Date: Tue,  8 Dec 2026 17:11:37 +0100
Message-ID: <cover.1796746099.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkP9m5bFdzMJ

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
list. Patch 3 drops the per-CPU dst references of a nexthop after a
grace period, as a lookup without a reference may still use them.
Patch 4, from David's series [2], then puts the stale dst on the
uncached list and drops the slot's reference after a grace period.

These are needed by the respin of "ipv6: tie dst validation to the
lookup that returned the dst" [3], which replaces the per-CPU dsts of
all routes this way.

[1] https://lore.kernel.org/netdev/20261202161942.GA2800642@shredder/
[2] https://lore.kernel.org/netdev/20261201174021.7211-3-dsahern@kernel.org/
[3] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/

Thanks,

Ralf Lici
Mandelbit Srl

---
Changes since v1 https://lore.kernel.org/netdev/cover.1796382820.git.ralf@mandelbit.com/
- Use call_rcu_hurry for the deferred release and mention the extra
  callback per clone in patch 1. (Sashiko)
- Add patch 2, which validates nexthop-object dsts under RCU and
  requires their route. (Sashiko)
- Add patch 3, which defers the release in fib6_nh_release_dsts.
  (Sashiko)
- Move David's patch last, after the patches it relies on.

Changes to patch 4 since David's v3 [2]:
- Drop the slot's reference after a grace period.
- Drop the comment and the Fixes tag. (Ido)

David Ahern (1):
  ipv6: keep a superseded pcpu dst working until its holders notice

Ralf Lici (3):
  ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
  ipv6: check nexthop-object dsts under RCU and require their route
  ipv6: drop the per-CPU dst references of a nexthop after a grace
    period

 include/net/ip6_route.h |  7 ++----
 net/ipv6/route.c        | 49 ++++++++++++++++++++++++++---------------
 net/ipv6/seg6_local.c   |  2 +-
 3 files changed, 34 insertions(+), 24 deletions(-)


base-commit: e183d19afbcce1846e2ae2b3055c7f084c81cda3
-- 
2.56.1

