Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755918;
	b=T6xs78WE5/6+BITiYGA4RGp2XIswVtoLEo05VIrTdT94CkXJv0s3mi9sJ34ZV8V+fvHy
	 qHtmxeAb+tnawZ+acVQ/NZOMa64WEms3cDndDGcYQ+85BrPKZWltSq2C+DlU2hVJ3sC7w
	 TSkPkJhXW7YwNimTXHorQSC82/nUQp3tOHivneUOMRI42GPL7P5I7/fjsOhd4OMyU0U/3
	 XPZw34zaJOik12H9zWN/gJWdaT5rk4D62fw+UsRYWO9sUggJhDkvzyeUDveJGNgzaFUfD
	 XWjRmMZW4vabOcVDRW5d4hSxsa4U0mH42rGApqMHmh3ZcY0i96EMU83irb2BFre45dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
	b=Q2rYB1YCnGDCOCBD2n+2mHeN0BIPnIujfA1K7oBRyXusk8B0v7VPULThg5ruVCECDiJM
	 F9j5X6iI7LjfCcCEUM5M9not/TqwYqnbNzR8BGciGl+hiH5vT/qwZWcpI6AzH0oxm3an4
	 DE1f3ANYA2MXURKuuJNbo7wcSgHLJn1GXwh+kZNlbdsxS8aDgXY9J6uKIxTUPhd3S6L5b
	 g5n/TzGhR1Y2MKQec96azAcSAa0eRjPcz0hh+sjjOMfoCuZTXkInCP6xv3bVhch3WMsRo
	 LGIBU21t3XJem2I8S62fMyqrLTORWOsFo3SGzwz5642qEoZJhanhOPS/4/gmahnuPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Jd6bRKsZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA9C60A3826
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA9C60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Jd6bRKsZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5a03b2257so4078535ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755917; x=1798360717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=Jd6bRKsZDU3FFZGCeMV9ZBeIYjjKbZ3kDtArd4iiLmN8GCr7V7FGzxswD1wYF8I2ta
         y6w6lixwfx5O+bz//hYY/m+tO5p1PX47Y+8+Yom1bqzPc7OcaXO/oxdKaXLGcj9Vv878
         rfzd7PgKBBPCoFXoCaon1kx5M998oUjz5nn10Z7kUHk6A1bIZZ5EhHPIRfVZm1xJbOwe
         WicWv2FYTL6sFYm9S3V5k+QJWm/1aUwUCUuzzOrW7P7FHTGtbz8Br0MysaxO5Kp78DeE
         yipgV0XsMxrU38hLVSVmYIFoFaD9TgekW/7QD8t9EFedgaiYztiM/4+eiVOJ7+sZSyKh
         u6Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755917; x=1798360717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/brdrM/uaFhL7sKEU/tf6hAsEG+8tV9oc6GElreyquA=;
        b=cd+KzOL3sk+NobzvOKt6ohxGAYXtccWi6loWHz+gFIdUCSpwaRDZ+uzNfH4atQiGCr
         kUMvzMkYnI7D9bofTZxJi+q9l62nJGm6kDODlHMxtCs89YzDdVyxVyafsO1PJ+dJ32IE
         zB9VxNOcqrrlkSkO5JxGy4SWsdwbK3wgEAUtFUpJ4+RDysCoZp00zPSlGKI8YzfaBUwR
         y1FblPWk8NRWJ5Wn/VPorYILm5s8T4ZWJwYtbXlIl4B2B4kZ6/adUnYSQifwG/NVbfDz
         n4BVRJBJqLxSfwGXpdSj1ndjdUJL4jeAYLA5yJJZLzX70hHHuU5N4TZCqpxna/QhhBbZ
         U9aQ==
X-Forwarded-Encrypted: i=1; AL+hErGYNlNo802OBOnqdeNBW1R0pkges/j4qutZGU7vvQ2wZ/TZuIDwjEGt63kXNel3GjIM717xkh7gVanFbxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUBe5kmOyJrHVSBQ+HRLX+DFweHJ2W9E36S2/8tQOh+fi1zTHL
	SV5ib41yKiWvspyYD9XnLf62TuFstemjmWBTyJmejq6+QBaxHD+XkRcF74z9Lrvq1XU=
