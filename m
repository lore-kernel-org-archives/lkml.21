Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417051;
	b=DWSZZvG3DdkIJYBIBKB9LFE3jLIvC8/CDDCbpstXzGt65S9xfMOP3S0JUAzk6G6Ybwcv
	 fnqSHfXqnjmUfAUrwrTti59Ww+CUxvdlLiYg5LuSEKB3ao9Sckui7O9uwf/a0mGnvBfZM
	 gBXIW37gIANO++at32gzvDVyQF2k6D8UjsYeVhYzmOtS8dxabvtyCnf/w3IwdvipLXf7o
	 mWvGthoN2qqIZ0odu1Asoht+QJngAICl4U44vWt8iHOzd2iMu5bb7irWT4FovUqGw4dAf
	 Lj1Hvcd+A68+4x57pitx5Y8zUQ2kgxWazj1z4oAWV91w/QavmmYsrarYbw33tAJDCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
	b=ayBSKlMF3NBSuR/BaP+wWaDAXqFUxQCa7Z8h//o0ZGfKe3qqZ7o7e3/4fvkMUzH+YO3g
	 yduRrtK7AtUpfuoDnF4US5qHfa9hA0XNK1KeXh3FvbQaN98nr8jqljTXOXTKDBDw9yqKN
	 KTACDlfQ/2khPN/znjlLYMGWYn/F0Ojp+lMKv2X+NUu6auwnjuhNfnSZXwQojol1yB83q
	 gQGv8cfJgXKZakLDlcmwK4qofhTNv0BMJ/wHY9TphJZUj8yqShGjtsgGatCPIMkQDP3Mn
	 OqnTxVGRWnxYE5beBv8jphVbTQrae4DvkuM0RsDC7fzPXf9A5fJ5rw5sSfNO6SBG1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851B3606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851B3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pF6NHaF9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso912335f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417050; x=1797021850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=pF6NHaF9RmUIt+ZaCYOTHgs/gTCEcItidrspSyMtCfdruUpuVgP1igx6MYPPmjKm8+
         61Ut8/jeljLr41BCT5YMLjWOQppvCmz4KzFJizSsQ/HXJFbu0jgv61uJ9eRaX7OZw1Hd
         Omc8KvdajdL0PjK9Zw+Y1yYR0sgY7EH184mkSTgmwbTnaPN3Ie2DY+Vnx0/4u/v1VRqr
         zNsoeIX1hn3wrm3ciTQVoRB7Ew8tIthYD6o7drl3K1NrVfnIGwabBUllPHOqds5ZdFXJ
         DCfNmZPzuTWOnPPBIeGtvcifjLcCp3zn8qy5o+1EsR4EpW4liEdlHpAXEitTMv8zjnCR
         D6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417050; x=1797021850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhnXq8aeB0U0C6OnQQDMbtvyJ7nsiEuH2v7qbA9Mctc=;
        b=TKNu+vdlsbh93uwe5QOn7OTYNck3wX+/Jh6jyR9LZPsZXbhrhunZ53dVcv6TYwIMfP
         0alZU7hEU4oVDP44jsoq7dn72VmKaRVCV0dJ5aNqYujG891haXcW/UjMwtd+YwIHHjvo
         09vp1s6hbSwhZNsiszWYYD98pLDia9onQcCKC4JxbgBHvUmK0tsu1452LETZlOLtINgV
         jBfID0y4ccOpX03175u6rzBtfEn6KVKxVVlQJqKQjxpum7vRhrwaooSXnKyz3tm5ytLE
         hqa0Rs1Tx1U8J95RmD46WsnKrGAV4TK52gkEE8ePzb5QaHXwE17ZOA9qhi4NoxKp7m6v
         sgCw==
X-Forwarded-Encrypted: i=1; AL+hErELy90lFaH4Ef0RI79CKfkrjFU11U0yvYPxLXvcYe7zbSskZmkGNQkfokVXMPx+k8syLIRr7Eg48GiYn4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlCtqrKALgJBXCbyGSum/vP+ZHGbsZp5IQrcQr2MhGJKcUFH1f
	whRivmqdX73TewfVCUb7pS7is2btERiBsYIZ8xWCbTTkKxJxGoYgpqz8
