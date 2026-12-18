Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584224;
	b=Xzf3RcsVmtv+5Y4VBT0P6503MCVZlYVfOIwd4RSJkU09Sc6BHMZP+e9VHCj9Ktwf2tZQ
	 GudiCuxRdiyjzC0n2lsUKxbSTuNSk9UFFTBg9oVbThXAle1EOSXMRdy4mach3lge3sUY3
	 mridEPqEGrKGIe55bmLsfOGRrZh3q9FGWjb2FzvG537K/ga1Uijnid+BwXL+dS77uG4wj
	 rqbXrvznKpXsY4Os42Bxb16dFVYsOkxqjeHZzf5mgindlrnbTAH+8XENf+kzNAcWyFqL8
	 ZXGMCa7T2n7fStjqg6Tb/3K+hx9ZfB/I+7kLFv1DMpu//4Cwv6edhlhgTDSW/ic+yug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
	b=ItZ9lGUJhMDmbsP8wCoCBa/xTTE4zh2/zpoWbpaWn3wDDLJsxBTEUW3Tdlv/ORhke+Ir
	 87d5Hd+MBul7Px9ZBoKjm9F+mH70omSTIvkG5NOqZBPcwwAUX9R9T3evHPIFLcmrtRotx
	 eXreg+/9CmmIVyb6XIj9ijIakagUeImbVyVpNMlLiLxm3HaBHqUpJDCnobxtJzL25ke8x
	 YELNp6uiDIX2/GxvYwJiNCseCDm6JLcrKwwhhimMH4XrjQob6eBQsA24Wbg510q6Qjc7B
	 VsA7cg9XMUZSRCOHCCchVChRWNjgoRXThgZEVq1Fv8prP8AbBYoGsE8nwRoth6mQvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PUP4UXsW;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E322860A263F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E322860A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PUP4UXsW
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so749641a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=PUP4UXsWUcvBMl0cr+oU8K3xfbpyShklXuloXFU9XN/wrcwg9PRl46w1U68zRFUQwy
         yC/FSOb7xkMyeGqXv67m2UZPRIP8oQhyzOMykdRltBujZwb/ECEEl3c6GWxJKxolJoSq
         jTWAYINSA8mJ0ppZs9TWC9aL7KjYh2/jF4i0Ugr4cAcFrd7eAJhFgBgcgUxlXPJmKyj3
         dyk31OE6xUKz2daxwak8XnZjhDqKZ8VGHuADFfDEw6mJTaCa2DSh072EPWAL0Ymyuksk
         2JqTOigwE9/CNve6u2lz+zk5yOJ5P2/HE8roaewO+oJTNnU+jOB+RgS/FPXU0stISQAc
         C6sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=NOEzj+B826wbfyiJHgmc0TE2g/2zKiCTvugO/bt4+ojORSXejGq0G7CoomXoeKSBd3
         enDlo2YyIkcG7n5HBwHkJPpZ/fBctIvyEo/sVlBXcgiz4uSa7JYPtAlKsrJB1ARxJqF9
         IhiRaT1+AOTGWMnaBgfn3DJl6WRvD1uGfMVdIa/Bg8f8L/Tw2M10Kv2XZmr2lh+N1/FT
         J54f8WD/kphCB8KnY47g26eyInKtFg2NX8QkNKlWwBJui4OnmI2xXU2o2OhU3LMK7w6A
         KlA0zcq/2xCR7vsFCnHgBulZRHtASnAR63xrDPKmrxR16Anoa2woE//8BF9FA4HaGOCV
         jVtA==
X-Forwarded-Encrypted: i=1; AL+hErFGfIyZtXKVaFK97YNhwjg4kO4z8kBljO7r8sO73xXZs9/MnVMhkls2qAcbnWWWBVzKQFebijp2KKzFNfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlr0/wyzpkd2pbkudsO9pWgbnvVr6dDC2AkvVLxhPCn4c7++Ts
	mM158/gjvDzvikv7t4kziGC69E0eERIxko79QERQPxgP6RE8BsfKc9cKGd2XOHBDwdc=
X-Gm-Gg: AZFdTZfWHdtDdxdZ1t7irZCX1/Y0IZ2wQm5M/EdkT51dvAToWMqAOyrXnOFVr2/BKzv
	faITdExFHEp/3tQ8k1xocCTILdexpGQLHlxO+gD/528Wlc0C/s0aWJrGbLSY1ksm2iL6xz/qSe/
	XERzJgwOuEXebT6Oc3ufmmPBZdddjwWcYB/fQEaA/VQViN3+/rTlYJeFLUCbUcXRp0V341L9Ybj
	PpQSclnoacwe5aWuLfgfzXZdMQ9hbQqSUvF7jXf3SdkyOfAl2DNgJSNvwlncfQamRSKtycn0SAB
	B5sVd3BBei2vmNDJPj9vR8VdcIFeE912+3ivALJ3sTUznQj4OPIdG13o9JAvEzdsp6pI4IybPoe
	3vrUtHo5Ua8X818gmLvYZ/yIa+R6BveKNzQcu4rCRcX5lUD3GXjPMzP5UMDbR3/6+xVaKX+jKfy
	tWCFUVVm/3CsrTE9DzwxVfDMZtXVqaHltj1TPifJ4DtH+2ZILCTqausV2MvM4IPpOkH9utaY0ze
	RPSb9+WBH6spmtcUIM8+4Bi9eCpnTQOfUWViB+1ZN4gp+VPKToJEA2En5LnxdPNkr4vtYvgqjGn
	GjnKhPdZ7AzL5FNek3ueRagk2b6n8ra/FZF+dYOECOwg1VmR6mr/vzbbpExCYytT3hbrqXwo1Sm
	E8b2coooXACB9gAsU4g3N+DzL7R3cfpts7QdGuilV57T9gaz3q3FASmhR
X-Received: by 2002:a05:6a20:4305:b0:424:d3d7:11cc with SMTP id adf61e73a8af0-42b441eb1f9mr1331956637.20.1797584223493;
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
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
Subject: [PATCH net 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Fri, 18 Dec 2026 08:56:51 +0000
Message-ID: <20261218085656.3904602-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