X-Gm-Gg: AZFdTZda/LDd/OWvn57LDf3o29stcatUnL8KaME0xRkH0yveBGMtqrN1GoZF9iOSAxy
	KSU/S5sIqvEUvzWvRRhKVEvu3xBVDQatrCnEOK2n+GETk3WKS1pIx77dI5IHqM11XK0D8BRQxA3
	0IdXpxvl1w0d077jryGOxWIq94/v+1p/mx7bcDhxhWCJJkhlNMDCNl6euai3sc7gSGhqKmisiVB
	D32zynC/runRgD++13KnuPhKlkvsBy+EKgRNpYemqrBrDy9QXwPiJWeLDFri/FcY0M51SDDoimE
	l2BEgNJZSJsUG9fw0BJz9u9xB1wCu0xyIFd0Ji7NZoDsAPVWqCAxSbGq19m3wSdZkzJvbtfsDEN
	AFnVgphtKXSZbz4clR+NIaPL9GTQm/OxSakFx5kcwy1iGzrJSHNoS5/fyePmB3ccQ2yHJYUPyJZ
	bx8MhSv4BGeJfmKeJB5sdRAfraPDVnw+OM1ylnRwDfwtwXESUuGji4B2HFN6+cY/QZjPqajNUlm
	X3ZdnXEdb+SH3qIGQW7xJLVY5k/4w+zS7h0O2DquqpRj3CIt+7vNtx1Xbx/9jMDgzGrvJXK1lwL
	UkRe2CiRom1TeDFl3APC8Uiu7cywdei5UVfCMX0UQ4C6hxBZ2RTqOhXvPgMkpRIIqB4YaRP4TqG
	vSg4DEy2VXGaM9YhwgluHgQ/wM5aSi7NTSJ4=
X-Received: by 2002:a17:903:2448:b0:2f7:1c0a:2457 with SMTP id d9443c01a7336-2f71c0a2767mr8994845ad.29.1797755917611;
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 7/7] net: ftgmac100: Use per-CPU 64-bit netstats
Date: Sun, 20 Dec 2026 08:38:32 +0000
Message-ID: <20261220083900.1-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use NETDEV_PCPU_STAT_TSTATS with dev_sw_netstats_rx_add() and
dev_sw_netstats_tx_add() for RX/TX packet and byte counters so 32-bit
ARM platforms do not wrap byte counters every 4 GiB while preserving
error counters in netdev->stats (dev_get_stats() dispatches to
dev_get_tstats64() automatically when pcpu_stat_type is
NETDEV_PCPU_STAT_TSTATS).

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 35ca544d17f5b..3757c5697e13f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -663,8 +663,7 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 
 	skb->protocol = eth_type_trans(skb, netdev);
 
-	netdev->stats.rx_packets++;
-	netdev->stats.rx_bytes += size;
+	dev_sw_netstats_rx_add(netdev, size);
 
 	/* push packet to protocol stack */
 	if (skb->ip_summed == CHECKSUM_NONE)
@@ -759,10 +758,8 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv, int budget)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
-		netdev->stats.tx_packets++;
-		netdev->stats.tx_bytes += skb->len;
-	}
+	if (ctl_stat & FTGMAC100_TXDES0_LTS)
+		dev_sw_netstats_tx_add(netdev, 1, skb->len);
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat, budget);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
@@ -2292,6 +2289,7 @@ static int ftgmac100_probe(struct platform_device *pdev)
 
 	netdev->ethtool_ops = &ftgmac100_ethtool_ops;
 	netdev->netdev_ops = &ftgmac100_netdev_ops;
+	netdev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
 	netdev->watchdog_timeo = 5 * HZ;
 
 	platform_set_drvdata(pdev, netdev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

