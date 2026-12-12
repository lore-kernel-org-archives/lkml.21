Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108086;
	b=XN/Jw8ekVTgz1uoN4zvoMLAR2eq1Qx8UsjKOcC/R4UmMXQ+42+1mn+Ixw1LMaBO76Rwe
	 038M4NfbWoC5VVSsFUqcL8lTVVFF7sSaoc9JEctZVpEswQvzCqu5iBDzmFkoBVO6xlcvA
	 gu3feH0ZhL4aLGJQPrDxSud5+p3BzC4H0CBfMwm7GdB3rY8QaLiHP1cFOENxw4/YB3htx
	 UMoYekAL4MPOG9DCVNvk8MpbSW36Iz+h0CrDS9ScGh14LC6mqMX4ukACh5t4BtBZyOIG4
	 JDKdYyPnoQs5Yq7ZRyIkqdNHBDS2GzvkWebVtwouO/pduBqOXcCHk3ANtA79ci+CT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKuZX2hrqlAOS5wozEc5vzd5XeRn9kA09o/fn2f6Pbc=;
	b=ACmhomTfu9En8gUyxVBEXv8wFLD0jpEHIpkq1ujffuNrk7U4zw9s4jYrWl6YhjtIrj0h
	 6ssyrhLRjBbf4+064/GYsjgCgvz9TdfZM0SpVfETT+QNhSZIysV6WqyOm3mADP1nU2iZ8
	 w80ZV0Nx/laISVakBFAjLLr+N42NoDmmngBHkLVSNfBppbMUlP7jLyRGYb6/dblheth08
	 m98GthiIY6r6vf8Li5jQOa32J3gCkfTI3mVcbt01vxKQWOdj0cIeaSx4lVIR09nLXM78N
	 PDwfDx/HAp0vWVCoCajhsIHdH0n5rT/UY5SinKHdVx1Y9Bo6tWAxeYJAvAidx4O5MIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=TQswbNrl;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAFC606A31A;
	Sat, 12 Dec 2026 20:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=TQswbNrl
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 14BA0E830C2;
	Sat, 12 Dec 2026 21:41:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797108083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nKuZX2hrqlAOS5wozEc5vzd5XeRn9kA09o/fn2f6Pbc=;
	b=TQswbNrlpKOJ8ryAOXFIeE2wK3grEMbGHBHxltfq98ZKT7b+8SLOjvtb0Tj4IX4wDEPnEt
	fpHn2ujicOs4eXdYOhlUBd4e/ZN6KbOMNGnUgVPI8vCmoKt+d6xtVh69KJQQnqm6nLWxMr
	hggJRoo2AXmKYKw+aWd6LbC+PudL+uxhhliBkSnM6bYDzo405zvhlcT6yDqK4OvQLy2/F9
	8Nn/ErQwhL5DNG2wPr3iEENeGeoVUgBTpmy4qDI8Thgodz940QzpwOGNKUKzIe1nVxcJiK
	9WU+hViUV4D9yGh9vuR3tugSVZFtanQi9b6wBX5TajET/Imr30p1ZEVs40jQvQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id FS3T4cGKc-tj; Sat, 12 Dec 2026 21:41:23 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 12 Dec 2026 21:41:22 +0100 (CET)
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
Subject: [PATCH net-next] net: pse-pd: pd692x0: log a firmware problem only once
Date: Sat, 12 Dec 2026 21:41:17 +0100
Message-ID: <20261212204117.2705444-1-github@szelinsky.de>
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

With an old or broken firmware, or during an update, most driver ops
log an error on each call. A tool that reads the PSE status in a loop
fills the log with the same line.

Log the message only when the error changes. The caller still gets
the error code. A failed update does not always log a line, so clear
the logged error when an update starts. The next op then logs the
state again.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
Build tested only. I do not have pd692x0 hardware. Kory, can you test
it? The AI review of the PSE LED series found this flood:
https://lore.kernel.org/r/179677684920.3148.12008346487296489577@kernel.org

The stuck PREPARE state and the race at the start of an update are
fixed by my pd692x0 series for net:
https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de

 drivers/net/pse-pd/pd692x0.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 665c1aaea981..2619bb38a5c1 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -100,6 +100,7 @@ struct pd692x0_priv {
 	struct device_node *np;
 
 	enum pd692x0_fw_state fw_state;
+	int fw_logged_err;
 	struct fw_upload *fwl;
 	bool cancel_request;
 
@@ -398,21 +399,36 @@ static struct pd692x0_priv *to_pd692x0_priv(struct pse_controller_dev *pcdev)
 
 static int pd692x0_fw_unavailable(struct pd692x0_priv *priv)
 {
+	int ret;
+
 	switch (priv->fw_state) {
 	case PD692X0_FW_OK:
-		return 0;
+		ret = 0;
+		break;
 	case PD692X0_FW_PREPARE:
 	case PD692X0_FW_WRITE:
 	case PD692X0_FW_COMPLETE:
-		dev_err(&priv->client->dev, "Firmware update in progress!\n");
-		return -EBUSY;
+		ret = -EBUSY;
+		break;
 	case PD692X0_FW_BROKEN:
 	case PD692X0_FW_NEED_UPDATE:
 	default:
-		dev_err(&priv->client->dev,
-			"Firmware issue. Please update it!\n");
-		return -EOPNOTSUPP;
+		ret = -EOPNOTSUPP;
+		break;
 	}
+
+	/* The ops call this often, so log only when the error changes */
+	if (ret != priv->fw_logged_err) {
+		if (ret == -EBUSY)
+			dev_err(&priv->client->dev,
+				"Firmware update in progress!\n");
+		else if (ret)
+			dev_err(&priv->client->dev,
+				"Firmware issue. Please update it!\n");
+		priv->fw_logged_err = ret;
+	}
+
+	return ret;
 }
 
 static int pd692x0_pi_enable(struct pse_controller_dev *pcdev, int id)
@@ -1565,6 +1581,10 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 	enum pd692x0_fw_state last_fw_state;
 	int ret;
 
+	/* An update can fail without a log line, so let the next op log
+	 * the state again.
+	 */
+	priv->fw_logged_err = 0;
 	priv->cancel_request = false;
 	last_fw_state = priv->fw_state;
 
-- 
2.43.0

