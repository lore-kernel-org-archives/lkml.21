Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107926;
	b=oj7dUrUhjUdhARW4pz5304459j4WxwCmZn16JGi+3aL3IxWX9a6E1nej5MbnDbUgHzlX
	 bQXl1tLF8cKCNwGhprBqiAmMe1uosj8Ru7HzlVxBJHl3GvwyvNlQzeFnHkK+gIPMVLAKd
	 ky7nkEQOYKQw2OtrSd+YoUDVwZjZZG6tNqsbF5GHYwmyoCFQKGddYQq60SWJFW4ij8zlh
	 ZQw22ltEYR4m9TMbibbxrpUz5KN7344P2vW8r3vwL5zFGkCuuYErW7vo8CMH5eNXcNK/h
	 aVfFGiJLobMXtdeDbhdGP+jKIlL9a6CHatXv98C2UKk3XzgQxSjlnoz52ZNUkAUHdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=NCLDTMtRQpgbxDPXgZIM0nCPhePdjKuRKtbQDS7RRxA=;
	b=hvb7ejOsyYjn91qTLCd08umxYtnK60qGnRvgtwaOLnEnT0XOvmYMrgYq+gyuKwx3+R9T
	 uoLL6+2WT/6husJfwQegFR7tqXaV2TKZVvA80oOzDBK2PDHrceTBfrrmBzSKWJ3zolo8n
	 Qr0NkwrYEKLxJV6F3Y9xngt6cBwMb5X+dHgED5t610qRJjm+usCNT7nVs5QTDZTG+uDo1
	 G/zH3SrbS/dYKkysjFUHLtGc6vDlbFqyE1vm2AYCr1+ufu10w0LLZy4xG1CloGj82orhU
	 gxLbLa/7oqQzU9wMTDFQmCTmdniZDsXKW051DcDYkON8ky7r4fQtqKMhBuqkHqZwkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=lP0UqKo7;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F623606A32D;
	Sat, 12 Dec 2026 20:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F623606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=lP0UqKo7
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id DE003E83244;
	Sat, 12 Dec 2026 21:38:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797107916;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NCLDTMtRQpgbxDPXgZIM0nCPhePdjKuRKtbQDS7RRxA=;
	b=lP0UqKo7/FUmUNN56EJ2k3jOIlK0upasgKbdUZojbiKblBqNo8Jr7LUDed7MCnlgjIumOk
	lGj2EGMQRw+YvMc2jt8G4HOviHgbCIpBMfGYntjSUiKxnR+mO6JgkctEd0Do52xgiuT7Pr
	Xyjlo/92VY8sugxjRSy+tD6njot3QooW6J8kXVVbmEKiwIO8izg6OH5XEN3wD5fxkd+SSK
	XgSk2eY21wQSCEcF3lJ3qEbKRi5a6jwF6qg7Ye5QdjIt2pjjuSffPEmfuPd+YcGB0HFYbR
	Zyv7Bt+lQiHqWhh3hTBisnEyIdYKFqtougJvK1YMrXIuVhDCMj6vs6iSU4s7mg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id m2Gla0qcU1Oe; Sat, 12 Dec 2026 21:38:36 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 12 Dec 2026 21:38:36 +0100 (CET)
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
Subject: [PATCH net 3/4] net: pse-pd: pd692x0: set the firmware state under the PSE lock
Date: Sat, 12 Dec 2026 21:38:12 +0100
Message-ID: <20261212203813.2704048-4-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212203813.2704048-1-github@szelinsky.de>
References: <20261212203813.2704048-1-github@szelinsky.de>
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

The PSE core calls the driver ops under pcdev->lock, and each op that
talks to the controller first checks fw_state. pd692x0_fw_prepare()
changes fw_state without that lock and then starts the programming
mode. An op that passed the check just before, for example from
"ethtool --show-pse", can then send a command in the middle of the
programming handshake and break the update.

Set fw_state to PD692X0_FW_PREPARE under pcdev->lock. An op that is
running finishes first, and later ops see the new state and return
-EBUSY.

This relies on the commits
"net: pse-pd: pd692x0: check the firmware state in get_pw_limit" and
"net: pse-pd: hold the PSE lock when a PHY gets a PI".

Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/net/pse-pd/pd692x0.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 102fad32e4a1..a06a038d4216 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1552,9 +1552,12 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 	int ret;
 
 	priv->cancel_request = false;
-	last_fw_state = priv->fw_state;
 
+	/* A running op must end before programming starts */
+	mutex_lock(&priv->pcdev.lock);
+	last_fw_state = priv->fw_state;
 	priv->fw_state = PD692X0_FW_PREPARE;
+	mutex_unlock(&priv->pcdev.lock);
 
 	/* Enter program mode */
 	if (last_fw_state == PD692X0_FW_BROKEN) {
-- 
2.43.0

