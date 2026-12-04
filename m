Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400492;
	b=N64CX/YfgQZ4x+UxtG6zKL7DUEOm8f8DqIhPM1XihTEVyaHJFuqamtpPJU6Jtn6gzN9m
	 RYJbSenm+5CS3sINnTWSv9yyJbdEZYpSgGCWtnLNsUy6J6wWqQPpaht/XKMvQNqhAkZpy
	 zYIUrsfZhlr71+Xw/rtZ0sSJ+gZLtsH3XW6oxEVXi+xUyCukhbHEKGYhEEZWR0TmgqNCS
	 K/ZiF126ARahkz1DrH0l0DXudNRywSLLphroRqVGCc91N/pK5JVTTwe8RsGBJ9u+E9AVA
	 +sdimTWKBXaneSwXXIF/Uzr6UA9BYjfCVKas3UN1HHb18n+wZW1ClqOkLhbpXI265hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
	b=fwMds2IwMyTdqG8H6zny5iKNF2hC2zXv7eBVgThs4RWmvahoiJvC/DKpM3IHsT5lYqsu
	 nKdSDkDskJLB1buw7zeQk6iIV+Vw22o34r/gReOWqS/Qh9pskpAZ/Z3ro7WEjpMHZsIO1
	 I0hgpyzL0/ixa0X5d1nLkgfB/QUTi84YUSSFe9RmnUAG0MCghsTiBQEkhjIfFIP1lhe8F
	 kgvK1SvcoMr7BX/mqyZLbDqlh+Qe7nmnflHRBZFfXFqBme0ER1W0jw9yilX1+xjI+pbwx
	 IfofXOx8uKAVUonvB72+Zdxbcdr/HfBi1J1n3IjURanTg3Simm2JKWvbuQFUbohtIMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBpYtMv3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C112D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C112D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBpYtMv3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so6335175e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400490; x=1797005290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
        b=NBpYtMv3ScNm15ZlABMXG6rxSIEaoFJ0pHFh6SCOauo30yAY0TJIGJ/DTHDBd1JmEl
         g+g4BjEsvmLfp1kXPAXOigQt98BNQN3iU9hEOzOEexhqDoaSdXqh6lTvpgYwlMEO3dva
         /5KnxbrLh6MjLcFmtDgBrAqxh9iG1IczRB0QzPutrevDXWhyjpghqYGX5/8VzXnR07sr
         8IDlLdggl0hPyLVonu7HNIkjPtdHhxkArXb04D5aNfv0GJ3u/yj+9DZ14OHD4MiQR444
         wgHXFQe/3cfnBmMASGE1uKq1Wk3pXmi87UGqMU6gbHvAAbvuCQvruDwn7slCcqaxqnI/
         dOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400490; x=1797005290;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
        b=WfiVcgSZSYjGQg4lCbcUkbvzJW+KoHuU6VUus4Rcx29zWvoq2OTAAF74aKNS0om7Nk
         zoc11Iv0FgOhCbbJg+vYprV5i6C9DcV55Pwuc5w71KJ0WR/onbphfWtPBw52IIboGwbn
         VYgy2KG/iRsf/fAZfIjHIKo9QL8Z8wBDvz1q01YE+IUTBgfz3ec7Sj5BZ7PLXovXkt2y
         4YFja0vbOfj0xSYr2wwtm6Ts0WEmUXx/j9A178lwEO7aH+UOzgbM2EXa9iuUi7shHZds
         RvDJQzk0N+Ghvyodbu7OG58VLY6yerMlgrr25dPXI6iRwksDeGbsI4s7Ctow+LHSySl+
         I46w==
X-Forwarded-Encrypted: i=1; AL+hErEF+lelEn+Kum9ZGIg/Wgugiucr3d3uu6oDcRrtvNqE92x51xGGJToGVkJxuT34eIwr2lEYtGjM9D9a+8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/873HOirwMGjlkeXylMyaxP/xNc9WgDaIipEALDS5wZsRWp7FN
	d2LA2fXlf+ohERAKzqbp4bXS3yB7awr/nxe6tAA7F0W1BvfsD+/55ceKP8WoWXqc
