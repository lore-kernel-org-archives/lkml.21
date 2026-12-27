Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374420;
	b=OjV8cBxlP2V6AWnAjlROJTlXBJdmbz/cyGHVA1uYtR1w7WgEG6/S+EQrkzMhJ6NJm6S4
	 DAWORDBUYvcTHasnN5UezU7Xa6WL5NvTim8ZEZ+aUbbugmX1rWx5hGA6dpKLsFYtRUOAb
	 1AgQ+rgP4TfMoitSn2R5Ofi8Ua1K67AjIuQka2Fx2OG5JfxFd4KjFrmc9g8vqX8RV5nxY
	 2q/g6cFe39diz+3idN94p+MlvdipJrTfBHnAg2omOc9mWKdJGnnCXm1Si4jfflXFW6mMJ
	 goaxOJ3OdCWnyoGWxgbsJhfEk7UvfbTsIDgP2uHKGHsQHM1ZJ+rPbMU6q8CXfzjoEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=neiVC70heSl3EQm16ys4NUoKvbEkmUlXuJB0/cBXJvY=;
	b=Ud0UncYtEiP4rQ2QKaXl9UFsGbZv44KZAQM/l0lKIv3JUiux0q78ce/tzFL1OHsc/nV7
	 zOMuhD6Py9kJaQvR6VPxbk1BIf/3DPeREhWNyL0fG32XIN0Uhde/px4VtbDsZp/wKAltZ
	 s3qdBtD28RvboQ5692fwwCGmUihJlntTj/zYb/MbmRQDjeUNxcuS5wUnTlK7NOY+FKBLz
	 b/yTG8AFikhy9D0GNwHEI1MjS52tfCvqPZoeLxWbQakmgjPpeqA8q+yNAwTyQ9FfJlkdb
	 gkHJY1LF+WQaCabc8my9hSBJSPTsSE/X5LnixhK0zXPoqDvgedSSbF6Aa74V2ZoTRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=QuJgsq8F;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991E5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=QuJgsq8F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=neiVC70heSl3EQm16ys4NUoKvbEkmUlXuJB0/cBXJvY=;
  b=QuJgsq8FF81ILoUmt6Ik/9QWJHmHo5F3neNFnQUsaFzanb30FB74t4A7
   2G0gAEfXjijoYFKfVdGlZumUY15KGizP7gWxH5wf4/qrXQDpVGkB5ag4B
   Y3KuQzMO6y6ytEOYLri8kBbE2seJAB5pa+1kiBnJqNbr1T1E6efLkkZzs
   M=;
X-CSE-ConnectionGUID: DfyVT0DASNapfVdP6HQ8Vg==
X-CSE-MsgGUID: Gk0R/s7jQOGNkw9f+LKvhQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,129,1794870000"; 
   d="scan'208";a="166575602"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 13:26:56 +0100
Date: Sun, 27 Dec 2026 13:26:55 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Antonio Quartulli <antonio@openvpn.net>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/net/ovpn/peer.c:896:1-20: __ovpn_peer_hash_transp_addr()
 asserts &peer->lock is held but lacks __must_hold(&peer->lock) or
 __must_hold_shared(&peer->lock) (fwd)
Message-ID: <789b5fdd-44df-de4e-7fe7-75c290f163d3@inria.fr>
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

__must_held will enable caller checking by clang.

julia

---------- Forwarded message ----------
Date: Sun, 27 Dec 2026 13:12:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/net/ovpn/peer.c:896:1-20: __ovpn_peer_hash_transp_addr()
    asserts &peer->lock is held but lacks __must_hold(&peer->lock) or
    __must_hold_shared(&peer->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Antonio Quartulli <antonio@openvpn.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: cc12f7240c8c4dee557749d33237542613992f14 ovpn: rehash peer in by_transp_addr table on CMD_PEER_SET
date:   5 months ago
:::::: branch date: 3 days ago
:::::: commit date: 5 months ago
config: csky-randconfig-r2103-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227131149.gsT2QYPJ-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cc12f7240c8c ("ovpn: rehash peer in by_transp_addr table on CMD_PEER_SET")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261227131149.gsT2QYPJ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/net/ovpn/peer.c:1361:1-20: ovpn_peer_keepalive_work_mp() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:1386:1-20: ovpn_peer_keepalive_work_p2p() asserts &ovpn->lock is held but lacks __must_hold(&ovpn->lock) or __must_hold_shared(&ovpn->lock)
   drivers/net/ovpn/peer.c:150:1-20: ovpn_peer_reset_sockaddr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock); check prototype
>> drivers/net/ovpn/peer.c:896:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->lock is held but lacks __must_hold(&peer->lock) or __must_hold_shared(&peer->lock)
   drivers/net/ovpn/peer.c:674:1-20: ovpn_peer_remove() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>> drivers/net/ovpn/peer.c:895:1-20: __ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
