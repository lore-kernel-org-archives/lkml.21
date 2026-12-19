Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663712;
	b=QCl1zH5J8doZo+wZBaov6VRmxZnCTqNnZ7kBLqvt/5A81uAxNIEHdqeA6tB5QcSNQ0xP
	 MKTb1RjAi+BaOops8pWdqszI8F1iv1fUV0Avj16cLdGqxUOUbXv6IcZym8biRRn0Ijl3i
	 df3uKg4sGSvab2mZiaJ5fORU7mANvXW8ewKE1PiVkVqJ339yifcG7zHQaMb40GhnkWi27
	 anO9193aw64+yOcGiIPkoxtccQaUAmK8V1VwxE2dUkBupQlDNq6uQOXxWEgIqSFhNkvzS
	 Z8MxpfogF2EEbTGUOuZ7S/YPo4gAfY66T810wWQwvC96OeU/EMhAbbhoakxg8RsyqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
	b=p5Vqe2ySJugXiH7CGf63ohft7ZN3O+ypLaBBF9oM2BLzHQk5vw0NZ75OGI3XfEgBjZBK
	 kSPJXbHCEvN42IsuHRY9DmwkyI6UrqRAS0cMled7w3w/iusJ+o5VlAYvDoXwCmmDCRBpn
	 ApTcLeJk+tnqA7dxGZ3cW5LFfoJzlEZjcqNvliETW9QAJ3F8C6DXhOVRZLlet8UqMiYiZ
	 AWdrwYfyKiaCm31NRqqsBEsUs0H0aDQ4vTnx89ZXaJXKWJ+IUM2vvZnJkOvk/537Ojj4z
	 k0jlzvNczdkvNPRcwZr/uqePKDUhL7ep+QAvct0/Q47zUsjko8RsVOdbeZid3gogsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jXmiyAeD;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0F2606A6A3
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0F2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jXmiyAeD
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59c999af7so170415ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663711; x=1798268511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=jXmiyAeDRxSj9VodYKyZvNFyy1IbTz4huapecUcKlqN9RViqzY97mPRLnIIn9azb8O
         ALn5o6PNlE3ZJk7jb0wVLklp1NEzlgDSpHirKzxOnCWdIwEA/W0x+OMqM1PqpSc7Hxtd
         e+v1hjR2WHhav1pTU/Nl0iGk8gqdfWgPSK9ztVtTrcNxmcpiA1yar1dcfapY/0lImKgV
         ZijkfAYDgPt0Fd7Glz4jjWX7YBW3631mGwL/dO+gu/1BLCi2QHWtqVLeZoAhnJhjnEEH
         mHLpSQ+VNAUPPoRpQ4eKLqoDZ3kqINDq/iWQKwOTuMZNYiD1qwcV15SwFmUJ8oh3tk3Z
         BxwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663711; x=1798268511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWQtgr5GzCmWaMhOPvKN995D+3LgBJQVApVa1YlIAWk=;
        b=OaTFfOk2Ufd29c3n7efTfhNKut0dbQgn/+qAWdOSI1zheVHdF5upjiz0KZtq9hMJay
         z1owMPRbwhej3pqsz3rYc0g3OmxFKlIy/9LuMfr0io9iSvJeqtxRnCfCUvHk+JWpzskU
         SByJMtKxq1c3b24EjCrxFxFnqLHr8Ilb8RRAVbxGt5kAwhG5FIlKbZhEwSk/md93Cvr9
         e9ddTfef+zDqJe5dX5HFw372pwspVYZI62/kJre21APLWLOm7V8Rr89PK53Ur3Q0OqV4
         eHJZaXQpD+BNCAIGNZJxr9ivFvwjS2lIJp/SzoQYtwqIcBALA2eaNFILphMKHg6ZGRJ2
         3AYA==
X-Forwarded-Encrypted: i=1; AL+hErGacsALObJI/n3Koqnxid1CeUue7usKtJmmKTHTdTQsJn+CvO4hBB5jChN5I/S/oHCobUJ2aX4iNaiV3dA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMR0PyO6Ped6bZtSi5roLbq37OXNl3/g+FD56Al68QBl2ELLp/
	9r2b2ePbBNmZzUU5XsEnPLzBG2GFuQGc/c0ts7NCqzqO8+PBCOgaDk9H5auqblJqMPo=
