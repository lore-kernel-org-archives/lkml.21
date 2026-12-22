Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961536;
	b=4D/AqGCj74HB62zW3bh/xvcLS7FNy4589Z+NCufY/G1vRdI3XxtrMbcOOHosJsEieNs6
	 rI2EsWaXTRAFjm7BW8KBOg5PjgPreN/BJBq0d74ikMwtcnAI6nbxgvfj/RD5jiSyNnRoV
	 AmPOkerwb8Df3LiV/oL1Vv/M2LwXw2WMAQahMMx/tsavOJqoJ4wBV7B6Jhl0PH3H1+mNo
	 VQvVUxISpUk75bfvuenD4AjxJiIDq7wwaTVX0eeea3OUlArKAC3nvz5mPPvYo1D1h90dd
	 aCIvI+qkV0ZxOkNfu9eCQK9J8ut/jjDSio2Uy/P4JGDaJrD9qrKYGH2LOOtaaLzFb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=Pt+DF2Nz2WNkimD640eRogxO/VBP+5EysFMmkydASCf2jUYbJdpftbLXLW/WIEfiYdzW
	 k38ipImZXjICIi5rIUMa9D7lJfR18FPUCKkz80iN75MtVmSLVg2U0CcSqRMS9KNYx+ASd
	 7eNhqNr2em2ZXWvCD4t9Ql0u3Q+SwaXWAJk5C8gvzmkMYiHuyDRALXsG6u7D9IQ+diCEE
	 pbRyrK0XVSumvsWN78lXq7dSL3QtAOjGh3QQHNuej4hK4KB+I6aN1Dl58ij/0D103Lj2i
	 TuvZhAZYf+IOc5IHrgZvTntE2nM3rbRjCc1o8mtooL9gQbuUuK/hk0ofNgNMqdpjfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8gsobyu;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1F3606A685
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1F3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8gsobyu
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2405191eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961535; x=1798566335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=F8gsobyumUcKcKls9xWHwqJoGnO/4Z1qkzb7aKPCNR6YNKWr8NRTIzzs5XBVem16Rl
         uyzslgHMim47A5rAZB7UXzLfvNydRwyfsgTG2yLOuX/DCx7bjZRyYga+Z/CLgEBse6ga
         t4gruToJ8T4sGk0yCKYFn/kMLwFmL1zwxtvx3kYA4nM1KOyswc+FX62eX+1G0sOrqXii
         MnKOfpk/w8QqaEku4oO7tmTFkc65XWzq2zLf6aF8cvNWFUzvx8baBi+IQ27Ye1lqcYxH
         wVB3NfE5CI5BIERQyaWZAQin0jCTW6QJ84I8m6A9f3l5nOttU2NYtNOZECLrawzT9VMl
         pBFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961535; x=1798566335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=qK9A2ZMLA4qTEkJ14og+TM0ZQMR7VkvYLj+/JKWaXJzsZ896iA4BLSXopg9k97TbkY
         9SHWOmz1F6oPRzk83mOcgY7yujiSetfGoLSqmv0TS93QLCCPuD3S5MXnRjMzdpt4sUjQ
         hQDHQ3/P9iBOnS1p9UC3joj+I9fmMu3imzH4j0Hf8SdQw9TUvg5DvfVsbRyHGWLl8oak
         XZB5NjaoAk/a8CvW/VSZYcgKdxemiIgjuuoGK8fYC3mMHUi9T0KsyHWe9+OAPj+rFUO+
         FDK8JgV34+HMHUau08y7ABjD/TbxvYpDOMotufy/VFc+m6j/UYeJRw/tEUW/k30V/JaC
         yX8A==
X-Forwarded-Encrypted: i=1; AL+hErFOtgm+2I+DVAnN751JuqXiGWKeCaoDNcQACjxjohWH/xrXhiaZwh9ZwnGROkCDZKhyPS5bpM/zkyxQnPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnRdF3MyhIo6bNnsa1+vzxoH+OUNawIgsW4QRtZ9U+pRoEcaq2
	0a+nXLDBQgfn8WitJMIYgsxlsxbXjHkUOOOGIYJNZGe3GU0UlUMp9lP6
X-Gm-Gg: AZFdTZedjJwyrnTjRk/v2qY3r691mt2CCAyBIsauE6bvVuUZfLJfZillVUUVpCxQzL4
	CL3gqon0qfvOEvo/iPRFSFPq/xeaq8N5AlLDK5PA7o9KWXooeNWEpCbPRNlMMjQHHFG5P+/RJiz
	pRHDvpPb/Cs7A1WAzOJxcPotCvM2b5rtTQWss+1GjWX5+n2LeY3My3mhXa6b4Kx3HLxX4kAGuXW
	TWtkwOTx0GiXwTLeX5gRQtGTk1dFthzoX7esQL+aAEhR2dTcS2Nf6nCQZYkdQ55PLi0PDGp/zpn
	yeeeXM9XSMHtY9SnLhc9OswI538LK1FTx33LO7ao4MY4hG2b59jYPF7OsqshomT9oZ33gdgQRut
	zRQNk1t27BAlGUOMA6OIGbh+KLWY04UrlwdLa5a7NIQ7E/7VYCql62fUc+3StzoczW9pwfp5Ib1
	SAIR+MPwd64bP5aiIpanclQxa8kJlzfe0k14s85lSiOmqA5SVz35mfZ9Gjf6OMWnhYHWk9QFPET
	XIHTnfCDbImZenR+lpXvSpmqYJSw0RV8Vgp0QAKXUmFovJD/R8c3HmMpB5o0kcgKAjpqZATsV0u
	ywQdRKzLXvWYqsUlOPYqzhTQz2DY9g==
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr2455100c88.28.1797961534631;
        Tue, 22 Dec 2026 09:45:34 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:34 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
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
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 01/12] net: au1000: recycle RX descriptors on allocation failure
Date: Tue, 22 Dec 2026 09:41:22 -0800
Message-ID: <20261222174133.2885567-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

