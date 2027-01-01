Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823939;
	b=poPW5xvZjaKee7U78grdhe1Fwmm1EAcW0RFmYH4EJEPeKtF+725AXu5K/IhaoOd6WqUq
	 lHPPbgbiRDJjYgvT+sMhTraJlgGpq/eIDk4gzkZWq6BkUd/Ci/y5cIkvSl7291VfuuVne
	 Z9BZB6iZc+/WSZcmtrzdnlKjlXCjJoP9LEHY3kNHKHn3Pw/s8t6I818hrVInpV5/X0lDk
	 sBRIzuQFyEj0y1fPdklB+wc8a/f3UzGE3P9qneL3kTIVKwM1h7zskSD6jc4ZrKpOz1HST
	 5juSnP2Cbga259OPmz0tfYkzllLfyu3HB25u8sYoSpQKmqq3Hg5G6tFGMCfXSfpnpAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823939;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/Htp2KieJ6/cgAX682/ab3lBfaST2beGNSQVIctYNZI=;
	b=CGhhiLchoyqCU2mSl0KxP2FwNNksudMKo0aAKHPaW/HacszgTe/dTLmaUngksRQJswUA
	 qoTNwZQbBNoNxtMxvWY9ErIA+Auw+/Tzhd3wlvRBNwzjiGkL+Y9MxrqE1d+gMYBlFUzh0
	 4T1R0I0wOKQp1Uhg5hpWTfxMPszWPgr3RJWBXybH5NuhtBMpzmr5VYOVoGnnhQgN9po3L
	 18rTeC0mmZuqiE+UD5tsvzZ1uVNoi6d9ZpIjCmNdoY8K7Gj9q1UITBDgSGkB26q+KSo7i
	 zIquhxOvG2uN2sRMCxdtVdtogCdeeLLO5lVBkrQO8eGlZBOGLt12KM+f5250MCXIbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VeEogsPX;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A436606A683;
	Fri,  1 Jan 2027 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A436606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VeEogsPX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=/Htp2KieJ6/cgAX682/ab3lBfaST2beGNS
	QVIctYNZI=; b=VeEogsPXbQwniURyOxHk01AJaMHQ/McNRUZtDmAhNQneodgilb
	Cpmi3v3bHrvaS1VIrkxishoxKEcUklwTDCZwLZIWzA/arbtOAQik07fCJFMZ3xBr
	RDA/tRJ0pdb8Rs7fVxcRM6inZdOi8/uAA8ZnKjJliuKPTh6sWZlH/rTY8=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQBnNjr23zdr3NlTAA--.56350S2;
	Sat, 02 Jan 2027 01:18:46 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sujuan Chen <sujuan.chen@mediatek.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@kernel.org>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] net: ethernet: mtk_wed: AB-BA deadlock between rtnl_mutex and hw_lock
Date: Sat,  2 Jan 2027 01:18:41 +0800
Message-ID: <20270101171841.14544-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQBnNjr23zdr3NlTAA--.56350S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWr17ZrW3JFW7ZFyxZr1fZwb_yoW5ZF1DpF
	1fur47GFyUWrykXr4Uuw48ZFyUWw4Ygr47Wrn5Cr1rCFy5ZF4FvrW0q3WfZayxKrZrG3s0
	qF17X3ykWa1jyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6r
	4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYpxRPUUUUU=
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgETCWs21LCXGAAAsv

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA lock-order
inversion between rtnl_mutex and WED hw_lock in
drivers/net/ethernet/mediatek/mtk_wed.c and mtk_eth_soc.c (inspected on
mainline commit ec4bfec84a86), which we confirmed by manual inspection
and reproduced in QEMU.

Note on Prior Discussion
------------------------
An automated review of patch 5/8 in Gleb Pesin's v3 mtk_eth_soc
cleanup series identified this pre-existing lock inversion.
  https://lore.kernel.org/r/179825201336.179043.13233003784945196985@kernel.org
Gleb split two fixes out of that series on Dec 30. Patch 1/2 handles
clock cleanup on reset failure. Patch 2/2 drains reset work on
teardown. Neither changes the RTNL and hw_lock ordering.
  https://lore.kernel.org/r/20261230-mtk-eth-reset-fixes-v1-1-6c2f84c7ce3a@gmail.com
  https://lore.kernel.org/r/20261230-mtk-eth-reset-fixes-v1-2-6c2f84c7ce3a@gmail.com

Because fixing this spans Ethernet (mtk_eth_soc/mtk_wed) and WLAN
(mt76) callbacks as well as multi-WED DMA device selection, we are
reporting the full evidence here to coordinate across both sides.

Root Cause & Locking Cycle
--------------------------
Since commits 804775dfc288 ("net: ethernet: mtk_eth_soc: add support for
Wireless Ethernet Dispatch (WED)") and 08a764a7c51b ("net: ethernet:
mtk_wed: add reset/reset_complete callbacks"):

- mtk_pending_work() acquires rtnl_lock() and calls mtk_wed_fe_reset()
  and mtk_wed_fe_reset_complete(), both of which acquire hw_lock
  (rtnl_mutex -> hw_lock). In addition, mtk_wed_fe_reset() invokes
  dev->wlan.reset(dev) while holding hw_lock, and WLAN handlers such as
  mt7915_mmio_wed_reset() drop and re-acquire rtnl_lock().
- Conversely, mtk_wed_attach() and mtk_wed_detach() acquire hw_lock and
  call mtk_eth_set_dma_device(), which acquires rtnl_lock()
  (hw_lock -> rtnl_mutex):

  mtk_pending_work() [holds rtnl_mutex]
    -> mtk_wed_fe_reset()
      -> mutex_lock(&hw_lock) [blocks]

  mtk_wed_attach() / mtk_wed_detach() [holds hw_lock]
    -> mtk_eth_set_dma_device()
      -> rtnl_lock() [blocks]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module populated hw_list[0] with a dummy eth/WED device,
added a 180 ms delay at mtk_eth_set_dma_device() during
mtk_wed_attach(), and called mtk_wed_fe_reset() under rtnl_lock().
Lockdep reported the circular locking dependency between rtnl_mutex and
hw_lock, and both tasks blocked across our 4.5s watchdog window.

The test covered attach and front-end reset. We examined detach and
the WLAN callbacks by inspection. We did not run kernel selftests or
test on physical MediaTek Ethernet or mt76 WED hardware.

Design Question
---------------
How would the maintainers prefer to enforce a consistent rtnl_mutex ->
hw_lock ordering across mtk_eth_set_dma_device() (including multi-WED
DMA device selection), dev->wlan.reset(dev) callbacks, and
mtk_wed_detach() / mtk_wed_exit() synchronization?

Best regards,
Pei Wang

