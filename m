Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515273;
	b=YoAZhF4wWYTTHGKzuwnxOFIDaDeYELLnb52qX6LGONe2yzoXB33Jx8RnD4ANNve4qmwE
	 IOSOQdMe9PZ7Pz2hmQoT54WKI8zDRCzoGMGIzS7Ih96Wnh0RWNtKugZv4ckelVDnygloE
	 Hj5FYAdDc+50o/APEOCxI0K/KTpvo04MfDkbDp/DMcxeTLqT2xDMKzbDJgrDBap5lu2k8
	 FfI1Xk6hQ8cFT/06B/iY5f0Swb1zigee/SN+E0PS1nJat1Zp6ouVIEtwpt/XaTe0BIe3J
	 Dlfeftw3S2Tes2qeOJqeUgq+hoVWlWmbGbANJd3pn3T5LW+36k4+a/akAalM8YTKEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515273;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=5ImQuAhMmKo6q8unhJntg9QuRBdEwvjEVBZ3l0Ul9xo=;
	b=VqXX9zITzT3CmB+IJVKRQ6C2Bg2mEl47NsLJljB8nTCtg4bQ3jZYaSliw9soOJtKtUGl
	 lXyV2jNe4ULYfAOYQb9XJXDIniSO7GwuLKszyvsIHv5HL4Va1Q1I+gZkeFCPJRGTGUY4T
	 yTUgrUTH/xXiJxrp1C1kIy0gts/3p+9Xie5w5OtcbvoZ0wodddiKjvPotpgtenGYNOLzt
	 HyMmm/zx+3UxSDVTE/cbPcUJRjvUoUwaDIolhRbg6GaqBNLc67EhsjtZu9dU/ib/nHuc2
	 7HyLq/I/pPLVfH8EHGdYjSTIp2knGkA7aGK25a1GOoIVJoFfUtK//c4CXYk8763xXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=KkEk8GMu;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAED1606A689;
	Thu, 17 Dec 2026 13:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAED1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=KkEk8GMu
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jqsYB0fqpzLmCj;
	Thu, 17 Dec 2026 14:47:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797515262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=5ImQuAhMmKo6q8unhJntg9QuRBdEwvjEVBZ3l0Ul9xo=;
	b=KkEk8GMuqK/glYFFqFnUYLdGKMruPFoR2HYt4AIlcX9iewopWmUTbvgSmk6wOEC2bmR7bX
	ciPgi2AszRB2tg2pGBKHjex7Ua3dm+FVI9XeMt70XFGH2r/j7bWqAdWML6XrH5yyqvaTkz
	e+TcDwyDDZTL+5y/vdlWJHH920EtZZZmk7jCDm+ObCAODGjuBJg60U6H1jJ4LvglvAqJFR
	9hXzPHmbH7Kv/EYQjwmVxoNx8odl4uKChMLp8NBKmM6rRQ1A2I/XoI12jwgJ9PDlVLLwu7
	81Jp9k0OiLCDjDbmscz6woOeDfGBZfxGhifDapV/LLhs5viljtrhBKW7SkEp2w==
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
Subject: [PATCH net-next 0/4] ipv6: follow-ups to the superseded pcpu dst series
Date: Thu, 17 Dec 2026 14:47:22 +0100
Message-ID: <cover.1797513940.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqsYB0fqpzLmCj

Hi,

These are the follow-ups promised during the review of "ipv6: move
superseded pcpu dsts to the uncached list" [1].

Patch 1 advances the generation when a route using a nexthop object is
deleted, as Ido suggested [2]. Patch 2 makes rt6_is_valid take the netns
of the dst from dst->ops instead of dst->dev, which can be pointed to
blackhole_netdev under it. Patches 3 and 4 fix comments that the series
left stale or inaccurate.

All issues were reported by Sashiko while reviewing [1].

Patch 1 was tested in a VM: two routes share a nexthop, a socket caches
the dst through the one that did not create it, and that route is then
deleted. Without the patch, the socket keeps sending through the
nexthop. With it, it moves to the default route.

Patches 1 and 2 address long-standing issues, so, like [1], they carry
no Fixes tags.

[1] https://lore.kernel.org/netdev/cover.1796977900.git.ralf@mandelbit.com/
[2] https://lore.kernel.org/netdev/20261215085143.GA1449774@shredder/

Thanks,

Ralf Lici
Mandelbit Srl

---
Ralf Lici (4):
  ipv6: advance the generation when a nexthop-object route is deleted
  ipv6: take the netns of a nexthop-object dst from its ops
  ipv6: update the comments in __fib6_drop_pcpu_from
  net: dst: fix the comment on a bundle's route child

 net/core/dst.c     |  4 ++--
 net/ipv6/ip6_fib.c | 11 +++++++----
 net/ipv6/route.c   | 28 ++++++++++++++++------------
 3 files changed, 25 insertions(+), 18 deletions(-)


base-commit: da33363d4e38951ff54698117453311a1879ddab
-- 
2.56.1

