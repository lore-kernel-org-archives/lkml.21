Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755914;
	b=C8urBjIYRaY/hWYd9O2ZeJLVSpE81RoI9XWWPEkUT3Na0UHCvanjt6zpInuicE/eq4by
	 ZnSNS+wJEqkBRDA0xuVVlXegGwDYAtCb48g4VjD4JVJNKpXK1qUsmry4S5s0VdSWA/gEk
	 7IDrnDHs3DOv94g58MUYUL7rEkSPu0NR6fWve5WGnrYZdqg+EhZVxNLLjAoG9jZjWToiy
	 95UfMhnV2wVMkYxKtuW4diSMSEcb/4kY0gZgdV9pzliiyrPtIL5sAAPngnp3BMW5hoeEN
	 wpTkFSpyoLhn7mcoCtdFrx0k3pGsdxiW8PQ0uYdTkIYWhPe5JVQ+TSWmDSYKwpdDncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
	b=Tgcn9GxMnsrk1M2AhKQK75XW8uoLg74IAKPLmvaR7pli9+F2jBbQ0183RpmF4ZgSBoK7
	 w7JoNWfrXH4cyz4hGEkyK9hZnwChU/Rt0L3MgiJ6GlnRatx+4bQmiaw17kAOKL4mWuls2
	 bjvgyhdo9c2ZozXi4yRSKxyR9hkuzJY6CisnvXuACw4jt/5vK6L+++E3F6ZVOPH8pnD5e
	 58ajI8fnaHHgzpiFAyvSwbl/uhABGFyV7bUzxbrIg3YvmEE+P5aOjNUkB5msAw/DVIyX9
	 JNHMS5mQ2QP81H4mT26iNKSTSjfMuUcxXX6RbqK89pePLJGiW57rkFDVCvTD6MCV2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CQNYMLSX;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE91F606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE91F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CQNYMLSX
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso18554255ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755913; x=1798360713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=CQNYMLSXPoO+I3Vu4pkdlTy0wrYJ6/HFaWs1thmqiPRipH3vqmooq6IHYII0W9egFL
         aiOZ9Hw/FaxRO3MIHBf2hg3Vzsqqe/CZ1Q/BQkFRVxfNF6okJWtVpdCQhyLSfLJNodr7
         Ds121JDdxjfIN7UaPoT8yfGAQjt9rrZPSjenz174EYare/GA0LGBR2iqo83UpknMboIz
         cw7ygUc0b9D3wuoOpfiN0nnUToPoqVnGNxeGIqC+9E4GrQq2nLonwFvhOo6WEbhnT/ru
         rFGoh0bzfk3bIUH0iv9gq6Oe5Cuaob+SY7GFVQScaOkXZ9D/ptgFVNhppnSmFO0L7ua8
         oQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755913; x=1798360713;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=zC4/Sb6HLXcZ/S51fYWF6OSW4oQzFWzG2up4g87aGReiSqwGJT4hP32ln4CHZ0/jac
         4qhvbiNynV+qLPbJL/yvUSZs3aDwZ2EA1gWgI6CaVxJRGGggAG9xgsAtZ0eFu+LId7K+
         hiKM0QToAGdBRooEf2RYuep9jedf5i6Iny2C3vSyidgH26C9lVhFddOZ5TRMK4Ho4jhe
         XHJFa5EQeY8lIl9aqEF37/tbFjW1HLhQqk6ElpLj86wTtgeDvdyc881ulVkKvynKkEIC
         awXPu2RRB9waA7bNgtWwpOMpze2gRrDa99Av0EAHqSMTWKj+saLv1nrgzo4av3E01rJC
         iKkw==
X-Forwarded-Encrypted: i=1; AL+hErEnJTlldceVIby+aTLLu5lIyi12QCA5sravXMC0+zCvz9IaFM6aEOtOHF7bWz2PWBZpSWxQ33F32ppU/W8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEShHTbYa5bNuC1YC0zhsXkC8+PZ5GSV0hJSIM9urr00FXVMxEm
	e8lzGBqLfEsSH0IBSwjLoboDXmPtov9yXf1wGa0mgbKsOIb8E2YYmoQBKsqRCVGZd3o=
