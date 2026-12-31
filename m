Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750535;
	b=aObqu8V59+EtGLRRBMEkkgAEJ2RjKk1+GV/oNnOIb5iLYhfusL7hG+1F3ir8E37cy0mF
	 JNU2rqHcVogqqSlznR7Up9g5b+BmJAKKx+v+DTmZhHtHtpdrBz+Rwx1j2/nqPHC3VhgPh
	 nF2IQLFCpEheLjOPDqmZOYIsJ/KIF1CaQAJRunN1cuS2I8chdGNaQrEm0MV/Z/x5UNXJo
	 F4MSLizMmQlpsFKzdsM8JB7E0owVX3Xl9yS/tJ9SFQEPCX4brELYvr1HPxnGeGbHIrGXt
	 oNWyMP8nSfGH+1tmvyyy5rckuEtZkpqvPKSLA5eiIaX+5cuW0nKr9S+XoWoRwU3R/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=vP8HxRBQMI6KseQtTbmWcX6s7QptHff7k+9VHeKEOzCvHTtjpStqFIEYQcQYfiuVSe+k
	 2mQ3QTW3GWfUaLuDC1+6GtoQoL/oD4uOhOHDueyIvqlBURKWyCrmmE576Qj+sHOnXlJaq
	 Rb4jFxfw6UCzLNF4M64obAcP3lW6TmNu2kqXmFIdLjN/0HesdDsj/Ai3djDXtUP0WKliy
	 VIbrMsx+zBMGKWIhMYzpQnAvdpn5/9vYqqFqqut5BFtVSIiHo2t+RKSr4pMxv0iOxeg2y
	 BR4G6cm9bAO4dduf4Jnw+XAVAZSO2VCyv/5gT9coeUjvVFt0p4QyFgfKKyyz6xoVIiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6792A606A690
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6792A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyjpXESb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso15935259eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750534; x=1799355334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=MyjpXESbHJnrxCU44dqCy5Y5kQ6boVZZJwY0uQxJqTkVI6MHQPUQc89n7jGiAo7d8g
         v0o+gHrsd1nhh6vKiUfcvtDF/hXh654Ur9Jl2oZbuwLGbziwjIg7WpfhVZi67jkxU20S
         OmVqVnCM0t+rp1DmuiHoTGlZdCTd+yhOzKx+QgkmMyGgKJuNB4gd/tIqeu4/oybBZxAw
         9Qek69Vrn7k1hkpKDnu41N5ZUR3Up6ZqXBLw8uagWB+N77GxoAVikJf0wMfXsBGg3J+A
         haXYy0bZyqIV//aAjnjG8+h1VYI2pzO6rL4xn1kU3CkklhzwYZf+OivKCfTLTVDDjbt1
         nUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750534; x=1799355334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=b8T4QJQabHGWkEOPPDjgAVcvRdDkPmGxdUYGpeUgyY/apOzSDRbKuvrXrLZtQ4byI6
         7kE8otqrvcGJq7rs0JXBcy8fO5kuLxGRrSsQYAx4Bp3pkEHnFKHwT4u6MTPu4PCmKUuP
         o0vwdJhk+GWnunDCjxj1SRBIDGQGHo3xhRb0EGuRDJiIdk86LujqN1Me1NDGP6/Ku8cD
         XAZgfHNdAt7UhiosCCZ2HpWuMdpc9pDK6QkRKYektpNPveNsT/kGrm0G7VxPBZcMZs7U
         MDZiyvAZpJ5SgxX39lGdKD3f4jdq3kF7WBooWKVOqudzVk2dWbhrZqVcGHEe04PrQlT+
         wSNw==
X-Forwarded-Encrypted: i=1; AL+hErHKGOBLRn62cIflsEcZcokNLOB1PxX3K7+zczIKHkFXfRUGdnvNlxPCtqE4o0PX28pfwkI3ON3GyfDGzWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF86jRzoD0PF7XQbqeD4l6Tpv8RwhqsDqRfsb/pJ9IZNjw1UMDC
	mh4MwI8MMHhXrzqMTq+PoF1lBTMcdmdFLvtLZbJsqkyFnewBp77jL6cO
X-Gm-Gg: AZFdTZcOztQsayphdzPbt1EzvnHvo8fYB1GKeq6u8aeQmuSrXOJHr3iPPO/7wcTUWJb
	64PuBPFMMDgs0S7/aHKQq5fCKKq6ZkXf6Mvq/Gfv/HD8pbiG4HDadFAJGlwQer1ZLD8xgOjnBNX
	qKjVePZdAS7du+G8X5r5HnNZtxtz3lyroWpHjNpcT7S+gbEhalKCTt47SLKpavYf+gD0oTQTM/f
	ptmTj+1tAfcCphHzTTH/EWWwMLLcvLMdiehjn5rP9B1O7Bg4FQtw60q5xzKSHkcdlxLUImDp1vH
	J9da7nbqkP9vmOR9txyr/UBvQb/ko+9M7ex7g5hodaqYMUmC3MIRETvEKkq//C10fkRdj3nKzRI
	KUfsctJGCcqDtLcK+j0O78ObHX9G4tiY4dlwrukCL+h1EDdvPx25Ox0mBuDxfNnI0EFRIWzaWQi
	hQTbFlthvCr6O7DLljulkUWtuZDq+0n0Urc9V/5+b2qNsoiajjrXLL1HF98zPXejiZZIxIU8WpW
	SGiVakZAwCZW0L9ZJQb8VeiJixzzP5sBljW6RF093VEkyrSdsLncj6ynpKylfCoNimiqmwRsico
	9Ts55UmVuyHb6z4/B/iWwKQUKnpL2H2G+ZowIYpEy+QOIGSz0yU=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr44915652eec.4.1798750534600;
        Thu, 31 Dec 2026 12:55:34 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:33 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 01/15] net: au1000: recycle RX descriptors on allocation failure
Date: Thu, 31 Dec 2026 12:55:05 -0800
Message-ID: <20261231205519.1376908-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

