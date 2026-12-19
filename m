Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663709;
	b=s68gA2ABe30mcAXLlGXKfZMSLd70VWPDDTU/FJbzflymAOoqAKXMEx/gJ/7ylScQvIav
	 s3UME75GAzbKcdfAdRoUdwksMAGOikss2TD9cKe6mi/GJnfRo5e5Fgw7bWwnDKwhDD18Y
	 H2WF801nXOha6zWM7zST9EA3mz6fyVsYJJoKWC5JcDuNuoyhnUNLvNl0AhuNtVlNESeEq
	 cWV9istmvCpCXCb++ky0R8JPCO5BOH1p5UvEj9GtTGcBuc0biekKe8WyGEbAihHTkoHGs
	 dT80u+6nJDVBAhqmhSKQkES5E3jB8VPfQvAvGzwqdF5ITL/vE9Prlz6tTVDJ4bUONLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
	b=NSYEzHd/57EDNB/mOBvf1oNlfLJyo7neIWpQsyARMHKCkQjcIWS2keP4DAmmI0Tw4TdW
	 j49YXxjRKT8tyUswi5nv03KrcgDe9K5swHhXQL2YZPSet2h2KyH7yLiRvEmlqPWdpraGR
	 HJP7+ohLj5xQtxtKb/rDhBSTaT7ctnSJMvXnXh8tkCqf1sOnu+9vVOEjobEbLvCxi3N0e
	 AiMMtqP3pw6rqXcX4d0vlf17lj73VLWfbPdWxxa+fvioDiKza685wCgXvy7LwtXq516rZ
	 uAURRzZl0yBZFmmPKRheOyhm8m4MyEJpE2m5/wE/v4kx/lfomKss9gVcCwNGGAtK79A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gNR7XNnJ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59208606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59208606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gNR7XNnJ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f533bc59c2so18125535ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=gNR7XNnJrMmB5ehE9lvgD3UIow1Cfa7KPs2CYpCYP7rAQrTTsUYFX8AN8h4OLAyufm
         wKgyKLIYERu5Qn0EJIJ2KA46Yo0YTv9TtKIiTO3NXUuUwYdIEWHuBLPcdJ21idYCjOMx
         V02LJkvgDYatk97YDX/2Si/8slpXs3XU2ObYSh+l196WZIzRtV0Oj/MTzcc10iuAHHWM
         Mxpio5dvWaAr/EWWIv6IwVeBFFSLC4eQ8s6T1K+cRGHT/OJN6P4OcEdSio4hYHp5rfjJ
         qPKQ0KtvbEtyjLZv2Yp7zvrbmWK1n012m09/GUHngmXTlX+kXhkKj6uHeSetWYev8W4m
         Q4FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=imPSaP8PT3O8LGhhc2+0etwpmLRzl/JBECMieTEsAwkKnHOy/ALT+l28LnF0yrdCxk
         d/oW9zrW5jfLHaMALuGpo3wZ7pcZDZN6Q+TBexK91X+eWbnOO0XEgXerF5qHdfAJNNx2
         m0sGfGANp7NrkSENGA+k3dQtbQ/TxDJrrXNJEr4P+kYBLbzvTMu9Ujy2Wz7U6QGkCC9u
         gJOKcLkPx1za0tOfrr6vKWT/JuscIDlTOaRE2wazVdyv4te06JV2edQF8JxWMHURNfWL
         u/anqM+qWL/LR1StlpdyDAzh15epCTvyP7WK8s2Ymr52Vosydofh9LzvHlIsl1alXUKm
         wNAA==
X-Forwarded-Encrypted: i=1; AL+hErHHO9IaOiIVmFPi0H/yEeBLN8Yy9yMFqV46JJcpEGTMqp/frOjVB06lMS7s14KfEfeguRrJOMIW1PT2nws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJdDT/Hoiz3tIwLcxPai/TMaV0oqike4eIJ1X/nht/uwv9wPl
	cMxtT/+tB3MtYl89VYgw2x7Inh0t5kcS7O6vTE3IvApVyV0BdkhY4fehJJj4E0wggDI=
