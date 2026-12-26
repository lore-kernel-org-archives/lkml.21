Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287900;
	b=cGBdTjZ5Af6qdlPwdyLiV8g+u3Pbj70wEGnImefI8FjyReKbpBwoXLCIOGnxO62GeYqD
	 ts8MWxcoEmFAhHYMtnK4U1gpXCz6BC9fsYn9htOqOmFxGM4csXYxbQiemFbLMrPEdMfwz
	 GpbndGJj4pdUJ7AhfJ1BjB1K38ro5jXFl23cjdSA1deKsFQjaIMCc+Dv1twauldPTv55y
	 4Z7oakmecswypI9sIEUdAqcD5IW0Ox/KH35Fzyf9U+lvXW/3RNZodUqjObYwhnQvKEkDf
	 g4WAtdSNxOjvIyA7/n/OmtXXj4NGC+EzrOQw0i+JFfdhu/WISjV6RHhV7AKFixLkq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qO/AdSpdzZH+wQoXw1qHb1BIfffBrOpHaV9ltnV56V8=;
	b=MSxSZjTOuaAYS40OpcembCsV50A7To+0UOL9v5pE264H32sLjLENGe5e1fDvlCIog0sE
	 pdpz8IwOllNtmzVL+3Gl9ngmworoOM1lkGnEAZR0W1/srTMoteTxZO40t1ZFFDSG1i8jR
	 6IuiTckDX3m+HAQoIcFOwWF/oFuye4I1gLmik5bC97ynbEZQdlsXAoLgbWoXQufdIdNdg
	 gBZk9XmuMdC/eR3OyBg/JELlI8vDk+CReLkGAkJksLZ8BxPzgYwwJAMj6E7c1wbDPx3mc
	 Af2Fwb+0YSYt2iFB+0zjazVCl9Rxz3jp2ygD4Lt6NAF9v2W2qhbOPb7Wlx/2Nbhv2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=NMPYpNms;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5269606A32A;
	Sat, 26 Dec 2026 12:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5269606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=NMPYpNms
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 56108E83A78;
	Sat, 26 Dec 2026 13:24:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287898;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qO/AdSpdzZH+wQoXw1qHb1BIfffBrOpHaV9ltnV56V8=;
	b=NMPYpNmsFyfEse+7AczJje1Wi0Q3PTlO37uHrrUeCc7wxu2tRC9DsYRarHYImjZm1hO9AR
	I6L08pJ2o9rkQ4NEPvgKmLGuIf0l3nak/9l8aHZc7Nb8KStHs4+lbEst8Uf3+hAIOnTqIE
	bjBiji4QQ9xEtjZzpd+f35SDPJLHbn1RmEKfMCdG5hX5T+jbc3JGVoBV2doKxN12N7dPKB
	WPcnvGnFhAPgROShCv+bBDLpCrfsD8UlXUJsQC87ZaAqJD/fYd13cZsFIJiB44sEYXSDWi
	4xI/cvzGWG68On6jwmp43IJSwFsh6FEPyluqrGZ4MRuDRA1ysYoCVWrUrH2neA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 1-Pc-EhtrHak; Sat, 26 Dec 2026 13:24:58 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:24:57 +0100 (CET)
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
Subject: [PATCH net v2 4/4] net: pse-pd: pd692x0: restore the firmware state when prepare fails
Date: Sat, 26 Dec 2026 13:24:42 +0100
Message-ID: <20261226122442.3990221-5-github@szelinsky.de>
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

pd692x0_fw_prepare() sets fw_state to PD692X0_FW_PREPARE. If sending
"ENTR" or the download command fails, it returns without restoring the
old state, and the firmware upload core does not call cleanup after a
failed prepare. So the driver stays in "update in progress", and every
op that talks to the controller returns -EBUSY until an update succeeds
or the driver is probed again.

With broken firmware this is worse. The next update sees PREPARE
instead of BROKEN and sends the download command instead of "ENTR",
which the broken firmware most likely cannot handle.

Restore the old state on these errors too.

The download command error path does not send the bootloader "RST", as
the "TPE" timeout path does, because a controller still in normal mode
does not expect it. If the reply is lost, pd692x0_recv_msg() has already
resent the command twice and sent a normal-mode reset. If the controller
entered the bootloader anyway, the ops now send it normal commands. This
patch does not handle that case.

Found by code inspection. Not reproduced on hardware.

Fixes: 9a9938451890 ("net: pse-pd: Add PD692x0 PSE controller driver")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/pd692x0.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
index 962e0437bc72..a1848b8229fc 100644
--- a/drivers/net/pse-pd/pd692x0.c
+++ b/drivers/net/pse-pd/pd692x0.c
@@ -1585,8 +1585,10 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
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
@@ -1599,7 +1601,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 			dev_err(&client->dev,
 				"Failed to enter programming mode (%pe)\n",
 				ERR_PTR(ret));
-			return FW_UPLOAD_ERR_RW_ERROR;
+			ret = FW_UPLOAD_ERR_RW_ERROR;
+			goto err_restore;
 		}
 	}
 
@@ -1616,6 +1619,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
 
 err_out:
 	pd692x0_fw_reset(priv->client);
+err_restore:
+	/* The core does not call cleanup after a failed prepare */
 	priv->fw_state = last_fw_state;
 	return ret;
 }
-- 
2.43.0

