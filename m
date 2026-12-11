Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957394;
	b=RhQ7lmneh3ANZGjstfGixMSd4h3mV2tsdY44S50zYuYBtT9UqIsmG/klFFODQ4jp4CAs
	 J90SghIm7oMiACPeO4pKinW7SdVylFOQa7TlpcnsCGy1+0DvdJY1NIFvbPMP2s+Cj/oN3
	 9U7sJmPgNI0vzEfKAqjpqCN3UbtevTd88Lj9+YW9mkXsgPcauBuXYgyowhvTWC5F+Rn02
	 ziCvWZ51pYJY0OxNYD+Jjs6d7dMQjjW+fp9OpdZ6rpxJzXkld3WaYNDXoJz/UxlXFn5qf
	 q+sOaqZOao3ui8t4mMTbCWxKWW7CIRg7/gGFfxqfxZ/bD1ox7KQptgB+wRZ90HzH/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=/A5nOG7f0XLorYhusF7mvU0XkznW1XPUlzNpcqYRbLU=;
	b=VZ6NdzxsHwxTpNf62PvTGdnXfEbKESuOO7P1MJtwspRJJEkvhtN1oCGwjb2APlFAoff3
	 5w8zf8lKbdMP+Zv1CZD7BHHkl792V19Lgi23Y5Q8C3jyZ3HeGCc2dxEh9jtp/CYaqFWTz
	 oOXnF0F+YGxU7YKuRrS6VGS6qdfNFRhB4QXQTVznMROm/Ys3iFTzfG712OSrmjlEPISt6
	 2FnM0trM3Pv1wYinzFSpCifRmqxTyscZddcljLwm5VZS3JC2wsxz+bEzyNyGThZglLSF3
	 JCL5/uwAVrJJKHl/y+D43v91rqo1P6n0RduAccQI/4lE/Jkl8tG9U5kXMQlQPqfyLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=XVL4mV1Q;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B741606A325;
	Fri, 11 Dec 2026 02:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B741606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=XVL4mV1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957394; x=1828493394;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=H7ZykL0uVeom9W5zXuEp3XnLHsEyWxVtVzVY1I5U2eQ=;
  b=XVL4mV1Q37WRfEPoXgrIVoKtOt+6Pjt0nuxOOb9/OMwEyey+PgDSz5ss
   zLEbzOmcAKS+TfmY4AmSS5bYXESMerfCT2T8cmhkuTbxNDAi55BGzhthz
   u2Ftlhz0fXyGz9biVv1oVvdJ45Z2kHI15S1Ut+8vRgYMwCoF0KxL33qbZ
   uWKlA4KwO3oEOmyaS9WkroNO9KiqJNnnDxPrVg3CQ6Z72qxzibjKreIUR
   Nfu7nAdKzLknh/zP/GFyt9ZRHpUpe2lDFeruTkqE0fgEQOsnHkd63Trbu
   +6qSII+rQ3umC6FBWtf/XXKFZqpzenYm8nCAErEyEj+pBKq/lxCTDfk0+
   A==;
X-CSE-ConnectionGUID: 46IAYI6ARZiMrJx+pPhC8g==
X-CSE-MsgGUID: VFky4yaeQx+gifd3GbeqxA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67967084"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:49:53 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:49:52 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:49:52 -0700
From: <Tristram.Ha@microchip.com>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Oleksij Rempel
	<o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net] net: usb: lan78xx: Start statistics monitoring when link up
Date: Thu, 10 Dec 2026 18:51:17 -0800
Message-ID: <20261211025117.12812-1-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain

From: Tristram Ha <tristram.ha@microchip.com>

Before the move to phylink model the lan78xx_link_reset() will start
the monitoring when link is up and stop it when link is down.  After
the new code this task is never started.

Fixes: e110bc825897 ("net: usb: lan78xx: Convert to PHYLINK for improved PHY and MAC management")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/usb/lan78xx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..f7b2384f0de8 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -2323,6 +2323,7 @@ static void lan78xx_mac_link_down(struct phylink_config *config,
 	int ret;
 
 	netif_stop_queue(net);
+	timer_delete(&dev->stat_monitor);
 
 	/* MAC reset will not de-assert TXEN/RXEN, we need to stop them
 	 * manually before reset. TX and RX should be disabled before running
@@ -2558,6 +2559,11 @@ static void lan78xx_mac_link_up(struct phylink_config *config,
 	if (ret < 0)
 		goto link_up_fail;
 
+	if (!timer_pending(&dev->stat_monitor)) {
+		dev->delta = 1;
+		mod_timer(&dev->stat_monitor,
+			  jiffies + STAT_UPDATE_TIMER);
+	}
 	netif_start_queue(net);
 
 	return;
-- 
2.34.1

