Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763656;
	b=1HsS4eFLjJ9gyAqNGUcTSNyC81g4yAzOG7Unz5DA36SfvwKGYT5nDYQO3BxSa/3AMAZU
	 Zlb/j1bS2rON3EiCg5LPcUsqmnPUkPg63ujFc+TrDT6gfwnVGbKFXw4LrXvkla590lfV9
	 YOVCtOqKqwAlcJO6CHsbQqZ8gngb/vg18fFwo1n4iLhrbpbjQCNU2+rC5/+RIRqv2Nf0L
	 YTvECdy7qKjsAtvqEX+GeiecIrfP9FuGW4b6EIA4T9wSv4Zzkd8R/OS/ceusrhsyY87bS
	 5tY4sMav+3jEjeny8snTbmwQYdARNAujxBF37r1s5vkmo7duOV67rs3blhzcPYt5RpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
	b=Za8QaQIYcJot+38/ZVT6eluBWhimdsX4RU8PQ2v90ntBqMgB6iTWBFXSFYQAgsNiKisl
	 ZTOi3QYlsNW6i/0K1cHWDBmVDe6cHQvkupJusz733mWRgds1b+Kze7bbNGZzUvXNlqi5I
	 hXOHGySGOe8MKfAWgnpahEgELWEiLpUo9iRUJr1vIP6JdeR2m/5vNcAcYBgeIIUkSHekH
	 FF+e4KKPk5r3t6a1SE5E2WKbSxx9Utkd0rTIJIovh2oFS55TaitEAzjBQbVYk5yGfWnS6
	 wjqJFha9sPMxzH4LYziNulq4jjH2s3DR/i8Uu9aNv/aEGNXhlO/17tl/xdbQFrmCSBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="Lq+ljwY/";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DAC606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DAC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Lq+ljwY/
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso194070a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763654; x=1798368454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=Lq+ljwY/hQcjXd7g/iIhuZK4DU/hIxGz2sYqhmDUcsb6pV9WFyQ6noPCW9w+G6NhOT
         vhpI0HgEieXdkOFvbXHrW62K1p3830uVh8gk05LAAEZke7GAkqFLOz/ZnSOa3Pm+cyH7
         i1sMGju00iaVOeWwjESROYUWGP/l7TfnFsUJeYyHoOVVFEUes+LNTB6P35RfgTCtZ90y
         IPxczETDaSrPHNCllZxbrxsx6QJ1sW0EgggxAe2GOjEeWM0fuNQKtFBgIGdVFRtnSVe3
         LQy9ht4I5xbBhKvEmRrFNgsIQmAFnYC1MQjjsE6D0H4TjwzAUINkiE/5kAC6QQlo2lr+
         AzCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763654; x=1798368454;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z/e9o3FMGguj2tK+PYk24J3br9l2Td9R/d9+EFmEaCA=;
        b=GyiDAfUNR+Kc9l3pdqFHrmAkeIz9QFz4HJpnRpTD728Q20ny0nL/NJ8t1vjwADw9wN
         DvbUbw3LiHaSDt4/UPrUYMqx6isc3Jn8Us2D6iQSfr0FeXsSobfldf2yLzOBoN9xjnOQ
         mj3f2vlxoj5B3hL7e/cJ8tA95mbPQQW21CEAhTVC7i3Wev0N98heOfe5MSh413uJKcHB
         zGefXWkN0fZI1QgfccIuj0hrvCvbdyEKQaXp988/evykjjSe5Ac2hGD35f9aX4QKwdYr
         OFwTIQNUck93OvIWIC38ErV/JcOOHANCJxSJSJEFTGMhrNSih5+zsc5gBmZrVLM5O4xg
         6+7w==