X-Gm-Gg: AZFdTZcpsyatPI0SQRftU+YT0F3biQTVTpiCvN464H9Ir4A7BwTteWHqIZiGS/8rVZt
	fNUEpzW3YkZTjhn1nglaxD0H4HNvv9lECzDP7E+SDCT0+jBvyVwgcNvcogrMjFgCboKyulHmrTl
	62RfahEHL4IT+k04WGhbOB7LIQHBVDcelHFuLSuKa8ESbNDuEyAXLfZApH93zsT6pJN/lvq9e2g
	KMhmV1XUBDJ7DsvnHi11+AVUtSI2cg4X65K+N004zUhz+V7Qy7D1IUMLY6z45jHQIGZWwZAZDuw
	B1W4YVT2HeqsU8J52n8cDI7g+cfgZzUa/IIA2bM8KUobm5OQ34qTkVDZOU2vg4sVk63huFY7apS
	ayXBA0YbAvGOppfkpDmBCXaHUpsoxmRYm5WBqBoFocZiyASyhOne9A6RpZqveVGX/T+ZVtmetqk
	bbf9WocWWy0DmeGs5b4R99BbsQ052A4mU2AE2WpOfGNO/wNFaMqWBgadA67kbHoDN+fhbhQDZZR
	VVeGTVsGa9GwouVdiX+mQGtDoCVGIkK7CsVYBC1g30r5rZOHZnHEo1VHjRzVsUZPY/D3/JEUlgK
	ME6M6tdTvD5WLKsIGpFeQycrsVCQ5T5YfWAdu1UAUCTc6K3sgD2zf1N5aUfUVQ9rBw228QZlIbg
	z1Ho6Xy6wxe58pSB8gbTSe73M4QZAIqHa4zc=
X-Received: by 2002:a17:902:d545:b0:2ef:dff3:47e7 with SMTP id d9443c01a7336-2f58ccbdc5cmr32807565ad.33.1797755913278;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup, phylink, page_pool, and 64-bit stats
Date: Sun, 20 Dec 2026 08:38:25 +0000
Message-ID: <20261220083900.1-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This RFC series modernizes ftgmac100 on top of "[PATCH net v3 00/11]"
for early review while net-next is closed for the merge window. Once net
v3 is merged and net-next reopens, I will rebase onto net-next and drop
the RFC tag.

Depends-on: <20261220083800.1-1-william@wkennington.com>
Link: https://lore.kernel.org/netdev/20261220083800.1-1-william@wkennington.com/
Base tree: origin/master (14f0bcf3021b) + [PATCH net v3 00/11] (0f51445a5d6b)

Motivation:
During review of the earlier net reset-locking fixes, it became clear
that ftgmac100's legacy "lock the world" reset pattern (taking
rtnl_lock() and dropping/re-acquiring phydev->lock inside
ftgmac100_reset()) should be structurally fixed in net-next rather than
patched incrementally in net. Doing that refactor in net-next also opens
the door to modernizing link management (phylink), RX buffer management
(page_pool + napi_build_skb()), TX completion recycling
(napi_consume_skb()), and 64-bit per-CPU netstats.

Overview of patches:
1. Segment SoC quirks via match_data flags: replace scattered mac_id and
   is_aspeed checks with declarative per-compatible quirk bits verified
   against Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600
   datasheets.
2. Close netdev before unregistering NC-SI device on remove: fix the
   ftgmac100_stop() -> ncsi_stop_dev() use-after-free when unbinding an
   UP NC-SI interface without re-introducing the netdev_run_todo()
   ptype_specific BUG_ON (close and detach priv->ndev under rtnl_lock(),
   then release rtnl_lock() before ncsi_unregister_dev() so
   disable_work_sync(&ndp->work) cannot deadlock, then
   unregister_netdev()).
