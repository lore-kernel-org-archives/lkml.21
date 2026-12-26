Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287898;
	b=kTUm/S6Rm7v56hA16GmIB/MI5HZUGT4m5RXi5Q3Eyj0iUFsid8U8sdcQFDyI7Euxcwjb
	 7qVyos5cRp3IDy93SCCdnqNcbvZMBrMz8hSFnZ5dpyCqf/1BOXwmm6ACFd0DILQFF90ax
	 vKiQfPXvyRgDcsZ41a0XctQnpTre2TSeyCKL7yWm2+e33Wp/CMu+9VuEXEnYjjRKICK1N
	 j76kdMaNB2YpGrfLHx93MYNtDRMe9VyUByOUrzbMc3n+AZ+Jz+FrP5MidMS8aysezBwfY
	 p7ByiF9q6bMfnGcPXuRmX7S3AtMZ995W2eT+0KGkN4n+r7kG12MMAdzzUo5pbjKlNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=H9LlTr+hlpoqhNyvAP20XAgSieoyJik1icCy6Puzi8E=;
	b=1+dQ3K9c0PTmGjL5RNsxQDab281vdqUTBQUi90sy7w1CzTIiWuwNdnlEJJPSIZCsWb1N
	 q4DK1g8aYnU8EZKRBhgNoTuHpeszPbFAI+lqGTYqso5tNqaAfJ61/g77lcdslbSSbjLx2
	 xM0CLqfyQYtJx1m9zucdEH8YjWSxzncNH2J/BZZzJzYBWb+Bb7NqKLHfV3ZOv+1mNHevc
	 sOn7MzDsbOgTyTXmBFi1rg3Bebi2ZehuLy7nPVFREo/EThJsmw91KstMDaluNtIiuw7RE
	 8zNZp6Isqe4DGgH8zb3spR2H1eVWo1RX6Ju1OLcQFhOapC74TPgW+N5Uqk5Q7xu2igA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=jVqTmAKl;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E743606A333;
	Sat, 26 Dec 2026 12:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E743606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=jVqTmAKl
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id A3DFAE83A7C;
	Sat, 26 Dec 2026 13:24:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H9LlTr+hlpoqhNyvAP20XAgSieoyJik1icCy6Puzi8E=;
	b=jVqTmAKlEIhd7ztEugtp6RfR/qzD7WW+P0dsEzxz692FZ9ew2olxmg0N3PHrwgG/3Ymeh5
	VAmcdQBN4/j7tnmjVITrw9kQGwNONnCQ3ix9iPrOemAssNIQIeBnnL0iYe/Yx5QSC6xgdb
	Sh/Gtbw4v5T5lzqvBmmsW6o1AUmdmPd8DfmyjCkTgyUl640+eHwTAx5S/bpJhSRkos0ja7
	LAmdB3PBQYUjXnUadRtXPGjMiTl5JG5RJFKtIafZuKh5EKDrGxXu37yZGq3Av72xexH371
	LeSR11GFCvCVmMyCgK7lLC31ZYSpMysi1+XZ9Z2K/Bl3LZYRYValWY48gZO6+Q==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 61woSSQs3oZv; Sat, 26 Dec 2026 13:24:56 +0100 (CET)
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
Subject: [PATCH net v2 2/4] net: pse-pd: hold the PSE lock when a PHY gets a PI
Date: Sat, 26 Dec 2026 13:24:40 +0100
Message-ID: <20261226122442.3990221-3-github@szelinsky.de>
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

When the first PHY gets a PI, pse_control_get_internal() reads the PI's
admin state from the controller without pcdev->lock. Every other driver
call on a registered controller holds that lock, so this read can run
in the middle of another operation on the same controller.

On pd692x0 a command is a message and its reply, and the driver has no
lock of its own. So the read can mix with another command and fail or
get the wrong reply. It can also send a command while a firmware update
starts and break the update. The patch "net: pse-pd: pd692x0: set the
firmware state under the PSE lock" is needed as well to stop that.

Take pcdev->lock around the read and the update of admin_state_enabled,
as pse_pi_is_enabled() does. Before the commit in the Fixes tag, this
read went through regulator_is_enabled() and pse_pi_is_enabled(), which
took the lock.

Found by code inspection. Not reproduced on hardware.

Fixes: ffef61d6d273 ("net: pse-pd: Add support for budget evaluation strategies")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/pse_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a0..81295eac57db 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -1523,11 +1523,14 @@ pse_control_get_internal(struct pse_controller_dev *pcdev, unsigned int index,
 	 * aims to have the right value reported in the first is_enabled
 	 * call in case of control managed by software.
 	 */
+	mutex_lock(&pcdev->lock);
 	ret = pse_pi_is_hw_enabled(pcdev, index);
+	if (ret >= 0)
+		pcdev->pi[index].admin_state_enabled = ret;
+	mutex_unlock(&pcdev->lock);
 	if (ret < 0)
 		goto put_module;
 
-	pcdev->pi[index].admin_state_enabled = ret;
 	psec->ps = regulator_get_exclusive(pcdev->dev,
 					   rdev_get_name(pcdev->pi[index].rdev));
 	if (IS_ERR(psec->ps)) {
-- 
2.43.0

