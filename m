Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755889;
	b=iK+GCsLINevRwWCqnPWrptHRh5jKB63RXdlv5hcBg/ieGazau/al+pGnrP+D5FqAgAEj
	 PdkGlabDRLYPnmHk5e+H6/Jw2L31Bgd5apc8riieUIYCukRO2tlsKTBsvN6tRq/EXJ+4i
	 dxYC2Ny+qG0w3v38LIyn/x2pwREHNqdb9ZghnteeiRmiGJTyb4aIeo5Ysas37x9ztSOsB
	 2o4pnATWosOWCawpJL8HEfAPEBXzajq6gLUmdc1OiWXYsRqwb5gEUT0cZL8cgl7uL8Wzm
	 HkfyqtaoFp21+r18JJrPiR7qKIHQwx4IUfkbcPWC8OuAMwVa684y5Gfrpgnpm6Um0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	b=vBfcHY8pw5BCcw1xF1Tr8tYpjykFu+Rv/c1D6fiw2HKt8GCQDj4JzEo4FgW1ZZmOa5PN
	 qtt6/Jbqyj/d7HJqTuj3RtWHu0MeeGlrZP55Zx91soiiTjInx9fcEmdE9lI5SUgpv7MbW
	 OUfk0b7SEzjq9ay7yuGAJgS2xkx+3q79q2VivpXXCUYDUqT8MQrbS8OfFhuYX4Z9lX1li
	 /3Ua4yF8Rc/SWNjPnbSKhh4gWE15aneb1ayMeVIzKnF+OnBaTVeWLPMvoiNOHvOt43abo
	 mTSv5UZ+1fOY2kaJGX2KQoutJmWuqaBRYeunICzvtNYqvYamlEbesRz8zapaFvQbIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zY1GQA+J;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2143160A3815
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2143160A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zY1GQA+J
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05b465cd1so18071705ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755888; x=1798360688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=zY1GQA+JuDSygMDw8aw5qhoIGZoKAXwrge3Cc0fYBqFHRO+A/1KWOEwH8kVnE64bdS
         zaDEVtPLTuIGG8l/WT03+Z+nHgnWtNRJ5E2meAkHJd6DM7I0vEp2mtlg63u5hLG6tX5D
         rWWbVZ5AwoudJfVtXMKCSkb95Qk5WTHZIq84hUufIVmBe/6Plkrt7IPp8R/vCFWX1Pfr
         xQwqdrEWtsGYJ9vccPihyX6I/JcCN7v3G5j0RKgaaPNR/OlS6rHgYpVA3pX+B935WPmf
         2Aj1Q0yBPcEwIZoqmcQdJrdfyg5pov/pzox5DQc47u9UsBrx0LKoX9/hFNE/qGcjGVgu
         N42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755888; x=1798360688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=UzFpzSPWw/WajaJBu7rkkZd1CBecf/CtYA+Q+OmfmMmE2hjJAZVcX6R4Kd6Zgb1Rt5
         cyOcn8tfpJ4ry+LJZEKUC6kOway2OsPJjAVr1P23MVqGxLSDrKojnWtVlMRyZd2fhnhi
         iItGTPHCJvX2+EEgST9/vKUEVrE1uUiWTjv7enfTsO3L5CNQmtmaxFKyOclVK3A29lmR
         o8cI0ZOLWdywauy5k3d5s3tGmAJf5RkLk/lz9S0Jnu6vRZbhCCB9mnTztW24YsN7gFLx
         eP12+kXKEly5YDgyI6vtwcjmOtjWSGF4o31dse3sRl/tJDw6Np8x842+6g86d54YTTQk
         fQKw==
X-Forwarded-Encrypted: i=1; AL+hErGz5HWIAivzNXeEWllrpvOQcfXElbKvwzjLF0X5ycEiQZkDkcP7ZuEaSJbj0smY+IPncdBWVK9IXPPnPp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFLqm0SluDIALvBovnqWtWvoCFYzuoKhwfaq0PZcwiom14kq05
	O4dvEnnK678Pqvp9YPrpjCYSmo+O/rSA7TVySWuktYOw/pcx1dhTk0H4hQk/9zfb308=
