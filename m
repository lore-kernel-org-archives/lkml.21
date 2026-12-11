Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957364;
	b=ziXTutcRXn4D6QxHm1GEAcgqu/F+EzJ4j+AwJRlATV5o6fxI2ZHvmiJDDRhou47Trbrh
	 abDWj/FT8dGa61wlMoMreOHF/zgTBncZkkPE8ZI3rCOt5i+RwPLdij98M5NBCAc62CYwe
	 5xYeKgYvHGk3NMQIfVPlJUamFE871y60QwfRqN1vEXR0OOEOLtOJUoDBBHYk/pd0Wmgk4
	 V30ZwKBRCmNY46sZnqumbLjxEeRVBUeIvwQoCJ/0hds5oNpL4DZ//INhE7BjMsZvIEFxR
	 nJi4xlHasqL693bHRkzk+a19SRoqvqZkWDKOM96nZ09vl9JLMh7qQn6wUSNdyEv18iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=t7hDzcpn33Tw2smq21E/TH46igDdnUgTfSQ8wXSMyGE=;
	b=FiuOgBSkOSUVBgtkM2u2yQnwVEEKS7oKoJ/lPG3CtNOywATFQd3EqWjoKv/CaAXuZZ3B
	 vTDl0ySYhenrCpi3IiRUxVSAispVI2WDU9g/PxqnH3ZWO5mZxzxWBhHw+4I6FSb+36S5s
	 g+56IMB8jXUWGUT/nERoxiy1Y1if+YQT4QuS01WVi2vfJFD73a4Gie5Jn5AbuLbJu2jyY
	 6N3m/8+Pobq0LKKOJzkt+p9PWz/TaMquXUDqxxsqQ3fnm9JGQjgw59bfyg10qjzOTAMv0
	 mTB9OREPYdsw26Y49bUU8fmDIQ4qOHJgylmq7wPePCrTAeBlQ+CCSADrCvuVaIsSvUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="MlAb1/lE";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC41E606A31A;
	Fri, 11 Dec 2026 02:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC41E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=MlAb1/lE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957364; x=1828493364;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=uHZaqTUnLWDCXt1ly1sceTz7zDKi7wQBScDthTyd1lk=;
  b=MlAb1/lEjqmGCgV54RsvwnyL0XzlWnNi2kf+TV7cGU6JALa3aw7xBHpL
   EafkY+kSwQMQJc43ztGd+vc2upvqyAgUe6PewkIvSPiPvth2xHYClOHaa
   03xxNgeC/YZDkyOagVOh+krc/dMkbTU9g/7VdTC/ol2wmet9DZ8fGUkiL
   jn7zcaCyoWX9pJVYoqTAXCwhTr+/JHNmskgr81NPQaQ7SUM7Gcvrkp5FJ
   ACpPngQ0r02ZI90FD5/RgnoAkpQIjb18R2wAlp+L37eVPaPVniGAdSLnM
   6xqiqjbO2SN663D04EZ2s00bn6NkW/uBnTJ8Qfdgq8HoVne3oYXVSbtIR
   Q==;
X-CSE-ConnectionGUID: HfOpo17ZSoaBcDb4qgDu/Q==
X-CSE-MsgGUID: CPeNoYDURs2j1Ps5Xnuefg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67967072"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:49:23 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:49:22 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:49:22 -0700
From: <Tristram.Ha@microchip.com>
To: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>, Conor Dooley
	<conor.dooley@microchip.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <UNGLinuxDriver@microchip.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Tristram Ha <tristram.ha@microchip.com>
Subject: [PATCH net] net: macb: Fix MAC phylink capabilities so that it can activate rx flow control
Date: Thu, 10 Dec 2026 18:50:47 -0800
Message-ID: <20261211025047.12777-1-Tristram.Ha@microchip.com>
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

MAC cannot send PAUSE frames but can handle receiving PAUSE frames when
PAE function bit is enabled.  This is activated in macb_mac_link_up().
However, the current phylink capabilities set in macb_mii_probe()
causes the variable rx_pause to never be true.  The updated setting
allows that.

I think the capabilities work like PHY advertisement.  Just asymmetric
pause means the MAC only sends PAUSE.  Having both symmetric pause and
asymmetric pause means the MAC only receives PAUSE.  It can send PAUSE
but it won't.

Fixes: cc0a75eb0375 ("net: macb: convert to phylink_generic_validate()")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 5ad0e32e2b40..4677e436c909 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -1122,7 +1122,10 @@ static int macb_mii_probe(struct net_device *netdev)
 		bp->phylink_config.default_an_inband = true;
 	}
 
-	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
+	/* MAC cannot send PAUSE frames so the correct advertisement is
+	 * MAC_SYM_PAUSE | MAC_ASYM_PAUSE.
+	 */
+	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
 		MAC_10 | MAC_100;
 
 	__set_bit(PHY_INTERFACE_MODE_MII,
-- 
2.34.1

