Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107926;
	b=l1V0y8DK6Zu0EUt/R604tcW9ftwe7Hf1+WPjqjudKdjH0HqKJydC518Eo1HLce5MubLO
	 F95VzZQWkR1pLtUSzmx6BSZ2Mvre/YIHIODrlivBg189WYzLUnbl8c6haCc630dOgGVUh
	 jIKB4OQuMhR4g0gNjIGqeI68wslvN+249cBq9PyAPH6FnHkZSAwPjfa+ltERV9Pw0Z2bM
	 pS/pD5ih/JIOIyE/4d+g+JYB+j+k1tVzXaQlL7McgrEyMvHieLh+iYXHREE3e94uMVlOL
	 AG9FsIwwIo5XqGEQVMCJelPHrE0XYKdmKKapZKIK0KWwfqkLkA5lUFQdSrJKoDpX3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=e7K8ji0BgEd8a1hvJTrgttB+D2b2GTY77Se6yxYLuEY=;
	b=nDHhOBCLa3pjS84BuH3Vu0Tl5yWeqtZpEg8AhXp+Pc3A9kkuzij2G2XkeAWQ8Nj/Uug8
	 jQiveGDHkQEgRYwxXfCi6fY9pxkLsEyh4l0baRaUQ3VxafspxGfGNDz0CT/gevRW/LTuX
	 pwxY1NF5lcXJ0slDu4eBKWx1PBnAYWxgUUSqIRNBACoDQ0kgsd646jOcz8hGUF3G78o2i
	 md8XC6kZiLEkK33krxsbL5TRaW2SpkWaWKfZnFv2F5kAdX23KOLTmcvxOOcHphkFfagt6
	 hy52pN9YM/aM0MwzKE+Ifw4icrTlGXu2eWC9AnhElBeuv0k87I1mFFUM7f5DZE5SUNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=jwkR85sT;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E050606A325;
	Sat, 12 Dec 2026 20:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E050606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=jwkR85sT
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 779D1E8315F;
	Sat, 12 Dec 2026 21:38:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1797107916;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e7K8ji0BgEd8a1hvJTrgttB+D2b2GTY77Se6yxYLuEY=;
	b=jwkR85sTRzA1BhqVzraVNfXSklhAT8gR5E3jxCJP/pdPjXqqbjNGT/0EWyVHHLwo8s2x86
	6uA3X9Jw9xr62Ogjlcw8HpeIvPBuKFY4PlFd5IfL9URaKqnOe8aM1qqDEPdabNamSfX57i
	XPukxe6DiT71IrFyTcdWve19N5Z7gdo1cVAN10CHLMJse//FBzQKeiO4lBeTOGrlKXQD9H
	oh94ICqFWntEDPa/ycCLYKQ2PJt/O/K8ck98knFarpXAxaeITkzwIriW/iA/GWLXRtNdUn
	IJ/zKO8C5ymQ3nb27jrkPxqHrx9BXe5HW8wuhChFDC3H91jPSJ1BGrqbYzGl5g==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id bAcZZoFdNb_F; Sat, 12 Dec 2026 21:38:36 +0100 (CET)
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
Subject: [PATCH net 2/4] net: pse-pd: hold the PSE lock when a PHY gets a PI
Date: Sat, 12 Dec 2026 21:38:11 +0100
Message-ID: <20261212203813.2704048-3-github@szelinsky.de>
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

When the first PHY gets a PI, pse_control_get_internal() reads the
PI's admin state from the controller without pcdev->lock. All other
driver calls on a registered controller hold that lock. So this read
can run in the middle of another operation on the same controller.

On pd692x0 a command is a message plus its reply, and the driver has no
lock of its own. So this read can mix its messages with another command
and fail or get the wrong reply. It can also send a command while a
firmware update starts, which can break the update. Together with this
patch, the commit
"net: pse-pd: pd692x0: set the firmware state under the PSE lock"
fixes that case.

Take pcdev->lock around the read and the update of
admin_state_enabled, as pse_pi_is_enabled() does. Before the commit in
the Fixes tag, this read went through regulator_is_enabled() and
pse_pi_is_enabled(), which takes pcdev->lock.

Fixes: ffef61d6d273 ("net: pse-pd: Add support for budget evaluation strategies")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
The free_psec label here also leaks a module reference, and
pse_ethtool_set_pw_limit() checks the PI state without this lock.
Both are already fixed in net-next by commits d1e25868c63b ("net:
pse-pd: fix module refcount leak in pse_control_get_internal()") and
dd81d889a87a ("net: pse-pd: check the PI state under the lock when
setting a power limit").

 drivers/net/pse-pd/pse_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index a3d4a3d7e525..779ee536abeb 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -1429,11 +1429,14 @@ pse_control_get_internal(struct pse_controller_dev *pcdev, unsigned int index,
 	 * aims to have the right value reported in the first is_enabled
 	 * call in case of control managed by software.
 	 */
+	mutex_lock(&pcdev->lock);
 	ret = pse_pi_is_hw_enabled(pcdev, index);
+	if (ret >= 0)
+		pcdev->pi[index].admin_state_enabled = ret;
+	mutex_unlock(&pcdev->lock);
 	if (ret < 0)
 		goto free_psec;
 
-	pcdev->pi[index].admin_state_enabled = ret;
 	psec->ps = regulator_get_exclusive(pcdev->dev,
 					   rdev_get_name(pcdev->pi[index].rdev));
 	if (IS_ERR(psec->ps)) {
-- 
2.43.0