>> drivers/net/ovpn/peer.c:931:1-20: ovpn_peer_hash_transp_addr() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:948:1-20: ovpn_peer_hash_vpn_ip() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock); check prototype
   drivers/net/ovpn/peer.c:1130:1-20: ovpn_peer_del_mp() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)
   drivers/net/ovpn/peer.c:1158:1-20: ovpn_peer_del_p2p() asserts &peer->ovpn->lock is held but lacks __must_hold(&peer->ovpn->lock) or __must_hold_shared(&peer->ovpn->lock)

vim +896 drivers/net/ovpn/peer.c

05003b408c201a Antonio Quartulli 2025-04-15  883
cc12f7240c8c4d Antonio Quartulli 2026-07-28  884  /* Move @peer to the by_transp_addr bucket matching its current bind.
cc12f7240c8c4d Antonio Quartulli 2026-07-28  885   *
cc12f7240c8c4d Antonio Quartulli 2026-07-28  886   * Caller must hold both peer->ovpn->lock and peer->lock, and must have
cc12f7240c8c4d Antonio Quartulli 2026-07-28  887   * already dereferenced a valid (non-NULL) peer->bind, passed in as @bind.
cc12f7240c8c4d Antonio Quartulli 2026-07-28  888   */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  889  static void __ovpn_peer_hash_transp_addr(struct ovpn_peer *peer,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  890  					 const struct ovpn_bind *bind)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  891  {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  892  	struct hlist_nulls_head *nhead;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  893  	size_t salen;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  894
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @895  	lockdep_assert_held(&peer->ovpn->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @896  	lockdep_assert_held(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  897
cc12f7240c8c4d Antonio Quartulli 2026-07-28  898  	if (WARN_ON_ONCE(!bind))
cc12f7240c8c4d Antonio Quartulli 2026-07-28  899  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  900
cc12f7240c8c4d Antonio Quartulli 2026-07-28  901  	/* peer may have been concurrently removed between the caller's
cc12f7240c8c4d Antonio Quartulli 2026-07-28  902  	 * initial lookup and our acquisition of ovpn->lock; skip the
cc12f7240c8c4d Antonio Quartulli 2026-07-28  903  	 * rehash so we don't re-insert a removed peer
cc12f7240c8c4d Antonio Quartulli 2026-07-28  904  	 */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  905  	if (unlikely(hlist_unhashed(&peer->hash_entry_id)))
cc12f7240c8c4d Antonio Quartulli 2026-07-28  906  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  907
cc12f7240c8c4d Antonio Quartulli 2026-07-28  908  	switch (bind->remote.in4.sin_family) {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  909  	case AF_INET:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  910  		salen = sizeof(struct sockaddr_in);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  911  		break;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  912  	case AF_INET6:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  913  		salen = sizeof(struct sockaddr_in6);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  914  		break;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  915  	default:
cc12f7240c8c4d Antonio Quartulli 2026-07-28  916  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  917  	}
cc12f7240c8c4d Antonio Quartulli 2026-07-28  918
cc12f7240c8c4d Antonio Quartulli 2026-07-28  919  	/* remove old hashing (no-op if entry is not currently linked) */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  920  	hlist_nulls_del_init_rcu(&peer->hash_entry_transp_addr);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  921  	/* re-add with current transport address */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  922  	nhead = ovpn_get_hash_head(peer->ovpn->peers->by_transp_addr,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  923  				   &bind->remote, salen);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  924  	hlist_nulls_add_head_rcu(&peer->hash_entry_transp_addr, nhead);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  925  }
cc12f7240c8c4d Antonio Quartulli 2026-07-28  926
cc12f7240c8c4d Antonio Quartulli 2026-07-28  927  void ovpn_peer_hash_transp_addr(struct ovpn_peer *peer)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  928  {
cc12f7240c8c4d Antonio Quartulli 2026-07-28  929  	struct ovpn_bind *bind;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  930
cc12f7240c8c4d Antonio Quartulli 2026-07-28 @931  	lockdep_assert_held(&peer->ovpn->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  932
cc12f7240c8c4d Antonio Quartulli 2026-07-28  933  	/* rehashing makes sense only in multipeer mode */
cc12f7240c8c4d Antonio Quartulli 2026-07-28  934  	if (peer->ovpn->mode != OVPN_MODE_MP)
cc12f7240c8c4d Antonio Quartulli 2026-07-28  935  		return;
cc12f7240c8c4d Antonio Quartulli 2026-07-28  936
cc12f7240c8c4d Antonio Quartulli 2026-07-28  937  	spin_lock_bh(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  938  	bind = rcu_dereference_protected(peer->bind,
cc12f7240c8c4d Antonio Quartulli 2026-07-28  939  					 lockdep_is_held(&peer->lock));
cc12f7240c8c4d Antonio Quartulli 2026-07-28  940  	__ovpn_peer_hash_transp_addr(peer, bind);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  941  	spin_unlock_bh(&peer->lock);
cc12f7240c8c4d Antonio Quartulli 2026-07-28  942  }
cc12f7240c8c4d Antonio Quartulli 2026-07-28  943

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