X-Gm-Gg: AZFdTZdl8VkwuWqsxfASiU310tBmPUJXBy3G+pg9EDB7b4lvvxJ24PHmonnt+g9L8kc
	Yg3kg6kWM+AMf2PTuOADJe5xZiddJ44jEejsDdbXXOGd7P/I2H0g4EgMMrboQ4Z2XKLED993+0W
	7/KQtRdfvSYbwQ1+reAAPBaVPKqOWAJ2I/euwl+N4PJqsKPQ75GRSDHzWRKZ58V2OVG93RirlTx
	4FymqQaqWInMZfWpKp7u3j+i+LZ3kUdsAOxfpHtQxwkvEE7VNp/LVZ3mdTw64zwcVxxRM3zSXy/
	G69+5ncdhV/TPWNlsg/zA9+xi6karrUSAEW+AttM/ThnxDqYMXSCgwTye/yrVngIxV/dzAnnkkc
	4k3y/g2yv1BFqPZotnaLCAQy1/ZhpW+xrSnxo33VazUZ4xQd+UIIgYlocPC0bVj7G5R2THQyv80
	kcbkfDJQZBXg+jLxCdbKdTChwLrc+SyNtpfrIZB25wRvXUB6L2kBVm3VvRHBoWSol3pZLlaQ2z/
	OuhlCkUhojUif99i25wMnd+pQJ7LWMA8m7XM0ELyDuQli0JqQhCCaZU9aQ8kEnMlrAY6NgbDQIS
	f6Ngs1HxztDpkgwnT2FR2y4yTTDsk3jV37XcZv5Th6ExmT1/iFJJ
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bbeb8be3e7mr46865205e9.11.1796400489908;
        Fri, 04 Dec 2026 08:08:09 -0800 (PST)
