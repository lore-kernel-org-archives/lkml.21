Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983015;
	b=FO/ZNmFPQvAn9OtpYBD2eCcfw8nQI4vzSjHdadu91ZPBNspGMzMlKR9d9ZwDDsha3Vi8
	 FI2po6hi0zoJJRIOw5XJdnAuma3xHBuW0z5UbQZ3H1jMUuayzmvISTsk9gvzElWtyeStO
	 7jqT/zj6ISXogpkH8olnv408q5Vj7N3jddlZ7QxiRtjtwFz6JBzq49Jn4FCyEPqN36fY4
	 5OYSIyFv7ZYnapiRfYWbrY6BnRNIvODP4Hx+4xmCUXu5/D5Gp8jZq6JpMNAtSD8vGo77j
	 23WN59LNzidPe4ZLDYTPIontn+S13GkcR5ZOy7FU+QeepRSaxCUwBU9TIb9hM4rn3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pv0ybZVVKFnPx3WRdCht3NDEe3jicDa++lmggk+U4cU=;
	b=Va4LVjWddB/ay3PYXcYOFTMq5unY9i2YYuChX9hVV637ZTrIxqyuyR8ltPK2OhdjnoRS
	 zvg33SrvmRiOT/OBrpokpc34N1zsi7mssppteYLs8Tl4hB22xikPV6jmThwzK4cFyBNmK
	 6ODjpg7EAqKlSxyAucKBQiLVESx6sIl2vOZtqJaQQ/HmEovB9YWttipnlnQa9Lh6Cm4DJ
	 RuyJizoPqduq/VoBCcX6bhUzrcbXNalm2uph23IPgpQB000uPUYpBJwHyo26v9fpx5CtA
	 pv6Sr0AnfPEy8sUAKRVVPZsgwR1DbZvz9GQcIsqDPaMqvIc+LtUCgxmijWDiwppJALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJMy+ziT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640F7606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJMy+ziT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410871F0093B;
	Fri, 11 Dec 2026 09:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983015;
	bh=Pv0ybZVVKFnPx3WRdCht3NDEe3jicDa++lmggk+U4cU=;
	h=From:To:Cc:Subject:Date;
	b=HJMy+ziTaYCOJmg4yM1y+QCp9XjNQk+rW/KOUp+yzfOugFfSVhjwGWxTnz6bbtZWF
	 jaYxxMxVQfonGsYuNXPkE94lkX/T6GYi8PhRsQFO0zq0DORa8fDeczkOXCyWJr/13L
	 ps0cUSgiWFJ5rTX5gNnDYeq3mvuMucuIinNqwclP6YfJK1BNav8onJF6Mwk6/hlrJ6
	 yd2AbGdLK9cEKT+R22GVsqIvhSnmQVQSFKRzBExrm1aVgpfIYVWJBBDuf3tzhgQZ8Y
	 IISCtBsynwFrhL3ErQ5fNeRTRTrEr9v3fr9Krrvdk+PBWuT3XPuSTTae5PUcP/A8UW
	 AakSPHD32rM/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>,
	Ben Collins <bcollins@debian.org>,
	James Goodwin <jamesg@filanet.com>,
	Jarod Wilson <jwilson@redhat.com>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	linux1394-devel@lists.sourceforge.net,
	Please notify <linux1394-devel@lists.sf.net>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 00/10] firewire: Fix concurrency, lifetime, and cancellation issues
Date: Fri, 11 Dec 2026 09:55:33 +0000
Message-ID: <20261211095650.3293141-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series fixes ten concurrency, object-lifetime, workqueue teardown,
and packet-cancellation bugs across the FireWire core, OHCI, and SBP-2
drivers.

Cc: "Kristian Høgsberg" <krh@redhat.com>
Cc: Ben Collins <bcollins@debian.org>
Cc: James Goodwin <jamesg@filanet.com>
Cc: Jarod Wilson <jwilson@redhat.com>
Cc: Kristian Hoegsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net
Cc: Please notify <linux1394-devel@lists.sf.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>

Lee Jones (10):
  firewire: core-cdev: Capture resource handle before dropping
    client->mutex
  firewire: core-cdev: Hold client->mutex when publishing iso resource
  firewire: core-cdev: Copy inbound request payload into event structure
  firewire: core-cdev: Publish iso buffer atomically under
    iso_context_mutex
  firewire: core-cdev: Check event pointer before queueing in
    iso_resource_auto_work()
  firewire: core: Clear root_node and irm_node in fw_destroy_nodes()
  firewire: ohci: Cancel isochronous work before freeing context
  firewire: ohci: Serialise ohci_cancel_packet() and at_context_flush()
  firewire: core-transaction: Cancel phy_config_packet on timeout
  firewire: sbp2: Fix list corruption and UAF in sbp2_cancel_orbs()

 drivers/firewire/core-cdev.c        | 186 +++++++++++++++++-----------
 drivers/firewire/core-device.c      |   5 +-
 drivers/firewire/core-iso.c         |   8 +-
 drivers/firewire/core-topology.c    |  17 ++-
 drivers/firewire/core-transaction.c |  11 +-
 drivers/firewire/ohci.c             |  80 +++++++-----
 drivers/firewire/sbp2.c             |  30 ++---
 7 files changed, 212 insertions(+), 125 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

