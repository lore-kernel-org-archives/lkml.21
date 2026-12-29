Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519813;
	b=ZShO+5olSt0JdRgUqfJMotd6gPD+GreRTK85xUncpoEM6yV/Wk64CFooQsAjxBWYd4GE
	 t+h2nK8IBCSdxPk/Y24cKmJiLP01SfcIB5Aw58XwMFWVclNWbPC7wCcO0ha2ZbrqNgenj
	 5dJ7Jj91eHlrtwb+HsDr5FkEwXTch/CUMlMuTUwwkm+XO2bhv/7g1blWt5QgBmCUb5OsY
	 Qxl/qPnjq1e/3S38hD3EzHlql9UsxKwiUrJWz05GKof0IQ3Si4byCpKjY0FEcUIA2BTfD
	 288rpGhUka9ZKTdtUS75t+xhMgOjdHKKvTImYZbH8gUSyZgOS8oB4fAPgy0dL5b3ddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
	b=iQLbgSobSooA6sk1PF0Wsh60XoxQQD5nDanWsLmkUlwYgB9LRd1WsA7bWTumm3NUE9WF
	 VsVlup7pdeQ+CbUoZmM+zBBZZg0VS13YexOomPS2ypCahBqyAW5IDLxpHed10AkBcYaMJ
	 xQQpRpcokXG9G8JB3UjMY01jg9bQgSaqmH9vAJM+Fc7F+IcF1/5fB/9iEVAx+KYY+T6Re
	 pAjKmf22MSWeXkxKlzlHTeBrzhdq2BaPmQUvsssEavirn0xs3yf8OH4m8Hg6BWkOMYHW5
	 wxeh/neXGMTEaBx1YhiiLG4nfEhDZ3dEoqwzujE3fCaQToiKVSgusxTvUD9YvBjXSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1D2606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1D2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2811910a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519812; x=1799124612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=utl4KTsGU892TOKXgc9I1R8z2UlTz/SQtFRcAxMNwhVVN2nfqiShqCUUf2tmDS7vjI
         j1JVHvFP81TFCLitu0bMhffPIeQNNHCARF1yUTI7y97LOpkxKXr6g/9cMYBfy7VjGwlj
         ziV9de1SUbn62xjaZXdnYAKqNT8xxrLSgocqg6hSjBH05UptMfhW+pRJv7qqDt007FWf
         fIY9Cb/tSoiDrK9fAdrdjDBtM++Hd+DpaBkurKUfM/nOSYyCAQpZ30aTgCTawSASfB7j
         zVxfmEDGzekkYEjxatORXhUjjimCEqUs+z+eaisAo/MlLmrkocCs3chbXSK93Ov3/6f5
         cj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519812; x=1799124612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=jMbwUqulprwEzloBu2w+jBZFYnLgtTdsIJXzW6qIdyKKWvTpJp8j7DA6Z7dRhGCEii
         NRBvR0nIJZU5rOVIlzdXT0Z7h6D8GRFSofLnRgwS7+249ziaDNjXt4LJORWJxNgTGILs
         nPaFKOJ+9HMwODV+VrbiR9O+aBzCSpKynjGrnISSICLH8XjPw9A56kfAGEOS1o8gMEO5
         aGoak1m1cKSBPOjFySx5rOmE7hiEILqITIZWScwqS8JUtQnKmuoU+S3WtGclLumy6Gk5
         VKqY9Kl0UdPctxOEKx2WbqGXRwuruRDTXraPFbK95O1laJV/nLWtN/eoSA+5BR0L/AuP
         ks6w==
X-Forwarded-Encrypted: i=1; AL+hErHBrYHGVdMd704mOwbul/wYwp05E7kYCuaAbz2L7oSSRenSTyMCxJWGYC6Ruh/Oi3d3kDpyWyZ2fX6kxYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3LhZ63Xk2JQpO5HoHLcc2s6h5s1PrpVOvEtSE78rv8oA+V0nD
	4WrhAf+A4b+zLTz8ztOwfHSoAmfpSt+xMVS5LP3fEoVsvV0pRY7M2VM6
X-Gm-Gg: AZFdTZc0zranw8m7H2dpG6fR1wWTsRGNL05yTZcKI8JtQVu2YmcZSrUvRtWQvUOLTHK
	q1qck7B3w2Y+WAmsJpmz84R62YYRCzxY6xKd06kpYoTIHcpvljcU3tjQR5GGmsDACd/U+TQcRjj
	D9NYgy+MCssavuEs/3CmhciMz9HDn+fPzyPj9kVD4qPq+l/H4UlecQZm+pqV4azV/SS0OMrvKzx
	lj6W2qUsA/3QXV5iaa9gG4OnLum1XTRVGs0QnEZIR2vuFpPRcn83bc8koQj6SuTsSvWmY++iUJR
	XSX7wSbuMDdrYZTVS17YEp/TYXibxHQA0ASfj5/NahuwutvFyb4XqGstsjVAzcVNQB1BnK5HnXD
	zMBTRPJB/FsL9aSP03i5gt+z1/F6yCemrUn5u1x6H37XjsU+jL8GlgjIfsBnzNzKkaY158khp51
	t7DVVyQqW2rE3wxkDMRost7Th9RuFMWthoOcpocaCcb/1BeNgAPd7fmmlLAW0Js1TtuniAzbWvL
	5vc14H7UvnqDxrI+61d9tq6R+0nFPpDDp7b/ybO+xFYAtPCLApgT9Rs9G5brGPOxq3iR9uQmk8N
	dcT8ZY9SyZbc7r/RITZONuy0JYUacnnvQh1KLW/+KDrDNXduaVE3doxvOHa06/mxMXOZTOVgLg=
	=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr16589722a91.63.1798519811943;
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm19497886a91.7.2026.12.28.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: macmace: free IRQs and DMA rings in mace_close()
Date: Tue, 29 Dec 2026 12:50:03 +0800
Message-ID: <20261229045003.2619124-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
and dma_free_coherent() for both rings.

Removing a device that was never opened frees unrequested IRQs and NULL
DMA buffers. If mace_open() fails to allocate mp->rx_ring, its error path
frees mp->tx_ring and both IRQs without clearing mp->tx_ring, so
mac_mace_device_remove() later double-frees them. Re-opening after close
also fails request_irq() with -EBUSY.

Move the free_irq() and dma_free_coherent() calls back into mace_close()
and clear the ring pointers after freeing.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/ethernet/apple/macmace.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506e6..fa44c8ac8 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -417,7 +417,8 @@ static int mace_open(struct net_device *dev)
 
 out2:
 	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->tx_ring = NULL;
 out1:
 	free_irq(dev->irq, dev);
 	free_irq(mp->dma_intr, dev);
@@ -437,6 +438,16 @@ static int mace_close(struct net_device *dev)
 	mb->imr = 0xFF;		/* disable all irqs	 */
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->tx_ring = NULL;
+
 	return 0;
 }
 
@@ -742,18 +753,8 @@ MODULE_ALIAS("platform:macmace");
 static void mac_mace_device_remove(struct platform_device *pdev)
 {
 	struct net_device *dev = platform_get_drvdata(pdev);
-	struct mace_data *mp = netdev_priv(dev);
 
 	unregister_netdev(dev);
-
-	free_irq(dev->irq, dev);
-	free_irq(IRQ_MAC_MACE_DMA, dev);
-
-	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
-	                  mp->rx_ring, mp->rx_ring_phys);
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-
 	free_netdev(dev);
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

