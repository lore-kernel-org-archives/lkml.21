Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663717;
	b=eOpQZl1njeL0xxVHw79dbPE5tmy7jZBXOechxmlACRvm15Pb0PJNEXmOsPZASMOVGDFQ
	 fMOyghMXVDppyn6QomISJFdoZEQBZJNwvPf2iz/lWzT0LuVp1OC57RrRMiOTSpZYpbTJp
	 1Smy3EqQC+vGVO7ojMxX5aG3yBfpK+EUkG7rkQp0/n+YDeC6dIvLHhhVlcqHjXzHLekQv
	 JQOyV7x95nS1sUVFluzjh5opn3o3H2YFCAc91D+RlKZwnQRhEicA2BWzbADC9s9OnaJrs
	 gRN6sJJda9hmz+E2JDqvDr50mFo27VIqX0AogyRG+p3x1gGEhBdPAwrW4uVA2+EBx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	b=OS1gM0piNZ1ypYvgxiLiLVxLDuPrWcGm2Sjlbn8qv+Mf/SpDvPua1NvxZIjLsAx0XJSq
	 oY37bqhLn7YKec3mtpss3oNSjwrR2Om49GrYf71p5SxXT3SVbAFCPB0511UphfxEiV3MH
	 d1Suh1dzlZSmQYwLQFB4BFE/Cstbd7wsnskyyH1s5Kd/P5N5aZAL3fvfs2cUnADPvA90M
	 Jez23z6Lxt7FQ0kzJZCt0JyisVyEQSPKL/PkkoC7+F/zy+V18gZAhx2MY9/Ag28xdJ14N
	 SI8e0LxMsWiow3nM9zmidjVX4DtLAoq6WTS/mhssC8oalNlOzSVKxZD3PT2u71rgDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E94guGXF;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291C0606A6B0
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291C0606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E94guGXF
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f533bc59c2so18125895ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663716; x=1798268516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=E94guGXF+GVsJOGoPXCr86ScO0fe5scUswKLTQCzqyR36d14lc+I4RyZVWK79Dvljq
         9OXRft+sGl5pjQ3IjLB825F+6NFdkbZTDEVcOeI7eOkHN0+IsJMz/C/E7zv1JNAkPfsf
         E83zaB2nATFt75f2WDW/RuaGMq3GoWETjK45lnmlS54nZd7RNS5skAyoPjD4ULj7ksae
         UR9Ji3uBKht9HqyGTIFuaUqLTPixu2TfDagTI1hPtuw3Y67NheiMizLV7U1k3o9UWN+C
         OiQRLw3PGbgMMrxbmA8r9durn7BSKwDuQOxBedi3Qprfc9Cv8QvVjAqaOF4HL77AIkmf
         KAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663716; x=1798268516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=rdkBecs/fIY2Y38kX8F4VexahJ1wciAdsRItvgYYAC5rNBs5VyUK0M70KmIowWV2nL
         e3UCOczM+k97xr6xMNq4J3LRf6yup4ngWrYZpshoZvbfTQfvnTALoBna4mvhLEEAsxga
         RQZiUYLxgt3nfJGEkWQhLRW8p1bhLJSHGSrm8BdknOnXbnPd9FblbngHH2RvFpm/lTHC
         tQ4+mgeKhScSdmFYcYjJ/NXPLZpUr2um88Hz2mDmCOk+hjil4FicGEubC4OcSgywUlnx
         tZ7iVUBobs8+KeYRcRu3MPImMvcyeKbP6l9xR60jHiAtHulburaGSp5hZ1Usdkg+7JXW
         qtOw==
X-Forwarded-Encrypted: i=1; AL+hErGT+5IpyYXyZlNVa7PcwFMxZ4k4vP59uQ5j25bG11pxm4rN8UOWWr3U9/uatSw069YEVyMCgV8Ii834o40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEouKNZcriKrq0BetwQ3yLDmNvtUVgHcFPQHqHNsiVHq4RkXC4
	52HVRuKwU/ukFrGLN+GsN5SOUN4Tw4GEHnZ8Nfawmrwq6lVKIR8bVmL7yDhUxu6pG5w=
X-Gm-Gg: AZFdTZe0Y0q7JPKlC2ivS6tlFjYGPMTpS4IZR5JSq+nUKpDDBvnAov1Yj6R+bFqHBLi
	UiVZHG7QjLIizl+2cd2EAPfC9ph1B7iFXmTp8ylXzVaKJxt5iVdZVM3BJBPFm5f7WyPjQrHPB0N
	QTA4yyabc1fjQi5hYd5N0oKjs3IzAwpi/DB3dcQGij344WN3YTilrEsyHkH8q7szx//Iy9387SI
	/d1FKxO/t1/BjMRkSQ6l3teqPgs7eB6fglbKDSAkHSMq0qCNsPRYS9qAN4BIVHGs6dR5kd03sIG
	cLX+9GcUg2JZsOuMPVxHIU5yDaHqT5mk7IgHMyknMcpZCjhcZaKH5KrPru3K6oGW7jLk+jW58NW
	q5cKZQLbIxcch5Su0l1KCgRn4SUwVvfi/LUlfZ+rauQ1pcyrGYtGOqrg3dSlMo6WRsy+g/8dO5y
	F727mC3fM0ORw1eOa/n3132aWFS/ZmM9F14a5BFTwDWz5IUuhoMFaeqVgrAO3SNI7OzgyupAuGT
	b6pFGgpNyIJsghbJaenjrBFsyDg3jwxDvKKWkq+3BJqraYlwrexMiTUDW3G55kYFSK1BhKb2BNT
	2sk5mMOFGHOteE9NvAls4AChVz13XM0qWmaPgr3Ff3ZKt+JKb72aW4HP8GJyE29XA/bTG6X7ED3
	Of6c8XykB0A521fpOvbKGtjM7F4dsb7ghXNtM
X-Received: by 2002:a17:903:13cf:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f58cfdad9bmr6264455ad.65.1797663716456;
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sat, 19 Dec 2026 07:01:42 +0000
Message-ID: <20261219070147.2228631-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

