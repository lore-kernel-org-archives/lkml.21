Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317291;
	b=cC5yI6EZfk5nVMfB37Dy9qN9CAJgYmzCxwyfaU+YEGYhNMYU19A1/hOh+zy9Crteui3N
	 ElXrXBS2VnLrJ4C03Q1akH3nr99IWMRlCzcO8jaiCAVrKG5Ettxs3+4h5ZKaHmgQSt4Io
	 RPBQwHoGEJ8SYAXDmz3GXCIwCMRWdBqR9dJEAEn50h3OSt2A7dGfZoykHCW2c9iiKN0md
	 lMlD5gygZ146OnhjQrFIcSmhQj9V+HP2BwluzJPiSKsOxYGGJ5tw49HmbcmHyfHubynT/
	 VZkvMB1ZPcQyGaGQyLA1c+15HCIcCmwiPkwWKs7B1A6MyrfBb9IDBes2HE6wESs/1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
	b=jdYBR0of7+qXhd1d+y7kW7G7UvbNnnko8240jVJLpsMV1WD3KIBI/gdU6OVLsVw5mF4x
	 6pWXEKrkgYEFHBdjwyGZVcr00Z2rbi+nOaJufo2ltOu8dxSO5k6m5bOX9BOQHjphhQvOx
	 Ahlankn+3UkaAwMg2/kfQv2MMos2Y6pSUDp76ZKW3T6sEV/7jTyLhoQAyvB0fCm/pj8jT
	 RWRC2yVfQdNQLzIJVk/yo+7QqEODmwfC++bRIa4S2n8zaAl2JIrMIu+VlZCPpVmtT4j3G
	 cTT+6mEZr7O3navizCcRTvrkrVXbnOsx2YRMC1yvtWacEo7kBQDugryvCgb1dJ1QQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3bmbu3;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3910606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3910606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3bmbu3
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so13757069eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317290; x=1796922090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
        b=jT3bmbu3wmdlePpsdXG80nIcdlQY7yaqgftJKBfVXMjLEYbGPrOmLtw+Q7mOXqPhiV
         cuuOBQ0arxalrH+GsFbcTqkgblUsVzb7+Pc1OyxKZgXVvygJYs4OOdhmjfM7hdmH+sUs
         DjgyuGovesmsyENeOdBiIOTuFVDOFLLlExUGF/WIs4BSpiALVHjyH+rdnVhj/Yzs0EIC
         3gb3MVqUcj9rzTuqlJh+XaF0rLW04auTeNIvlR8D+XZE5GxvC82JcsI1s7xnFraGb5SE
         mYnlHq2FHBjtC0L+O9kOPprku4ZSUHbuRivZpLpNDRwa821/sDUyat746ngjl6TIa3mC
         I83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317290; x=1796922090;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
        b=zTI2rxWmz1ouOC8lT6rp2ujSD9n3fQvQNP8rouIVf5sQF+gut/9jVUZVOVM/G7OTQp
         Y8r4xgRK3oHwe9cPq2zX3PzTJCP8rtWzIsSstfhlt9TsG99yil5qdOu3ip4AHdy5F1e9
         SO3+SZuWHUQjjbOZhg6G8Cre+Rc4nmG37qKVn6j4iQsLLaKYnNUFElfz/0mKbPr3lk90
         19MbMeDg6Q6fVKOizdAnzVYp43eDFld2jysSaSQF7PTdu+1sN9bjjd38CJs8pA1aewRF
         wpE1spIbpHKOmtWeIb4XPMiQKK59+QDEMwiHgD85Df5n4nwX6uj69rsPfhH2Wg7LbwZx
         d3aw==
