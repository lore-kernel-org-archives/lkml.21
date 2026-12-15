Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325136;
	b=YXI5Wnn1Nrjd8AK8pNfLhqkMGBHBkJ/52FTuICFs2zqi0NSsAU845nn/3/tNwNoyhzPA
	 R/CgX+BK/7YNv0jEXZ1V3JJwsfvlcycdHItJf+JcuZQwTHZNTTbE6VLFe9NmbZ/1F059j
	 MSgXz7rOswf/E+vDLKdVdukXsph4qLDpBlbUfyYs6VEfwb3APlp9n1AdtXnvIVOyCdqe5
	 wGH7merzG5Oz9fS/Gy88AKAIUcFNy6cFofXbL6eUGFj7tx2wCv1bpGL+PgAR/GyA0H+TM
	 IbSc3yMqVoNIP/hE3ZIBjUwdTnhiNB5RqXhRM7Ct+Qlwzne89IVdDv7fxnfWeWaDdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
	b=dmJML9KVAOPtP2oPfLkr535RsisCMC9THbH1LfHjSomXuC/rVdc0W+MY+Ltfj7jbqExc
	 rRA/WY2KFsrpY4gM16fETCZov7FVx7OFEdLdGqNw76CrcEZma3D8OsAWG49n9PMMkUj75
	 wstu9P9X8dqujN+7CBQWUZmfhxF0ZSCmJXisWtgSH9ADRPjK0nA4buQstHIg5kbleZD+m
	 AOAONhn7vZdoYj6KQC3K6Bj85zZEg+zGSxziuDz1nGsOqs0twBiQR7Shy27XjTGqt3cIQ
	 h44YoB90URsWWxfA1l/ePnjZJw9ZRexhi6bO9Kwpf1fD23en81pO5HkC0G64kyXZSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JtMfGpn;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAB3606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JtMfGpn
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso89491866b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325134; x=1797929934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
        b=0JtMfGpnLYrPZOKLpKBi+xtMY5g2Mp0yG/r+bQssr+brebjUTPlrLKe4SRlnXyqsV3
         eQ+eQcd/k88Ef+/yH+zfspLZu+/AIOloi1+YMAGQ1M7AzRDabxNKuF4DXfO+GFhUQCLa
         RyG1y4P34xwKVPNB5EFjK90kdr7SwCyHlVBxwCMcunlDdx5zDMpmkJjfZFpTEYFYD0xB
         yyAWCbTzBf3cDmdBqYnlT2wlbbWvhpj6d9eSBMgZZ2MX1MxeFCwf22MjVuchOvf6Nsw/
         UTohXEIjNwwei4og/pPee2KOAT0i4og/De4O841KQpgzdeEsaKT71q6lm+1UzekABVRV
         drjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325134; x=1797929934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+4DPY+V6+91N/s8eooU16UGn1S1TEew+nAc//qaOWYQ=;
        b=fbzzpUtgmahR+InuEzacSYLRQn+ARW7TjmUCdfyOUZ9WmSfABlupduuVLctIwAOkLM
         4gd1GZNd+nfToRpT4wg+7Lec/Zb5eYoNwW2mMb39Nmmkbh7Ad5A225KZmtG38I69tzRX
         euvlIe69fnkJRqC7kZlm2vf2YLHcXHClNIFbH0znD1tWveMq/iCFlMsj7JWb+7PmMBqx
         aMwXOjrj27O/eXjOWw3PxX4uBjvOm/RuxgtUheNrP4aKy/od/+OrnqWWGaiZTHFXPsDj
         YY1U2adIG6dKbguzCzzFW4ILuDeSWGd5RtoQ3a1KwXJZgytDf+lR29jS7P0Ttjor9/G3
         hswg==
