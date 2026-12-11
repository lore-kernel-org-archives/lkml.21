Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957293;
	b=YravlWODAyklh50cyS5og76y1d1NGs+FDzGnsfHGqmbIqFcpclRCQn6Mee/kxDDvyq2k
	 8UFd2pB+bz3Ul7I/ZZoNMgQ4EZxs0QPllnPKyB39zHbzRB27dInXXS/PE1QQ1X5l5Oj1Y
	 g9FB/HIUk0DjjFik2LsXmQTLP8PyEKD9BlTlfu7SfTD75R6bC7F2VNGpu/I/ZXB43f58s
	 YgIEQ+PpMJ30oHAvxmnpP8EqR9K6/sEzN/0uQmd+n/mHD4g6gPXwaxvr8pJoYFaiJG3xG
	 pwE1PdsSz+UejD+vju9rgGoJWlbzYCHpKLBXnPeBxwqCXZM+cnyXby6QrwgmdgCKlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=e0WUcVZ/nlYAz7Y+UFYBnH42xAJlNaLnMBddNeAIDSw=;
	b=f9GxdfSE3T9JpDrpPwFR6X3WQn3gvsKs4qC4RVQKck2uRbQyPy8iHdiFC6XOxFUdS+CV
	 aOYxG/PAaOVWMZKLf9pp9XlSIYJZSjKJMmAtYV4aAyAyCzxMyASdbb5GepjltsnHpp1Lu
	 ZuP/4QyChrpcrLM1VIMT0pN8yn9/SQo66GspnIkhzc7LusBkWaK9KMhzNNCB2qmRbZGZB
	 vuC9nK7T0jdt7+BXDdNtitq8zrtXefjf9HDVhSiA14kM2BEV8YiFvNJFEijeN5/ewnZUs
	 FXunA1Ix6GW1GNnms6vQwIy8+bjdpH7gqCkcLHcxb/PGpIPTapgib7k7tybRWKDUpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wUaVQ+5k;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05156606A334;
	Fri, 11 Dec 2026 02:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05156606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wUaVQ+5k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957302; x=1828493302;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GGSUCabyIzQyR1AqG84X5pjeKDsazB1PCOlRV50CBcQ=;
  b=wUaVQ+5kYV2ztNMQfZTtjqZO4QKPnVunC1xZfe0mJ05XCTDjF/rAb7Vb
   mCEDFImSnqIeMhhWB29V3BaIBG32f3JlMi3/XTDbvqkfaZ0koH4GNx89e
   Zb8wzqBsdr8tFfG2/okjfpCAKF8/31kaUTubDUxL5OIpfZSQWvFe+kExP
   sO8vtzhXpe/EPZ2wVGOL2lF7deJz3VHYtt2zbHxotS4lZM7BLVFluQlDY
   pjvvBBLfu5dtNMdjYidEMzZmPArosAwqoVtA60evIAZgHG2zJMWPUtIZY
   Hk1xbZ3hX7w8h5JtvaE+AIgcmFaqDEBwhaOX5Uq5uZBBWVx3VP/po8ZKu
   Q==;
X-CSE-ConnectionGUID: OB3y6F/PRrquZepqvUDxwA==
X-CSE-MsgGUID: qR1gZKqBR86/Xc/sdD24hQ==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299174558"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:15 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:05 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:05 -0700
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
Subject: [PATCH net-next 02/11] net: dsa: microchip: support Ethernet register transport
Date: Thu, 10 Dec 2026 18:49:19 -0800
Message-ID: <20261211024928.12686-3-Tristram.Ha@microchip.com>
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

An in-band register transport must receive management replies before the
KSZ tail tag is decoded.  Add per-switch setup and receive hooks for that
transport model.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz9477.c    | 4 +++-
 drivers/net/dsa/microchip/ksz_common.h | 6 +++++-
 include/linux/dsa/ksz_common.h         | 2 ++
 net/dsa/tag_ksz.c                      | 7 +++++++
 4 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microchip/ksz9477.c
