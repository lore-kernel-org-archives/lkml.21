Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325137;
	b=SNr0yWxqBQdDrho70wjx0QaqtqxSn2DQ1sUIISOAW41EluhlQ8Homlwp4W8Yrqg0k9BR
	 TD6mEcEYqXsj7JO2wrWLPYT0qqUR6OcVCgMun9lOD1AELIG4lbGc7qiAV38jvpx+KncQG
	 BN7eZATZeH6WQYUOmH+vLhcM3dOEGng506H6IaVf5IpJqqzzqJ/ReIK/2WWvRST+jSfVp
	 dKS4uInFyg2Z6xqeBc+1ySW6vtzoDacPuednzkkMFkmwjuZRGgiXeV4vjdjrPGbtKj1OD
	 lDV0lVszPrIBXeC9EI40nKlB5BFUUXbR3JhpwX5WtVM37fP9dltA5Cc3LrxugS6B+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
	b=4RWHyzM/JK6dgg88P0ClFtW52rrFfGFByOHSsia1+itmOF8rJR0nQZ+XGjc3B+ctktDG
	 8IXbvd7UbSddoTa4wFAN0M0GsGgrKNRmSaIDc0Wo7JgBg+yqV0/cgEuLjgoUMMXaSRDmZ
	 1NEbXYLb9tdAJk95j9W+GdDjkbcAcKx1EyOZhEC1cq8YYEI8I4WiAjLcTZEqwkku2E+xX
	 nxD49DNFjSu+fl4adNwLOiLL7amW5UYcUsuttb6uYCU05omFVbiPiaoC+PGHu+I1IVOcf
	 NyXYXSYWQewumSuGjt1fE/omH+LkH04oZMgZGRxiFl+NCt8NgxFKSbZu8NfZjtMB5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cL18V8+0;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663D5606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cL18V8+0
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5272b99fabso75705666b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325136; x=1797929936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
        b=cL18V8+07ShKhmuGd4MsXVjXpEYi7TFhUuESCf9gkAk8o22e+UkZxktrbAwgA7wEPF
         YdBT6Xdq/nOKd7/fLXBc7ah2WOvXn72s2qQ7XBMzxOub7I+VnO0FrXoNmA1k5tCsfLJv
         EKaNt7vXS8JIrxITAHSTjdVAEoPu97a01e6ezvXKJoxa10MJnuRUDTsJt+qSbsGPpA3f
         oA2MPoekwbfbcwdZVQzr4/oI/PCPG8UtkHecdL7iSxhvZZty5QJxz/u4fkjxz8evZxyi
         FEdPDjBpkXT3z/B1aThw0kcLnt4P8d6ZfPVjXa5YBtVxDRuJi8Aml2s6z7f0/aVYANIL
         RoSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325136; x=1797929936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pCMnCQj4D3o891lVTUp/jCEZYXJJLyMa/mOG0ZiEEU0=;
        b=rMRKcQjAEAS/2p+JmKbdlGtXGUj7CL0LOGd61rrvv+3wa5dAjSjovcam/hN+XibnBV
         j/sJMULJ6CmUFak4WCIpcYBi0pyXaQEXdOMqykEdbhE2fDnD9QaqczBja2aKQ9tMeLtI
         dEyyfXxfDmYmoF3ImixMh8qIOoDbMRY6ognqJ1FHmaDKTFLBBPHYrPUuqmQJlXdQdN1M
         fq3nnNHpRc6RXPtiLJ41/2pT/HgsVbxqqoZOs0SJZC9D/YmihdY5VjvAGDtSS3NmxwI+
         +t0RS0bOTj9YejG+NNRHEbp2iJxqQtT7Q9IVMy6hXz/1+Jwe1JgtQgVUFkOkLLVxOJnA
         vqsQ==
X-Forwarded-Encrypted: i=1; AL+hErEjMTxO25julSicQPprwkHR5rjaop15T5lgqX3OAtHUoAYHMaiy6f6diaDzhKwRNOuhZRZ4ajaG6cSHPrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpZmV3sb6eSzigTZJA2J5C4trLqZaOgglxdgCxF6W5wgc5O9Xx
	y8U8XnSI7j945REfaULPiGOATlVySJpZyQ6/9G+ntGmdsdi9k4Du60BY
