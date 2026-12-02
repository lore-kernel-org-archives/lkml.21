Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204263;
	b=bKjLFAndkcEoEYcRYIjt2AwaBRZm2pc3XCLFjRcdZMiw9y4Sg9YYsH+QsYuDAfx/tFjj
	 907OQtnJ7gH2FeIoDV1o22vKeRkUBA9gO7mfJANb53SADn2RnWqIcBE/io4bMqqLi4ZW7
	 IVTqXy2fd9d+UPi1WYv609i4SZzoHZg+4cVrcJri3VYcZhoFxrNTcEDEbHYpc4lIc+odv
	 K9Ut2UCoByM23PdLEFgMWw8YWAXiYWWC766RnCJZtFR5nr9souhucSlaMqkHPwqSVlNV4
	 s78xjVqtm8i8S1tpAI8jZP9VOzozDpYNwGXCYqy8Icuan8jv0IcGQSeKNsegZttsPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BS7ui4tiEFEUC1s0KSbDAZFJb5BHPfNm8Salj5pMvmM=;
	b=nqGmdH6Gzf2aPFPNCjKFT91MeOfaFmKAOyjnUdxgq4CyMJ1SW1aDaylxAtOgheSvWnkh
	 7G4/oVG72oWdRC9Qth3+w4IzHzgq5M8MQ7dzuaBN2xVqysShcRlx+WLJe3jazVDl4RXmY
	 MPvHVNSu+ML2R8AcmAUeEF5KEcCAWTdhgKXJ1YgbmlcPycTefCdCpf2rgUm1wJ5n+zskM
	 L3H4J5IY/GszMc8/aZB7XPC+3mQoH+YpTPF4P2fTUHmga9IDaO5/ConmMZePxgHqlquxe
	 vmBkpswGrNAlWJC/CvffHTnK08sOvzaxRBMjvB+G+I2OUQb+xtnm+albSBMtvb3WB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ithVp1IL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCE7606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ithVp1IL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E1C1F00896;
	Wed,  2 Dec 2026 09:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204262;
	bh=BS7ui4tiEFEUC1s0KSbDAZFJb5BHPfNm8Salj5pMvmM=;
	h=From:To:Cc:Subject:Date;
	b=ithVp1ILNb3vgtmm9aPN79kkr3yO0yLLzJ+5G0Fq0szPwX7X0+06lYvbYaoUm/t4G
	 SbV0tgU2Xs67XW6/YiNEaAZBqsD9cBCzeKc5hqhCnHwhYx6HazZLP8nPWa5ITNVrGM
	 qTVusEfWmF701bk0zAxrVK0ktEWP7MlqUqgfVyz/QAwqNqQC5AWle+E5EAePb4zGSQ
	 zE/DEr3iWGmR5wUDNWhcsVG8WhwmfnyZvQofWCAquMOlniZm07z+CjNIZVyx5sOjET
	 dOVb95EE+IrmUiMwbEyx7SsnH5XW2StrT8U3aLw+jLKX0B00Yb/grQioMSdv/4dM8u
	 72kJ8bVZcM/Og==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Fries <David@Fries.net>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	franm@hrz.tu-chemnitz.de,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Markus Franke <franke.m@sebakmt.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Thomas Bogendoerfer <tbogendoerfer@suse.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>
Subject: [PATCH 0/6] w1: Fix Critical and High issues reported by Sashiko
Date: Wed,  2 Dec 2026 09:36:42 +0000
Message-ID: <cover.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

This series addresses all open Critical and High severity reports in
the 1-Wire (w1) subsystem.  It is based on v7.4-rc4 as it builds on
the w1 locking fixes merged in char-misc-7.4-rc4.  It fixes a slave
device lifetime use-after-free, a kthread teardown / netlink race, an
uninitialised heap leak and byte-count truncation in block reads,
unlocked w1_masters removal traversal, a runtime crccheck NULL pointer
dereference, and an unbounded MMIO polling loop.

Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: David Fries <David@Fries.net>
Cc: Evgeniy Polyakov <zbr@ioremap.net>
Cc: franm@hrz.tu-chemnitz.de
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Markus Franke <franke.m@sebakmt.com>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Thomas Bogendoerfer <tbogendoerfer@suse.de>
Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>

Lee Jones (6):
  w1: Free slave structure in w1_slave_release()
  w1: Synchronise thread teardown with netlink callbacks
  w1: Return actual bytes read from w1_read_block() and rw_read()
  w1: Protect w1_masters traversal with w1_mlock during removal
  w1: ds28e04: Always allocate family data to avoid NULL dereference
  w1: sgi: Add timeout to sgi_w1_wait() polling loop

 drivers/w1/masters/ds2490.c    |  2 +-
 drivers/w1/masters/sgi_w1.c    |  9 ++++++---
 drivers/w1/slaves/w1_ds28e04.c | 18 +++++++----------
 drivers/w1/w1.c                | 35 +++++++++++++++++++++-------------
 drivers/w1/w1_int.c            | 16 +++++++++++-----
 drivers/w1/w1_io.c             |  7 +++++--
 drivers/w1/w1_netlink.c        |  9 +++++++--
 include/linux/w1.h             |  4 ++--
 8 files changed, 61 insertions(+), 39 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

