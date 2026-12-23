Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012355;
	b=LPh/wLxlTl7ekVZ5BRqviT4PemHAHr16BOyZ9WqzFDzKb7xmZfxYfJZnD+5nt94POP4x
	 GU4jcnJKnEru/3zJkVagQ1FaIg8xEBfVDzD1uSE3Ucjn3U27RQrLbrypi2NKm9YDZ8RJY
	 eEf1AEtCGBU/yVn1Vgy2BxeWdOqRFEnMA4LyNrY1bMJBMU6MpeG1PoVoKhX3ce6jyrNtZ
	 BRAx9yMcwbWVAM3OdUrLNUg+kbAIjhyQKUZeIPM2Isb1H6on8Mu6sa3WANtGm45sVzzfW
	 XvJINJuCfOe1j/NKLGKUoUAAefZdjIYNJxLFS9JMMKLSEh2UOM23LFb2W1+PL+7oZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
	b=S1c/x+h/6qEFxoAdYA0hdLxforDQRcyxpsejjykicphHdP0pJIeG+jvR0RcE1LlNZWsw
	 hw5wAvYv0yrRPzqtj41ADWnxUyxfj2hxi6mO6Ft3rE9Q7qbSo/MRDqN8QdoziFKnvR4hQ
	 8gKqePAR3JBo6z6U93ptfW9d/rcUOQ0TE8bKhsjro9/4BZv1lBVat6D19tpebVk2TfRdk
	 olf03xrcAtKLfuGgH7oFsvicMogtf8bEL9IfGHn2IVWE0gacaQGPJ8v8ZmfnD/hbYh3aC
	 ImHNpJXUYgn/cv4KTUuAP6OFqriZHQql1GMgEOq2tIrPluO37K4eqVJpUa1PKhxabHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qqHzGG;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8530606A692
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8530606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qqHzGG
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1377127b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012354; x=1798617154; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
        b=C0qqHzGGTfjLcDUTZchDfCLB9CpWZt8PN+MTy2mhhbxYBW67VKyjFXuz/8wM90BHCz
         PQ/oHAtJ55CGzpmUJDOLhx9kBUbH35WbSHnt1Y6n+ETmzdDNMkIGblSg8PQ7tEJnc0W/
         j5R2v0wAZC71LtUeY6YoCNW74wSeHJHHnUv7Hcm50I2PMrgJig+LjDuKz028V/2DWHmZ
         GG3VzjUT6su3f71YYu59P1LDNnRnXyGpasZO/DUyHMNYSTfaP+XrjPfV+vbgL3JmhSKR
         lU/nLQIMv7KbTzhMXoDrVhobRKGVK/w2S8LlHB+rhN73wWeBivb86W4oxGRedL2hqEKX
         qaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012354; x=1798617154;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
        b=pD297GszfilOiggZcuY1KhlMjXxMdJyacb0wvfCQ30TLYovzO+pIQVtm0NXFNgQwB8
         2JNQpah1vwtKoHeT2be3grF4AEyAX9zBg/xhdS3+z81pM/lme5+0Tdtd1uuEsCFpX1nv
         0fTb7nByR3+0U2+zeOqEhUnX152fKOp5udQcljoTgowY+R+OZSre5SQDYdNftZarYTGo
         GRV2bvlNuznmVNx6NsN1IPOj4e/uTfAUzezRrl9Wi5NLWDqp3q/Mcpxxnq6X55qVys2M
         ctpO91TS8sRcW3ylhHshkfi9uQxKH5RpTeOFNf/1ucdzM4GgxZcGE10OIgq2/WVynzLp
         0eoA==
X-Forwarded-Encrypted: i=1; AL+hErHTVHo/J2v6oqgabuaKh9rt7WSD+BsU4wALzSCEZ6WwJSheH/3POWYMjbNYW6KOaKnbPBBhLsxyZQJczKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF73ygGblOKmhQ3ZeR3TyST0NJCqMl/VTYq6BW8RPaBE0SKe0of
	hnlcQx4lj1Q9jykhhDz3+anu02iDlcQSv7Z5v0banQ9UvxV17nzP9EZg
