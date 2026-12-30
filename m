Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618613;
	b=4m7+liJIgvNXEI2HEP2ED5FOmNKMj1N7548hfCbpLhIIxgOjzQijItfmjcXGam+UP2rp
	 xk8Cln5plvB82B3/YNBcd1d1duadQDqvzwjKOnkjLsnktGgkA/K0ZVZo034Fqkdb5sEIl
	 lT0ytOR+l5XwwWJPtf8YfPHePrXx5el3HzUiQoxpvU6ytDFkNuDTkoG1SiWucDZtmstnm
	 52KDnIbc3rj4+5yRHhYOyPXNA9pUoJbzGNLzF9sXmaJ9/H4bZ90vayS/o8d0RkmpsKD3A
	 gZStcoisd9bTuNKmGBD7vr/mWBCikvw6EdO/KxmxWNTBTCsX408s+yqUOm1q5o3IOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=LSzvhdYCt93+FsB4lwL0FZGPP37z/AuY0+c+apDs0ko=;
	b=esxVsjIg9vHg0MeDKQ7RWYSl5dX4mMMlsn10NThZmrUhs6+TI5ldzWISK/Ix12rNve+8
	 9wLmD0DdPFeEwhaHKUYERaAkASK2PfYBUrjw7csi9GBCFktwtzKkx0hZN3I4miYuQYFMg
	 vBiBZET82CQFHILTkSDv+NSNs+mW3O+DiKTkpce8TU0JgKiuR94McIF6XUA2viuFTxtIN
	 im2U7o2FB9eV/HV9Q2854Sqkgjj1cixTeRVdH9kwm51yPLpio/kn9K8HR8yBQa9PdZdc2
	 uA107TtsxzeV5WyNST1KuWTrZlIWokBSdEqDBCKb3ESbkpYKfC26Wn0vJ3MxrwsyndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LVlK+wJS;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CDB606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=LVlK+wJS
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jzjbF3640zNnGw;
	Wed, 30 Dec 2026 09:16:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798618601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LSzvhdYCt93+FsB4lwL0FZGPP37z/AuY0+c+apDs0ko=;
	b=LVlK+wJS72b4YiTTsJztHMt/EulZD0k4bhoGDeykjdMyo5sjpeso9awV2bZLnvGJrUk7UA
	P8kBh9Mgr7yum5pUXJF0SQJBDOFVqSJJfHJBJDD+xz1ND7ij4Zykfk1ae/2oCnLijtEE4Q
	1wuaFJdm79aO15jlviAYQRczBHiLPYg+/bVdDOklPS+s4jfVUN4EyvfWusWPg3vqUyDO6O
	w+8UaYi+K/Lw22wN9Z881zTkr0IG2eLUMCDPiawNFJqNxdo3W5YuGZ/+RDUclb0JzN9fWF
	obx6w1UOcoZ/RgBr4sVN7K+5X25W1rcKgnjDOJ6Qe6/FUc96kk66YbAtQXoP1Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Julia Lawall <julia.lawall@inria.fr>
Cc: Antonio Quartulli <antonio@openvpn.net>,
	linux-kernel@vger.kernel.org
Subject: Re: drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype (fwd)
Date: Wed, 30 Dec 2026 09:16:34 +0100
Message-ID: <20261230081635.104002-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6cf3604f-c7d9-f860-8efa-d680cec5f51@inria.fr>
References: <6cf3604f-c7d9-f860-8efa-d680cec5f51@inria.fr>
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
X-Rspamd-Queue-Id: 4jzjbF3640zNnGw

Hi Julia,

On Sun, 27 Dec 2026 17:36:17 +0100, Julia Lawall <julia.lawall@inria.fr> wrote:
> Using __must_hold causes clang to check the call sites.
[...]
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: d25e885b31a0 ("ovpn: reject duplicate peer VPN addresses")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20261227162514.5zht02bP-lkp@intel.com/
>
> cocci warnings: (new ones prefixed by >>)
> >> drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
> >> drivers/net/ovpn/peer.c:565:1-20: ovpn_peer_vpn_addr_conflict6() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
>    drivers/net/ovpn/peer.c:1460:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
>    drivers/net/ovpn/peer.c:1485:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
>    drivers/net/ovpn/peer.c:151:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
>    drivers/net/ovpn/peer.c:976:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
>    drivers/net/ovpn/peer.c:751:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>    drivers/net/ovpn/peer.c:975:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>    drivers/net/ovpn/peer.c:1025:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
>    drivers/net/ovpn/peer.c:1042:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
>    drivers/net/ovpn/peer.c:1229:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>    drivers/net/ovpn/peer.c:1257:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)

Thanks for the report. We're going to do a proper cleanup for both the
new coccinelle issues you reported (here and in udp.c) and the
pre-existing ones once net-next reopens.

Kind regards,

-- 
Ralf Lici
Mandelbit Srl
