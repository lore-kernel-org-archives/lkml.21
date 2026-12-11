Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957294;
	b=aRrABj04MtH8TJj0PhguegyjAk4Ep5UDySyo3dm/RUl6+lKZLwZMWYXAql4Q/ifuAu7E
	 v3DcvdIt34diT0nH9k3lV3akG5NEw/AcdISrHjJDwreTwuiSDewojPZGP2/9PNTHLHHgx
	 y83Pje3L1RzXZz87hxPAwl0dxlDN3aLFLrTYzaPkyCPWYlxAMb9YQvJrGyYxbO/CU1f5T
	 yvdnR0ZBBDT5hNqNkJEMp7LnriBM9y7fCcQHWMt0wDupsOjPJ0RV9K6jva3yzkt8h1/tk
	 BfMvno7qD9HCzDGaq3dUe4bQ8dLdyIoRF2AqdL63vMSXa+nnmCP9lwAsWJxEUN1uMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957294;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=/tHcEFRZgtlFsHdCu0mgi+QuMMw3Cs2UnZXd2FZA7Xs=;
	b=w9JvvU0gKamRa/FWfwHQoYRkrMgQBdd+Vydau3M20YnAoG9uy6ZAg2wXa7RKZQ8qUQOq
	 /hPFIXAByM7v+g6JEn/pgqjplrUfhUDvUfyhq9yZtjQUoQA/9q/axSvcvfEhcXbnrvOgP
	 EIWudgTIlTWVwKF6cIG1ZarUpYNTyvB2z8shan6XrxYGKTg7+vsiMIVXrecBUqWuf7bFY
	 oUi7DYGukwS1+DuGgDnXT+1iHpr6M0PW5G28YR7E1/3ICtdHNORT+0x3bCQZhnbunHrIu
	 V7aZ2FdnKH5GCfgi9myWgKmWRa389uEu3l5K6RKrY7q5iRO1HVPJtx+cKfmVGl6OiVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=N55vhuVk;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E83606A699;
	Fri, 11 Dec 2026 02:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E83606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=N55vhuVk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957294; x=1828493294;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dHR5LPMOYfD6Qz52EBQaJqjIFwxMnKeaLgq/CsiPF74=;
  b=N55vhuVkpy/qiR8mMPkqt8oGL5FodUHC2UlxuJYZIE0ZIH4o/grRoIqt
   wiRJXVDMY/lTjnwGIkH3I66cppjsXruZBR/y8mDV6nLkNEZ0AtGuFfphO
   js9XpOrfbMnRIJszwaOtwytyJRlAC115T2VbVKfzZC1xQ6CFK5Kl11yE+
   VzFBo4NR3n176b+1NbJthb8RPEfIgZgfzdAMmCXgBfmEeuVmqLR4Z+i4V
   fCm70tNQvqWinw2otNwdJewF88hU8Deh6IOVm5hXBgWtJl/04JZkwYqbi
   1fpj5jjEit2fBBO36jTixtByo459ao+/mFAfnP8AbFEBQZb2QDxU8oc6m
   g==;
X-CSE-ConnectionGUID: goR0IeEnROSnt2QljdB5wg==
X-CSE-MsgGUID: Oygb2cPtRcW1cyne0ni0Wg==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="66755953"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:48:08 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 19:48:07 -0700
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
Subject: [PATCH net-next 05/11] net: dsa: microchip: update IBA driver to handle enabling tail tagging
Date: Thu, 10 Dec 2026 18:49:22 -0800
Message-ID: <20261211024928.12686-6-Tristram.Ha@microchip.com>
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

When tail tagging is enabled/disabled the expected response size will be
different.  Driver also needs to know whether tail tagging is enabled so
that additional padding can be added to the IBA request.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_iba.c | 45 +++++++++++++++++++++++++++--
 drivers/net/dsa/microchip/ksz_iba.h |  5 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index bd410e350362..11f325a52c68 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -258,6 +258,14 @@ int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
 }
 EXPORT_SYMBOL_IF_KUNIT(ksz_iba_validate_control);
 