X-Gm-Gg: AZFdTZeuQznVdmtVJJ0sLzQY1KwsO2qDiO2vyUMkfgp8jk60LFDTMiCm3CPNLlmubrp
	cdtcpDr97gLbWsekV0Xcf53LVnnOtvnALc0bFwQaHPmkhYJOIGHMms9l7vCoCPJpZ57npGXrpcT
	TZcsJdiImgLwD/hFa98uwjbv0mRcgqGbnxQvdJw1OFYoO5xssCap0MFoXJAhTROBe94aD+wgwAH
	UeXpcH2jvf5Bel5rWQFG3UGK+aLVmH3B6UOZSl4yGCufFIx9lNPW+bW985tK+rQBNeNg+kUTsjp
	1dkm2wiYQQ2A64pATCe0I5nRqjKdCvivElW1ZWnOjlpppCuIxPKY7zjOeDKmE0m2uybo8H0+R2d
	FenIVp8cxWO0qhqc6WF9Y3153/7xN8WkVncNbtNME5dTM5MOtBjSi6SXjouWasd33nOlTNkMFKm
	Q3zJL6cpi8LmFas4cxY1SrVAXlOVHZkDO9UANi7hbeazCaOPTV4irYvErrtcRbZedKI3gfZXYyk
	QIJFsK3LIRfwZBma5Ot0fWD0DewoTHoOKa5eBhZOHTH+0YCUBjowjWRsGmxxuxT1eHaouK0zOsQ
	qtXxFcgNw7bNmhwCz+fsI5q/auHvI4RKH/dPh6GciqBGaG7nISzriyKs5CRzE3XF7jOZIHQqolx
	TPQtJPYb4i+Qf3tKA74KxQUW/hedJZPgFbU/Rxsan
X-Received: by 2002:a17:907:da9:b0:c52:1f8f:33c6 with SMTP id a640c23a62f3a-c564b214829mr116740866b.23.1797325135612;
        Tue, 15 Dec 2026 00:58:55 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:55 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next 2/6] netxen_nic: allocate ring structures and buffer arrays on device NUMA node
Date: Tue, 15 Dec 2026 11:59:09 +0300
Message-ID: <20261215085913.21936-3-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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

Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
arrays avoid remote NUMA memory traffic on multi-socket systems.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 11 +++++++----
 drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c | 12 +++++++-----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..006793d8d72b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -184,8 +184,9 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	struct netxen_cmd_buffer *cmd_buf_arr;
 	struct net_device *netdev = adapter->netdev;
+	int node = dev_to_node(&adapter->pdev->dev);
 
-	tx_ring = kzalloc_obj(struct nx_host_tx_ring);
+	tx_ring = kzalloc_node(sizeof(*tx_ring), GFP_KERNEL, node);
 	if (tx_ring == NULL)
 		return -ENOMEM;
 
@@ -194,7 +195,7 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 	tx_ring->num_desc = adapter->num_txd;
 	tx_ring->txq = netdev_get_tx_queue(netdev, 0);
 
-	cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
+	cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
 	if (cmd_buf_arr == NULL)
 		goto err_out;
 
@@ -202,7 +203,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 
 	recv_ctx = &adapter->recv_ctx;
 
-	rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
+	rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
+				GFP_KERNEL, node);
 	if (rds_ring == NULL)
 		goto err_out;
 
@@ -253,7 +255,8 @@ int netxen_alloc_sw_resources(struct netxen_adapter *adapter)
 			break;
 
 		}
-		rds_ring->rx_buf_arr = vzalloc(RCV_BUFF_RINGSIZE(rds_ring));
+		rds_ring->rx_buf_arr = vzalloc_node(RCV_BUFF_RINGSIZE(rds_ring),
+						    node);
 		if (rds_ring->rx_buf_arr == NULL)
 			/* free whatever was already allocated */
 			goto err_out;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index bea714563a07..62a265f577bb 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -145,11 +145,12 @@ static inline void netxen_nic_enable_int(struct nx_host_sds_ring *sds_ring)
 }
 
 static int
-netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count)
+netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count,
+		       int node)
 {
-	int size = sizeof(struct nx_host_sds_ring) * count;
-
-	recv_ctx->sds_rings = kzalloc(size, GFP_KERNEL);
+	recv_ctx->sds_rings = kcalloc_node(count,
+					   sizeof(struct nx_host_sds_ring),
+					   GFP_KERNEL, node);
 
 	return recv_ctx->sds_rings == NULL;
 }
@@ -168,7 +169,8 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 	struct nx_host_sds_ring *sds_ring;
 	struct netxen_recv_context *recv_ctx = &adapter->recv_ctx;
 
-	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings))
+	if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings,
+				   dev_to_node(&adapter->pdev->dev)))
 		return -ENOMEM;
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
-- 
2.55.0

