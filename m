Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389436;
	b=CgP8ztSEYzIStwcLS+1pThjjVhVuPka0OYk/vG7r1kDKm4mkMttNVFBvu176m50m/Y+O
	 JF0vzI7wuv3i4YZVJF0PK0EUATe+RtafgBtIerYJV3hpb3t7Dqt1xyHLoMcTmnoDZpMYW
	 xi45C/yN+zYmkl8peoIFz+EkWBz92J6nUhA37kr+5wrFwjsZ4clh98FlDL4RNagIyCDn2
	 kFdb/UA0FqGAZjaefx81MwNFsT1xORc/o/4W1FRstnWuV7WyHGziU1mWIdilXAR78eEVd
	 02IyI/hKaBX7JiD9f+djjVpaqrK+qLG8w63YSdqO47ndfiWeoIicDAwwypyBabl/xEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389436;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=xmk1Iapr4IPpdNqV/nz/gmDDaTQ03VSrF8UH4vkj9Mg=;
	b=UxIUx1FPJgG+oU4QgfR8XU3HsnGHGPJr0QnMzdwTUuWDnpg+/qSpE5zEBLPlD3QxgQjh
	 THieNRw0kU418uvuedf0SOPq2blDYEOc31Ey95iTJ4N95l4a9kYTMn+i/pE1fhboVdWbf
	 hzStF7U5tgx31I33tHBM5n5FD08w7JI7xonmyeWmy85gguatWLL08qVb1uPIPXCePB/z9
	 2lpkE0/M2UmVZ8jG1CPifHOxb1JsdiBw8SIt8Hg20q/RlrTIY4+Idb90qmLtFQUhGLbic
	 mU2Af7RJfFkA8UtjlDR/m+FQNgPogrnCrPtxQBqIakcy/EN8+svyrsCzxGPJ07igqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="MAT9/LuM";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE55606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MAT9/LuM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=xmk1Iapr4IPpdNqV/nz/gmDDaTQ03VSrF8UH4vkj9Mg=;
  b=MAT9/LuMm4h83TPvrXLCdFIWiRqXAE0Ak6/BK6sDbqOCozB8gn1YQP4U
   ze61bwhFbhRpCq68x+QNJ/0XUDCAa8V6ibw0iuQ8dXNUrj42p0+hdQ/0n
   V9BuoCTZkX+zAcPHJd2umqrXNhx/1LrcbbeDW87lWF4L5HCy045CWb5zS
   0=;
X-CSE-ConnectionGUID: lYBdDU2jSqWUClIIzAfR+A==
X-CSE-MsgGUID: 0pMe50YlQBWfGDXbxYqHbA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,130,1794870000"; 
   d="scan'208";a="166582255"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:37:14 +0100
Date: Sun, 27 Dec 2026 17:37:13 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ralf Lici <ralf@mandelbit.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Antonio Quartulli <antonio@openvpn.net>
Subject: drivers/net/ovpn/udp.c:196:1-20: ovpn_dst_cache_current() asserts
 &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
 (fwd)
Message-ID: <5ae4700-c9d3-f649-e663-3c46b2420aa@inria.fr>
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
Date: Sun, 27 Dec 2026 14:53:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/udp.c:196:1-20: ovpn_dst_cache_current() asserts
    &peer->lock is held but lacks __must_hold(&peer->lock) or
    __must_hold_shared(&peer->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Ralf Lici <ralf@mandelbit.com>
CC: Antonio Quartulli <antonio@openvpn.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: fa603710bdb9aea33c0d9cc2c05ed24d84f58753 ovpn: validate peer state before caching UDP dst
date:   3 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227145158.bDJHC9qb-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fa603710bdb9 ("ovpn: validate peer state before caching UDP dst")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227145158.bDJHC9qb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/ovpn/udp.c:196:1-20: ovpn_dst_cache_current() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)

vim +196 drivers/net/ovpn/udp.c

7c66b7a4ae80a93 Ralf Lici 2026-08-28  175
fa603710bdb9aea Ralf Lici 2026-08-28  176  /**
fa603710bdb9aea Ralf Lici 2026-08-28  177   * ovpn_dst_cache_current - check whether a route lookup matches peer state
fa603710bdb9aea Ralf Lici 2026-08-28  178   * @peer: the peer owning the bind and dst cache
fa603710bdb9aea Ralf Lici 2026-08-28  179   * @bind: the RCU bind used for the route lookup
fa603710bdb9aea Ralf Lici 2026-08-28  180   * @key: the route key used for the route lookup
fa603710bdb9aea Ralf Lici 2026-08-28  181   *
fa603710bdb9aea Ralf Lici 2026-08-28  182   * Check that @bind is still the current peer bind and that @key still matches
fa603710bdb9aea Ralf Lici 2026-08-28  183   * the peer route key. The caller must hold @peer->lock. The TX path keeps
fa603710bdb9aea Ralf Lici 2026-08-28  184   * @bind inside an RCU read-side critical section, so pointer identity is enough
fa603710bdb9aea Ralf Lici 2026-08-28  185   * to detect whether the bind was replaced while the route lookup was running.
fa603710bdb9aea Ralf Lici 2026-08-28  186   *
fa603710bdb9aea Ralf Lici 2026-08-28  187   * Return: true if the lookup result still matches the current peer state and
fa603710bdb9aea Ralf Lici 2026-08-28  188   * may update the dst cache.
fa603710bdb9aea Ralf Lici 2026-08-28  189   */
fa603710bdb9aea Ralf Lici 2026-08-28  190  static bool ovpn_dst_cache_current(const struct ovpn_peer *peer,
fa603710bdb9aea Ralf Lici 2026-08-28  191  				   const struct ovpn_bind *bind,
fa603710bdb9aea Ralf Lici 2026-08-28  192  				   const struct ovpn_route_key *key)
fa603710bdb9aea Ralf Lici 2026-08-28  193  {
fa603710bdb9aea Ralf Lici 2026-08-28  194  	const struct ovpn_bind *curr_bind;
fa603710bdb9aea Ralf Lici 2026-08-28  195
fa603710bdb9aea Ralf Lici 2026-08-28 @196  	lockdep_assert_held(&peer->lock);
fa603710bdb9aea Ralf Lici 2026-08-28  197
fa603710bdb9aea Ralf Lici 2026-08-28  198  	curr_bind = rcu_dereference_protected(peer->bind,
fa603710bdb9aea Ralf Lici 2026-08-28  199  					      lockdep_is_held(&peer->lock));
fa603710bdb9aea Ralf Lici 2026-08-28  200
fa603710bdb9aea Ralf Lici 2026-08-28  201  	return curr_bind == bind &&
fa603710bdb9aea Ralf Lici 2026-08-28  202  	       ovpn_route_key_equal(key, &peer->route_key);
fa603710bdb9aea Ralf Lici 2026-08-28  203  }
fa603710bdb9aea Ralf Lici 2026-08-28  204

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
