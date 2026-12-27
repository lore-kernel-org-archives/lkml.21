Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389380;
	b=DzstitBYfbMSieODKgKVojEgwn4JrwdV4xfMenvTovXeGXRm7hb2gTbVRASbEzoXkxHi
	 quAfouNJH/UbtKg9D6afZSrJZFLIIMcuXF3i7XiRL4g6ByiodESHMYNC1z1bXdorSglS4
	 /foykDWkqUegxU2lQeWSe0BwcJ786zMjFhnaAzf3Ik1Sa0PTVRlJVsvFPymFx0qeHpJZx
	 BNtvsiriekS5jWuJPylLXvc6i+/O5aBOsAm1L4JydqakvHloiY6DG7edGhAWuzUZ20+RT
	 562mX/s2xaa3WGRwyUx4J7UQRE8uKDiGzTDRJxDlSjesE4Pp9x7w0Q7IQ+jAuaSXYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type;
	bh=NMO/39J5XLGXm0jwDkQH4ky7Sh6JLKTJks25VX8cSZM=;
	b=OhZ9at4BVYS+ykc300qGqRM6X8Uab7wZlVC39OlRlGOMBfDAFlQ2tvLWZaaQlNV9ahSd
	 8ANXy6L0flVjHhzk+rTmh3Ly1GJRlXccqrf7EcFmmd0tX7fN+l6LX1Fkqx2TXzOheO9ET
	 JMLoA2WuuR2iBdxw5JVPwMxjr84MNZgIqEgLBMdVk+TbE90eSlqkTtLzwu+UR7oxkwh/r
	 Hb7nccG8Kmq/cwWxdV75XExrRNV36Ltx1IB6OVCO56fXZhRcbiLQWQLyLWGkzipx5zDRL
	 voAUkWhlHW7tw7UUfdCTGNC3wGB+OLBzTLcL1wFLh5O5zUKplpOeIP/zOpZM3lcdqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=sf6u3W2c;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF45606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=sf6u3W2c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:subject:message-id:mime-version;
  bh=NMO/39J5XLGXm0jwDkQH4ky7Sh6JLKTJks25VX8cSZM=;
  b=sf6u3W2cpgfcLtBegO3iF35xm1C6QdIqw5rZZ3C66iihcx4LkGWTDwBF
   LOieyi6zFuV3EQPcQaaV3CFNsP7cslSrI/xKrFk9yk2Xmmv17VtR/Yl8Q
   6Our5ZzMkH5zpP9ioQlSPTJTlC5rSrbSiAyIArRXWi8gyjVAHkl0pTQHX
   U=;
X-CSE-ConnectionGUID: +qgPD+oZQ/iWU18lC9UYhw==
X-CSE-MsgGUID: rfHb8XCrTdOjtcHAsHadCw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,130,1794870000"; 
   d="scan'208";a="166582207"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:36:18 +0100
Date: Sun, 27 Dec 2026 17:36:17 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ralf Lici <ralf@mandelbit.com>, Antonio Quartulli <antonio@openvpn.net>, 
    linux-kernel@vger.kernel.org
Subject: drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4()
 asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or
 __must_hold_shared(&ovpn->lock); check prototype (fwd)
Message-ID: <6cf3604f-c7d9-f860-8efa-d680cec5f51@inria.fr>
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

Using __must_hold causes clang to check the call sites.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 16:35:13 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4()
    asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or
    __must_hold_shared(&ovpn->lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Ralf Lici <ralf@mandelbit.com>
CC: Antonio Quartulli <antonio@openvpn.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: d25e885b31a0f2808d936f95c9a558a8a792669b ovpn: reject duplicate peer VPN addresses
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227162514.5zht02bP-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d25e885b31a0 ("ovpn: reject duplicate peer VPN addresses")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227162514.5zht02bP-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/ovpn/peer.c:536:1-20: ovpn_peer_vpn_addr_conflict4() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
>> drivers/net/ovpn/peer.c:565:1-20: ovpn_peer_vpn_addr_conflict6() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1460:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:1485:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:151:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
   drivers/net/ovpn/peer.c:976:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
   drivers/net/ovpn/peer.c:751:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:975:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1025:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1042:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1229:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1257:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)

vim +536 drivers/net/ovpn/peer.c