X-Gm-Gg: AZFdTZfQ7t0vjsORMnAnV3AcUTMDI+NkTuqeADao/EVUmufBXvWRi05YEORRrsMoc+t
	TpNNKYs7n4Dm+0sG59zNX5eiTmpgBmF1ZLE+chSL2X1Y9dhNPfzRULzawz0Km6miJok/oLnHNW8
	6SRI/ZAYiYbybcPBD7MyhLE3sOC6ebwL43cUHoyNu4sV7Dk6zrxLScFE1H1mtUOu3/F/kN0hKZD
	0kVn34B9UNO7r/yHKfxttgfHDGiUMHnfyE4Ik9vodS2w+pbBjecqiZ8XIGX35gJr2knVwwOJeLe
	3SKS+7tXID5Bg0arlh7LrH8Z+SjMBBixGOGKZ19MSN4CWPaFx6CFDRZTT4gc5UrPnSJc/0y3wOu
	TLAf5dIY4kfGxhoNOmIpqcId/hMHfYkWEliAHbqu6rHJtDTqIVDo6LcZN+F+GpRqTAlQ/cNKiAU
	owYcnoazCIymVooyMHYXkftLoKHMk2KqHrw3nqzeJfQGS7PwozkM/412R6y13+fpcvP6uGaKIXG
	SlbEAV+SHv0IMZV4dLNIff0xQKzNGST59nQB4oev0HLw4RM/nUQ6BGuiLD4lQ3TlmoawluWUuAH
	3B0FSEuBiq9eipXCik5FSxleCnF7Stso8A3mCJoMCclvMeV9TKQL7fAmPiuXoA8sb2h9S5TqvQs
	UeUodikSWX2yMu2EYjKE2E41XQ2HvRCBOXPs=
X-Received: by 2002:a17:902:e5ca:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f58cb301f5mr7782475ad.8.1797663711554;
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:51 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 03/13] net: ftgmac100: Free TX buffers in ring order and reset pointers on ring init
Date: Sat, 19 Dec 2026 07:01:37 +0000
Message-ID: <20261219070147.2228631-4-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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

ftgmac100_free_buffers() iterates TX descriptors from index 0 to
tx_q_entries - 1. When a multi-fragment scatter-gather packet wraps
around the end of the ring, its LTS descriptor at a low index is
visited before its FTS descriptor at a high index: dev_kfree_skb()
frees the skb on LTS, and visiting FTS later dereferences the freed
skb in skb_headlen(skb) (use-after-free).

In addition, ftgmac100_reset_and_config_mac() zeroed rx_pointer,
tx_clean_pointer, and tx_pointer before ftgmac100_free_buffers() ran,
so tx_clean_pointer was already lost, and an early error return from
ftgmac100_reset_and_config_mac() skipped pointer zeroing altogether.

Walk TX descriptors in ring order starting from priv->tx_clean_pointer
in ftgmac100_free_buffers(), and zero the ring pointers at the end of
ftgmac100_free_buffers() and in ftgmac100_init_rings().

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index b1e850abab660..8994c06cd8d2e 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -199,11 +199,6 @@ static int ftgmac100_reset_and_config_mac(struct ftgmac100 *priv)
 		break;
 	}
 
-	/* (Re)initialize the queue pointers */
-	priv->rx_pointer = 0;
-	priv->tx_clean_pointer = 0;
-	priv->tx_pointer = 0;
-
 	/* The doc says reset twice with 10us interval */
 	if (ftgmac100_reset_mac(priv, maccr))
 		return -EIO;
@@ -935,16 +930,24 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 		dev_kfree_skb_any(skb);
 	}
 
-	/* Free all TX buffers */
+	/* Free all TX buffers in ring order so multi-fragment SKBs are
+	 * unmapped from FTS before dev_kfree_skb() runs on LTS.
+	 */
 	for (i = 0; i < priv->tx_q_entries; i++) {
-		struct ftgmac100_txdes *txdes = &priv->txdes[i];
-		struct sk_buff *skb = priv->tx_skbs[i];
+		unsigned int pointer = (priv->tx_clean_pointer + i) &
+				       (priv->tx_q_entries - 1);
+		struct ftgmac100_txdes *txdes = &priv->txdes[pointer];
+		struct sk_buff *skb = priv->tx_skbs[pointer];
 
 		if (!skb)
 			continue;
-		ftgmac100_free_tx_packet(priv, i, skb, txdes,
+		ftgmac100_free_tx_packet(priv, pointer, skb, txdes,
 					 le32_to_cpu(txdes->txdes0));
 	}
+
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 }
 
 static void ftgmac100_free_rings(struct ftgmac100 *priv)
@@ -1033,7 +1036,10 @@ static void ftgmac100_init_rings(struct ftgmac100 *priv)
 	struct ftgmac100_txdes *txdes = NULL;
 	int i;
 
-	/* Update entries counts */
+	/* Reset queue pointers and update entry counts */
+	priv->rx_pointer = 0;
+	priv->tx_clean_pointer = 0;
+	priv->tx_pointer = 0;
 	priv->rx_q_entries = priv->new_rx_q_entries;
 	priv->tx_q_entries = priv->new_tx_q_entries;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

