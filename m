Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391658;
	b=XX6WcgzQYn1cHi/QfxZt6IHKkjNeiWNwid1r6nsSD56SjmGzapNLvfWlkiegn7zj6Mjy
	 Rp/Af7HSBqsNVsqcY9P9HlhZSLnwCtSbWKuZPXZdfpk78QihYNyDtANeMgx+rdIBFdlPD
	 oduYNqH493NxN65vqapbAYyqBg8GWl5oDd1G68Elqenocrg2FjKPoOR9ZSWTeGGH7qm7S
	 KHY+bBH8OCzn/Z6rT2uzfW2HKlGTowhSPfwlvbWwiajfEYtmO6WmYFjSHsrwDnOjCbO9X
	 rfayHhthCgvlPXhQ5T24PZbYiji/rGySeDfZr1xdVqlGe55CddTmKaUv2SEpvPzHDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391658;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=AexI80VLcBvUSoTLvIFSFzpRy5/vHaokTzjRYoPM2uc=;
	b=oee6t+160XAQO9GAr6CEfSCBd9Wp355g6N8TEHYA4MDDrlohX/Al0QmBevenmXy6ZQCh
	 M+FTuYX1mdqR1FW/rVWE+gUN9Cz38HlQOjdu7gQUOnYsKR2GEeZQ1JYhMVcrMOuKTsyNb
	 sZwPJSxuUHrH+0VVG8oJZHno9y2odkhzfEXwEQiYaM15onr1oN1FDdaS5hbO/UD84FxFc
	 HlRFdUaxIWcB0uC5Xv1Ufv1/pf1ERfAsLlt5IOf5Q0SPUuWFtVFeG+UZJlimS320levmF
	 Bqaw9lrvH5MB3Sy5bnXbWpianUvi9g0FoiDngRR4LwmKKqVHlWHxqrONxpDP2CyslCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OuxDaAKs;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E48D606A31D;
	Wed, 16 Dec 2026 03:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E48D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OuxDaAKs
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AexI80VLcBvUSoTLvIFSFzpRy5/vHaokTzjRYoPM2uc=;
	b=OuxDaAKsHpKW6z/p+OeKv2B+PKoD2vFQDVrGffqaO/5GlZ5Zswgy4vnCw29bCaMgtyUD5dEWu
	8QxNIU996rmXp9958Fv+7v5tX64+YwRoNFkOy6GH8JFlJXzTo25lJygDiwxLATjAd5Eebm5OUEN
	K53cWuDMWmPphxrY3lYL8Vk=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jpzpH4LSbzKm6K;
	Wed, 16 Dec 2026 11:25:59 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id 3605C40586;
	Wed, 16 Dec 2026 11:27:33 +0800 (CST)
Received: from localhost.huawei.com (10.90.31.46) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 11:27:32 +0800
From: Jijie Shao <shaojijie@huawei.com>
To: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>
CC: <shenjian15@huawei.com>, <liuyonglong@huawei.com>,
	<chenhao418@huawei.com>, <yangshuaisong@h-partners.com>,
	<ningwei15@huawei.com>, <fengzheng6@huawei.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <shaojijie@huawei.com>
Subject: [PATCH net-next 0/3] net: hibmcge: improve TX/RX robustness and add rx-fcs support
Date: Wed, 16 Dec 2026 11:26:51 +0800
Message-ID: <20261216032654.2892229-1-shaojijie@huawei.com>
X-Mailer: git-send-email 2.33.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo500018.china.huawei.com (7.202.195.199)

This series makes the hibmcge TX and RX paths more robust and adds
rx-fcs support. Three independent patches:

Patch 1 enables hardware CRC stripping, which was found with a
tcpdump capture showing the trailing FCS bytes in received frames.
It also advertises NETIF_F_RXFCS so users can keep the FCS via
ethtool rx-fcs.

Patch 2 adds a pre-mapped coherent TX buffer pool. The NIC is a
32-bit DMA device, so every TX dma_map_single consumed a swiotlb
bounce buffer; under high traffic the bounce pool exhausted and TX
stalled permanently. This was hit by a customer in production, where
TX stalled under sustained traffic. Frames up to
ETHTOOL_TX_COPYBREAK are memcpy'd into the pool instead, and the
bounce count is exposed via ethtool -S.

Patch 3 makes the RX_DROP interrupt schedule NAPI. When sustained
page allocation failures exhaust the RX ring and the hardware FIFO,
packets are dropped without a completion descriptor, so no normal RX
interrupt fires and the driver never retried the allocation. The
issue was derived from an OOM condition observed on hns3 NICs, and
was reproduced on the EVB by a white-box test that modifies the
driver to force the RX buffer allocation failure path.

Tested on the EVB: patch 1 verified via tcpdump that the FCS is
stripped by default and kept with rx-fcs on; patch 2 verified that
TX no longer stalls and tx_bounce_cnt increments under sustained
traffic; patch 3 verified RX recovery after RX buffers are exhausted,
with the white-box reproduction above.

Jijie Shao (3):
  net: hibmcge: enable HW CRC stripping and add rx-fcs support
  net: hibmcge: use coherent TX pool to avoid swiotlb bounce
  net: hibmcge: add RX recovery via RX_DROP interrupt

 .../ethernet/hisilicon/hibmcge/hbg_common.h   |  5 ++
 .../net/ethernet/hisilicon/hibmcge/hbg_err.c  |  1 +
 .../ethernet/hisilicon/hibmcge/hbg_ethtool.c  | 36 +++++++++
 .../net/ethernet/hisilicon/hibmcge/hbg_hw.c   |  9 ++-
 .../net/ethernet/hisilicon/hibmcge/hbg_hw.h   |  1 +
 .../net/ethernet/hisilicon/hibmcge/hbg_irq.c  |  9 ++-
 .../net/ethernet/hisilicon/hibmcge/hbg_main.c | 18 ++++-
 .../net/ethernet/hisilicon/hibmcge/hbg_txrx.c | 73 +++++++++++++++++--
 8 files changed, 143 insertions(+), 9 deletions(-)


base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.33.0
