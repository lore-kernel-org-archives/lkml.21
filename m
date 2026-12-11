Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957295;
	b=NxHMaXkODql9Cgt6rgZIWi7Kx9dcdn3OtfueTeESusQ5jQOwsjm95pveyCQPqhIlx1aL
	 GniAwTBDXA5omN8uBqSajaL6ZBd17pntLPYNvCrL1wNh2zlEHoXrkTALcGfoU30K5S3tJ
	 rpMAqFc9mm7PcCuGap5cLm63UwDHaNwzIRTZRp2KpFRSo4MLajweQBAGhKYH+4j7Ep0n7
	 jjvfgF29bYQy9i+3S0aQKQhDKt2z9NbuiHcgI0VAsOr0CH2+MTL4aOg/GKApZoIndA7dN
	 JOg2jdkyBGS1W3umNGFYSxX5Zrc7U//gD9ge7lm7r1WWFBmgp0rEamFLFKJFSC4y+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957295;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=nHquiPCw9cMrDKnJVCgAxz2x0OHOh/DpEAKaZoRkGW0=;
	b=ZCyZK6QN+K1p/KMq3Cbi5cF/XezUtCEpo+DCS8JwtButNAq7KcEJPq6AZarlll1AXs2K
	 HH+jUCDkyC/I8Fcpv99x0BvFSUdYOSVty5VEA/NBj9yjeMel0T9UaQGLBQM3BnyhiaeAc
	 gwD7Ko02Zet1q9A+hy5K02wg7iuXxIb+3i2PKB+dM+Q15ZRyFIkihQr61lB+d++NdTYLg
	 w+Q48ZHKhYdq9MXAOZQUKV7J+JKkuDRSf9Wyra5wKFWEtg3jBfHa0TbeNLQ4Fnadrh3Ui
	 QISIazZfvVfvaYnelF/8T+JjPErJWeCZLFHQ1UF6yP8Zak5oUUuIEJmpIe9sTfPNrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pOTxB8G8;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1033606A6AA;
	Fri, 11 Dec 2026 02:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1033606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pOTxB8G8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796957304; x=1828493304;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oBwb/C6G9JXV/Mkz/ioJBO1UPwRrforhBjcL3J9V86o=;
  b=pOTxB8G8HUVtmA7CQ40pa3Y1FxwYwYLxSQldZQxvs9iBQyfNJwMboqlt
   e2JSXBmESpwwxTAcPNhpGJdJMTDLLj7ur4Rr5o5SyAQdmJ532YB6Hv7Pj
   /4Vuv7U/zMn6bPFOMwHEZsmd04FSKpDkhDKFwSSoHDBz8mQlgAcpidb+D
   bq86yyLZfMm2HhzU++m8fU6nh10ShZx1QzgXuPqIgvkL1LyG+dh7u+YG6
   6NayhdnAe8xhhoELZTzoVSIC1wli311q2zUt8qrEeZKRClJ7kGzPt5uA2
   X9pEVoqU96bUMLY5YExDLhmqA47il69dKsC7cIPCssO31qqpSt4aXwyRo
   A==;
X-CSE-ConnectionGUID: ej0cuRjRQx6WiDgoOSmLIA==
X-CSE-MsgGUID: 4UJEKLcITbyFyreRkFQdaw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="67764762"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:48:19 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:48:09 -0700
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
Subject: [PATCH net-next 08/11] net: dsa: microchip: update IBA driver to handle the very first request
Date: Thu, 10 Dec 2026 18:49:25 -0800
Message-ID: <20261211024928.12686-9-Tristram.Ha@microchip.com>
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

When tail tagging is on the driver needs to add padding for the request
to be accepted.  However when the driver starts the switch may not be in
the default state because the driver was run before.  This causes the
driver to try different attempts with padding and without.  This slows
down the initialization process.

Luckily the switch has a quirk in that sending a request with certain
size will be accepted whether tail tagging is on or not, and the response
size will be different depending on that condition, so the driver can get
the correct tail tagging mode to add appropriate padding in subsequent
requests.

