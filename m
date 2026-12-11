Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957294;
	b=UykhmHyuK7LbIbRlq+bbMyzTlb0x57+mrYFaQsGJD//rAgc+Gz9n32Z8Sobpsb9pcFUY
	 WFNUxgZ+upaZFzqdrhPeoYj/5ugD6ZwmtTIM1fS0l+2987wKDFtOT4PaylxV3B4JeCVdH
	 vIWfVF2t13XzXvd9bmKDIRPT7QBHXRqRHVdZFJhe3kbWx62u2Oksgw0fXEbZAawh+Am1S
	 4pdakL9xlrtIxQPVoM/ewzA1Y1AwIAgdbtu8xaeuU9o3OtIaOsfbf19m/MwHZDT6uDTnm
	 IVFJYA1E0W+GyGMJldkiW0qKxLk0+PEWswaczsjMWcZHJMxRti0yYoUFeBw6PaXvX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957294;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=vf297wN9HaPob2RWH1bcdHPPz03ZMjsQV/2Zm4dIqxk=;
	b=jf+DQb89p46GKhQrlODvpbh/7yXFbjQcPpVIzMBQ7pwU2gBh0WhcX+vqVsz7c+2ZT0Fv
	 gwawX+3A201ti/tF/7YE1BWnr0UMaW92d/Ww19O9qZltlPvu4jV30oXunmfJpFcDC4u1B
	 z5S2n5dZejoZjxNselPuE6rgHfSGaXmdyZYbn2W9wo/FUWamaJUCzythPYp33/frHsJqC
	 NGKZZUvL5GuO8+OGf9WQW/pdB4yAAzcr+puosDSFuoJj8WXbwjC2j27gxprtq1wD7VuDi
	 Ox/hr/80x1knFlqezcXHRrGPV+R29z5lxwr4f/8Seio6dGYxFOwY6AXY7vxf/vQz/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=AwjMV8kq;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64807606A698;
	Fri, 11 Dec 2026 02:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64807606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=AwjMV8kq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957304; x=1828493304;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=svn9Zk65wR2zLvx/6z1+acbB9kQaDFGdag8VbnnMDXo=;
  b=AwjMV8kqiOQ7xP1xTU0kWG/Qhpix17IXEH2IoCaHgWFxWRvwJVELSDif
   0zZR0emhyvliyVa1XHxLc5PB4FWsS6BMNCCwTY1Oq1KBokXSubSCP2IfG
   l+D3NW6tDw8Cr1z1ESd6QaHgB673EIK3UnK1iBXwkRfUTiLzUseQT9zzH
   lO27x3pc3rYM5t4My5ICHnQp4KL67X+zKxh9DXgze8hIKAIjKc9ARssWR
   ttHPlRYbfDJ0P0YnluGHqU49OnPObzYAnrKqZ81WU5WrcyLAStAcFrn5R
   8L8Hm05KCoWIJSaBscAKcNhk3OcVw7uKyOTw/LGszDHlDpL4Q5lJW0/AQ
   Q==;
X-CSE-ConnectionGUID: ej0cuRjRQx6WiDgoOSmLIA==
X-CSE-MsgGUID: l3r66HseQ+CUdVhjzVOOfA==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67764761"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:19 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:09 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:08 -0700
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
Subject: [PATCH net-next 07/11] net: dsa: microchip: update IBA driver to support KSZ9893 switch
Date: Thu, 10 Dec 2026 18:49:24 -0800
Message-ID: <20261211024928.12686-8-Tristram.Ha@microchip.com>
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

KSZ9893 family switches uses 1-byte padding instead of 2.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_common.h | 7 +++++++
 drivers/net/dsa/microchip/ksz_iba.c    | 8 +++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 02ddce993c26..255931fdeb70 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -829,6 +829,13 @@ static inline bool is_ksz9477(struct ksz_device *dev)
 	return dev->chip_id == KSZ9477_CHIP_ID;
 }
 
+static inline bool ksz_is_9893_family(struct ksz_device *dev)
+{
+	return dev->chip_id == KSZ9893_CHIP_ID ||
+	       dev->chip_id == KSZ9563_CHIP_ID ||
+	       dev->chip_id == KSZ8563_CHIP_ID;
+}
+
 static inline int is_lan937x(struct ksz_device *dev)
 {
 	return dev->chip_id == LAN9370_CHIP_ID ||
diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index 9ee1e5226c8a..d4b580a611c6 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -102,6 +102,7 @@ struct ksz_iba {
 	u8 sequence;
 	u8 expected_destination[ETH_ALEN];
 	u8 expected_sequence;
+	u8 tag_len;
 	u32 cpu_port;
 	bool expected_tail_tagging;
 	bool waiting;
@@ -296,7 +297,7 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 		if (iba->ptp_running)
 			put_unaligned_be32(0, skb_put(skb, 4));
 		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
-				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
+				   skb_put(skb, iba->tag_len));
 	}
 
 	skb->dev = iba->conduit;
@@ -710,6 +711,11 @@ static int ksz_iba_register_switch(struct ksz_iba *iba)
 	swdev->prepare_setup = ksz_iba_prepare_switch;
 	swdev->management_rcv = ksz_iba_management_receive;
 
+	/* Assume KSZ9897 family is used. */
+	iba->tag_len = KSZ_IBA_TAIL_TAG_LENGTH;
+	if (ksz_is_9893_family(swdev))
+		iba->tag_len = 1;
+
 	for (i = 0; i < __KSZ_NUM_REGMAPS; i++) {
 		config = ksz_iba_regmap_config[i];
 		iba->map[i].iba = iba;
-- 
2.34.1

