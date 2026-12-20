Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755884;
	b=kE7Wqyj0ahAKiM+FBO/gER9nAJR05uXdDIx/fun1jBSC3+81Ww/Mljs13fzskpeOyTYn
	 +Hh5/okPGFaoy4IVdW2tys6JIBwXPTtx6EubWNVEL1rTDbJqmDFjpS5JqGImCBD9xpwmk
	 /ANVYHgof3G5Vi6ss81Hj2gsZuiYM8TvKPC7Q5KmQ9R4wwM6Xxq2ykZb8uuwERGr/G/sH
	 jIU3+Fz5oCiC2xir8LWGp/yju5LpNsYsyvFZnxQDiDy43mq0NdjL8zFVAaVwTTWN1yS4V
	 Ss9yi9weAocyFJB4uQ0ve/NZvi8LMqwGsiDby2R30E9QMh3Y1YkEu8gn4kYTlOaX7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
	b=nqUURu4RwrY688Hd7lBgLK1SubziA+gvasupW8L9IlbXl0znLYsNuCovli2Ya5W5WNkY
	 vawANA8zM52vK7WTuyNL9+2ziRSXYoCfnn1+tzW2DSYNH7dqwzldQd0HmuSXSXoKOosvC
	 dsYUR/U4M/wxsmnHhfIqwV7XG+5be8BQJD/HaYZ5wy7Ii8BcUiU0BSzSm451zXm1aCXMn
	 +5ZoxNGC5k+gx+matKPyiiU2070rJ2aHzKnCG5uKmC1cpSHEDLYIH9MVxyYB0CXjnbFvx
	 DT46VbTAKzKMJENgtIEDQN/N8JXTV1hKAQ7bOvER0sO8SpBTKPbINOvRKW/JXaq0W+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XAlvCIYY;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF94606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF94606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XAlvCIYY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso19704745ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=XAlvCIYYrkyn4ymxDQdWlxxOl4ZGnQzcMOGctuyjbY5uR9rKDrD+qOjLhHrwT5zKnD
         QIEkPyoN+rDq/URcJxMw37a/DejWvf2j2jj+2ian9Yq/ZpmWf8wAcP08MwyT1wLZ3fAB
         8k96xH5Cpnale15vPteEwUCMi0C8Ztj1Gbl35NC6Gb3ENU7JqlKRItjkBWt1JdGlhp3l
         hL/9SauMT7ykptbGhYc8XotYsJDG0F7Rkiua2sgqiJDZsAKlq2UnNKP7+/ZlO1X4ocpT
         TaXKiLLsQLPnyykWle+lSm71zHBBvOtUu8telHmJ4SgOXlq07RSSuv2UF/cX4nbOnGjP
         LKIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=tHBvCRpGQ40ooontC9QLiUDJFDTMWR/KlJyW0E6946hV20nc9WSuqIZndSjVNPDmUx
         FD4KJcv2k3P+9O7xdNoOA53RVh6bqf7jZu1HYD+4quoE7P25PUK86e0p31AbZkt9V321
         tcDEfYhx/VaXU960K0dUGsrZJqLER1G6X8soTuxG/746kcLy6ksu255+rf5pxVDE9d4s
         a8nX9Uu77lmx5vU/cvAeaCGlgxjtwm1EP1JR1p2vcrxa+tdVl+82hC4JCS3xbI7fWc5t
         R4gxo3/bTGfmoXsCDI/FcwAMDzXFlRqEbupkFeqhRo0d9ShhwgJhOuLR7wlPozGUfMcs
         CnWw==
X-Forwarded-Encrypted: i=1; AL+hErGKmL0VK2DC6TGsT0SwjYFssUoc5jxW14CsOdYSLLTdT2f5tW9w8kYbK1fRlSTPvHty8yPRjlfrByLdiWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkarfVVvpyfKrTN/fyH3b5NbNeEPSL4LcRYstSf0K7K7QGHSlN
	4sfWZEVsOmxcq8ueCYsmcNMOlWbSPlsdUcU7OKaavzqdBsFT0PfVvIbHRwgycIh3UQ8=