X-Gm-Gg: AZFdTZdlQ0MVw4wNzeE6THLz2+OyVBz4NCFejiO/gYGO8ybv2Opfmg4S+adw439DNfN
	5b28+zbzebfUPPanDyMJ+497d62+URGZwC7wJV/txNOve+EhXfXoPLMq3qNQgOd7BxPQOnJ3xX1
	rrBL4Jk/p0twuI4vWACX5XZjRxuP58caOI+Nj9xpFLpyQPPf+xFVUfxNYEov4AFno6/OicQgEM1
	KHgKHn//PoQK29PwUTBcZFnqb23sQHiGRRoLUqCMa/5wmJ6QqvelPO2UXT3Faqm+l/MBPGqO+XJ
	EyOvT4LTbMu1bqlyjKUbeI6VREhmpI1xY/mD8AP3hCQl1YRv8KFVvTFhvK5lQfm/Jz85G8b7scN
	O5SQVJiBGok/sRlim0oh9ok0RClqxEiONpIp3FX5WLSTLU0AeDk6O/x/UsV3D+VqGCINrNlEFQ4
	svNoJqH2nqTHJh5bpjt0pvJANnP0uGEhXTnRUiMistJfIq+jsi30w6Mc+T/MJ6Jech74/lsrEGk
	7ocnqgVH2xccZnrCZ42+pluMi3xmJoHnl80dw7ujIhESicDQqqjlQb03St6T1x2dAAbljctau4T
	ZlWQsIVgUu7HOX907ARxQ1rrufES9Kw3POQnhZJfPJUs7UZ9yzTxk34JftXgLg==
X-Received: by 2002:a05:6a00:4aca:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8f274da6862mr4035567b3a.10.1798012354093;
        Tue, 22 Dec 2026 23:52:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm9853538b3a.11.2026.12.22.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:52:33 -0800 (PST)
Subject: [PATCH net] net: altera-tse: fix error unwinding in tse_open()
From: Alex Guo <alexguo1023@gmail.com>
To: Boon Khai Ng <boon.khai.ng@altera.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Vince Bridgers <vbridgers2013@gmail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:52:27 +0000
Message-ID: <179801234770.3133253.5674040988662800985@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

When phylink_of_phy_connect() fails, tse_open() jumps to
tx_request_irq_error, which only frees the RX interrupt. The TX
interrupt stays requested with the net_device as dev_id, and the DMA
interrupts that were just enabled stay enabled. The next open adds a
second handler on the shared TX line, and after the driver is removed
the old handler can run on a freed net_device. The RX descriptors that
were already handed to the DMA engine also still point to the RX
buffers that free_skbufs() releases.

phylink_of_phy_connect() fails for example when the PHY device is not
bound (PHY or MDIO driver unbound or failed to probe) or is already
attached to another net_device.

In addition, none of the error paths after init_dma() call
uninit_dma(), so the SGDMA descriptor memory stays DMA-mapped after a
failed open.

Add an error label for the phylink failure that disables the DMA
interrupts, frees the TX interrupt and resets the DMA engine, and call
uninit_dma() on all paths after a successful init_dma(). This matches
the teardown order of tse_shutdown().

Fixes: fef2998203e1 ("net: altera: tse: convert to phylink")
Fixes: bbd2190ce96d ("Altera TSE: Add main and header file for Altera Ethernet Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 4305fe232b8a ("net: sparx5: fix error handling in sparx5_port_open()"):
      ndo_open did not unwind earlier steps when phylink_of_phy_connect() failed.
    - 25c1f6111034 ("net: stmmac: stop DMA before freeing descriptors on open"):
      open error path freed buffers while DMA was still set up; fix mirrors the
      release order.
    - 6aae1bcb41c7 ("net: altera_tse: release phylink resources in tse_shutdown()"):
      same driver, incomplete teardown after the phylink conversion.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/altera/altera_tse_main.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/altera/altera_tse_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/altera/altera_tse_main.c b/drivers/net/ethernet/altera/altera_tse_main.c
index 9eed0be4411e..f8814286ff9c 100644
--- a/drivers/net/ethernet/altera/altera_tse_main.c
+++ b/drivers/net/ethernet/altera/altera_tse_main.c
@@ -952,7 +952,7 @@ static int tse_open(struct net_device *dev)
 	ret = phylink_of_phy_connect(priv->phylink, priv->device->of_node, 0);
 	if (ret) {
 		netdev_err(dev, "could not connect phylink (%d)\n", ret);
-		goto tx_request_irq_error;
+		goto phy_connect_error;
 	}
 	phylink_start(priv->phylink);
 
@@ -968,11 +968,19 @@ static int tse_open(struct net_device *dev)
 
 	return 0;
 
+phy_connect_error:
+	spin_lock_irqsave(&priv->rxdma_irq_lock, flags);
+	priv->dmaops->disable_rxirq(priv);
+	priv->dmaops->disable_txirq(priv);
+	spin_unlock_irqrestore(&priv->rxdma_irq_lock, flags);
+	free_irq(priv->tx_irq, dev);
+	priv->dmaops->reset_dma(priv);
 tx_request_irq_error:
 	free_irq(priv->rx_irq, dev);
 init_error:
 	free_skbufs(dev);
 alloc_skbuf_error:
+	priv->dmaops->uninit_dma(priv);
 phy_error:
 	return ret;
 }
-- 
2.43.0