X-Gm-Gg: AZFdTZfGMQA83dox+et+THLx8P/ksjxdrbCw9Lj2lYafKxdIoIhpHedDs1J5VR/Ijln
	miETs0nqFpyAiZ1F5dswhuMMVgCt5D1LhZ2LkhR1ME8GgHWayq/nP09S54MglHiyz04HqWOsfiw
	zMU8XTEw7y+fnnU11pdnDSEDitRMnbKyBb1miU8+ygVf8K/axdENKe48GNYWF+c4k1y1Pa9UK12
	kXfaIwEVH5yjYDI9C/j3I6rw+aF0LnGFO2w2Hq2W2Ds4n82DwLMtSAQGxJBH6e0q4ys5ZgJzFKr
	wxR9pakCJQHfClXcs5PcK2APSvRoo9HNpfBK5jFwPI45ztYCpUH37jkTwIsTLMQ43wvpP18lQCQ
	whQqiP/HcX2AwXVA1I9Bc+GiJVJ7eXm0Hr+0ce/6nC4r5DDIdb1hDBNxbIvbe9UoPP2inAw1iCI
	rgLXi1FK7hIEVu5XXYcYz0QveUh60VefPfAiLNZnQA99tVKubEPSemffvgky1c7QGAiyX/TsXob
	z8FpcJzISoyOur5ExE+FYrOjvXOrEQIIh/+KEviAWmCsIx23MlEkCsRiqs06zqlHzepGjWDCL77
	3OhchpKWETHIF2hrIAT5b6GOtfxfJhhH9x1zH9S/kFCY
X-Received: by 2002:a05:6000:4310:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4d1e909af5cmr6429232f8f.33.1796417049882;
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:09 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 1/6] e1000e: clean the Tx ring from NAPI in MSI-X mode
Date: Fri,  4 Dec 2026 21:43:55 +0100
Message-ID: <20261204204400.87468-2-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

In MSI-X mode, which is only used by 82574, Tx completions are processed
directly in the Tx hard interrupt handler, while in MSI and legacy
interrupt modes they are processed by the NAPI poll routine.

Freeing buffers coming from a page_pool, as it will happen with XDP_TX,
is not allowed from hard interrupt context.

Make the MSI-X Tx interrupt schedule NAPI as the Rx one does, always
clean the Tx ring from the poll routine, and re-enable both the Rx and
Tx interrupt causes when polling is complete.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 32 +++++++++++-----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..996bd6f5fa83 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1934,18 +1934,17 @@ static irqreturn_t e1000_intr_msix_tx(int __always_unused irq, void *data)
 {
 	struct net_device *netdev = data;
 	struct e1000_adapter *adapter = netdev_priv(netdev);
-	struct e1000_hw *hw = &adapter->hw;
-	struct e1000_ring *tx_ring = adapter->tx_ring;
-
-	adapter->total_tx_bytes = 0;
-	adapter->total_tx_packets = 0;
-
-	if (!e1000_clean_tx_irq(tx_ring))
-		/* Ring was not completely cleaned, so fire another interrupt */
-		ew32(ICS, tx_ring->ims_val);
 
-	if (!test_bit(__E1000_DOWN, &adapter->state))
-		ew32(IMS, adapter->tx_ring->ims_val);
+	/* Tx completions are processed in NAPI context, the Tx interrupt is
+	 * re-enabled when polling is done.
+	 */
+	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
+		adapter->total_rx_bytes = 0;
+		adapter->total_rx_packets = 0;
+		__napi_schedule_irqoff(&adapter->napi);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -1968,6 +1967,8 @@ static irqreturn_t e1000_intr_msix_rx(int __always_unused irq, void *data)
 	}
 
 	if (napi_schedule_prep(&adapter->napi)) {
+		adapter->total_tx_bytes = 0;
+		adapter->total_tx_packets = 0;
 		adapter->total_rx_bytes = 0;
 		adapter->total_rx_packets = 0;
 		__napi_schedule_irqoff(&adapter->napi);
@@ -2683,13 +2684,11 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 						     napi);
 	struct e1000_hw *hw = &adapter->hw;
 	struct net_device *poll_dev = adapter->netdev;
-	int tx_cleaned = 1, work_done = 0;
+	int tx_cleaned, work_done = 0;
 
 	adapter = netdev_priv(poll_dev);
 
-	if (!adapter->msix_entries ||
-	    (adapter->rx_ring->ims_val & adapter->tx_ring->ims_val))
-		tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
+	tx_cleaned = e1000_clean_tx_irq(adapter->tx_ring);
 
 	adapter->clean_rx(adapter->rx_ring, &work_done, budget);
 
@@ -2704,7 +2703,8 @@ static int e1000e_poll(struct napi_struct *napi, int budget)
 			e1000_set_itr(adapter);
 		if (!test_bit(__E1000_DOWN, &adapter->state)) {
 			if (adapter->msix_entries)
-				ew32(IMS, adapter->rx_ring->ims_val);
+				ew32(IMS, adapter->rx_ring->ims_val |
+					  adapter->tx_ring->ims_val);
 			else
 				e1000_irq_enable(adapter);
 		}
-- 
2.56.1

