Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107926;
	b=hG5eXt+acndMNPnRtyZxheeeJqMz2w+vJYGlztO5RFTn18lvjLSUaMJX+JqY/koCQ5Ay
	 BZNu/FgPVa92ED2cyC/Alg6i+SNQvwmUiRX/xffq4E3eNT2mZ5gOsMWzCOJ65B3oMu3wI
	 Kd436ikV+Gx4ALV5fiXle9WGY7Lo5lkSFuoAJii7SVdkGv7QxK7NyC7yS9o3XTny7Qijt
	 FHElLqlMNibm07PT7leXWf0zRiYWMqL79gjiSJKQUXeb3ZHVv6B66lh7EKAR5iclNDtQr
	 vL5/Qi8UwegAYW5hz+TdRCJiqMgnMc03MLBEWjrmoRD/z+bI29/aXmT2V0Mw4b1X9sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=F6McSXUyGsLFAHVD0n9R8o/Do8PDd+KtBnj3a5KUMF0=;
	b=MIv6sb5h002HcQXpnhloFEqfCyCQ1lMgIIbQ2UJdfFWGqQdz56moGwv4H/vDSy6Qktd1
	 2ZAvnraqzrKhQp0fuWdJWIMviL/K4sJ+/uCWjzKTq+qvfJ+XI77lUFkHfyZFf/GVC0eEQ
	 aoqVOPIBL0as9bVoMdaa74inexe0ZDdyknYlB+ZKAvyu50aVISDkSfcFYr5zH683bf+5I
	 roPYBM7XorvsTiQg7rUrg37VTj2HG2Mv46QSDdF34bpd8WSmqgs8IECKXQ435e2h/gOAm
	 6wsl2NouVowuMlUh0C+VTZySCTMF7aFz5ZRCziKdVdJPK4VZcdf+6SUdCbswjTGd/0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=X2ZKAGfl;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC8C606A31A;
	Sat, 12 Dec 2026 20:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=X2ZKAGfl
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 51CA2E83245;
	Sat, 12 Dec 2026 21:38:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797107917;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F6McSXUyGsLFAHVD0n9R8o/Do8PDd+KtBnj3a5KUMF0=;
	b=X2ZKAGfl1sBbfkNkmIrnmsVmXV3KyHDGcWJbTALtHsfj/jRCM62vm10Blsy/1Gx8jDUyMR
	1XjfDzLwuJ4ibgyzEqayG+pdGhROEm5wpn7ny5Ure202DDJTy1pbxCpM8eBYIJ9w/WSFQK
	Ee58qVHRVayjq4VGVHrzgumNn9tDItyosAA34Wm9xQTSeRpICROwmq/SHxgGyPKD6QW2qj
	6WQnzkFSe/7P8cyqnJJesWytddmaixx7skpQxWMF4Uy/ydLevsZTBzlvg79oIfc7BCmtdx
	hA6R+zGUvOgYKzINGuxKdn2OmmGQEnXr/WGoP32Z8cEGbx0zuurg6KSTuBeY7Q==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id HwLUWu1BhzBr; Sat, 12 Dec 2026 21:38:37 +0100 (CET)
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
Subject: [PATCH net 4/4] net: pse-pd: pd692x0: restore the firmware state when prepare fails
Date: Sat, 12 Dec 2026 21:38:13 +0100
Message-ID: <20261212203813.2704048-5-github@szelinsky.de>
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

pd692x0_fw_prepare() sets fw_state to PD692X0_FW_PREPARE. If sending
"ENTR" or the download command fails, it returns without setting the
old state back. The firmware upload core does not call cleanup after a
failed prepare. So the driver stays in the "update in progress" state,
and every op that talks to the controller returns -EBUSY until an
update succeeds or the driver is probed again.

With broken firmware it is worse: the next update sees PREPARE instead
of BROKEN and sends the download command instead of "ENTR". The broken
firmware most likely cannot handle it, so the later updates fail too.

The download command error path does not reset the controller first,
as the "TPE" timeout path does. That reset sends the bootloader "RST",
which a controller still in normal mode does not expect. If the reply
to the download command was lost but the controller did enter the
bootloader, the ops now send normal commands to the bootloader. This
patch does not handle that case.

Set the old state back on these errors too.

Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
Kory, can you check the case in the third paragraph? Should the
download command error path reset the controller anyway? I do not have
the hardware to check.

 drivers/net/pse-pd/pd692x0.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index a06a038d4216..389d5241e5c6 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1567,8 +1567,10 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 		c = msg;
 		do {
 			ret = i2c_master_send(client, c, 1);
-			if (ret < 0)
-				return FW_UPLOAD_ERR_RW_ERROR;
+			if (ret < 0) {
+				ret = FW_UPLOAD_ERR_RW_ERROR;
+				goto err_restore;
+			}
 			if (*(c + 1))
 				usleep_range(10000, 20000);
 		} while (*(++c));
@@ -1581,7 +1583,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 			dev_err(&client->dev,
 				"Failed to enter programming mode (%pe)\n",
 				ERR_PTR(ret));
-			return FW_UPLOAD_ERR_RW_ERROR;
+			ret = FW_UPLOAD_ERR_RW_ERROR;
+			goto err_restore;
 		}
 	}
 
@@ -1598,6 +1601,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 
 err_out:
 	pd692x0_fw_reset(priv->client);
+err_restore:
+	/* The core does not call cleanup after a failed prepare */
 	priv->fw_state = last_fw_state;
 	return ret;
 }
-- 
2.43.0

