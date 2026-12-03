Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279251;
	b=kMzLBc0djpFkhzcqod71mNgn/Z4h/Achwd8DO3vMprxsuN/7gB1bwaxmduv2hLFHCGBo
	 B14+10K2YSkXFBYPO84hj2l5OTNOIAYX0bccx/CttB6vSGotsc/U/oUobxwJ1KfILeb7v
	 QXq3+3PD2Ydz86MLqRg0tHsqWeO+hAYd8nIS5Jak7JzfZ7yOahpg0oEhKfjm1z7as1KXl
	 Zt5lIJGH/ZIjjiuaVRS19w1pOCmgtr20JeZnd95XSljUnvfco2YHLO4pZr5RWbwuQfH17
	 1IGwyfJL0pi8t3AnFSYXoyPEHpHtg49c78583BheUP8smpDhEfsjtUhSjJB2tb2dbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MDMS45qjPi0Hpszb3BwSyg0FNY3zZ3nOPCYLwz4sSUg=;
	b=xGe/AdPXrFWPO7xwP92GEnJiTKh4OIxJC6N+fXJiIGAE0JY0kibBpIwWwKrOtxyRdmHj
	 AQCnkjmbDU7lbsOr4zhlhOoELQldSthc+gdakWf5NZSRPnNQwQzSTIQczbcyo3M2dvo4v
	 oHMu3WY/aHn6sL1FjA+EB9F3UkAgyYvud+NkQdm/E2Yrl8SaQmWfKH1FzRXTWarEjjlqN
	 LxXLrkRlaBBuWftAkq2st8nc3gdtRe2E/nekUbjw4VvWud188Nv2nmICFgUFEJ5+k+XL5
	 8g8oLjj4syq1phAARkPNUKkgmddyG4EAoAbw6CZGPdit1Xby4vneZqesOH8iJUbNICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kwqgiIID;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11054606A32D;
	Thu,  3 Dec 2026 06:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11054606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kwqgiIID
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=MDMS45qjPi0Hpszb3BwSyg0FNY3zZ3nOPCYLwz4sSUg=;
	b=kwqgiIIDbZko48NrgkL8DS7oQJoXZ34FAXExTF75TNzEeaClxzcJ8rkUMdI1R6
	Xm+mbH0Sf9IbdlCdedvpgvwjdQVveRUJijj7FyKq/HFL2/ZLDbFg82Q2NGMLd9Vh
	dX/ZurtRXm3HUv1+hsx1DTVq0tE4AuV74tiQaZK66diZE=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_3acCxFrkx5aMA--.29802S2;
	Thu, 03 Dec 2026 14:26:37 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: netdev@vger.kernel.org
Cc: chandrashekar.devegowda@intel.com,
	haijun.liu@mediatek.com,
	ricardo.martinez@linux.intel.com,
	loic.poulain@oss.qualcomm.com,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	zwq2226404116@163.com
Subject: [PATCH net 0/5] t7xx: validate DPMAIF RX, handshake bounds, and CLDMA teardown
Date: Thu,  3 Dec 2026 14:26:30 +0800
Message-ID: <cover.1796279181.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3_3acCxFrkx5aMA--.29802S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWfWF4fKr45WFWDur48JFb_yoW5JrWUpF
	Wagayayr95ArZaka18Ar1Sqa4a9r4xZa9Fgr4Iy3s3WF9Yy345ArWIyFyYyF17J3WxWF15
	AF4jqr47uF90kwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJ3kJUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8x0JYGsRC533tAAA3o

Malformed modem PIT/BAT and handshake blobs can OOB the host driver.
An in-flight CLDMA IRQ can requeue work after stop and UAF the rings.
Handshake work and skb ownership races can double-free.

Each patch is one failure class:

  0001  DPMAIF RX validation and BAT refill
        A.1.a  PIT/BAT buffer_id used as index before validation
        A.1.c  partial BAT refill loses unreplenished RX slots
        B.4    PIT nr_frags exceeds MAX_SKB_FRAGS
        B.5    32-bit DMA offset truncates a 64-bit address
        A.1.b  already in t7xx_ccmni_recv_skb() (no change)

  0002  control / PORT_ENUM payload length
        B.3    PORT_ENUM length / port_count OOB

  0003  runtime-feature handshake blob bounds
        B.1    malformed runtime-feature data OOB read

  0004  CLDMA IRQ/work vs ring teardown
        B.2    in-flight IRQ requeues work after stop (UAF)
        F.3    same class; not copied from the Fibocom empty-handler
               lock wrap

  0005  handshake races and remaining skb lifetime bugs
        F.1    MHCCIF re-queues handshake while the first run is active
        F.2    core_ap.ready stays set; handshake races cldma_reset
        F.4    CLDMA TX sleep-disable timeout double-free
        F.5    dedicated recv error return double-free
        F.6    DPMAIF TX peek/unlink UAF

0001 is DPMAIF data path only. Control-message checks are 0002.

B.1 still rejects a truncated feature (-EINVAL) but does not require
FEATURE_COUNT entries; firmware may advertise a subset of complete
features.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
Wanquan Zhong (5):
  t7xx: validate PIT/BAT ids and restore failed RX BAT refill
  t7xx: validate control-message and PORT_ENUM payload lengths
  t7xx: reject malformed runtime-feature handshake data
  t7xx: stop in-flight CLDMA IRQ and work before ring teardown
  t7xx: fix handshake races and skb double-free on TX/RX

 drivers/net/wwan/t7xx/t7xx_hif_cldma.c     | 125 +++++++----
 drivers/net/wwan/t7xx/t7xx_hif_cldma.h     |   2 +
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif.c    |   4 +-
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif.h    |   1 +
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.c | 231 ++++++++++++++++-----
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_rx.h |   7 +-
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c |   5 +-
 drivers/net/wwan/t7xx/t7xx_modem_ops.c     |  65 ++++--
 drivers/net/wwan/t7xx/t7xx_port_ctrl_msg.c |  21 +-
 drivers/net/wwan/t7xx/t7xx_port_proxy.c    |   3 +-
 drivers/net/wwan/t7xx/t7xx_state_monitor.c |   1 +
 11 files changed, 353 insertions(+), 112 deletions(-)

-- 
2.53.0