X-Gm-Gg: AZFdTZcM91Ha/3/gC7VlkbZgx0Cc3byK2u0/nAfnM0rmZKYlmi1PQ1mtCWO4iJesYLh
	0BUty2NtGE4+rZ3Y13/Lxux8hEjxbRCH071rt21ZBo3X+xkzDgbjvwS2PUEhR12+XcybgI4IuRT
	+iPvq7LuylrLKHf5PKFaVm0tzuviXH9pS7HdytmL8qh/6QfdBKcISatHlPXP7h4I0z2smHs1uxU
	94nnGOo4thrgiEQxFTXcQcIkCA0/FgsUQhFBxwUasjYk0i9uiiiYslQDlEKa8Xl/m/2WI0sRzUy
	Q+In4MWZIBYgKjFVuT+f8V4HBNReSDdsTuJ4wTtclBDI2ns97vF/nQK7y77jDOLPdORNJLBzqLY
	UEfhi1wQBLMLxw+RfdgyE8I1ooKYpZk8P9PkvzBVCe7Wvu6CX4oJ2j6UNgO+h8/Krx/6OKOivxC
	vHwKquE+zcMg14kJn8U2UWxZFuHHHyQLc3V4Pn2yraiBNWZzWihf0m04f0G9rko4vz7hIy0g1qB
	/yR+0ENdaGQpEaFxeI39l3cbBX11wlmoDNEr7Vz3GbSpfoS15BH26pq/4wG9o2GzxSfzCn1Hmji
	QPOneTjrXwlSAwjChv6EGR3yPPezHv7xbBDFKhFl7c79sy2GmqCh88IufeI1ZafrrteynNUXCye
	3dOAUeRGgckL6QqTXrrh8nMR72i2K3VEYYjk=
X-Received: by 2002:a17:902:ec90:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f58cb3ad33mr7541945ad.2.1797663708523;
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 00/13] net: ftgmac100: Fix TX SG, reset/locking races, and Aspeed RMII SCU reset
Date: Sat, 19 Dec 2026 07:01:34 +0000
Message-ID: <20261219070147.2228631-1-william@wkennington.com>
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
Content-Transfer-Encoding: 8bit

We have been running similar fixes in production for years across large
fleets of Aspeed AST2600 and AST2700 systems as these issues surfaced
under real workloads. Those downstream patches have gone through several
review and debugging cycles and evolved into this series, verified
against the Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600/AST2700
datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across SCU resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Reset, locking, and NC-SI fixes (patches 8-13): remove obsolete
  ndo_poll_controller, serialize resets against interrupts/NAPI/reset
  paths without rtnl_lock or phydev->lock violations, preserve symmetric
  pause frames on NC-SI fixed PHY, guard optional SCU resets (skipping
  when embedded MDIO shares the reset domain and handling reset failures
  safely), and restore MAC_MADR/MAC_LADR after probe clock enable.

Changes in v2 (addressing Andrew Lunn's review comments):
- Patch 10: Dropped all phydev->lock manipulation from the driver,
  made ftgmac100_set_ringparam() and ftgmac100_set_features() execute
  __ftgmac100_reset() synchronously under rtnl_lock() instead of punting
  to reset_task, and reused netif_addr_lock_bh() instead of adding a new
  driver spinlock.
- Patch 11: Switched ftgmac100_probe_ncsi() from
  phy_support_asym_pause() to phy_support_sym_pause() to match
  .pause = 1, .asym_pause = 0, and documented swphy resolution and
  ethtool -A behavior.
- Patch 12: Dropped read_poll_timeout(reset_control_status, ...) from
  ftgmac100_pulse_scu_reset() in favor of reset_control_deassert()'s
  contract (fixing the Aspeed clock and reset controllers in companion
  patches). Replaced netif_device_detach()/attach() on reset failure
  with a quiesced TX-drop path under __netif_tx_lock_bh(txq) and a
  delayed_work exponential-backoff retry (1s..30s) without racing phylib
  carrier state.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, 15k-21k zero-copy SG TX packets (1428B) + 16 MiB TCP
  SG streams, concurrent multicast/synchronous-ring-reset/TX stress
  races, unbind/rebind MAC preservation, link flaps, and warm reboots
  with zero errors or dmesg warnings.
- Compiled against mainline (W=1 KCFLAGS=-Werror, CONFIG_NETPOLL=y/n,
  CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches sent separately to their respective trees:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (independent)
- net-next: "net: ftgmac100: Segment SoC quirks via match_data flags"
  (cleanup refactor on top of this series)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (depends at
  runtime on this series landing first)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/

William A. Kennington III (13):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Serialize reset against interrupts and NAPI
  net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional SCU reset and handle reset failure
    safely
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 544 +++++++++++++++--------
 1 file changed, 370 insertions(+), 174 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

