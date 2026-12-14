Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254837;
	b=XShHlkPuOO4zrKYZ8qWwsJzf3yyZZnrbUMvQDmzkWgSOTJ9bPp1j2a7GWRmaamj6JJks
	 PL35iry9l0J6IQL8VBpMu/CJZtiNDZfBJiTvx40Wb97E33dR6ODknfDMXE+50dFO1IhH0
	 qQNWB9Wn+95ysfrBNyvxHT5agLdiXkmB/DBqfasjpIOXTYAY6LzrC5UyekRdIIR3+kOyl
	 diHP8wqH+IGfZ0XF5M77U3YP0p3VprM5YwsOzywB9r0INOv+dAN0/qBAlvqUlz1BdNLms
	 n5g2sQ5tFe25ldn6kQyQCUZpQad2Hms26vr2XOUOBdZ3w2t9/v0qm47jfvkaG711e4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254837;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QqCLwlFYpuNb1lIg0U88LLkIEKesjHOhMKWKyfJLLXc=;
	b=Z1fRbO+yfFpbUbe7q3NWpB+IL0OsQ2qkM3m8LzkLv8CFtxuJ92iZ7QOolYdUpeSoYnFV
	 vYQqjCMTkl2brYKP2yK6zohq/S44fHkHtHkE4d34NgcvyPUByHR/9sV01hJKdYly4L3+B
	 MQ893Qa9KnEAYhwfF7UEtNj7HFeg/7e950UqOmUS4U26GjrGxbXcGEyjjCGomtXhHU73U
	 P7Ita27JtCHqnPIvdokTUSaaMAt1wu1QIpLVcgyxL17clNgp/so1KWd3Fzz5GCOAp4X+N
	 KWB6WR3SZKdMS84wMV2gMNs6qMpaRJ2akHNC1S0IQqtqV+3Vpl+O56xc3ub6IsYVHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JXtD1IsS;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B36606A31D;
	Mon, 14 Dec 2026 13:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JXtD1IsS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qq
	CLwlFYpuNb1lIg0U88LLkIEKesjHOhMKWKyfJLLXc=; b=JXtD1IsSfIMCrtDz2l
	oZYWQ/r1edHBoihKkJejPPQ/tw7p9BYs49u43WqAMPoHcEP4C0JXHTEbXPXaxipr
	OxEGEt6pEsSZMS5AyDufp2/r8/EQ8GJoQsE5Wk+ns6TH9O5f3Uh3s3d7a23V9bgU
	DUQyRyRA6lWx8bVH2RHO72wEE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wC3lhJ97h9riGGlOg--.8191S2;
	Mon, 14 Dec 2026 21:26:22 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] e1000e: clear buffer_info on ring setup failure and guard ring free
Date: Mon, 14 Dec 2026 21:26:21 +0800
Message-ID: <20261214132621.227871-1-zihengw03@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3lhJ97h9riGGlOg--.8191S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr1xWw4Dur43GF1rKF43Awb_yoW5ury7pr
	WFgrWUJw10vrnrGrsrGFWrAFn5Aa15A3s5WFy2ywna9rWfAFy0qFyDAryj9ryUurn7W348
	tr15Zw1xCFyDWwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGhFxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h59zWsf7n6GOgAA3Y

In e1000e_setup_tx_resources() and e1000e_setup_rx_resources(), the
err path vfree()s ring->buffer_info without clearing the pointer to NULL.
The ethtool offline self-test calls e1000e_open() without checking its
return value and later calls e1000e_close(), which invokes
e1000e_free_tx_resources() and e1000e_free_rx_resources(), causing
use-after-free accesses and a double vfree() on buffer_info (or NULL
dereference if guarded without checking buffer_info/desc).

Set buffer_info to NULL after vfree() in both setup error paths, and
guard buffer_info and desc cleanup in e1000e_free_tx_resources() and
e1000e_free_rx_resources().

Compile-tested only on x86_64.

Fixes: bc7f75fa9788 ("[E1000E]: New pci-express e1000 driver (currently for ICH9 devices only)")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 39 ++++++++++++++++++------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..36714aea8f6b 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -2370,6 +2370,7 @@ int e1000e_setup_tx_resources(struct e1000_ring *tx_ring)
 	return 0;
 err:
 	vfree(tx_ring->buffer_info);
+	tx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the transmit descriptor ring\n");
 	return err;
 }
@@ -2422,6 +2423,7 @@ err_pages:
 	}
 err:
 	vfree(rx_ring->buffer_info);
+	rx_ring->buffer_info = NULL;
 	e_err("Unable to allocate memory for the receive descriptor ring\n");
 	return err;
 }
@@ -2463,14 +2465,17 @@ void e1000e_free_tx_resources(struct e1000_ring *tx_ring)
 	struct e1000_adapter *adapter = tx_ring->adapter;
 	struct pci_dev *pdev = adapter->pdev;
 
-	e1000_clean_tx_ring(tx_ring);
-
-	vfree(tx_ring->buffer_info);
-	tx_ring->buffer_info = NULL;
+	if (tx_ring->buffer_info) {
+		e1000_clean_tx_ring(tx_ring);
+		vfree(tx_ring->buffer_info);
+		tx_ring->buffer_info = NULL;
+	}
 
-	dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
-			  tx_ring->dma);
-	tx_ring->desc = NULL;
+	if (tx_ring->desc) {
+		dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
+				  tx_ring->dma);
+		tx_ring->desc = NULL;
+	}
 }
 
 /**
@@ -2485,17 +2490,21 @@ void e1000e_free_rx_resources(struct e1000_ring *rx_ring)
 	struct pci_dev *pdev = adapter->pdev;
 	int i;
 
-	e1000_clean_rx_ring(rx_ring);
+	if (rx_ring->buffer_info) {
+		e1000_clean_rx_ring(rx_ring);
 
-	for (i = 0; i < rx_ring->count; i++)
-		kfree(rx_ring->buffer_info[i].ps_pages);
+		for (i = 0; i < rx_ring->count; i++)
+			kfree(rx_ring->buffer_info[i].ps_pages);
 
-	vfree(rx_ring->buffer_info);
-	rx_ring->buffer_info = NULL;
+		vfree(rx_ring->buffer_info);
+		rx_ring->buffer_info = NULL;
+	}
 
-	dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
-			  rx_ring->dma);
-	rx_ring->desc = NULL;
+	if (rx_ring->desc) {
+		dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
+				  rx_ring->dma);
+		rx_ring->desc = NULL;
+	}
 }
 
 /**
-- 
2.43.0

base-commit: 45bacdddb52a72fa32f4e46eb00b5f4219c46d97

