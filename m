Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655262;
	b=Z7evTVGaJ0hd7xE6Pg+lCkv99FiisnJnUZp4uEY8ysVxfnGxovlDv+NIJBtsS3mSZDBN
	 ZY0WldtigZ6QHbhzSZIVlqGRKlhBIVmbkmN0j952STNRNrAx5TBt92Smh6yFcQssDhia/
	 CfNo3BqVlJTmi5woLI+d9w+9LmMtZwil5lu0988YU17c0DoYdSKbY1wq7wzWutmIGMaRm
	 LSvHl0q099Vn3ZaA/fb0eaAFDfBoC6avyqn/zmOiBKbPuwZ5HIREgIUxYkA3oX3dFWGLk
	 9z6064w9KyGfpMqN6oJWes6jFq44PJkYjVcptk0Oid1DjhjfBq8Uds2HJDZMn/zmnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Rve5h5qKiDaP5KTYLb1X8UM8zlXu4Uiqda1wUUyOGh8=;
	b=0rO9STxl4Qq2Kulpl427JHsaveWbkkSY7o5D5aCK0LD665b1WhpgA6xkymxY4jAsgEy5
	 etfZdnlSgfNfPkKRNHQ9pwLGb9WZrO0AbJerVnYLiaExnIEw9nNzh52QUtkS0GBsctnMl
	 Ip9C9c4X+LrUgNeTEoKk3qFcHmmUZEwHXdJ+2yGaw/+FMNtFLKpISctw0KVDoMd4GqayD
	 iUMSm//igTwAfhe2GCULgsrkWFH/sKt+sW49QVywz66zhQUgRtdJPDIwvtSGADp3Ybqrw
	 TOh5XP1TezqS4jdj77o9vzFrHvajonbh0ZSQdHyJvS4s4tF+Pvy+ctzWOo+kwjQpkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mF0X6UlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE69D606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mF0X6UlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24971F00A11;
	Mon,  7 Dec 2026 14:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655262;
	bh=Rve5h5qKiDaP5KTYLb1X8UM8zlXu4Uiqda1wUUyOGh8=;
	h=From:To:Cc:Subject:Date;
	b=mF0X6UlVF+YGpcKwWoT41G1r4SRqXPn3/Jde+ErfvPJYd5m90c+wjRY8j7e5+jQ/Q
	 Otgop7a9BdmcBaz8IYUV6OBxAynvtIslvT2sgUDHtQUjAXvjYG7LVyCYPYMmsNDdeE
	 jIeSkqzTPK+T9HHjhZ4uTZkZPXROXHzNC9+LGSfmwlp/Fk6pcqqdfdE9udjM7QJjeT
	 D63DNM02IgWso+Cm+yxwg1hAYOhBVDpd4Ge+grjseT13pF+EMdrlQVxD9CKrQs/BKd
	 12E1vEVshDDfLAKHfNKwt1spFw2ikhEcVeUMRWDtq/P8R1mHYaE6zILxD3DebVpd0V
	 0AKOMq7qXtenA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Christoph Hellwig <hch@lst.de>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Justin Tee <justin.tee@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	Shai Malin <smalin@marvell.com>
Subject: [PATCH 00/10] nvme: Fix 10 critical bugs across NVMe target and host drivers
Date: Mon,  7 Dec 2026 14:53:20 +0000
Message-ID: <20261207145416.3697979-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

These issues were reported by Sashiko.

This series addresses ten critical issues across NVMe target (PCI EPF,
FC, core, auth, passthru, and ZNS) and host (PCI and TCP) drivers,
grouped by driver.  The fixes cover request completion and bio
lifetime ordering, completion queue wrap-around, DMA error unwinding,
controller and namespace RCU teardown, DH parameter validation, quirk
list cleanup, and RCU-safe netdevice lookup.

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Chaitanya Kulkarni <kch@nvidia.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Daniel Wagner <dwagner@suse.de>
Cc: Hannes Reinecke <hare@suse.de>
Cc: James Smart <jsmart2021@gmail.com>
Cc: Jay Freyensee <james_p_freyensee@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <jthumshirn@suse.de>
Cc: Justin Tee <justin.tee@broadcom.com>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Le Moal <dlemoal@kernel.org>
Cc: linux-nvme@lists.infradead.org
Cc: Logan Gunthorpe <logang@deltatee.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>
Cc: Nilay Shroff <nilay@linux.ibm.com>
Cc: Omkar Kulkarni <okulkarni@marvell.com>
Cc: Paul Ely <paul.ely@broadcom.com>
Cc: Prabhakar Kushwaha <pkushwaha@marvell.com>
Cc: Rick Wertenbroek <rick.wertenbroek@gmail.com>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Shai Malin <smalin@marvell.com>

Lee Jones (10):
  nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
  nvmet-pci-epf: Handle ring wrap-around in CQ full check
  nvmet-fc: Preserve SG count and handle DMA map failure in
    alloc_tgt_pgs
  nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
  nvmet: Free namespace via kfree_rcu_mightsleep()
  nvmet-auth: Reject empty DH value when DH group is negotiated
  nvmet-passthru: Free request and run effects before completing
  nvmet-zns: Release bio before completing zone append request
  nvme-pci: Free quirk list after unregistering PCI driver
  nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()

 drivers/nvme/host/pci.c                |  2 +-
 drivers/nvme/host/tcp.c                |  9 +++++--
 drivers/nvme/target/core.c             |  2 +-
 drivers/nvme/target/fabrics-cmd-auth.c |  2 ++
 drivers/nvme/target/fc.c               | 35 ++++++++++----------------
 drivers/nvme/target/passthru.c         |  6 +++--
 drivers/nvme/target/pci-epf.c          | 17 ++++++-------
 drivers/nvme/target/zns.c              |  5 ++--
 8 files changed, 39 insertions(+), 39 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

