Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957385;
	b=plJ9pQAupSkkdluXDQh0VIPRHCEl6DICGKFQlyu/IBG2BwfL/XDxuezdIVZ/q+XnGtDk
	 lulPeioGT0ofO/qGzZwqfNq25pxMqFzGCVOq+FIGsSPJsXYFAbGlBRozZ064w9+DXw2xt
	 yxTja2lNLvCVj5rgpg7XjoaqXNN+CYehT5bBCCvOkUNUP+KTS01AZ+wdhHu6bvBGN6upR
	 pC9m9rveejYOWXhJ55e4sj1GqAiWNTjry2SA9na+ynXvVTuu7A5+a6VvnKAnpf59y/6us
	 2JiU0Mz+DXF/EyzNbdOWtaV3Nu4kmdvgBuAFJMqq2ZBvjh0W7cJae6OYqqMumq2zr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=w6kHfQ7pavserO2WsCeK686ahaOyC7xw7o7Vz0pXZBQ=;
	b=5QCfItmQnOTNE/t7xKIBFst9ylHOCvtgLgYC3XoodobGGmw8SBC9yTzaJgG7Zbw6sQ7E
	 P9D/ErEdF60iiKvUOxGAqmYNQHu78nzxWWnu5zOYDDNYmaVAeuyGtcLcfhd5D6CDEmv9L
	 dYzy5XYKBjbaGkc4snG6biSFldhl8tQKq9FsDE1oz+O+5dJaFIS0DGdZCAgEC6hlrNUqS
	 IHfIMQfWahF8w5DYAl5UBd8Xa9EoIBxiLviWD5XpLt/K2mj00xGST/D5R22LRh5PLB59R
	 y1slh1LJCktHVz1DX+BFgG8a+R/t9meIFoUsxkcSJBvkzwSu8XCSmfcAxaJbOmwog1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=EOfjLnud;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8725606A325;
	Fri, 11 Dec 2026 02:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8725606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=EOfjLnud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957394; x=1828493394;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=fENUQddYOYgUjJNIWfOdJF5JlNcIno4fTyMNJCvfH6c=;
  b=EOfjLnudpiv4At0jAosqJ/Xc9VrRsZvQyPlNatZv74z/aYiv+W+c17ic
   xjA+CAOnJwEas+r7CW9rpq4nelAvmk8agIsHyy46xgrvnSu41xJEr78MH
   uOlpiK+mIl352tgPnCsJHJwDt5MTAVWyAx/oY1YMJtAB6mzPJBM6gG9fs
   N/y7OJmbWCb4QN1XGufvftV84aDeM95f6Wnh+PP/6v/jzdq1keyzdiPwT
   n+rkaHjBI5KNzTCvhGVNm2f93PEqZ6mIdUqoDwh0WUd2oguxxg690JuQ+
   T/qWweugOomKsJfLi8wZ73iRmyLsQQ1tUnCBHUK7PKklA4JU9rjAPAbVP
   Q==;
X-CSE-ConnectionGUID: 2eyIKXGuRCulW7cFv0eNoQ==
X-CSE-MsgGUID: uitan4oTS36qWd/h+bfizw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299174652"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:49:53 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:49:43 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:49:43 -0700
From: <Tristram.Ha@microchip.com>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: Oleksij Rempel <o.rempel@pengutronix.de>, Duoming Zhou
	<duoming@zju.edu.cn>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net] net: usb: lan78xx: Avoid error message when device is forcefully disconnected
Date: Thu, 10 Dec 2026 18:51:08 -0800
Message-ID: <20261211025108.12798-1-Tristram.Ha@microchip.com>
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

When device is forcefully disconnected lan78xx_disconnect() is called.  As
the device is not properly shutdown lan78xx_stop() will be called when
unregister_netdev() is executed.  The hardware programming done inside
lan78xx_stop() will trigger error message from lan78xx_read_reg().  That
function checks EVENT_DEV_DISCONNECT, which was set at the beginning of
lan78xx_disconnect() in previous code but moved after
timer_shutdown_sync because of race condition.  The fix is to move both
lines before unregister_netdev().

Fixes: 1e7417c188d0 ("net: usb: lan78xx: reorder cleanup operations to avoid UAF bugs")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/usb/lan78xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..bcf417ff1401 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -4593,14 +4593,14 @@ static void lan78xx_disconnect(struct usb_interface *intf)
 
 	net = dev->net;
 
+	timer_shutdown_sync(&dev->stat_monitor);
+	set_bit(EVENT_DEV_DISCONNECT, &dev->flags);
 	unregister_netdev(net);
 
 	rtnl_lock();
 	phylink_disconnect_phy(dev->phylink);
 	rtnl_unlock();
 
-	timer_shutdown_sync(&dev->stat_monitor);
-	set_bit(EVENT_DEV_DISCONNECT, &dev->flags);
 	cancel_delayed_work_sync(&dev->wq);
 
 	phylink_destroy(dev->phylink);
-- 
2.34.1

