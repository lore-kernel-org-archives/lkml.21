Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417051;
	b=2kkHvrLRTfHuDYpBMFoVCbsFvI1lInme9MEXCX+L2r1IQuDNYiI2ffI82VQ4EVZXFTpu
	 MHfyurBX+1EdyBwNhHnbCn/fIeQR2gkBLkvopv3b2JD0DtFztfzp8cFGeq36SfrKtjBei
	 Kr6Y3a8B48uYJhqPkECSm0FL77XDesYMCdf6fS9Va9oGe20AufTbNwr7RoiCY/6Ek1K+q
	 ilSkF9244z15Iq5Fcq82qkZCScjZs1ApM0blIpkeUV+Vog698MOMwRzctE1hM2i8E87jL
	 qcrXsYEKQSK0F+fJpsYbq6lTvvbb3Cks0kTG5gPCitoquFA79cssrof2hbBaCjY4nGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
	b=zrFyhv4GQrN6r15wzAW/vIfSn5i/yUXsiDqOerkdV0EaIt9eN2v7vdsqS4uW5HVXkL0R
	 3QsYy3UUH5gGO6IF7V4ngKxLbh/l6DSDSS6iXuO4U4u6Q8oZeD5IPDmDDi3XHuHfl/bdE
	 3RLMGY97+KKANQzWB5HEXB7l1OmOBQXWjrbk3ve16VQ4YZZH4xRuREjS8vmwgjNjjOBZx
	 qboDqi1wReUEbXT6UYf4p8hbM22qxoGVDwCXw4YuQE6DXiFBDxLR8aXZRG6I3GtU0wGTT
	 j+BPx9yqYP9rT4Nr7ppJ/UZEWYPMpk8Xx+hXgVJVHBPlqvAINvXQJpv5Ifgc5nRv5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzD3m5Z7;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6834606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6834606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzD3m5Z7
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so836568f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417049; x=1797021849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
        b=AzD3m5Z71uoXGqEpsModX4GiN5xR0VMtVA6JsFnCibhuMAEWrkGaere9Z/TJMQaBxy
         6J0uB9EdGOBRE2Mh2saBSy74prum2MfmnWe0Vpx4Gu4nSiQKC5jQib7MHV795M+nfNUB
         iK09PqQcsY65E37K3xeuHGhmiI/6kV69nGMgxpcHDc2hdNqrR6Ka9fFqbqgzOgD0HQrk
         gs/aZkRpWqWyHjc3f1yY7Q6M7DTtCLNB4nx1qHUU5nHSocMh58lnUFGtnP+27xtGT1bq
         IHFhP4KpSvV7RzweDJb5YRdMQn0xpqC1oEfEbWWY+dsCXcoPCQYMSq288zHWyMq0NagF
         hSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417049; x=1797021849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
        b=aB1lwaxZsqRNfMlcNPZEXRN5+SU6nAvpmGXCWVCOIRq7+RGKXiAWpIMuCPOOznknUj
         r57woS2H65OojA44meUA3caBOT3Au4YplGJOE0s2wx0pLjX3zQSWPi3KDp5co+K0kLUN
         O/yq34c4UiHQLC87W3y52Rsj/ZDQsv4Dgb5xuMzbivS9fCekJiw93K48aSQiqkpj3vbB
         Dq+LD6xjHOgdVeoafSfGNhSbLNxKXue4PhAyQkk266OPcB+Z4Z1uzApS1KylIpxwrf3P
         Jo4wenDZCgk2Qu57C4BR0hIh88m9sl3uwAZdgsiwrVDGZ98+CzZb+RBjTjpWYzQOw0q9
         jHqw==
X-Forwarded-Encrypted: i=1; AL+hErGpkCiI5sA8MzGakXyc9h5uIB0Sy2pnc3K5+SWwSgeJm3xdJK233jHLnGTYit30WNGT1mWmzkLBu+NMCd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7mrT6ak4ASW2T8VdMBg3xqYW1Vax6O9IMBwYqmGLoCW58w66T
	9V3LnqQzjVhDyBvL3iK1JErXiUDtR/jWJyxba7Um/mQPWsB4Jzs6kaDI