X-Gm-Gg: AZFdTZfZopAYpJsTvilwXcnN6cS1rx3mH3gVGsgwsgGTWFnf9ecBKpLYv3HTHRtobwI
	KFt2YVIGn9AWuHzWvPL0YY52rdBSfzSBE5n3wcOwMxxwmuzgcPLnUnQWz2MjHDpRsP1qKfUXtY0
	K7puvnZoFDBPNZ6gf6tbOG1k0Lif/kNbFfyb8aU8z+RgtsgKMbT/NSk/gobtOmrhAchaX/hh+5q
	ydQ+dcCvYqAao6VRHu3ofOjULZqWDdD0oRT+cS0ut3115YWxOQ20cUu3XKpIFl35P7KGQhTeaCs
	pm8eLRDqCh4ljxhvCakEF2MC53EQEc2ps8I5xcS8O4Whu3XvQYHhtlw5dJrNNwNAzEyjw4VFqNI
	+gvuZjoDZ21h4fqGWN0HXpzFXrblxLU9WL9K8QAd8KM69CCBr5VHoSGpk831uxKl/ujOevPqLBm
	a3xRrOT2DmT8f19QbNVnkKKRiLKaeiwOCqHEIx9jL7Y1/77nF2yc+DZBhkWlhm5svyw+NvNHbAh
	/j1jIrTuNWvLIcb8f2gairzJqeaEeColj2ZLuoZvtFRnoTYjRubQOgviQTUNl3kvcgwCrZ34NXY
	OUJwI8FyQHTYMbgzxr2foq/YzP1n3Rc3fl/Z07B6DpSZrIWTkiWCFoedfkdfIUS2mll5r7ThNjF
	DlSDSYZ5NwQGeNHB68ahoZt5KhyvpS4SFnKD0RgByOqLZxykMfdj3fW+4
X-Received: by 2002:a17:903:1a6f:b0:2f5:6ab8:dd46 with SMTP id d9443c01a7336-2f590d90cd6mr34012205ad.19.1797755883607;
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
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
Subject: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause, and Aspeed probe/reset bugs
Date: Sun, 20 Dec 2026 08:37:51 +0000
Message-ID: <20261220083800.1-1-william@wkennington.com>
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

To keep this series focused for the merge window, v3 splits out the
larger reset/locking restructure into a separate net-next series and
keeps only the 11 small, self-contained bug fixes for net.

We have been running similar fixes in production across large fleets of
Aspeed AST2600 and AST2700 systems as these issues surfaced under real
workloads, verified against the Faraday FTGMAC100 and Aspeed
AST2400/AST2500/AST2600/AST2700 datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Cleanup, NC-SI, and Aspeed reset/MAC fixes (patches 8-11): remove
  obsolete ndo_poll_controller, preserve symmetric pause frames on NC-SI
  fixed PHY with phy_support_asym_pause(), guard optional reset control
  and phydev dereference (skipping when priv->rst is NULL, priv->mii_bus
  is present, or netdev->phydev is NULL), and restore MAC_MADR/MAC_LADR
  after probe clock enable with a readback flush.

Changes in v3:
- Split out the locking/quiescing restructure and external reset failure
  recovery (v2 patches 9, 10, and the recovery half of patch 12) into a
  companion net-next modernization RFC series for the next cycle.
- Patch 9: Switched back from phy_support_sym_pause() to
  phy_support_asym_pause() so the MAC's asymmetric pause capability is
  accurately declared.
- Patch 10: Reduced to the minimal NULL-pointer and embedded-MDIO guard
  around the optional reset control block.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, FCR=0x00100405 on AST2700 use-ncsi, 15k-21k zero-copy
  SG TX bursts (1428B) + 16 MiB TCP SG streams, concurrent multicast and
  ring-resize stress, unbind/rebind chip MAC preservation, link flaps,
  and warm reboots.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (sent separately, independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (sent separately, independent)
- net-next: "[RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup,
  phylink, page_pool, and 64-bit stats" (stacked on top of this series
  for parallel review while net-next is closed)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (held until
  the net-next locking/quiescing series lands)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/
v2: https://lore.kernel.org/netdev/20261219070147.2228631-1-william@wkennington.com/

William A. Kennington III (11):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional reset control and phydev dereference
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 118 +++++++++++++----------
 1 file changed, 68 insertions(+), 50 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.98.0.rc2.307.g244b56dba8-goog

