Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618649;
	b=aiiPYAA9lbjlZ1ldHpe548ghU1bvYWpMyGzbRxh4aILz9bdwVyRRJW6zr+I/zAevbZSh
	 LSX5apgfU0t4d+tNDlXou2t101vqQqzk5EKW6enMwMsRcB81Em9BdZKZZ8qFZ8qWZDOOY
	 dVe9YJzt5ruW3AsgiRg1HX0+JiuLWIY5dCmVSOjTb+zPyjx6DiRs7efEn6Lew0dG2dW5s
	 sAvFeeMZxnw50vWxwk8B8XzyY0GT/CohjtxBNqrWLxND4IJPmVGG9zj1xP4wqwxuobiSV
	 V9DTUaDzubg568Bf/Nx/4yb4iM1AZQyTq3/g9ygM0bS9uHvS0sLoKZsO8J5dHyG5JKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618649;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=BQkRdJFloLaYIEQqoSSAsYuSQ6kGuoLHYlLkBaxwoso=;
	b=X9cIqx63nZ9m0xjLVHBbxf4jRndwoELA9FvYjpUMZLZC1LmIHMvSlEdkS5pW6O2e3GAW
	 XXrtC/1B40g82V2yzhoSSU1Zwbs/FNbIE4vfyrVtvPuA/lV/9mjYhi0Cntjk6OqTyt6pL
	 gDyLSIf6k6eFObcBmhLOZA/8zTgc2HiUiSB/Vxtwe4yPSC06yN6msN2nvUAh89cexgXrS
	 V2DwNpUnGcR82PD9e/m/Pb5fy/CX5guVO12NH/qmhb6pFeAIOH4b2oJFXhWRvy/MC04Sa
	 RlumPaX3abrY1y7aZeIbLesJLgWsaYhitSIJnKYpkoZioC0BBdqMYwsGw1L6sCV3Tig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OzxJfdzo;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC57606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=OzxJfdzo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=BQkRdJFloLaYIEQqoSSAsYuSQ6kGuoLHYlLkBaxwoso=;
  b=OzxJfdzo0bmwXMfbp62eYJMaFIZ+D0VP769eztS280crWUcUOOz3sRep
   dHo7TWSHGCxgBHM+e89Q4/JNAgzZf4WcVAFTutH3CVDu4wu5j3NoSyWdz
   W+SZzoaN7F5x3/CsIp5yNTVpig9shBj/ny1KfNrXAg+EEM/ruztpeTIH8
   w=;
X-CSE-ConnectionGUID: 4aqLHXqNQvW8ruuOCAk3FA==
X-CSE-MsgGUID: Rl59mWYaRTG9Dn3ZX95ncg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="312245924"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 09:17:26 +0100
Date: Wed, 30 Dec 2026 09:17:25 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ralf Lici <ralf@mandelbit.com>
cc: Julia Lawall <julia.lawall@inria.fr>, 
    Antonio Quartulli <antonio@openvpn.net>, linux-kernel@vger.kernel.org
Subject: Re: drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4()
 asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or
 __must_hold_shared(&ovpn->lock); check prototype (fwd)
In-Reply-To: <20261230081635.104002-1-ralf@mandelbit.com>
Message-ID: <c7208344-356-5be8-b365-c9efdec3f1c@inria.fr>
References: <6cf3604f-c7d9-f860-8efa-d680cec5f51@inria.fr> <20261230081635.104002-1-ralf@mandelbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



On Wed, 30 Dec 2026, Ralf Lici wrote:

> Hi Julia,
>
> On Sun, 27 Dec 2026 17:36:17 +0100, Julia Lawall <julia.lawall@inria.fr> wrote:
> > Using __must_hold causes clang to check the call sites.
> [...]
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Fixes: d25e885b31a0 ("ovpn: reject duplicate peer VPN addresses")
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> > | Closes: https://lore.kernel.org/r/20261227162514.5zht02bP-lkp@intel.com/
> >
> > cocci warnings: (new ones prefixed by >>)
> > >> drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
> > >> drivers/net/ovpn/peer.c:565:1-20: ovpn_peer_vpn_addr_conflict6() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
> >    drivers/net/ovpn/peer.c:1460:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
> >    drivers/net/ovpn/peer.c:1485:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
> >    drivers/net/ovpn/peer.c:151:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
> >    drivers/net/ovpn/peer.c:976:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
> >    drivers/net/ovpn/peer.c:751:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
> >    drivers/net/ovpn/peer.c:975:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
> >    drivers/net/ovpn/peer.c:1025:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
> >    drivers/net/ovpn/peer.c:1042:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
> >    drivers/net/ovpn/peer.c:1229:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
> >    drivers/net/ovpn/peer.c:1257:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>
> Thanks for the report. We're going to do a proper cleanup for both the
> new coccinelle issues you reported (here and in udp.c) and the
> pre-existing ones once net-next reopens.

Sounds good, thanks.

julia