X-Gm-Gg: AZFdTZfJEY4E/EAujjvrDdyMzr6/fm8CR7BFLG3OHnd1w2ffbWObYeNNKIvUP+TGH8F
	SOKus+d79ewcZHy4zxe9KxtfI0UCd1r0/I3XzQmitj2/Wh/DcJAi2jtZGRt8KBCxKgI1HYWkkwb
	wk9OZePS8rwuoa97cfkeFV5Y8U1qZrmEz1OFl6f+8kSTMQk7XkJPm0iTufLHzKRqoqeuQxpVahF
	TrQP7/nF5OV925/xgarskEJcxtLXG3MRFo8LeJMPsImJ3Ww642/oiI+IvpsL1513wNLkwb5R253
	vjLiQOlXjewcoVW37zEWrfajBU65AeS0QWzqEhIzQvHiIIK6fPFYsTln0rrgPXoaG+McyInwUGX
	b4D1KQrAdUSrjonHFkZeyXevS1HPWaHkaB+G7y3V2GhzPJEVLpe1LiWD7XqHRQclrKon4FKOLXy
	lMjmlNFWU4O71YHbhEtMPNScOjwRTub6DXnYcvf3dCIFLQ+Uc2BLjZIB6Qb3FAIDV5C5fK3KNBd
	3DxgAtfLBF1uL0eaBRE4YcnZGWYBPgc0LCJ8Gb2NPCZ6TppFqI9Pf/M5UZPNd8zKw+Y35o7+pE9
	3I7CBxIIS5DxSbLj2X9fJK/rwbddK3twO7LhxZhkYcWY
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4d1ea5a8a51mr5947676f8f.45.1796417048946;
        Fri, 04 Dec 2026 12:44:08 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:08 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 0/6] e1000e: add XDP support
Date: Fri,  4 Dec 2026 21:43:54 +0100
Message-ID: <20261204204400.87468-1-technoboy85@gmail.com>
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

This series adds XDP support to the e1000e driver, with multi-buffer
frames, XDP_TX, XDP_REDIRECT and .ndo_xdp_xmit.

As suggested in the v4 review, the Rx path is reworked first: the three
Rx routines, and the clean_rx and alloc_rx_buf function pointers, are
replaced by a single routine using the libeth helpers, and XDP is built
on top of it:

- patch 1 processes Tx completions from NAPI also in MSI-X mode (82574),
  as page_pool buffers can't be returned from hard interrupt context;
- patch 2 disables NAPI in e1000e_down(), as a page_pool tied to a NAPI
  instance can only be destroyed while the NAPI is disabled;
- patch 3 removes the packet split Rx routine;
- patch 4 replaces the two remaining Rx routines with a single one:
  buffers are allocated from a libeth page_pool and assembled into an
  xdp_buff, which can span multiple descriptors, then converted into an
  skb;
- patch 5 adds XDP support, including XDP_TX and XDP_REDIRECT, for both
  single and multi-buffer frames;
- patch 6 adds .ndo_xdp_xmit, so that the device can be a redirect
  target, with or without a program attached.

The hardware only supports power of two Rx buffer sizes, so it is always
programmed for 2 KB buffers, and frames bigger than that span multiple
descriptors. With the standard MTU, long packet reception is disabled
and frames never exceed a VLAN tagged frame, so the buffers are
allocated just big enough for it, two per 4 KB page.

The device has a single Tx queue, shared with the regular transmit path,
so XDP_TX and .ndo_xdp_xmit place the frames on it with the Tx queue lock
held. The libeth_xdp Tx helpers assume dedicated XDP queues, e.g. a frame
can be split across bulk flushes, so like ice the Tx side is handled by
the driver.

Attaching or removing a program resets the device, as the Rx buffers
are reallocated with the XDP headroom. Programs without frags support
are rejected when the MTU allows jumbo frames, and the MTU can't be
raised above 1500 while one is attached.

User visible changes: the copybreak module parameter and the
rx_header_split ethtool statistic are removed, as the copy and the
header split Rx paths they refer to are gone.

