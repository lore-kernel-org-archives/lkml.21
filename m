Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593052;
	b=2PWZFXVlx6a6ODiKz/MwzcLK0MoOVEVeBLUIOnpqC7ruEde23dtx/e9rSjjT8i14ud89
	 e/DtwgTCosmH/XXAjbsNb/a9aWPmcR4JcIdo/lAhzC9t4+zCiuc6jvTC6NO8ATLczLvtF
	 /pPc+rsjVc5L2YTOE3IujP3HrUGWn8JJz2Sw+bShJjDG3u4DjtW9Ijg8KKWCREhxSgPTk
	 cvTXNVyzcCmN76yQ1Dxn8px4JW2JJIsskTZGZ6yF2rJ6QhBzp0QnaoLlGdWJYa/+Hh62p
	 vtW6uz5l2xE8ZRTvcP9YANz/Kp409MMECWYL6lopUxnm/psAu6wbVikvgnaMHiStrag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593052;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=DDvSbnIyBSGI9NKe4+XJPjat/CB5xAtNoQCai8xeLpM=;
	b=i/MGnOehX84mJR95o68q0q+sTOaogzYEvcGRztfBdoTl/j0PxHLQvqUXkjkZa3eJE35U
	 oW4oLDmZjwdh4QLtTAzhhx8AfWyIhJGLGb7+RKK0TQ3h8QnmbxGGSXN/FCxcpNePcLiHi
	 qub85xLGgYVsg77CPN+NAXsTRaIXyx+2SQRXXU0bQb8kY6hNyD25FjGm+1vW82hAfoiqt
	 Io7xUidlmPYeOQJiTWK5PMEGfPM+N2J9xqd094Nq1jNwEY0VgvDotlnDgKjZthS+NnaoR
	 RXSUcJK0+683W9P2RqF74VAemsQdYsz5wgmGfdEqpnluqqwjDJ3r3p30MpAYBANkU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=IQagTeiT;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9C9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=IQagTeiT
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 991C2179D4D;
	Wed, 30 Dec 2026 02:10:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798593049; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=DDvSbnIyBSGI9NKe4+XJPjat/CB5xAtNoQCai8xeLpM=;
	b=IQagTeiT5VSmWCH13M1EOYVnbLCKqDlZMpG6yz7czfaqru2rSPUl5X7/V3i7PB6FWh/hYd
	cb+a/dvO75gjky5CkTSIzfpTE3UlzXV8p7TGVO5xc/vaohP+6VkDs92uhKV4aS6we+tugQ
	Sc1sl9SKrZfzVD6txlWUKfeysVNFJPo+k5NrixO1oxyoNwiMcjLphljQo8N/t6/1cNfTMU
	kUJkEurymudpk7DdUaD4x+O1w53yfqqmLLUbO/EG7n6IWxCRE3Z5CprXS2/NV9Ky8DwzKS
	Ly6H3EbsqPZ5y9eqDQ3mccbRCdpwyWHSX+zeFMqXT4c8hS2LfpkrQxl1Bk68Cg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/sun4i: dsi: Handle long responses to DCS reads
Date: Wed, 30 Dec 2026 02:10:43 +0100
Message-ID: <20261230011043.2073398-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

Some panels answer a one-byte DCS read with a long packet. The driver
always takes the second byte it received as the data, which is the low
byte of the word count in that case.

Look at the packet type and copy the payload of short and long responses,
up to the length the caller asked for. Also check the RX flag, so that a
missing answer is not taken for data.

Fixes: 133add5b5ad4 ("drm/sun4i: Add Allwinner A31 MIPI-DSI controller support")
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
Tested on the TrimUI Smart Pro (A133) by reading the IDs of its OTM1289A
and ER68576 panels.

There was a TODO saying that the RX flag did not work reliably. On the
A133 it is set for every packet I received, but I can't test other SoCs.
If someone has an A31 or A64 board with a panel that is read over DCS, a
test would be very welcome.

