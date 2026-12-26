Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287897;
	b=Zlc3cxJMIHRlOjG4qZ0Afp3xZcK4z1XakhtXhCxuCDducvwIxYHXhLmS0WAjF3IN3QG4
	 Hswune3Av9M3mwpZ+PWq7XG0V3uOvdlJAMBWzbeta6PRXS+GaplIkcNrHNYNPsSDBPSZB
	 UM7UF3/+1rbml0kfTdf2GSvLIW87E9gYaifJBrL7q1/QH5yFt9ap8DJ26I/QZVdG+Dw0x
	 04PLT9IH0Yg3lrYOs4kcEm4R5dsJ0eXR6DC7JFNku3ZHbmknnB2ORw/1oZreRBMtVTHGf
	 bb9l1hLn2VZW3BDrskZAWgbNJcPxy8QEJd3nMXhbhWXWG33crEfgtU+JuabK/qS4YrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MaJFER5gb5YrDQjtmmiUlOGjr3PmRAiHEBjCCnXtmQg=;
	b=qiDIWTmno2n35VIMemBz1ytXayfAYi/F8pGhnBrX6/KfTPVaFOkL4gfQasc1tUFzFcvg
	 sde1k91MeUJrsnAZgdHnzJpi9CYzDV3qmlhtUsBgRkSPd7p9xPhJz2gdbgKPaky44emzB
	 r/CLXrp7PNjtQbT5gOlMtFGPz4KLZM7282rZUelz8s7BvglEg5/cOipAfFZuraaEpFo8N
	 sZI6Hkplq+dSmtUUHvrZ0WXv0Zq8YNlqho2hEtqm1v75+/vegtwTlpCXJUTtTzJmCKwG3
	 W9zpggc71IcbrQs4yBvBDEIcrHrYfm6H9OYG3/ZOIH/eT8+I9iHUe2aj/Pi5lUlxQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=LK6t8V3c;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B4E606A31A;
	Sat, 26 Dec 2026 12:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=LK6t8V3c
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id D0BE8E83940;
	Sat, 26 Dec 2026 13:24:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MaJFER5gb5YrDQjtmmiUlOGjr3PmRAiHEBjCCnXtmQg=;
	b=LK6t8V3c9KTlhb+SBXjjOGz+/kQj/LVvwLrBQyMhMfNzt5mID7Fxvzb2xb4mJWiQz4AjKo
	Mz0ZS/C1o4riNC18O+UoRl1KsYoPmRJEevbpulHwHhsQFNyGndKUyF1gP2tf5hXfqa8UG/
	9/MD/n/eqAT9dRpkG7E6RjVO3v5SyUsTdvGfYbeXVGXSdyV9TDYq3zrocZiAPH0DrTBDpq
	x5e66qMQFLyX/TsyJEQ1MKsUzqT5wOMQPbasoGoDBwdg4Ibjj8in4ufg9Xjz8lOgVCrDuP
	oV+3GqHTJHzrq0SddNUk9O7a4f3GPXHhqFWiaQilq5stjUlsiKZOALA35XeOvg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id J_5GTUEksPKE; Sat, 26 Dec 2026 13:24:53 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:24:53 +0100 (CET)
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
Subject: [PATCH net v2 0/4] net: pse-pd: pd692x0: firmware update fixes
Date: Sat, 26 Dec 2026 13:24:38 +0100
Message-ID: <20261226122442.3990221-1-github@szelinsky.de>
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
to the controller and break the update. There are three ways in:

- pd692x0_pi_get_pw_limit() does not check the firmware state.
- When a PHY gets a PI, the PSE core reads the PI's admin state without
  the PSE lock.
- fw_prepare() changes the state without the lock, so an op that
  checked it just before still sends its command.

Patches 1-3 fix these. Patch 4 fixes a failed prepare that leaves the
driver stuck in "update in progress".

The AI review of the PSE LED series found the third one:
https://lore.kernel.org/r/179677684920.3148.12008346487296489577@kernel.org

Build tested. Patch 2 also ran in QEMU with lockdep and KASAN on a fake
PSE controller, no reports. I don't have pd692x0 hardware. Kory, can you
test it?

Changes in v2:
- Rebased on net/main. Patch 2 did not apply any more after
  commit d1e25868c63b ("net: pse-pd: fix module refcount leak in
  pse_control_get_internal()"). No code change.
- Patch 4: the commit message mentions the resends and the normal-mode
  reset in pd692x0_recv_msg() (sashiko).
- Shorter commit messages for patches 1-3, same content.
- Added Oleksij's Acked-by.

v1: https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de

Carlo Szelinsky (4):
  net: pse-pd: pd692x0: check the firmware state in get_pw_limit
  net: pse-pd: hold the PSE lock when a PHY gets a PI
  net: pse-pd: pd692x0: set the firmware state under the PSE lock
  net: pse-pd: pd692x0: restore the firmware state when prepare fails

 drivers/net/pse-pd/pd692x0.c  | 20 ++++++++++++++++----
 drivers/net/pse-pd/pse_core.c |  5 ++++-
 2 files changed, 20 insertions(+), 5 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0