X-Forwarded-Encrypted: i=1; AL+hErFDBadE62kkiqv0UaI+F+GKEd0M3PqzVXYJacJSRttBA/t9iZjk/fTsqt4k5/5wWH5oXGMBtWmdy8Wjxeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiGk/bwpbHyBy9mPEqq6Zvfrobs/a5mLhQrlJBGAIUcxVwSt3p
	T6DIWvDLbt6bsVQ+oL26j39u3Ke6Fe2QkbsZ+8ZEAN3YGL3Xr/y1kzlg
X-Gm-Gg: AZFdTZcmC58bO9+CT8aoXjY8e8Eyo4umMI9caX/SLYLesO9ujl9+Uyd3rlgMXJfwUcs
	trScQ9Sbogp9e3UHELYBSa0U4hpxK2Ko+6j/l2MZfC7dpmE5y4Nt++Chzjbb81qS30qf6XgHdcx
	mlWW3sWdAhicL9B5wSUrCgha8e0j0qITI3iDKZe6VL28X2ifUQ4LI/aYRs4VqXYjDrzsC4KugUn
	CoqzU5MjIFlzEAzG0GogqJB7/TdIJlO0uum9qewoia87Rz6HdPFfFnAi916L4jX8nUE7GKgauEK
	sH8xJ4xoU1RpAiiNhSgXvXpFYv88mcSLY8ejcQ74GZFQDASjPn8hLBlZahcMt6BmansrDL8KPMl
	Gue4C1T67Mj1XzC4C1PyVkxJsET5i3BMAemqowGBXFSmIOqSBwAEFPftEjlOWUJjbQWHw7SI6ff
	JF3Y34SnbMXHgfKDfAd5cvv7WC8LviSJ04n/NExLqpvScbXyGSofxcjBh2riMXeAcTUu5ZbNAap
	/shHVi01Y3KvBNMJDh44+jpjML/PRgV9RwAPnhFLCUESO2JROor4Gc2DSmagAq5ve16OZDwDOH+
	5bN76vDrxhF/GfhvEg6GdW/8UIBOAynsKiPpD0GrgKLh7x52peJ+pDZpEfDEP1P4m8MclVQh+os
	raUDM91DbBNGRsRrvvi9wfWcFxKz9EkU9BKcbope1
X-Received: by 2002:a17:906:478f:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c55f397dd08mr560920066b.13.1797325133918;
        Tue, 15 Dec 2026 00:58:53 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:53 -0800 (PST)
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
Subject: [PATCH net-next 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
Date: Tue, 15 Dec 2026 11:59:08 +0300
Message-ID: <20261215085913.21936-2-GermanAizek@yandex.ru>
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

nx_fw_cmd_create_tx_ctx() always binds TX completion interrupts to
msi_index 0 (sds_rings[0]). Registering netxen_nic_poll() on every
RSS status ring caused secondary CPUs to contend on tx_clean_lock and
bounce tx_ring cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
and register it for sds_rings[1..] in netxen_napi_add().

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
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..bea714563a07 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct netxen_adapter *adapter,
 		work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);
 
 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,9 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
 		sds_ring = &recv_ctx->sds_rings[ring];
-		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+		/* TX completions are bound to msi_index 0 (sds_rings[0]). */
+		netif_napi_add(netdev, &sds_ring->napi,
+			       ring == 0 ? netxen_nic_poll : netxen_nic_rx_poll);
 	}
 
 	return 0;
@@ -2359,6 +2362,24 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
 	return work_done;
 }
 
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+	struct nx_host_sds_ring *sds_ring =
+		container_of(napi, struct nx_host_sds_ring, napi);
+	struct netxen_adapter *adapter = sds_ring->adapter;
+	int work_done;
+
+	work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+	if (work_done < budget) {
+		napi_complete_done(&sds_ring->napi, work_done);
+		if (test_bit(__NX_DEV_UP, &adapter->state))
+			netxen_nic_enable_int(sds_ring);
+	}
+
+	return work_done;
+}
+
 static int
 nx_incr_dev_ref_cnt(struct netxen_adapter *adapter)
 {
-- 
2.55.0