Received: from ubuntu-4gb-nbg1-1.. ([2a01:4f8:1c19:b0ad::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm69543675e9.8.2026.12.04.08.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:08:09 -0800 (PST)
From: =?UTF-8?q?Rare=C8=99-Mihai=20Vladu?= <vladurares@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Rare=C8=99-Mihai=20Vladu?= <vladurares@gmail.com>
Subject: [PATCH] staging: octeon: replace printk_ratelimited() with net_ratelimit() helpers
Date: Fri,  4 Dec 2026 16:07:22 +0000
Message-ID: <20261204160722.3749740-1-vladurares@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The rx, tx and rgmii code use printk_ratelimited() without a log
level, so these messages are printed at the default level.

In tx and rgmii a net_device is available, so use netdev_err() and
netdev_info() guarded by net_ratelimit(). This also prints the
interface name, so the "%s: " prefix with dev->name is dropped. In rx
there is no net_device at these points, so use net_warn_ratelimited().

Note that net_ratelimit() uses one shared ratelimit state for
networking, instead of a separate state for each call site.

linux/ratelimit.h is no longer used in these files, so remove it.

Found by grepping the driver for printk_ratelimited(). Compile tested
with COMPILE_TEST on x86_64, with W=1 and sparse.

Signed-off-by: Rareș-Mihai Vladu <vladurares@gmail.com>
---
 drivers/staging/octeon/ethernet-rgmii.c |  5 ++---
 drivers/staging/octeon/ethernet-rx.c    | 13 ++++++-------
 drivers/staging/octeon/ethernet-tx.c    | 13 ++++++-------
 3 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/octeon/ethernet-rgmii.c b/drivers/staging/octeon/ethernet-rgmii.c
index 0c4fac31540a..9360715bc24f 100644
--- a/drivers/staging/octeon/ethernet-rgmii.c
+++ b/drivers/staging/octeon/ethernet-rgmii.c
@@ -9,7 +9,6 @@
 #include <linux/netdevice.h>
 #include <linux/interrupt.h>
 #include <linux/phy.h>
-#include <linux/ratelimit.h>
 #include <net/dst.h>
 
 #include "octeon-ethernet.h"
@@ -83,8 +82,8 @@ static void cvm_oct_check_preamble_errors(struct net_device *dev)
 			 * disable preamble checking and do it in software.
 			 */
 			cvm_oct_set_hw_preamble(priv, false);
-			printk_ratelimited("%s: Using 10Mbps with software preamble removal\n",
-					   dev->name);
+			if (net_ratelimit())
+				netdev_info(dev, "Using 10Mbps with software preamble removal\n");
 		}
 	} else {
 		/*
diff --git a/drivers/staging/octeon/ethernet-rx.c b/drivers/staging/octeon/ethernet-rx.c
index 5ca30f5b046d..ddd8361236da 100644
--- a/drivers/staging/octeon/ethernet-rx.c
+++ b/drivers/staging/octeon/ethernet-rx.c
@@ -17,7 +17,6 @@
 #include <linux/ip.h>
 #include <linux/string.h>
 #include <linux/prefetch.h>
-#include <linux/ratelimit.h>
 #include <linux/smp.h>
 #include <linux/interrupt.h>
 #include <net/dst.h>
@@ -124,15 +123,15 @@ static inline int cvm_oct_check_rcv_error(struct cvmx_wqe *work)
 				return 0;
 			}
 
-			printk_ratelimited("Port %d unknown preamble, packet dropped\n",
-					   port);
+			net_warn_ratelimited("Port %d unknown preamble, packet dropped\n",
+					     port);
 			cvm_oct_free_work(work);
 			return 1;
 		}
 	}
 
-	printk_ratelimited("Port %d receive error code %d, packet dropped\n",
-			   port, work->word2.snoip.err_code);
+	net_warn_ratelimited("Port %d receive error code %d, packet dropped\n",
+			     port, work->word2.snoip.err_code);
 	cvm_oct_free_work(work);
 	return 1;
 }
@@ -361,8 +360,8 @@ static int cvm_oct_poll(struct oct_rx_group *rx_group, int budget)
 			 * Drop any packet received for a device that
 			 * doesn't exist.
 			 */
-			printk_ratelimited("Port %d not controlled by Linux, packet dropped\n",
-					   port);
+			net_warn_ratelimited("Port %d not controlled by Linux, packet dropped\n",
+					     port);
 			dev_kfree_skb_irq(skb);
 		}
 		/*
diff --git a/drivers/staging/octeon/ethernet-tx.c b/drivers/staging/octeon/ethernet-tx.c
index 44534b94aec2..fbddaa4f6aab 100644
--- a/drivers/staging/octeon/ethernet-tx.c
+++ b/drivers/staging/octeon/ethernet-tx.c
@@ -11,7 +11,6 @@
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
 #include <linux/ip.h>
-#include <linux/ratelimit.h>
 #include <linux/string.h>
 #include <linux/interrupt.h>
 #include <net/dst.h>
@@ -431,8 +430,8 @@ netdev_tx_t cvm_oct_xmit(struct sk_buff *skb, struct net_device *dev)
 						 priv->queue + qos,
 						 pko_command, hw_buffer,
 						 CVMX_PKO_LOCK_NONE))) {
-		printk_ratelimited("%s: Failed to send the packet\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to send the packet\n");
 		queue_type = QUEUE_DROP;
 	}
 skip_xmit:
@@ -512,8 +511,8 @@ netdev_tx_t cvm_oct_xmit_pow(struct sk_buff *skb, struct net_device *dev)
 	struct cvmx_wqe *work = cvmx_fpa_alloc(CVMX_FPA_WQE_POOL);
 
 	if (unlikely(!work)) {
-		printk_ratelimited("%s: Failed to allocate a work queue entry\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to allocate a work queue entry\n");
 		dev->stats.tx_dropped++;
 		dev_kfree_skb_any(skb);
 		return 0;
@@ -522,8 +521,8 @@ netdev_tx_t cvm_oct_xmit_pow(struct sk_buff *skb, struct net_device *dev)
 	/* Get a packet buffer */
 	packet_buffer = cvmx_fpa_alloc(CVMX_FPA_PACKET_POOL);
 	if (unlikely(!packet_buffer)) {
-		printk_ratelimited("%s: Failed to allocate a packet buffer\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to allocate a packet buffer\n");
 		cvmx_fpa_free(work, CVMX_FPA_WQE_POOL, 1);
 		dev->stats.tx_dropped++;
 		dev_kfree_skb_any(skb);
-- 
2.43.0