The patch and its description were written with Claude Opus 5.6, an AI
coding assistant.

 drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c | 53 ++++++++++++++++++++------
 1 file changed, 41 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c b/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c
index 94c24fffd..77d1eb0cd 100644
--- a/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c
+++ b/drivers/gpu/drm/sun4i/sun6i_mipi_dsi.c
@@ -153,6 +153,8 @@
 #define SUN6I_DSI_CMD_CTL_TX_FLAG		BIT(9)
 
 #define SUN6I_DSI_CMD_RX_REG(n)		(0x240 + (n) * 0x04)
+/* Long read payload that fits in RX(1)..RX(7) */
+#define SUN6I_DSI_RX_LONG_MAX		28
 
 #define SUN6I_DSI_DEBUG_DATA_REG	0x2f8
 
@@ -927,7 +929,9 @@ static int sun6i_dsi_dcs_write_long(struct sun6i_dsi *dsi,
 static int sun6i_dsi_dcs_read(struct sun6i_dsi *dsi,
 			      const struct mipi_dsi_msg *msg)
 {
-	u32 val;
+	u8 *rx = msg->rx_buf;
+	u32 val, ctl;
+	size_t i, j, len;
 	int ret;
 	u8 byte0;
 
@@ -944,23 +948,48 @@ static int sun6i_dsi_dcs_read(struct sun6i_dsi *dsi,
 		return ret;
 	}
 
-	/*
-	 * TODO: There's some bits (reg 0x200, bits 24/25) that
-	 * apparently can be used to check whether the data have been
-	 * received, but I couldn't get it to work reliably.
-	 */
-	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &val);
-	if (val & SUN6I_DSI_CMD_CTL_RX_OVERFLOW)
+	regmap_read(dsi->regs, SUN6I_DSI_CMD_CTL_REG, &ctl);
+	if (!(ctl & SUN6I_DSI_CMD_CTL_RX_FLAG) ||
+	    (ctl & SUN6I_DSI_CMD_CTL_RX_OVERFLOW))
 		return -EIO;
 
 	regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(0), &val);
 	byte0 = val & 0xff;
-	if (byte0 == MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT)
+	switch (byte0) {
+	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_1BYTE:
+	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_1BYTE:
+		len = min_t(size_t, msg->rx_len, 1);
+		break;
+	case MIPI_DSI_RX_DCS_SHORT_READ_RESPONSE_2BYTE:
+	case MIPI_DSI_RX_GENERIC_SHORT_READ_RESPONSE_2BYTE:
+		len = min_t(size_t, msg->rx_len, 2);
+		break;
+	case MIPI_DSI_RX_DCS_LONG_READ_RESPONSE:
+	case MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE:
+		/*
+		 * Some panels answer even a one-byte read with a long
+		 * packet: word count in bytes 1-2, payload from RX(1) on.
+		 */
+		len = (val >> 8) & 0xffff;
+		if (!len || len > SUN6I_DSI_RX_LONG_MAX)
+			return -EIO;
+		len = min_t(size_t, msg->rx_len, len);
+		for (i = 0; i < len; i += 4) {
+			regmap_read(dsi->regs, SUN6I_DSI_CMD_RX_REG(1 + i / 4),
+				    &val);
+			for (j = 0; j < 4 && i + j < len; j++)
+				rx[i + j] = val >> (8 * j);
+		}
+		return len;
+	default:
+		/* includes MIPI_DSI_RX_ACKNOWLEDGE_AND_ERROR_REPORT */
 		return -EIO;
+	}
 
-	((u8 *)msg->rx_buf)[0] = (val >> 8);
-
-	return 1;
+	/* Short response: data in bytes 1-2 of the header. */
+	for (j = 0; j < len; j++)
+		rx[j] = val >> (8 * (j + 1));
+	return len;
 }
 
 static int sun6i_dsi_attach(struct mipi_dsi_host *host,

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

