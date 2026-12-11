Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957344;
	b=IgfHnUxbPbbn58LU/mtQlSbjLOycngKO/Rzh2RXaoblcAD6xAUcAk6KHb9d4bA0rgMwV
	 Uu3reCqKS9pmseh7jzYxJlRhkG81pS8/rHTr1hXHAxLGDXhgPzK0kKl35aT4AduPKirSX
	 Oi7YwL++8NjVmEwwUp2ikthxPOPyxwYvTTs6k9Jrk6SJOdInpN1mwYWormMr9IstPZJ3E
	 iZzENx5Pb3qZoBHc+trGRtEL2Z1G1jTnfTbzkcA2GwJKc0Vdm8bYPxBevz0IRu2jRIS4k
	 ucfbDs7zGRpL9ZJ/W6/cU8PSpp6iDYvPS4TqIDwOEV/NcYD0o4eJ1v9zsZMMw7tRU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957344;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VHje3pcuTzO7JBPJjIBqHGvUm0pG0BaIBMusMEzamIY=;
	b=zRpo9Rj5Lv77i5UHh7sNnXul6s60V4F0IOnrV4c3TN5fq9MDDg1WuAsQLuSHHkEluIDU
	 sTn3noigpyJqh0CpYK1YzhuAYQHVI7+/740QNkcg6v/aBMKKlbz4GtNf9j74RDEezy+dc
	 v/19mFEQPcE6Vw2wDKGD4YCt+fGwbwrOrlArMKWNTRfLUo8jkTXkUQFMcB1Rc+fSPHxW4
	 wQ/KLRugsrw+kYOLN8OgloBQ+lzM1ObS3SFtBbfJVudZVEl2/PPSrfEm0GdqC7r0T4m3s
	 R8gOB2iV9UavtLNYhYLhvxjBsNqEAIvEkge2ceNUkimuliDZQYLvQHokGA2Uxbt7Z5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dTQCQV+q;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8D2606A31D;
	Fri, 11 Dec 2026 02:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=dTQCQV+q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957353; x=1828493353;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XmljpHhq+6wc92EmL3JxEwDHJ4TZaxlJFEyzYZmkQ7A=;
  b=dTQCQV+q8ZK4/53eWw9z7TwwIrM7UZODUzWE8QR12IbBA4r4eLOe0NLj
   3X+VixQdz7MQtDLRWQIBGQKZ5ouETF1LLUT7yX8WRLMN7hIdRXquWcUlq
   gPaGYjO0c/jKsGsklDSpQMzFALBGLhBwkqZZbpOCnfGNcz9YxuWi8saKC
   CilyOtrOXdu90Sm1/ea4TcPRQ4LQeHgAbOwQou5H6zlEcyYZZPY7hCwd3
   /UlXR5rCQagDHThumk5zfQfQRdsxeKThy1Lk7uVpbEEINp196/xULjr8d
   cf01qSO3tJ/paMD0K1TsY4j1/qTSVbx6kczXaqw8m37Evku/fp7TwLZZ+
   w==;
X-CSE-ConnectionGUID: zwZjV/t9QyKYLQZnTO5+JQ==
X-CSE-MsgGUID: GdhsCVDiTxuLsi2EjVk5XQ==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299174625"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:49:12 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:49:02 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:49:02 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Oleksij Rempel
	<o.rempel@pengutronix.de>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net] net: dsa: microchip: Correct the text encoding of the apostrophe
Date: Thu, 10 Dec 2026 18:50:27 -0800
Message-ID: <20261211025027.12754-1-Tristram.Ha@microchip.com>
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

This is a cosmetic change.  The apostrophe is not encoded in regular
ASCII code and so sometimes a warning is given about the type of file.

Fixes: 9afaf0eec2ab ("net: dsa: microchip: Refactor MDIO handling for side MDIO access")
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 8819670cbb05..7fcfc1dea0b1 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -263,7 +263,7 @@ struct ksz_device {
 	 * This points to an external MDIO bus controller that is used to access
 	 * the  PHYs integrated within the switch. Unlike an integrated MDIO
 	 * bus, this external controller provides a direct path for managing
-	 * the switch’s internal PHYs, bypassing the main SPI interface.
+	 * the switch's internal PHYs, bypassing the main SPI interface.
 	 */
 	struct mii_bus *parent_mdio_bus;
 
-- 
2.34.1

