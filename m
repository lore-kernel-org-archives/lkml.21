Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809262;
	b=zw3CyHFnhMGk/iiNbPqb2ydNACnH5qO5wBXpSq3YfBoIYAq+ZGOwNHC7pdkR+gOGVilg
	 1ii+ogmsCl6tsuGyBuSvQJvEriVYi3UUZgtlDHACjfUr1QBUjlIDHhi+wGn6vnnIlqOre
	 okv+5MqAFQm5tHMunO0G0SbD9oYZ8aJvPk1pQoiV/bQtFE+XT9jLr5aSyVmY/u6C0LxO3
	 zhVPGx7tN2xdFH1N17WbE0SyFQR83NrtBlpwzL81aCV1QFdYGPyI43zWc7bil6dDp8OlB
	 Zyr3hVUBteGQTz/YlxWGo/WmwQOqPCJalAZ/Cl/qbutYQyox278CEW4BU1USo16DFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809262;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Anhgawo59gQsXc2kl+mLq2DN2H6fvAqXMSBbdObBkVU=;
	b=FYW8oMqI7KNnIwetjYQek89BEWsvx5V5B/Hmx+OifE5/ul199FWkE0/SOk+msn0ZYW/k
	 4/p7lc6W+J2MZYWXMRqDUvPSIbMfOehEfXtbRp2dmfHDunqpS6Xx4K9zhkQmTC2e+qlFY
	 17N98D47WMtOSAFUmwNopG4CwUlacaFWvbpXO90BrBzk4HLqrkU0a/jh4IlI7MWPbWUA/
	 wAPiOmWMDYN1XPt5WW3kZHMXi4k/nAB2S96KJTr/0vK7r3LQxWsiEQYl7tvHFFyJNyEDx
	 7M6b+QkRlFLpDuoGJuFyeH39RfwaYLICG+q015STx0f5r0F92qMlU8IH7YmpDU0KY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="b/5hZ0i4";
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99579606A31D;
	Wed,  9 Dec 2026 09:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99579606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=b/5hZ0i4
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jkrS13x97zFqsf;
	Wed, 09 Dec 2026 10:40:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796809249;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Anhgawo59gQsXc2kl+mLq2DN2H6fvAqXMSBbdObBkVU=;
	b=b/5hZ0i4mPlGHuARlLTDlgjdfUWBnONlpgj2jnSLGpKO65VIlB8EyLBWbikJKVO8czq17u
	mYShZZgbx/HFGihoBTVepQHEumoSQNjTcvTGvW3Yo/FpEvOJ2vL4sDxAOxAalHZSkj4YLm
	Krk5f3IQajGsoHntntZ96vXBUPwA4uYquK679+t2J4Z+2ZQs8P7T+N/j0mv0G4tBqvySkV
	m1s0NW7golVwK6564L7AKc6oxoTu5ophxq9TrCGZ36QNQULktBxqbESd8/wOUIGsYWdulu
	AcI07qswXppHL/tP6PWv7f9uDbisbZTxTShBOiZtQ+epdOEfGC1Qc04cUAC5+g==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	David Ahern <dahern@nvidia.com>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Andrea Mayer <andrea@common-net.org>
Subject: Re: [PATCH net-next 2/2] ipv6: keep a superseded pcpu dst working until its holders notice
Date: Wed,  9 Dec 2026 10:40:38 +0100
Message-ID: <20261209094041.165932-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208192722.f316f07c1d74f17f9424d7d8@uniroma2.it>
References: <cover.1796382820.git.ralf@mandelbit.com> <f595ecd06c4bb9dedaedaa5205b05bd46702d837.1796382820.git.ralf@mandelbit.com> <20261208192722.f316f07c1d74f17f9424d7d8@uniroma2.it>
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
X-Rspamd-Queue-Id: 4jkrS13x97zFqsf

Hi Andrea,

Thanks for the review and for testing this!

On Tue, 08 Dec 2026 19:27:22 +0100, Andrea Mayer <andrea.mayer@uniroma2.it> wrote:
> Hi Ralf,
>
> The superseded dst keeps its sernum and DST_OBSOLETE_FORCE_CHK. When its
> device goes down or is unregistered, rt6_uncached_list_flush_dev()
> points it at blackhole_netdev, whose netns is init_net. ip6_dst_check()
> then compares that sernum with the fib6_sernum of init_net. When the two
> are equal it returns the dst as still valid, and a dst_cache that holds
> the dst keeps using it. The Sashiko review of this patch asks about this
> too.
[...]
> After step 4 none of the packets from sender to fc00:4::1 reaches the
> fallback route via s1. Routes added in sender do not change this. A
> route added in init_net does, as it changes the fib6_sernum the dst is
> compared with. Without the series, all of them take the fallback route.
>

I rebuilt your test, matching init_net's fib6_sernum to the stale dst's
sernum before s0 goes down, and traced ip6_dst_check to confirm the
match. Indeed with v1 the dst is accepted and the packets go to the
blackhole.

I fixed this in v2 [1] where ip6_dst_check now requires rt->from for
dsts that carry a sernum (as it already does for other dsts) and
rt6_uncached_list_flush_dev clears it when it detaches the dst from its
device. With v2, your reproducer shows the stale dst rejected and the
packets taking the fallback via s1.

> As far as I can see, one possible way, also listed in the Sashiko
> review, could be to mark the superseded dst DST_OBSOLETE_DEAD when it is
> moved to the uncached list. rt6_is_valid() would then reject it, as it
> requires DST_OBSOLETE_FORCE_CHK since 86b669b1d3f0 ("ipv6: reject
> released nexthop object routes in ip6_dst_check()"). I tried it with
> this test, and the packets then take the fallback again.
>

Marking it dead when it is moved to the uncached list works too, and I
got the same result with it on top of v2. For this case both should be
equivalent, since the flush clears rt->from whenever it points a dst at
blackhole_netdev. The rt->from check also rejects a nexthop-object dst
whose route was deleted, which is why I went with it, but let me know if
I'm missing a case the dead mark would cover.

[1] https://lore.kernel.org/netdev/7130199338cdd4966b7493378147a2bf86f68c6e.1796746099.git.ralf@mandelbit.com/

Cheers!

-- 
Ralf Lici
Mandelbit Srl
