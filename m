Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612538;
	b=gyMLb+ssY9oYLaiif2BO0OC0TCO7vlP4hFqUnff9LdY9r23FBmtw3eHT35mxJ1ao/1tT
	 4OWALzdnhjU4IZwfp7iwWOEMGqBrAolAYg2trN9aXCzQfHTly99ewPIFIgE7Rj6krGygs
	 5sCT1bHyIYu5dSTpcncwFUL6pS5cEWXoKSF4JOuy4qs54eM1JFRTPFAgXA5RjUIlPPoX8
	 xz+Ptf29SGIwxXnn3kQKszGuYeoxgQ9oRE7UgnlXhG5844Dkk8LJUoMAORTaYUEB95tPo
	 gzD7TQx2BoFZ+97dDTO+wpOtZ7PpRWIJn4JDcGPHWiHfAj9iohK/nWaxAdjtH+vWreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Es0rbY0Gjj59pkeAujvXf4Lp7HoHBSxl2XNU8kYKZI=;
	b=cYitKpzvNHJCYbmgir8g5JDpt3sSOfhp1M8NdeW2jFUznmXtGym84QBJqyu4ywjhRi2L
	 ECo7XpZeGCUy1qkOqBvleNdTQ7lxeizc4O8QPqYy33WB4YkmZm6l0BnLYPb7VeRCuBINX
	 wx+DtQuLuru6i42M+8NjgzcHCShyAcq+sH+ZkD2o0f0MSpk9vkIJ/ytHvgSquy6HkGm0O
	 KUtBYGUgtaAvwwylIFii429LvA8uJfGlJspfXkf5IcQdO3xOJx46u6+Jc0bVWliU3qFd5
	 QhcjRLeZO3mG1Q6FsZfa5a4hNUp+NnYLv218L4qBRZm28gkGEpvqO4PoKVdCOS/Iuig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXkHI7Ud;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82A1606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82A1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXkHI7Ud
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5cd9b3131so264631c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612536; x=1798217336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Es0rbY0Gjj59pkeAujvXf4Lp7HoHBSxl2XNU8kYKZI=;
        b=GXkHI7UdFrVzPTEg6uPfSdUGWhIHek2jArWsFPgq343x/XF6CdsUeSasKyBz/KWvF1
         26LlEZmNDNUuGDXSprAL+2ecI8DA/SNjg9jqgl2fUsGpR7VnSv1ijkyn4Tnx4ZF3BjyP
         9E4iySJQ/3t9sGMbokS2gG8aRVGDTzhyWzRCSGF363Lx1sqS3kpPsKGhYWT4Y1Zl8qxb
         CVDOrXmKq1w7+2uvN3hVrXH2sOBtujHwxQUEDWjIVUoEgrmbRfpNiDFq18mWm9+EChXl
         xxWoEVfI+qU2TRHTrE/9j5pm4G39ooJQDqht1rMuM2RqeqL8rbr9Dz5Rmqkj4t6sYZGQ
         jKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612536; x=1798217336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Es0rbY0Gjj59pkeAujvXf4Lp7HoHBSxl2XNU8kYKZI=;
        b=zTThnEW+0n3C4kmHZCKQj+na9ewbQzLrC9UxHwjEILoSsYqrtzDdara79i2FKOttyL
         x66KOcsJs+HacjAUkTi/md7XsoGqY9pnE6L0ZYf32v0w9bKPPs+8UhoVmAlTRmCFwIbo
         EjfOQ7Lv7oolbbHyIrVmUIVYC8E1hT6DUUSEQYK4GT3+GxxIcYQO40WJMI8ghnCNzuUw
         HMkwP67KH4U/8iR2PVlZ6O7Cox5GDEub8SFQpCmS1EZH3B9Nd4WHxdfAZDRD1+49lwxj
         f4kTMV6q3RIAU/CSXwtqwuTF3FHZJfuy9lklmDcewGqXrt9wm61OuBlpdYJd+b5QUDkd
         A+NA==
