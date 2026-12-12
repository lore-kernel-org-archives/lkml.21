Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107926;
	b=Kcm03iId8sNkt7oktN2ECC5Bcnxz45lV+mvUI4nOYNS6+IMd7OXfA/YCFCJkOjD/zwpy
	 GwO3ljgC1lEq3wE1SVdYUBkwvdATxEYLUlRCsp6gcGpgSYvCi4E63N9n5Bjh9zoHIneXP
	 SV0i0BnRkQ7XADaJt0hqXvOgnpPtZYWBAkdCqzTEHFuRx1Va2K3a6taDw5vArQH0xGMC6
	 LwBL9bFGluemRnrszD8o4C9hVPEYlDDBj86lLTvC55foBZc11rZfrmzrcwjSC0oWrAuht
	 2uSqFTXjf96YzP1W88cuhr/JET9+HH19YUrP8L8ObcLYuVITZ1jvZmD6Z9E4NksebbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bNFk7NO/hJpSCHXxM26BFZFDw7dXmdjabNkCuxIlhmg=;
	b=OXHDJ8vmg68tPk7o/eVXaOy4lX8ctiN80S7mYEwRwfYtyvMEFfTeMr1OEJXmL+tdffwM
	 /JGX3/U4ebsYdNyBU52WLYibYfq4kZgY173FwcknGtLWnCDX507FKS7Z/y/Is4OlRjvSJ
	 0ZqrWWJymSxTqk2mK1CxbkheWJcR5EyjGX/2Wfm2kpqQLyy3uGMNMJaUlvPeNLJS0zbmT
	 2i44yqWkfzjfyQGEgKihLoA5yw+dufcMl/+kFRB44hMRDNhmTYifq100jztomziAYC0eO
	 FoX2CUjEWWaFHwEnlUcNOykV/Qf6nFVncJOgeWdcUW36gooc+y4zMJ6aQiUsOAR7jrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b="WDvzfx//";
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E310606A327;
	Sat, 12 Dec 2026 20:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E310606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=WDvzfx//
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 39B54E830C2;
	Sat, 12 Dec 2026 21:38:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797107915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bNFk7NO/hJpSCHXxM26BFZFDw7dXmdjabNkCuxIlhmg=;
	b=WDvzfx//+AEEqcZGU+KELtPvFkB2MqKomwfSiLsZcrMV0OkxtTfyL/rEanytgVqxfbQmfx
	gfzf6JtgeJYTCt5eZiUkqpTz4yBrcLiHjpJglpi3RUHmhnqJcGzoy+jmUAHxxe3RZeE0bW
	f3/oQOfgzoWXX31xVzk8F6m0P+572YvH4famcS9CZMytZvfXLIriCMb0H9IQRr7sJKfMhS
	38aVrRgHcxZyXdbj+uboKKZtL8ZCWPD3ScpFbeoc22L3CxbFOAFVRe8B86HUGULGopX5bD
	zeTWNMY35tinI5P5H4l+lsOVBlYbFpaa4idyWW3MZ2FAIPnyDsadfphpF3u9Qg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id Gohxex4r353e; Sat, 12 Dec 2026 21:38:35 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 12 Dec 2026 21:38:34 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/4] net: pse-pd: pd692x0: firmware update fixes
Date: Sat, 12 Dec 2026 21:38:09 +0100
Message-ID: <20261212203813.2704048-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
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

During a pd692x0 firmware update, a driver op can still send a command
to the controller and break the update. This can happen in three ways:

- pd692x0_pi_get_pw_limit() does not check the firmware state at all.
- When a PHY gets a PI, the PSE core reads the PI's admin state without
  the PSE lock.
- The other ops check the state under the lock, but fw_prepare()
  changes it without the lock, so an op that checked just before still
  sends its command.

Patches 1 to 3 close these. Patch 4 fixes a failed prepare that leaves
the driver in the "update in progress" state until an update succeeds
or the driver is probed again.

The PSE LED series reads the power status every second. Its AI review
found the third one:
https://lore.kernel.org/r/179677684920.3148.12008346487296489577@kernel.org

Build tested. Patch 2 also ran in QEMU with lockdep and KASAN, with a
fake PSE controller and test consumers that request its PIs: no new
lockdep report, no KASAN. I do not have pd692x0 hardware. Kory, can
you test it?

Carlo Szelinsky (4):
  net: pse-pd: pd692x0: check the firmware state in get_pw_limit
  net: pse-pd: hold the PSE lock when a PHY gets a PI
  net: pse-pd: pd692x0: set the firmware state under the PSE lock
  net: pse-pd: pd692x0: restore the firmware state when prepare fails

 drivers/net/pse-pd/pd692x0.c  | 20 ++++++++++++++++----
 drivers/net/pse-pd/pse_core.c |  5 ++++-
 2 files changed, 20 insertions(+), 5 deletions(-)

-- 
2.43.0