Assisted-by: Codex:gpt-5
Signed-off-by: Dipinder Chhabra <dipinder_chhabra@dell.com>
Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
---
 drivers/net/dsa/microchip/ksz_iba.c | 40 ++++++++++++++++++++++++++---
 drivers/net/dsa/microchip/ksz_iba.h |  2 +-
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/microchip/ksz_iba.c b/drivers/net/dsa/microchip/ksz_iba.c
index d4b580a611c6..3bc028fe62fe 100644
--- a/drivers/net/dsa/microchip/ksz_iba.c
+++ b/drivers/net/dsa/microchip/ksz_iba.c
@@ -108,6 +108,7 @@ struct ksz_iba {
 	bool waiting;
 	bool tail_tagging;
 	bool ptp_running;
+	bool first;
 	bool stopping;
 	bool registered;
 	bool packet_type_registered;
@@ -293,11 +294,21 @@ static struct sk_buff *ksz_iba_request(struct ksz_iba *iba, u32 command,
 	put_unaligned_be16(KSZ_IBA_CODE_NORMAL, frame + KSZ_IBA_CODE_OFFSET);
 	put_unaligned_be32(command, frame + KSZ_IBA_COMMAND_OFFSET);
 	put_unaligned_be32(value, frame + KSZ_IBA_VALUE_OFFSET);
-	if (iba->tail_tagging) {
+	if (iba->tail_tagging || iba->first) {
+		u8 tag_len = iba->tag_len;
+
+		/* A quirk of hardware accepts request with larger length
+		 * whether the switch is using tail tagging or not.  This
+		 * length is different for KSZ9897 where the tag length is 2.
+		 */
+		if (iba->first) {
+			if (tag_len == 2)
+				tag_len = 3;
+		}
 		if (iba->ptp_running)
 			put_unaligned_be32(0, skb_put(skb, 4));
 		put_unaligned_be16(KSZ_IBA_TAIL_TAG_LOOKUP,
-				   skb_put(skb, iba->tag_len));
+				   skb_put(skb, tag_len));
 	}
 
 	skb->dev = iba->conduit;
@@ -512,7 +523,7 @@ static const struct regmap_bus ksz_iba_regmap_bus = {
 };
 
 VISIBLE_IF_KUNIT
-bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
+bool ksz_iba_response_matches(const u8 *frame, size_t frame_len, bool *init,
 			      const struct ksz_iba_response_match *match)
 {
 	size_t expected_len;
@@ -520,6 +531,20 @@ bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
 	expected_len = ETH_ZLEN +
 		(match->tail_tagging ? KSZ_IBA_RESPONSE_TAG_LENGTH : 0);
 
+	/* The very first request uses a larger length.  The length of the
+	 * response can indicate tail tagging is enabled or not.  For KSZ9897
+	 * with tag length 2 the size is 64 bytes.
+	 */
+	if (*init) {
+		if (frame_len == 64)
+			frame_len -= 4;
+
+		/* Tail tagging is not enabled. */
+		if (frame_len != 61)
+			*init = false;
+		else
+			frame_len -= 1;
+	}
 	if (frame_len != expected_len)
 		return false;
 
@@ -568,7 +593,7 @@ static bool ksz_iba_receive(struct ksz_iba *iba, struct sk_buff *skb)
 	match.command = iba->expected_command;
 	match.tail_tagging = iba->expected_tail_tagging;
 	if (iba->waiting &&
-	    ksz_iba_response_matches(frame, frame_len, &match)) {
+	    ksz_iba_response_matches(frame, frame_len, &iba->first, &match)) {
 		iba->response_value =
 			get_unaligned_be32(frame + KSZ_IBA_VALUE_OFFSET);
 		iba->waiting = false;
@@ -579,6 +604,12 @@ static bool ksz_iba_receive(struct ksz_iba *iba, struct sk_buff *skb)
 	if (complete_response)
 		complete(&iba->response_done);
 
+	/* When this variable is not cleared tail tagging is on. */
+	if (iba->first) {
+		iba->tail_tagging = true;
+		iba->first = false;
+	}
+
 	return complete_response;
 }
 
@@ -904,6 +935,7 @@ static int ksz_iba_probe(struct platform_device *pdev)
 	spin_lock_init(&iba->response_lock);
 	init_completion(&iba->response_done);
 	iba->sequence = get_random_u8();
+	iba->first = true;
 
 	ret = ksz_iba_ensure_conduit_running(iba);
 	if (ret) {
diff --git a/drivers/net/dsa/microchip/ksz_iba.h b/drivers/net/dsa/microchip/ksz_iba.h
index 1dc34f19fc76..63da37bd8945 100644
--- a/drivers/net/dsa/microchip/ksz_iba.h
+++ b/drivers/net/dsa/microchip/ksz_iba.h
@@ -17,7 +17,7 @@ struct ksz_iba_response_match {
 };
 
 #ifdef CONFIG_KUNIT
-bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
+bool ksz_iba_response_matches(const u8 *frame, size_t frame_len, bool *init,
 			      const struct ksz_iba_response_match *match);
 u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value);
 u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value);
-- 
2.34.1

