Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307503;
	b=1jNhZRd7UE3hTkvxishqH8luH8gFCl0nVpOPo+m6nGOf+0AeE7caLXn1BAtl0jA2+eAZ
	 2zpq8UhIjFvRnXzlDfve+7edZsYzhI+iHmZHgzB4dGgKZQTIv/o2wWscqr0X8WifS/6cO
	 IIXeVTXK8cSKZ1AQkjghtO0/TXpTGHg2psSzix1ClxQE5CjNnf7Ac5qCxdAhtIMrAD6Jt
	 PV2E6t5kz85vsm5JBzVETSSk8Q+3it0hHdZPeQkt0NuM8bOkSpudDX8aPyjh8FxX29kTt
	 PXhB0wXjZcxun3IgJgMKGcAEJj1KZNEecGxSpn/kVN7s8qBVA9BH9WZMYH27EQpgzmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=xch//sOb+ahsTgmpCQ+nzQynjDirmrZLcCToLPbsfOicJYbT6Y5slPsF9u/m7ls6yEV8
	 Zgv1CRhvdte+voeeVLT5KkcuVwftWLfDEHSwKRYvtILcipScmUhyuRJEu+mR8uVwaOvMB
	 EGT6eI+9Qn3oO7wcZ0kMVIgPONUm38uiVynyZRV3lLAKHbtAEKLa95U0VJ15DIKD/bIvt
	 yqbIg6oYuOf94v9jrCkN3YQsQffDwLmjvOVeZQ8LoJUnPpZ6X7uPdqTIQZbEpUx+SO9GU
	 h6HFQ3UmalSSDOSCeWdimh0qPZh2cEcN4twJYmiv4kqY+8BB/VzcMLC2fNg5Ek5qX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWEBGmTW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54484606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54484606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWEBGmTW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-389abda70cbso455778eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307502; x=1797912302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=kWEBGmTWxhBbvvf6VFqsK2J/0x5SIl/drmJlkKRl+xVyRQeq3AgQSxjegSOWyqs3PF
         bDqPIrpy6I7tuXw5MNTTKMebXvpD1CDwU3BsF6aKp1O0PpzZPiTx9X8PGXeUPm3W5N+T
         D6gjbVm9HziUX007Mklctx9ubAK91pdKrnnRfyW9v73pz++SsB3SYhv4PEu0tXsary9D
         uvcKhZgE4CLj0sVXhD8gb7tEaSULmn1Hqhu9RJYhnjEjrHJdwqwA+E8RbQSzbw9qRggt
         0NWhv3WXJ2HlCYq52mI6DRolJeuEZaa9h0cbMH9nANcQY66hLbn0ILAXfezMf9NCpjTn
         jRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307502; x=1797912302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=ZEA+K6gMF5pKkUfgW6wHVq1PtmjyrF4NWeySAChiqI3fnWJusWvN2vah9bIonsyGPZ
         7CPe1nIFrqv1O6Qs4bJDP1a5RQV3Yjh/TSGsCp4Q6CqOeoCyOhl14TT21W7EMwWE7SQo
         8v1mEhjUMZAwnxCwwfEJdZhTM9aB6YmLtT/p+jT+OlTdHTe1pbEfpGHszma1cWWx4RKG
         UddfJAXIamxMxILEjcjejc09sLXzyEet3ieRCI+16I9V2lU9R/pBNQFuiVcBzoqJWfo9
         Nil0duNKBQh0/g1+rCyrecfsiiQsrDLxlgTbgnQTPhRZTA6JVXwDr9NpWDX/UbRCieM7
         DV6Q==
X-Forwarded-Encrypted: i=1; AL+hErF3W6Pa2/3qaWBcQoIt2px1MuKZnxgXgd+tHfPNpGtgwC8yI4xt0NRBbVkDmFkf5PTeYe8lq3x1ElbtPc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfsI+AwEtipBfARgz6nmUV/J2cOoevzQwBIQ1jZhO16bPsviP5
	tM3p1tnyoOR5OwVSv2Q0rJgtfVrKVU7CIHy+DxiDweJgDbTaVOzdyeKj
X-Gm-Gg: AZFdTZdOqzNIEfP7QxA48vCmveB9beBL3/bpOjlUSDpOz44+0ui8bi30QIoowjkADkJ
	+sg886QKS9g+5Uh2cGWTFR9MCmp2XFD8JzOAhl3e/E8Qb/SVTorqNTMSR4pRFrgtEzaBX2TqBau
	Z2WXqPrGaRiNKQaxBjcjpFDfKfjPu18gP94LYHItRFZLkuCxhJt4sXhxQls8Ifrw2nE5kGUpQlA
	83kxQyuZVbZcLNhXNOovHj043yWfKhhjxxA0w1IaXZg5LqwmOLzqNn7Fig+R+Ri1tEf9WxKppjE
	j4qB7pLF31wSpQVXhsXBAOnqRkGB6wdH1OPJsbvEecy+pyWMBBQUMghueTAjLU/Z231f1jcD/pM
	fanikxe9l9IpzpDj1bzqP7SzPpeLhQ9kn657C/hxslsBEKMfrJQQCvEbJE6IoGBElUDwJYYuW2e
	NNtp9zB7q/V0V8V3pm1VkWNstoQI/ja946ptcVRfcj1v3WoSlM3apr5i/fhAkj3KpBV9KVY/dey
	z948/xlHFK5eyIv2sfCffphHGTCdgmhPMDawczR3x/y7cEfkPR76moRuYRDK5AOMo7AShmHjEUC
	rI5VJ7ml
X-Received: by 2002:a05:693c:23c6:b0:389:f691:d3f4 with SMTP id 5a478bee46e88-38a40ab3c79mr1237658eec.15.1797307502273;
        Mon, 14 Dec 2026 20:05:02 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:01 -0800 (PST)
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
Subject: [PATCH net v7 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Mon, 14 Dec 2026 20:04:46 -0800
Message-ID: <20261215040455.33732-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

