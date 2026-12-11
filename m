Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957296;
	b=jzeSFzQWaAOcHULmj6R6FLV89RoXCuJyJdMvzUzIOZKttp9IBREmTLyO0gT+/yRUkRBn
	 DnW2jp0iyZGTqm6BBicD75k3OSWxh4gvJATSLmr4lqQBpJpBg9M1RjT3KUXA6Jg0Fh1gg
	 8M/YVMAKEkxHDe/izRWHG40D+mAIat2t17SvgZtp8Z1ya34Sysb5NWn32zTrLmwgCzYAP
	 7mEPr1ent94DKTwFYbyr/VdEBZrxx6OQW/JpN623Qo4/WChfs+//PK3JRfxBylngIuS1P
	 uDzP+VV1bV5zJgNw4oe/fW0k8nufHb3XNnJb3Si1U5iT9F3COuKqjUkpa28RAFu7UHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957296;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=557LbWY8Djvg07TSZRiGKT3dY++hcXgzP+j6E7mqGB8=;
	b=OAVrVEvPoKbJfq8r+vtwKcVaB+DoUVQWzYSyOWhMO8G8e/fBHXqv9amxHg7+1ND/baBG
	 1UFoWNlZqWW/0esARVf+dJOSkTlP3KqVBo9o9//cVAjAR4D8dJU9K3C3w86/bsyD+5PVC
	 ujNyhj3zTyMJwWY/R1zT5RSEfg8P2xCMu8rps6R1NkWrVgmD9piXm6Kr559cfkmKu+use
	 YPpt8ej+AmtR4BP4jJ1oxdf5QyGSwoFLv5Aj+Ce8Lx519tyTCMom38HjTXpl5UK2Kk6HO
	 2Uwskwk1UBDSRUro4dXszgema8QocwWnKyR79bqvfupMf+6hSHA0XuFua3YFU3s9PWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GwODgp0u;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A657606A6BC;
	Fri, 11 Dec 2026 02:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A657606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GwODgp0u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957305; x=1828493305;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jjJgmevIEz15zxSAdWTEL+3knbQuY88+xO750yDk/Zc=;
  b=GwODgp0uYYHBkJH95kxtRYZXQEdtV/LT8p5usN8gSjE6hAMt6uZ8XnKm
   xsMYWcSDV7OKgTXnuSWud4D3z8DvpD2a2r2RCT5X/1SRXSKmuRDkLnnYm
   JjtK0LD1KQflEt/+xhNmvDnwPas2PyFigrEb8NUD7rzLflIbT5B9aMB+V
   h/wlH8+uW5Zb8pAFihbTPzYq6XDx6IpUdRFvIwlnFS9WvYDSThvtOk6Mi
   fMuxsg4GCGMRUeS+aZxQgKIqWIt7E97mUGAen8ZKtJvhV+i73b3xSSU1j
   zhHUChWKqyaemA/7TgvaI4dBiuuJOklz5JeUw6C7h49VMQK2FCs5vSqOR
   w==;
X-CSE-ConnectionGUID: hSrn0xMhSRS0tQRAnvnstw==
X-CSE-MsgGUID: 4jg29TP1QbqQO5dD80j2dw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67764763"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:20 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:10 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:09 -0700
From: <Tristram.Ha@microchip.com>
To: Woojung Huh <woojung.huh@microchip.com>, Dipinder Chhabra
	<dipinder_chhabra@dell.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Tristram Ha
	<tristram.ha@microchip.com>
Subject: [PATCH net-next 09/11] net: dsa: microchip: update IBA driver to handle the initial delay
Date: Thu, 10 Dec 2026 18:49:26 -0800
Message-ID: <20261211024928.12686-10-Tristram.Ha@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211024928.12686-1-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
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

In newer kernels where MAC drivers are using phylink model the transmit
queue may not be ready during kernel boot even though the link up
indication is on.  That is because when dev_activate() is called
netif_carrier_ok() is still not set and dev_activate() will be called
again.  Therefore just checking netif_carrier_ok() does not guarantee the
first IBA requests will be sent.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_iba.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index 3bc028fe62fe..8a7d7a14dd61 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -843,6 +843,14 @@ static int ksz_iba_ensure_conduit_running(struct ksz_iba *iba)
 	}
 	rtnl_unlock();
 
+	/* Need to wait for queue ready to be able to send packet to switch.
+	 * Note a large timeout value is used because the MAC driver may
+	 * output messages to the console port thus slowing down the link up
+	 * indication.
+	 */
+	poll_timeout_us(int noop = qdisc_tx_is_noop(iba->conduit), !noop, 100,
+			800000, false);
+
 	return ret;
 }
 
-- 
2.34.1