X-Forwarded-Encrypted: i=1; AL+hErG1ifyU1Klif8vdEeYu49N6YAWytJbsQnOSVVw5MO4Bp0S2kdcEGCL+IqSifjMYZ8i63PUTT8IRc/OncII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqzNeFh2raQY57Lao67tP82q6501kEwsn88Y2oLNGvC51187Wa
	bEvfCxYZJbRiKVd0Vf3wsvojm0EFEK5DIspUK287uugXwas+6sJuPYxM
X-Gm-Gg: AZFdTZeuu6nwuorA3uOIE2Zcwje4A5jNGPU+Us1Y5iQKjESbtGXRJS/Nly2R22boFQ/
	0GMNrW7KKku2sm9IR2H73GMcPZmhkCnS9pJVwYKBP51AYWCZV8hFO/hEiUKcSF/Iey0ahk3skbC
	UbQd/62qAZfVYGGKsAW3ZGUDueur9BxjVrSrefKPoz3P/cZcEHO5KAIOUrf6BUkdeBOTzmHtRtX
	vBrQib9fh+NxYSeRJykIYPEe2jiZYLDDhwADfbtxryC9Jf2AgRYVYbxLLUQ1QRFR0sq1t+yxDSg
	EprCGaCnNvoJoZpLcxMFdRmP7qNWi8suPMIctFQ05ssH9Y/Txd9uKftfeLGeT0GFE3ntqlizauj
	nm/CfmBWNXIdEAm04x1c/BuDvS8D4uRM0nGnhYYkFlGGzTrT+LbnpKq3XErRv636KdWZkKnjur1
	NGz1062RQtx4N6wEWpMDUyEUCLKLPsGp4wZhBjV/WrYrHOaJZrpekqkqxy8V5WmPmBfj06fI2zh
	gXwaMCuVohy6DMkg8fL9a6sX31br3E8gVZo2j5UQ1gs974KBhaYwuKOmZOVE7EnMdy58I999X3/
	qq526GTNBaarzwat8GWOWcz79MhV7QT9733v5UzsPrUTH0Mg1y3s+az3zM0j/ORTpzEJsA==
X-Received: by 2002:a05:701a:cb9c:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1c071b88908mr371793c88.3.1797612535778;
        Fri, 18 Dec 2026 08:48:55 -0800 (PST)
Received: from fedora ([2401:4900:978e:b7c:76:a7a7:63c:3020])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm6025218c88.10.2026.12.18.08.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:48:55 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Divya Koppera <divya.koppera@microchip.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
Subject: [PATCH net] net: phy: microchip_rds_ptp: fix skb leak and unbalanced skb_push() on RX
Date: Fri, 18 Dec 2026 22:17:44 +0530
Message-ID: <20261218164744.59977-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In mchp_rds_ptp_rxtstamp(), skb_defer_rx_timestamp() may pass a packet
that ptp_classify_raw() classified as PTP, but for which
ptp_parse_header() returns NULL (for example, a valid short Ethernet
frame whose PTP header is truncated, as ptp_classify_raw() only inspects
the initial PTP header bytes without checking sizeof(struct ptp_header)).

This triggers two coupled bugs on the RX error path:

1. mchp_rds_ptp_get_sig_rx() pushes ETH_HLEN before calling
   ptp_classify_raw(), but returns false without calling
   skb_pull_inline(skb, ETH_HLEN) if ptp_classify_raw() returns
   PTP_CLASS_NONE or ptp_parse_header() returns NULL, leaving skb->data
   shifted by ETH_HLEN.

2. mchp_rds_ptp_match_rx_skb() returns early when
   mchp_rds_ptp_get_sig_rx() fails without freeing, queuing, or
   delivering the skb, while mchp_rds_ptp_rxtstamp() unconditionally
   returns true to skb_defer_rx_timestamp(). As a result, the skb is
   leaked.

Fix both issues by pulling ETH_HLEN immediately after ptp_classify_raw()
in mchp_rds_ptp_get_sig_rx() (ptp_parse_header() operates relative to
skb_mac_header(skb) and skb->data + skb->len), and calling
mchp_rds_ptp_get_sig_rx() in mchp_rds_ptp_rxtstamp() so it returns false
with skb->data intact on parse failure before passing the parsed
sequence ID to mchp_rds_ptp_match_rx_skb().