3. Serialize reset paths and handle reset failure safely: replace
   rtnl_lock()/phydev->lock juggling in ftgmac100_reset() with
   priv->reset_lock strictly ordered below rtnl_lock() and PHY/phylink
   locks, drain in-flight DMA/SW_RST before external reset control, execute
   set_ringparam() and set_features() synchronously with rollback,
   quiesce IRQs/NAPI/TX/set_rx_mode() across reset, and handle reset
   failure safely via quiesced TX drop and capped exponential-backoff
   delayed_work retries.
4. Convert to phylink: replace phylib/fixed_phy management with phylink
   for phy-handle, DT fixed-link, and legacy embedded-MDIO auto-scan
   (keeping use-ncsi directly managed at 100Mbps/Full RMII so ndo_open()
   raises carrier synchronously before ncsi_start_dev() queues control
   frames and preserves direct ethtool -A FCR pause control).
5. Handle zero-length TX segments and use napi_consume_skb(): pull
   linear head if skb_headlen() == 0, skip zero-length frags without
   uncached DMA RMW on txdes0, and recycle TX skbs in NAPI poll via
   napi_consume_skb().
6. Convert RX path to page_pool and napi_build_skb(): switch RX ring
   from per-packet skb/dma_map_single churn to page_pool_alloc() with
   per-fragment truesize and RX_BUF_SIZE DMA sync, napi_build_skb() +
   skb_mark_for_recycle(), in-place descriptor reuse on drops, and
   page_pool_disable_direct_recycling() before netif_napi_del() so
   GRO-held SKBs flush cleanly before page_pool_destroy().
7. Use per-CPU 64-bit netstats: adopt NETDEV_PCPU_STAT_TSTATS with
   dev_sw_netstats_rx_add() and dev_sw_netstats_tx_add() so 32-bit ARM
   BMCs do not wrap byte counters every 4 GiB.

Hardware verification:
- Backported and tested on an Aspeed AST2700A2 (6.18.7) platform with
  both a 1Gbps RGMII PHY (BCM54210E via phylink) and a use-ncsi RMII
  interface:
  - phylink: "Link is Up - 1Gbps/Full - flow control rx/tx", 2x link
    flaps cleanly disconnecting/reconnecting BCM54210E (5/5 ping6).
  - use-ncsi: 100Mbps/Full RMII, FCR=0x00100405, 2x live unbind/rebind
    while UP preserving chip MAC with zero ftgmac100/page_pool/phylink
    warnings or BUG_ONs.
  - Data path & locking stress: 15,000 true zero-copy SG TX packets
    (1428B, zc_ok=15000, zc_copied=0, errs=0), 16 MiB TCP SG streams on
    both interfaces, 50 synchronous ringparam resets racing with >512k
    multicast filter updates + 3000 SG TX + 100/100 concurrent pings
    (0% loss, MCAST_FILTER_OK), 30x 32<->1024 ring resizes, warm reboot
    (75s, chip MAC preserved, 5/5 ping6), and 64-bit tstats counters.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64) with
  checkpatch.pl --strict 0 errors, 0 warnings, 0 checks on all 7 patches.

William A. Kennington III (7):
  net: ftgmac100: Segment SoC quirks via match_data flags
  net: ftgmac100: Close netdev before unregistering NC-SI device on
    remove
  net: ftgmac100: Serialize reset paths and handle reset failure safely
  net: ftgmac100: Convert to phylink
  net: ftgmac100: Handle zero-length TX segments and use
    napi_consume_skb()
  net: ftgmac100: Convert RX path to page_pool and napi_build_skb()
  net: ftgmac100: Use per-CPU 64-bit netstats

 drivers/net/ethernet/faraday/Kconfig     |    4 +-
 drivers/net/ethernet/faraday/ftgmac100.c | 1251 ++++++++++++++--------
 2 files changed, 788 insertions(+), 467 deletions(-)


base-commit: 0f51445a5d6bdeb8667d5d68a88efe39a20b81f7
-- 
2.98.0.rc2.307.g244b56dba8-goog