Tested in QEMU, with three emulated 82574L devices connected to the same
hub, one of them moved into a network namespace as the remote end:
- drivers/net/xdp.py selftest: 21 of 27 tests pass, the other 6 are the
  qstats ones, as e1000e doesn't report queue stats; same result with
  MSI-X and with legacy interrupts;
- UDP frames reflected with XDP_TX, with a redirect to the same device
  and with a redirect to another e1000e without a program attached:
  250 single buffer frames of 18 to 1472 bytes and 450 multi-buffer
  frames of up to 8972 bytes in each mode, none lost or corrupted;
- 60 seconds of bidirectional TCP traffic (8.95 GB) while about 180k
  frames were reflected onto the same Tx rings with XDP_TX and redirect,
  with 17 reconfigurations in the meantime (ring sizes, MTU, program,
  link down and up): no corrupted frame, and the device works normally
  afterwards;
- no page_pool left with in-flight pages after the interfaces go down;
- the same on a kernel with KASAN, lockdep, DMA API debugging, kmemleak
  and a strict IOMMU, without any warning or leak report.
The other driver selftests give the same results with and without this
series. ping.py's native XDP tests fail, as they ping right after
attaching the program, while the link is still down after the device
reset; without this series one of them is skipped, the other fails.

Tested on an Intel 82574L (PCIe x1), connected at 1 Gbps through a
switch to a Realtek RTL8111, which generates the traffic with pktgen.
The RTL8111 can't send more than about 0.53 Mpps of 64 byte frames,
below the 82574L line rate, and the 82574L handles all of them in every
mode, so this is the load of the CPU handling its interrupts at that
rate, with generic XDP before the series and native XDP after it:

                     before    after
  no program           53%      51%
  XDP_DROP             19%     4.5%
  XDP_PASS             58%      54%
  XDP_TX               28%     8.5%
  XDP_REDIRECT         28%      11%

XDP_REDIRECT sends the frames back on the same device, as there is no
other e1000e. TCP throughput is 941 Mbit/s in both directions, with and
without the series, and with and without a program attached. The
XDP_TX and redirect tests done in QEMU pass also on hardware, with
MSI-X, MSI and legacy interrupts, and with the link at 100 Mbps. The
device keeps working after 12 reconfigurations under 0.15 Mpps of
XDP_TX and redirect traffic, without leaving page_pool pages in flight.

v4: https://lore.kernel.org/all/20260323182823.5813-1-teknoraver@meta.com/

v5:
- rework the Rx path to use libeth with a single Rx routine, and add
  multi-buffer support (Maciej)
- take the Tx queue lock for XDP_TX, as the ring is shared with the
  regular transmit path (Aleksandr)
- don't put the program reference on ndo_bpf failure, it's done by the
  core (Aleksandr), the interface is now reset with down/up which can't
  fail
- .ndo_xdp_xmit still stops at the first frame which doesn't fit: the
  caller frees the remaining ones and reports them as dropped with the
  xdp_devmap_xmit tracepoint, so they are not lost silently (Aleksandr)
- clean the Tx ring from NAPI also in MSI-X mode, freeing XDP buffers
  from the hard interrupt handler was not allowed
- fix the cover letter, this series is not about AF_XDP (Maciej)
v4: bugfixes
v3: removed a leftover file.
v2: added a missing 'select PAGE_POOL' which triggered a build failure
with some configurations.

Matteo Croce (6):
  e1000e: clean the Tx ring from NAPI in MSI-X mode
  e1000e: disable NAPI when bringing the interface down
  e1000e: remove packet split Rx
  e1000e: use libeth for Rx buffer management
  e1000e: add XDP support
  e1000e: add .ndo_xdp_xmit support

 .../device_drivers/ethernet/intel/e1000e.rst  |   15 -
 drivers/net/ethernet/intel/Kconfig            |    1 +
 drivers/net/ethernet/intel/e1000e/e1000.h     |   66 +-
 drivers/net/ethernet/intel/e1000e/ethtool.c   |    1 -
 drivers/net/ethernet/intel/e1000e/netdev.c    | 1853 +++++++----------
 drivers/net/ethernet/intel/e1000e/param.c     |    6 -
 6 files changed, 792 insertions(+), 1150 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