Fixes: fa51199c5f34 ("net: phy: microchip_rds_ptp : Add rds ptp library for Microchip phys")
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Testing note:
- Compile-tested on x86_64 with W=1 and sparse (C=2) across
  CONFIG_MICROCHIP_PHY_RDS_PTP={y,m,n}.
- Runtime-tested in virtme-ng using a mock MDIO/PHY harness calling
  mchp_rds_ptp_probe(), skb_defer_rx_timestamp(), and
  mchp_rds_ptp_handle_interrupt() with truncated and valid L2/VLAN/
  IPv4/IPv6 PTP skbs (verified A/B before and after the fix).
- Not tested on physical Microchip RDS PTP PHY hardware.
 drivers/net/phy/microchip_rds_ptp.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/microchip_rds_ptp.c b/drivers/net/phy/microchip_rds_ptp.c
index e1bd879c4..8828b0dec 100644
--- a/drivers/net/phy/microchip_rds_ptp.c
+++ b/drivers/net/phy/microchip_rds_ptp.c
@@ -351,6 +351,7 @@ static bool mchp_rds_ptp_get_sig_rx(struct sk_buff *skb, u16 *sig)
 
 	skb_push(skb, ETH_HLEN);
 	type = ptp_classify_raw(skb);
+	skb_pull_inline(skb, ETH_HLEN);
 	if (type == PTP_CLASS_NONE)
 		return false;
 
@@ -358,8 +359,6 @@ static bool mchp_rds_ptp_get_sig_rx(struct sk_buff *skb, u16 *sig)
 	if (!ptp_header)
 		return false;
 
-	skb_pull_inline(skb, ETH_HLEN);
-
 	*sig = (__force u16)(ntohs(ptp_header->sequence_id));
 
 	return true;
@@ -416,15 +415,11 @@ static void mchp_rds_ptp_match_rx_ts(struct mchp_rds_ptp_clock *clock,
 }
 
 static void mchp_rds_ptp_match_rx_skb(struct mchp_rds_ptp_clock *clock,
-				      struct sk_buff *skb)
+				      struct sk_buff *skb, u16 skb_sig)
 {
 	struct mchp_rds_ptp_rx_ts *rx_ts, *tmp, *rx_ts_var = NULL;
 	struct skb_shared_hwtstamps *shhwtstamps;
 	unsigned long flags;
-	u16 skb_sig;
-
-	if (!mchp_rds_ptp_get_sig_rx(skb, &skb_sig))
-		return;
 
 	/* Iterate over all RX timestamps and match it with the received skbs */
 	spin_lock_irqsave(&clock->rx_ts_lock, flags);
@@ -457,6 +452,7 @@ static bool mchp_rds_ptp_rxtstamp(struct mii_timestamper *mii_ts,
 	struct mchp_rds_ptp_clock *clock = container_of(mii_ts,
 						      struct mchp_rds_ptp_clock,
 						      mii_ts);
+	u16 skb_sig;
 
 	if (clock->rx_filter == HWTSTAMP_FILTER_NONE ||
 	    type == PTP_CLASS_NONE)
@@ -465,13 +461,16 @@ static bool mchp_rds_ptp_rxtstamp(struct mii_timestamper *mii_ts,
 	if ((type & clock->version) == 0 || (type & clock->layer) == 0)
 		return false;
 
+	if (!mchp_rds_ptp_get_sig_rx(skb, &skb_sig))
+		return false;
+
 	/* Here if match occurs skb is sent to application, If not skb is added
 	 * to queue and sending skb to application will get handled when
 	 * interrupt occurs i.e., it get handles in interrupt handler. By
 	 * any means skb will reach the application so we should not return
 	 * false here if skb doesn't matches.
 	 */
-	mchp_rds_ptp_match_rx_skb(clock, skb);
+	mchp_rds_ptp_match_rx_skb(clock, skb, skb_sig);
 
 	return true;
 }
-- 
2.56.1

