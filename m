Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957408;
	b=s0ODw0kj8Wk+n5WdU9kYWr0BZuB60UTEynxxMINFsZZOPKUzvAOZShyFz0Q3BEJRSX2F
	 EYfCE6/b6OR5jGRJmvV7AXXOEjXKs9CxFCKJCB8yNdM9lRSi5yDBG71YyzUDNEy2oL5KJ
	 PzyNJ4jWIYe2Eiw0TGz7rt0fsgCrb2gXEAONdkaNLnpPCPEopNG9OlJsRa4y+1lPJP4R4
	 ivrr6xrrTpaIPprmuHY/0dC82olYeqhyKfFhyO4T2LspK7PRLDNMILDM1Fzu+YK4zEuYN
	 Ovdt9/9W5bIKS0RHZXks6+kmP9rwA+9G6C6pF8fUqim7f0hgBP4Atkixd3Mol7LXXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nxNAx9ElMw/9lE8yWInNM30ddQPWUTpebqzTvAvbl58=;
	b=eU+CgTpvPz06e4jJQcq595Vtlj6VSdsfp4nrBNkJ39opW8MC60aBWb89YbC1j309d/5n
	 d8iLfog5d1IRuZVB/0MCcFdJHWGEPQlIyfnh9H9CelQW5CEG/P66Y1sqUc5WPqIIvSnc9
	 NPsYAAE8T5M49VZEk9zrxA+61s/PpQWHBKcWY+5qw4W6NpoXJstGdhVYsjXiwsi2O4SIC
	 5VitGCkwNMbALCq+LciPVQsQYEh+sHb5XPmi3idTVoQlr9FHV+gKwV3uEiTyhoG2yV2VH
	 Et3QXWvy/kDhFT72f8OlOIYQjJa2lroJZvG/DcoxNFgtSijGWhb/C/HdOhefHgukrlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QkyrEYhc;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB91E606A330;
	Fri, 11 Dec 2026 02:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB91E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QkyrEYhc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957417; x=1828493417;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AEvUMahCZ6mHHGMFs9UKL//xvpE6ej/NcvDeW5o9Ik0=;
  b=QkyrEYhcGYXOPxL5Mttgqrhok9iUTtkdhz5xvDQxPt/6eQ4pFXBVClF0
   EkGxPdM60fvFwIQQ5/WUIDDkdsGnnmNIrhomj1SQP1BdcEv5Npnsbdlei
   nZeknl8XUWeP31O5Vm+oqkV/7X/lsriOkMA9V4Lvdeb1DOzD2z4Qo0VrO
   ShFAVmddgxWgYD7Clrt0KDngkQ1RFhZnZVLNhAKuCJCeEdfLqYd4odfzT
   Mlen0sVtHac5eEVwXgNOezpFcWsl0YR6SO0Od8IF9E0RQLaJt2tiZ6mjk
   1uFaBf/B/sAFnqpuLiI9ivjwANSIqpjH0yWUB4D7WrU7o+HVxGDZ+jMTM
   A==;
X-CSE-ConnectionGUID: 0BU0o64oSZKB7J1Lk0fy3w==
X-CSE-MsgGUID: HQEntZ/UThCy1UQmEpv1Ew==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299174675"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:50:16 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:50:06 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:50:06 -0700
From: <Tristram.Ha@microchip.com>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>, Oleksij Rempel
	<o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net] net: usb: lan78xx: Fix a display message
Date: Thu, 10 Dec 2026 18:51:30 -0800
Message-ID: <20261211025130.12830-1-Tristram.Ha@microchip.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

From: Tristram Ha <tristram.ha@microchip.com>

The hyphen in the displayed message for using fixed link is not in
regular ASCII code and so unsupported terminals cannot display it
correctly.

Fixes: d39f339d2603 ("net: usb: lan78xx: refactor PHY init to separate detection and MAC configuration")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..ad8b4d693a94 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -2643,7 +2643,7 @@ static int lan78xx_set_fixed_link(struct lan78xx_net *dev)
 	};
 
 	netdev_info(dev->net,
-		    "No PHY found on LAN7801 – using fixed link instead (e.g. EVB-KSZ9897-1)\n");
+		    "No PHY found on LAN7801 - using fixed link instead (e.g. EVB-KSZ9897-1)\n");
 
 	return phylink_set_fixed_link(dev->phylink, &state);
 }
-- 
2.34.1