X-Forwarded-Encrypted: i=1; AL+hErFhJZBweAegoUPlNs5dNKICHbCc7AQ/secE0pTE48+kFnfJW6jwXVRDWdQraiUB6lfQLZ2IgwcnufbnCKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q5cxmbK2x3OMTAXNFFedFg6xzkrk0caiHFdatEDVTl9T52n1O
	jcc9+DD8e0p+vOaRlgA6cDHzgA5sR9moeT/mQ3VGscq0+ZcwQsyIk76aKZnti95u6Siv7q8GHcN
	nDv9KjwpUSQ==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:83cf:10b0:386:b526:24d1
 with SMTP id 5a478bee46e88-386b52638e1mr36191274eec.9.1796317289241; Thu, 03
 Dec 2026 09:01:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:01:26 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203170126.408134-1-irogers@google.com>
Subject: [PATCH net v2] eth: funeth: Include FEC stats in fun_free_stats_area()
 DMA free size
From: Ian Rogers <irogers@google.com>
To: Dimitris Michailidis <dmichail@fungible.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Machon <daniel.machon@microchip.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

fun_init_stats_area() allocates coherent DMA memory for
(PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX + PORT_MAC_FEC_STATS_MAX)
64-bit counters (632 bytes), whereas fun_free_stats_area() omits
PORT_MAC_FEC_STATS_MAX and passes 616 bytes to dma_free_coherent(),
triggering a CONFIG_DMA_API_DEBUG size-mismatch warning on teardown.

Define a shared FUN_PORT_NSTATS macro (casting the first enum constant
to unsigned int to avoid cross-enum arithmetic) and use it in both
fun_init_stats_area() and fun_free_stats_area().

Found with Clang's -Wenum-enum-conversion on an x86_64 allyesconfig
build and confirmed by reading both functions; Gemini helped triage the
warning and draft the patch and commit message. The issue was not
triggered at runtime and the fix is compile-tested only (LLVM=1 W=1
-Werror and -Wenum-enum-conversion) because Fungible Ethernet hardware
is not available.

Fixes: ee6373ddf3a9 ("net/funeth: probing and netdev ops")
Suggested-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Replace the fun_stats_area_size() helper with a compile-time
        FUN_PORT_NSTATS macro (Daniel Machon, Paolo Abeni).
    
    v1: https://lore.kernel.org/r/20261119170613.1519353-1-irogers@google.com

 .../net/ethernet/fungible/funeth/funeth_main.c  | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/fungible/funeth/funeth_main.c b/drivers/net/ethernet/fungible/funeth/funeth_main.c
index bad8276d26b0..39cfe4f694d2 100644
--- a/drivers/net/ethernet/fungible/funeth/funeth_main.c
+++ b/drivers/net/ethernet/fungible/funeth/funeth_main.c
@@ -1457,17 +1457,16 @@ void fun_set_ring_count(struct net_device *netdev, unsigned int ntx,
 	}
 }
 
+#define FUN_PORT_NSTATS ((unsigned int)PORT_MAC_RX_STATS_MAX + \
+			 PORT_MAC_TX_STATS_MAX + PORT_MAC_FEC_STATS_MAX)
+
 static int fun_init_stats_area(struct funeth_priv *fp)
 {
-	unsigned int nstats;
-
 	if (!(fp->port_caps & FUN_PORT_CAP_STATS))
 		return 0;
 
-	nstats = PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX +
-		 PORT_MAC_FEC_STATS_MAX;
-
-	fp->stats = dma_alloc_coherent(&fp->pdev->dev, nstats * sizeof(u64),
+	fp->stats = dma_alloc_coherent(&fp->pdev->dev,
+				       FUN_PORT_NSTATS * sizeof(u64),
 				       &fp->stats_dma_addr, GFP_KERNEL);
 	if (!fp->stats)
 		return -ENOMEM;
@@ -1476,11 +1475,9 @@ static int fun_init_stats_area(struct funeth_priv *fp)
 
 static void fun_free_stats_area(struct funeth_priv *fp)
 {
-	unsigned int nstats;
-
 	if (fp->stats) {
-		nstats = PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX;
-		dma_free_coherent(&fp->pdev->dev, nstats * sizeof(u64),
+		dma_free_coherent(&fp->pdev->dev,
+				  FUN_PORT_NSTATS * sizeof(u64),
 				  fp->stats, fp->stats_dma_addr);
 		fp->stats = NULL;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