index 17c55e4311ea..43f86b134c48 100644
--- a/drivers/net/dsa/microchip/ksz9477.c
+++ b/drivers/net/dsa/microchip/ksz9477.c
@@ -2,7 +2,7 @@
 /*
  * Microchip KSZ9477 switch driver main logic
  *
- * Copyright (C) 2017-2025 Microchip Technology Inc.
+ * Copyright (C) 2017-2026 Microchip Technology Inc.
  */
 
 #include <linux/dsa/ksz_common.h>
@@ -2121,12 +2121,14 @@ static int ksz9477_connect_tag_protocol(struct dsa_switch *ds,
 					enum dsa_tag_protocol proto)
 {
 	struct ksz_tagger_data *tagger_data;
+	struct ksz_device *dev = ds->priv;
 
 	if (proto != DSA_TAG_PROTO_KSZ9893 && proto != DSA_TAG_PROTO_KSZ9477)
 		return -EPROTONOSUPPORT;
 
 	tagger_data = ksz_tagger_data(ds);
 	tagger_data->xmit_work_fn = ksz_port_deferred_xmit;
+	tagger_data->management_rcv = dev->management_rcv;
 	ksz_tagger_set_link_local_to_cpu(ds);
 
 	return 0;
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index 76f08e4dd923..d50d5ca55e0e 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /* Microchip switch driver common header
  *
- * Copyright (C) 2017-2025 Microchip Technology Inc.
+ * Copyright (C) 2017-2026 Microchip Technology Inc.
  */
 
 #ifndef __KSZ_COMMON_H
@@ -235,6 +235,10 @@ struct ksz_device {
 	bool synclko_disable;
 	bool wakeup_source;
 	bool pme_active_high;
+	/* Optional sleepable transport setup before switch configuration. */
+	int (*prepare_setup)(struct ksz_device *dev);
+	/* Optional softirq handler that consumes recognised management skbs. */
+	bool (*management_rcv)(struct dsa_switch *ds, struct sk_buff *skb);
 
 	struct vlan_table *vlan_cache;
 
diff --git a/include/linux/dsa/ksz_common.h b/include/linux/dsa/ksz_common.h
index cef71188a6c6..0412c3d53b11 100644
--- a/include/linux/dsa/ksz_common.h
+++ b/include/linux/dsa/ksz_common.h
@@ -32,6 +32,8 @@ struct ksz_deferred_xmit_work {
 struct ksz_tagger_data {
 	void (*xmit_work_fn)(struct kthread_work *work);
 	void (*hwtstamp_set_state)(struct dsa_switch *ds, bool on);
+	/* Return true if the callback recognised and consumed the skb. */
+	bool (*management_rcv)(struct dsa_switch *ds, struct sk_buff *skb);
 	/* Bit N: the switch traps frames to 01:80:C2:00:00:0N to the CPU.
 	 * A switch driver that traps link-local groups sets it in
 	 * .connect_tag_protocol, before the tagger receives any frame.
diff --git a/net/dsa/tag_ksz.c b/net/dsa/tag_ksz.c
index 413794e97e15..e2718224fc0c 100644
--- a/net/dsa/tag_ksz.c
+++ b/net/dsa/tag_ksz.c
@@ -300,7 +300,9 @@ static struct sk_buff *ksz9477_xmit(struct sk_buff *skb,
 
 static struct sk_buff *ksz9477_rcv(struct sk_buff *skb, struct net_device *dev)
 {
+	struct dsa_port *cpu_dp = dev->dsa_ptr;
 	unsigned int len = KSZ_EGRESS_TAG_LEN;
+	struct ksz_tagger_data *tagger_data;
 	unsigned int port;
 	u8 *tag;
 
@@ -309,6 +311,11 @@ static struct sk_buff *ksz9477_rcv(struct sk_buff *skb, struct net_device *dev)
 		return NULL;
 	}
 
+	tagger_data = ksz_tagger_data(cpu_dp->ds);
+	if (unlikely(tagger_data->management_rcv) &&
+	    tagger_data->management_rcv(cpu_dp->ds, skb))
+		return NULL;
+
 	/* Tag decoding */
 	tag = skb_tail_pointer(skb) - KSZ_EGRESS_TAG_LEN;
 	port = tag[0] & KSZ9477_TAIL_TAG_EG_PORT_M;
-- 
2.34.1