X-Gm-Gg: AZFdTZegrR/HwGXUmQ5zjUZU1xt1ylITtSsCIhBNl8o5KuRUTJaOgk35Ms7S+JtxDAk
	i9sBhCq1Ga4FjNBJiynoOXlq4qQ3G5D0aCx1lEAk0Lhqo8f492nOhlOhX4blOuvc6U78TCuMV9C
	yGlviR+VOFbzdVPTnHg5aFiZhiqrIrN+QvUyFREJ7AkrGGS0QrmXoxJIxPtqvvRiLCUY9Q8kJMl
	3JqkPVb8lyHZ0ezTrPgZo1u8AieDoQq687ddXWegs9FZu6LB+xYpzVsXkzDbJtrVT9SvC6qwIiB
	tQbVKU8az4/WsTzjB2/BuvWWVmx+/xXW0ff7i1cc/lvdS3VCiGIWhoZD87uiv+lGgUv7w1rxIuo
	19V2OIk0l5GgFw7Jwtu1HPXPn75gvEcMjPGFYNv6Zr+qk4k02mpLvcmxTHuAWfONJZde6aHGlDK
	OrusFOV4vcLdZM3K7fpVocDruRiuNyKRIEMFNJB2BGuSBZckHZRW0jshqQlGrFA9ebBWNkeoMCB
	vObm/9snqi6HBsCpapzh6UjlG61+4zvf0wkRbr4Qx53c85Z7M3GdYuTHdRDpbpQ5ZF/ST+Lo+AE
	BhGvPrplLLe8W/MlrTjoY1ptQXuQ1EcIGZx/o2WdjeP5PLq8ShcqiRLRGIIAA8CGzI8J/qoONJa
	fX1QbDrj2NUNTPsNZQbSztXr/HFhTt/a041A=
X-Received: by 2002:a17:902:ec82:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f723882eaemr3318095ad.48.1797755888500;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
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
Subject: [PATCH net v3 08/11] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sun, 20 Dec 2026 08:37:59 +0000
Message-ID: <20261220083800.1-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

netpoll_poll_dev() already drives all registered NAPI instances via
poll_napi() (which serializes against napi_disable() through
NAPI_STATE_NPSVC). Implementing .ndo_poll_controller by calling
ftgmac100_interrupt() directly is obsolete for NAPI drivers and can
invoke the interrupt handler outside normal IRQ serialization while
also ignoring budget == 0 semantics.

Remove ftgmac100_poll_controller() and .ndo_poll_controller, convert
the RX loop in ftgmac100_poll() from do-while to while, and guard
need_mac_restart on budget > 0 so netpoll's budget == 0 calls only
clean TX completions without polling RX or restarting the MAC.

Fixes: 030d9828703e ("ftgmac100: Add netpoll support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0801fade5ec29..41b6a5e5e4dc6 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 		ftgmac100_tx_complete(priv);
 
 	/* Handle RX packets */
-	do {
+	while (work_done < budget) {
 		more = ftgmac100_rx_packet(priv, &work_done);
-	} while (more && work_done < budget);
+		if (!more)
+			break;
+	}
 
 
 	/* The interrupt is telling us to kick the MAC back to life
 	 * after an RX overflow
 	 */
-	if (unlikely(priv->need_mac_restart)) {
+	if (budget && unlikely(priv->need_mac_restart)) {
 		ftgmac100_start_hw(priv);
 		priv->need_mac_restart = false;
 
@@ -1725,17 +1727,6 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	return 0;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void ftgmac100_poll_controller(struct net_device *netdev)
-{
-	unsigned long flags;
-
-	local_irq_save(flags);
-	ftgmac100_interrupt(netdev->irq, netdev);
-	local_irq_restore(flags);
-}
-#endif
-
 static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_open		= ftgmac100_open,
 	.ndo_stop		= ftgmac100_stop,
@@ -1746,9 +1737,6 @@ static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_tx_timeout		= ftgmac100_tx_timeout,
 	.ndo_set_rx_mode	= ftgmac100_set_rx_mode,
 	.ndo_set_features	= ftgmac100_set_features,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= ftgmac100_poll_controller,
-#endif
 	.ndo_vlan_rx_add_vid	= ncsi_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid	= ncsi_vlan_rx_kill_vid,
 };
-- 
2.98.0.rc2.307.g244b56dba8-goog