+VISIBLE_IF_KUNIT
+unsigned int ksz_iba_transfer_attempts(unsigned int operation,
+				       bool tail_tag_transition)
+{
+	return tail_tag_transition ? 2 : ksz_iba_attempts(operation);
+}
+EXPORT_SYMBOL_IF_KUNIT(ksz_iba_transfer_attempts);
+
 static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 				       u32 value, u8 sequence,
 				       const u8 source[ETH_ALEN])
@@ -294,9 +302,27 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 	return skb;
 }
 
+VISIBLE_IF_KUNIT
+bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
+				 u32 reg, u32 value, u32 cpu_port_ctrl,
+				 bool *enabled)
+{
+	if (operation != KSZ_IBA_CMD_WRITE || width != 8)
+		return false;
+
+	if (reg != cpu_port_ctrl)
+		return false;
+
+	*enabled = value & PORT_TAIL_TAG_ENABLE;
+	return true;
+}
+EXPORT_SYMBOL_IF_KUNIT(ksz_iba_tail_tag_transition);
+
 static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 			    unsigned int width, u32 reg, u32 *value)
 {
+	bool tail_tag_transition = false;
+	bool tail_tag_enabled = false;
 	bool initial_tail_tagging;
 	unsigned int attempts;
 	int ret = -ETIMEDOUT;
@@ -316,7 +342,17 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 	}
 
 	command = ksz_iba_command(operation, width, reg);
-	attempts = ksz_iba_attempts(operation);
+	if (operation == KSZ_IBA_CMD_WRITE && width == 8 &&
+	    iba->swdev->dev_ops) {
+		u32 cpu_port_ctrl =
+			iba->swdev->dev_ops->get_port_addr(iba->swdev->cpu_port,
+							   REG_PORT_CTRL_0);
+		tail_tag_transition =
+			ksz_iba_tail_tag_transition(operation, width, reg,
+						    *value, cpu_port_ctrl,
+						    &tail_tag_enabled);
+	}
+	attempts = ksz_iba_transfer_attempts(operation, tail_tag_transition);
 	mutex_lock(&iba->transfer_lock);
 	initial_tail_tagging = iba->tail_tagging;
 	if (READ_ONCE(iba->stopping)) {
@@ -354,7 +390,10 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 		spin_lock_irqsave(&iba->response_lock, flags);
 		iba->expected_command = command;
 		iba->expected_sequence = sequence;
-		iba->expected_tail_tagging = iba->tail_tagging;
+		if (tail_tag_transition)
+			iba->expected_tail_tagging = tail_tag_enabled;
+		else
+			iba->expected_tail_tagging = iba->tail_tagging;
 		ether_addr_copy(iba->expected_destination, source);
 		iba->waiting = true;
 		spin_unlock_irqrestore(&iba->response_lock, flags);
@@ -376,6 +415,8 @@ static int ksz_iba_transfer(struct ksz_iba *iba, unsigned int operation,
 			}
 			*value = ksz_iba_decode(width, reg,
 						iba->response_value);
+			if (tail_tag_transition)
+				iba->tail_tagging = tail_tag_enabled;
 			ret = 0;
 			break;
 		}
diff --git a/drivers/net/dsa/microchip/ksz_iba.h b/drivers/net/dsa/microchip/ksz_iba.h
index 68586e094f01..1dc34f19fc76 100644
--- a/drivers/net/dsa/microchip/ksz_iba.h
+++ b/drivers/net/dsa/microchip/ksz_iba.h
@@ -24,6 +24,11 @@ u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value);
 u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg);
 unsigned int ksz_iba_attempts(unsigned int operation);
 int ksz_iba_validate_control(u32 control, unsigned int cpu_port);
+unsigned int ksz_iba_transfer_attempts(unsigned int operation,
+				       bool tail_tag_transition);
+bool ksz_iba_tail_tag_transition(unsigned int operation, unsigned int width,
+				 u32 reg, u32 value, u32 cpu_port_ctrl,
+				 bool *enabled);
 bool ksz_iba_supplier_unbinding(enum dl_dev_state state);
 #endif
 
-- 
2.34.1