X-Forwarded-Encrypted: i=1; AL+hErErpafSm2vMJUgsrBIjCPWvgTZmuDfzabb2nlDBPnRZcx8MyMGQDCTr6/LZimf/K4PsOu7oENBJ8KKwWcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdnP5uSMmVbShsimVVaBiIBcfQR5w5KyyZCGvklVbSxE97IWW/
	59/dnTCDDj4ldHuqoxYj09PX4J9DijSdAum5SRlRUmdoOFKT1P7zpGvhldHrdAE5mmo=
X-Gm-Gg: AZFdTZdPuqo3XgfUAETPLh6sTC0jq9yOM84u0i9+aJrZoNfmojSqg7TH8Lwrk3D34HH
	OROgiB+lRQbV6gv8G2IoqLUEzGniTsstNJ++An8YGpf3fCZ3YStKuOedTcb3bmk6/32R+rRtLSj
	ADpz9vH+ISFTsBbklJwGjyokpIKZHqv9ksHxynmZWU9Jd3fiOfF73v1Akol5oH9yknk2fob2C3P
	C8v5POwG4VaiHihX+IXMiMgxxg3cjszTRJqAymqFHUu6tX8U5lQtuG0hwMUlAZ8H+uKIXRO1cLx
	NQNCbTi3zlG1MZO0TzmiaJvmBhqj6WYtUxRN2Vdedzm/J8hOJVxI9LbxwXOs2lzWiIqDwQzI4Zo
	ZRdR/PXHGjRP046FF70gr5xeuXwUoNS2U63PKcaPxyI4fJO8ufnrJdc4Xln4MYwGyu+I8UFyOtX
	paPv4I63D+wmzbsmkBu06OEzfn28PCaN+Cgrfg7P3gWsJjEgEro9Xu3lOP+eWiAoUkItjkgxpZt
	iCG0ubLW/2j6ae4Ib4C2tZSobKPZVszhdEQk0ubWTz/9/BVZlfcltXqtIf1bCGM6quSw5Zued69
	oRwPEtH4ZPiiIh1xhEfINJnDKnE3gHUixq6bN44OLUXN8Taxxj2ZR6akQyL8fzU81z59owbNjDg
	8HYQ8fXM+D6M5eCxG+32wCFW1YF9PgeN4Hvs=
X-Received: by 2002:a17:90b:3145:b0:3b9:ba44:a0f3 with SMTP id 98e67ed59e1d1-3b9ba44a57amr2766003a91.15.1797763654619;
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm6493713a91.3.2026.12.20.02.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:47:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve negotiated pause
Date: Sun, 20 Dec 2026 10:47:33 +0000
Message-ID: <20261220104733.891104-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

ftgmac100_adjust_link() derives rx_pause and tx_pause solely from
phydev->pause and phydev->asym_pause, ignoring the local pause
advertisement. That violates IEEE 802.3 Table 28B-3 in 10 of the 16
local/partner combinations (for example, when both ends advertise
Pause + Asym_Pause, tx_pause is cleared instead of enabling symmetric
TX+RX pause; when local advertises neither and partner advertises
Pause, both TX and RX pause are enabled).

Use phy_get_pause() so negotiated flow control is resolved against both
local and link-partner capabilities per IEEE 802.3.

Only update negotiated pause when the link is up (new_speed != 0) so
link-down/phy_stop() does not clear priv->rx_pause/tx_pause to false
and trigger a spurious MAC reset on NC-SI reopen.

Fixes: 7c8e5141ca63 ("ftgmac100: Add pause frames configuration and support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 565bda9328146..dafb6fb310996 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1471,10 +1471,8 @@ static void ftgmac100_adjust_link(struct net_device *netdev)
 		new_speed = phydev->speed;
 
 	/* Grab pause settings from PHY if configured to do so */
-	if (priv->aneg_pause) {
-		rx_pause = tx_pause = phydev->pause;
-		if (phydev->asym_pause)
-			tx_pause = !rx_pause;
+	if (priv->aneg_pause && new_speed) {
+		phy_get_pause(phydev, &tx_pause, &rx_pause);
 	} else {
 		rx_pause = priv->rx_pause;
 		tx_pause = priv->tx_pause;