a3aaef8cd17303 Antonio Quartulli 2025-04-15  515
d25e885b31a0f2 Ralf Lici         2026-08-28  516  /**
d25e885b31a0f2 Ralf Lici         2026-08-28  517   * ovpn_peer_vpn_addr_conflict4 - check if the VPN v4 address is already in use
d25e885b31a0f2 Ralf Lici         2026-08-28  518   * @ovpn: the openvpn instance to search
d25e885b31a0f2 Ralf Lici         2026-08-28  519   * @peer: peer being added or updated, or NULL
d25e885b31a0f2 Ralf Lici         2026-08-28  520   * @addr: VPN IPv4 address to check
d25e885b31a0f2 Ralf Lici         2026-08-28  521   *
d25e885b31a0f2 Ralf Lici         2026-08-28  522   * Check whether @addr is already assigned to another peer. @peer is ignored
d25e885b31a0f2 Ralf Lici         2026-08-28  523   * when found, allowing peer updates that keep an existing address.
d25e885b31a0f2 Ralf Lici         2026-08-28  524   * Unspecified addresses are ignored.
d25e885b31a0f2 Ralf Lici         2026-08-28  525   *
d25e885b31a0f2 Ralf Lici         2026-08-28  526   * Note: the caller must hold @ovpn->lock.
d25e885b31a0f2 Ralf Lici         2026-08-28  527   *
d25e885b31a0f2 Ralf Lici         2026-08-28  528   * Return: true on conflict, false otherwise.
d25e885b31a0f2 Ralf Lici         2026-08-28  529   */
d25e885b31a0f2 Ralf Lici         2026-08-28  530  bool ovpn_peer_vpn_addr_conflict4(struct ovpn_priv *ovpn,
d25e885b31a0f2 Ralf Lici         2026-08-28  531  				  const struct ovpn_peer *peer,
d25e885b31a0f2 Ralf Lici         2026-08-28  532  				  const struct in_addr *addr)
d25e885b31a0f2 Ralf Lici         2026-08-28  533  {
d25e885b31a0f2 Ralf Lici         2026-08-28  534  	struct ovpn_peer *tmp = NULL;
d25e885b31a0f2 Ralf Lici         2026-08-28  535
d25e885b31a0f2 Ralf Lici         2026-08-28 @536  	lockdep_assert_held(&ovpn->lock);
d25e885b31a0f2 Ralf Lici         2026-08-28  537
d25e885b31a0f2 Ralf Lici         2026-08-28  538  	/* we don't hash INADDR_ANY, no conflict in that case */
d25e885b31a0f2 Ralf Lici         2026-08-28  539  	if (addr->s_addr != htonl(INADDR_ANY))
d25e885b31a0f2 Ralf Lici         2026-08-28  540  		tmp = ovpn_peer_get_by_vpn_addr4(ovpn, addr->s_addr);
d25e885b31a0f2 Ralf Lici         2026-08-28  541
d25e885b31a0f2 Ralf Lici         2026-08-28  542  	return tmp && tmp != peer;
d25e885b31a0f2 Ralf Lici         2026-08-28  543  }
d25e885b31a0f2 Ralf Lici         2026-08-28  544
d25e885b31a0f2 Ralf Lici         2026-08-28  545  /**
d25e885b31a0f2 Ralf Lici         2026-08-28  546   * ovpn_peer_vpn_addr_conflict6 - check if the VPN v6 address is already in use
d25e885b31a0f2 Ralf Lici         2026-08-28  547   * @ovpn: the openvpn instance to search
d25e885b31a0f2 Ralf Lici         2026-08-28  548   * @peer: peer being added or updated, or NULL
d25e885b31a0f2 Ralf Lici         2026-08-28  549   * @addr: VPN IPv6 address to check
d25e885b31a0f2 Ralf Lici         2026-08-28  550   *
d25e885b31a0f2 Ralf Lici         2026-08-28  551   * Check whether @addr is already assigned to another peer. @peer is ignored
d25e885b31a0f2 Ralf Lici         2026-08-28  552   * when found, allowing peer updates that keep an existing address.
d25e885b31a0f2 Ralf Lici         2026-08-28  553   * Unspecified addresses are ignored.
d25e885b31a0f2 Ralf Lici         2026-08-28  554   *
d25e885b31a0f2 Ralf Lici         2026-08-28  555   * Note: the caller must hold @ovpn->lock.
d25e885b31a0f2 Ralf Lici         2026-08-28  556   *
d25e885b31a0f2 Ralf Lici         2026-08-28  557   * Return: true on conflict, false otherwise.
d25e885b31a0f2 Ralf Lici         2026-08-28  558   */
d25e885b31a0f2 Ralf Lici         2026-08-28  559  bool ovpn_peer_vpn_addr_conflict6(struct ovpn_priv *ovpn,
d25e885b31a0f2 Ralf Lici         2026-08-28  560  				  const struct ovpn_peer *peer,
d25e885b31a0f2 Ralf Lici         2026-08-28  561  				  const struct in6_addr *addr)
d25e885b31a0f2 Ralf Lici         2026-08-28  562  {
d25e885b31a0f2 Ralf Lici         2026-08-28  563  	struct ovpn_peer *tmp = NULL;
d25e885b31a0f2 Ralf Lici         2026-08-28  564
d25e885b31a0f2 Ralf Lici         2026-08-28 @565  	lockdep_assert_held(&ovpn->lock);
d25e885b31a0f2 Ralf Lici         2026-08-28  566
d25e885b31a0f2 Ralf Lici         2026-08-28  567  	/* we don't hash ::, no conflict in that case */
d25e885b31a0f2 Ralf Lici         2026-08-28  568  	if (!ipv6_addr_any(addr))
d25e885b31a0f2 Ralf Lici         2026-08-28  569  		tmp = ovpn_peer_get_by_vpn_addr6(ovpn, addr);
d25e885b31a0f2 Ralf Lici         2026-08-28  570
d25e885b31a0f2 Ralf Lici         2026-08-28  571  	return tmp && tmp != peer;
d25e885b31a0f2 Ralf Lici         2026-08-28  572  }
d25e885b31a0f2 Ralf Lici         2026-08-28  573

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
