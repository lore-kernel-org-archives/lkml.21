Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287900;
	b=moQUHJkIuIwpo5z08poLmke2vF/4BTMsQ1BIDcHwdvnO2yOOFElw4INtr/bSOiHKwEqO
	 jiifdROP90VluthYcreY9cixA56jukuG71/dtvdJ7cVXQE2jlss9ztMp3ov68h83OCCnp
	 r4BkW2HuWaGjmmCrVaLAhSb/cm9x3ojC4m3OB9apSUc9PUji5m41ufDPHYkJOozVQjYfJ
	 KH2b1ALW/j4C8DcEvquHhWp1Fbvy96ybFna3VsJ5x2yE34s8xkFxqJX0DtutZ/sD6XHHW
	 oxv2Rl/xtq+ZfhjLP04IqWh01iTF1fDhx7i/qr08KTRmz+kwxqsQbGhqLTGIIIjpHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=h0wk4Gi5kKzJnFc+KPpQsyUlsDhja0naPA+aV7wEDOY=;
	b=DVTJGP0zeM8ozotD8HWSzaZ6siZYqwvAzOxSnZ1RP4FL4q8mwzOF0Q4FJaHmBxA7eMLD
	 PGoRgIoev+THDbLWZWpbc6D9k2lbwFrOgcvVArdMvmswJkXiX8+9xUw9kYpokSxHI1MoM
	 H4qfREhHiQWRqldRSpJSSBJgMOjmUNRDLVxbUVOihMSwJDJzjFYnQvwGc3GTHcBodi53C
	 GTw4Zfi8WYGb73KOsQ/lh0eKtcAr8fON1SkLGE67DrgBEeFQL3z23b+0V4btcB/JsQMSh
	 QQIf+MkBfaOB5QSrAHb5QojsEtwBBKN1hFCnOCAm9s3VZMSpg0eSW/0sRipR2IAKPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=RpXp9Tiv;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879B0606A68B;
	Sat, 26 Dec 2026 12:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879B0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=RpXp9Tiv
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 9C67FE83940;
	Sat, 26 Dec 2026 13:24:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h0wk4Gi5kKzJnFc+KPpQsyUlsDhja0naPA+aV7wEDOY=;
	b=RpXp9TivGlsuosmHyKNTGkXsuGjDrBN5ohgXiNjfyLiP2FBPY3iITDnYw24H9YsPXmdite
	RcZLBuuu/8wqEJPyLVvz9TAJKWcvsdVWSwbXZ0rQP0pJNXSpyL02edhIh6/ZzPuhSRkUfe
	ZbmRedSnTTVYfkaS7KHS9sZYq2mnPQmnS4CGVCoF+LCY8MkElK/bLo+TNVyJW752qxsIKw
	rNl6zF6a9mIzsOryt6LOpS43BPsWrIn0kDMIEwGC4GvZX29lxDyLsoacSIUozMFlYDkaoB
	nWJah8HJcSgnbYQ2e5ad7Ob8t9Fw7gy8Kbh0Gk0k3JjToUThvr+Bl8WwioeK7w==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id ZglQ4kA7HCCc; Sat, 26 Dec 2026 13:24:57 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:24:56 +0100 (CET)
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
Subject: [PATCH net v2 3/4] net: pse-pd: pd692x0: set the firmware state under the PSE lock
Date: Sat, 26 Dec 2026 13:24:41 +0100
Message-ID: <20261226122442.3990221-4-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226122442.3990221-1-github@szelinsky.de>
References: <20261226122442.3990221-1-github@szelinsky.de>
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
talks to the controller checks fw_state first. pd692x0_fw_prepare()
changes fw_state without that lock and then starts programming mode. An
op that passed the check just before, for example "ethtool --show-pse",
can then send a command in the middle of the programming handshake and
break the update.

Set fw_state to PD692X0_FW_PREPARE under pcdev->lock. A running op
finishes first, and later ops see the new state and return -EBUSY.

This needs "net: pse-pd: pd692x0: check the firmware state in
get_pw_limit" and "net: pse-pd: hold the PSE lock when a PHY gets a PI".

Found by an AI review of the PSE LED series. Not reproduced on
hardware.

Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/pd692x0.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index f405511efd3a..962e0437bc72 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1570,9 +1570,12 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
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

