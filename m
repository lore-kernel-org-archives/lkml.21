Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957295;
	b=bHoMrr4cawHe93KVBCh162LThlWPbVxHYDVfUeE+J+XAfbuIHyRKb7Tl/fhm1D6nKrhp
	 KFajSqdb6S11oXSzqKm514b4jYg3rmF3rEuwiMo3eWufNBt3E+whmFuFxobf2rTOB2bT8
	 NrXDId/mv3ZNbEH1OPHvr+Q9KHhnKqavFvSuK/jU4b4etCKFQxcawzQBAZZLnLYWMKysV
	 AhTFXVIgdXLyuN9YKjr1M/9mtEJjRv6Ws651XbMiQZ5ZfLY4R6cLHcdiQcdYRwdvCMX9l
	 Y9tVpQ0PkOm0R9Go9h30dzGPBwHRmZKCkje5NIjI1z/QNvJS2B7x7EgLpgQfXgIncLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957295;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=5CscwVTcg07nbTx8AgHC5k+LJUH8kWT847irN0tmrxg=;
	b=uRUFFSAF6BJHIMd+tJ1oDymhmYl7wVVUNJ8qJUmUr1FJRCgbsFy5kI56Gkn2LNn6YMyM
	 g3ntcnWHw9bNLnbygx3o9wIBFqLIFhgapwEFqStJfszGXCigZDJ/olplDKfJhUX7XgUhM
	 8pdZfPwr0+vUgOyLCLsojZ3GiqD0fIGwIgumQPFCRhxtcbnga0fO6pge8gTEDsBoq899Z
	 C5VJTYpoj4jdjL8ZzQci3biJTZ2Ams/ncL0/MG3UA73OdkEMPEL0ysAbh3eDQoCXzaA79
	 XaY6PXzQlywzu2qcAfUnEYuYY4GBFhDbglFOI6mBjJKkYr+yZom8GaGEuCFJCqWXQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=NDo7oTVn;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA62606A33A;
	Fri, 11 Dec 2026 02:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA62606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=NDo7oTVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957295; x=1828493295;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wplg61Rxt4rjLPpuXMk1CGRc5ALVoounsF9iSEFAtpE=;
  b=NDo7oTVnjCKFqUnmFLDzvlX+GRdhO5xfLoKvQpSQ2SoeuNFpHbi6XMfa
   xg707m+JQ54NeKMsXPZMXxt0j/3zDKcb7+BVg/v9WZJm97D30zgjKgF7n
   d1MwNQGvCcE7ZPCtBhRlDHlLkEZ39QW/69JxurMImC36EX3nrTy+c6oO2
   gG+tycs3KMSvitKigF2+fuAcO+O6/C+FqRP6bx6n1zcSpagj8f/zoXl7P
   Sr0QBBwe7I+4S4ldm+AvkxiBqTVRwsc8/hCSMSQ+wVNJUyBNEx7/kEA4C
   KgOWjIdSUI7f9EW6FmOAELavp6EaEi16I1HQlPM8FBDHTDrIGVzdBa0Xt
   A==;
X-CSE-ConnectionGUID: kyGoc8s+SxmGFG+qp/Vt5w==
X-CSE-MsgGUID: vT7fF6WwRc68uxzL/CWWOg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="66755954"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:48:08 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:48:08 -0700
Received: from pop-os.microchip.com (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 19:48:07 -0700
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
Subject: [PATCH net-next 06/11] net: dsa: microchip: update IBA driver to handle enabling PTP
Date: Thu, 10 Dec 2026 18:49:23 -0800
Message-ID: <20261211024928.12686-7-Tristram.Ha@microchip.com>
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

When tail tagging is on and PTP is enabled the padding increases to 4
bytes.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_iba.c | 33 ++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index 11f325a52c68..9ee1e5226c8a 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -106,6 +106,7 @@ struct ksz_iba {
 	bool expected_tail_tagging;
 	bool waiting;
 	bool tail_tagging;
+	bool ptp_running;
 	bool stopping;
 	bool registered;
 	bool packet_type_registered;
@@ -291,9 +292,12 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 	put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
 	put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
 	put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
-	if (iba->tail_tagging)
+	if (iba->tail_tagging) {
+		if (iba->ptp_running)
+			put_unaligned_be32(0, skb_put(skb, 4));
 		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
 				   skb_put(skb, KSZ_IBA_TAIL_TAG_LENGTH));
+	}
 
 	skb->dev = iba->conduit;
 	skb->protocol = htons(KSZ_IBA_ETHERTYPE);
@@ -302,6 +306,24 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 	return skb;
 }
 
+static bool ksz_iba_ptp_transition(unsigned int width, u32 reg, u32 value,
+				   bool *enabled)
+{
+	if (width == 8) {
+		if (reg > 0)
+			reg--;
+		else
+			return false;
+	}
+	if (reg != REG_PTP_MSG_CONF1)
+		return false;
+	if (width == 32)
+		value >>= 16;
+
+	*enabled = value & PTP_ENABLE;
+	return true;
+}
+
 VISIBLE_IF_KUNIT
 bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
 				 u32 reg, u32 value, u32 cpu_port_ctrl,
@@ -323,7 +345,9 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 {
 	bool tail_tag_transition = false;
 	bool tail_tag_enabled = false;
+	bool ptp_transition = false;
 	bool initial_tail_tagging;
+	bool ptp_enabled = false;
 	unsigned int attempts;
 	int ret = -ETIMEDOUT;
 	unsigned long flags;
@@ -352,6 +376,11 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 						    *value, cpu_port_ctrl,
 						    &tail_tag_enabled);
 	}
+
+	/* Check whether PTP is disabled/enabled when tail tagging is on. */
+	if (operation == KSZ_IBA_CMD_WRITE && iba->tail_tagging)
+		ptp_transition = ksz_iba_ptp_transition(width, reg, *value,
+							&ptp_enabled);
 	attempts = ksz_iba_transfer_attempts(operation, tail_tag_transition);
 	mutex_lock(&iba->transfer_lock);
 	initial_tail_tagging = iba->tail_tagging;
@@ -417,6 +446,8 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 						iba->response_value);
 			if (tail_tag_transition)
 				iba->tail_tagging = tail_tag_enabled;
+			if (ptp_transition)
+				iba->ptp_running = ptp_enabled;
 			ret = 0;
 			break;
 		}
-- 
2.34.1

