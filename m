Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564528;
	b=oQQybe4An8vsG2EuBU75tIajlMgPisBbbC2GVdHy06Xtcwx4egv0zmRYu//LnnqrEXkb
	 4W9hI3RGObzGio1Gyg1s+pTWsdfLpiXLR1dVVUukXTEkm8zCqq9pBNrNYTvIFvF8uHj07
	 PJW7A240iMF5CctscjkKdJEas17uZfUlIxum+RdFOSa0CgxvMxNIO27DUCPQhmWf+gFQf
	 oGb+AZCLftKpGYG8LiRmNR3u9y9dUKyxYOrqfX8vQc2ihp4zR9L4fI2XmIkCN+wcPhpng
	 s+fz2au+NpZ9N7LXpMj1xNn5pJT+n3ngk9G+XaISEIVEZNuDzQ7hgdUVLn7GFHZ5dUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
	b=L20fJ8u8TwJJBIRaDHK2HcFYN7mkKemCbvgFf/+XjHBDYqW8T7sgU8RKUaFgMwQuQi6H
	 ROXHP4VHxLAbAL3o7RnbOVFUEWdFg88G97pKAjgR4Qu9AeJpc/jqa5IeTolCM6Z516RSQ
	 iRt4ChZ49Y0JONQNnnhuCqVR7u83VljhYxilyWUtZcHXoDh4NdLzP24cXNG8dTmv01mLd
	 9IPA+fQTJZSXDn+H8zAxykCnCwYfdJBVJleSleMq1Vjk+UHUdfeLvsKqdmUQ/PIT2PNqB
	 expELtWzF6p3VN3f3q5T2RBFHUXEPeR1FGDF0M5qiJ/LhzlhjfR98BZ/NYfoaKrd7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pChg7dFT;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE74606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pChg7dFT
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2207788a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564526; x=1798169326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
        b=pChg7dFTXvAinNR//Bx8bVc0miuF0kMAcv+OCSlw1/JEB++gI8zjFZrEeSt+rR/YV/
         rvWnc3dEo+fQ0I/6xAkLCMX7uIBQYE1GU6vAKYFDSLm41Prr2FGrc+O8MgGnkePCa794
         1tVORToV811nUHpvP+wXAy8nhEhDzE+C/NgPJ08yS2FeZx2H9zm+l8OmqyGyIwZsiEOo
         5lqkqTs+nHXFoexlQpGj6fOUVtUUkaYAnIZQjAwx8av1VFkrEUKjAmcrrDXcAlV+7CHL
         VywdjTo0kXlBsXIQe4usUL6vC9XgnPJPRuGWAvxNYZVZYSAnMWCovMQD3/tesRUkWh0L
         1vMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564526; x=1798169326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tTiHWDr2+uPp9Q6o5ZZqjY17I9bYnXm8bjOJj2XPjRw=;
        b=L3Xim6sGjjXfU44kDHVZOHAGsQS1kk/qXe5CNKYZOPFleMM2FhBPuC8CE2+jmkeOBm
         BT4F7pNeWroW6heFL/kM5zTF79BQA2+dC61bCp8+XlqA9qJ/yXUY2iLvJRPW9zkyf1az
         qZC50ofioHXpWqmqUqZ9Fb6kPXbQmtKb0yFn5ikPVhWFQwRHjA/oX5q9/V3nhmeo5V1H
         uuDd9GzF7m9YpMvHlISpDw3w+/qtSLCniktinqpri8VVg+/VHzslbcN/keRUugDeql5D
         CzTWn7zE1hym45JLz4/VPJjW19tccTRe/XVBZgrebSIxHPda3NnkSHa0evBtMfUWTVvX
         ZaWQ==
X-Forwarded-Encrypted: i=1; AL+hErFnp0dZ1Fit0lwrkMumVemKvrkqThXQf11i9ftYihayqgZP2peQ6p5SrfGQlotFp+1HQQVSw4gt8lh+0H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu8oNCYARxNdWfoZabREmPblQMU3s5frnUFwEEgq1azvNrCXSH
	oWjAA2Hg/3zL+L47RAmvi3HlCf4knuqmzX5sjpB6jBRNZCh06ApMsbdt
X-Gm-Gg: AZFdTZcYSosKa3qqxgzP/NWYNXlZK6WnF4UvbWKRZ2278NSRdlZbwysQtYRKyrO31oa
	+Dp4d30MMEVr5evwPfpy6QLXcll4QhNuKx4vOWzeHqL1XZHCdug6FLw2z5ZpfX2OHl4GOz9mCjk
	evShNVfwRSHLLCh0VaRg/6I49zO1efKCqgJIeQ2VPDRd8kd0tWljvSavlZutKmhPK31TD3Ku4qy
	H879Hk4ogat7oJr8LCngu6usIuJZsLzK6F/QgQ1C1mmpYbrDdt3RC7YwqJI/017B8WZmuRdfIx+
	eo7NENqEqehPM2o6OWp/joIiVchHumgUU+1x9OosUUUF0Koaptm9u4+h8eFUBPDCGXjBaeH9mZZ
	SxUpa6ooVFzRilLQhComg2iWY2f0J3Tq8z1cu9Y7uu1cxyKEFbG34Jok18JXGaKA6u/Mxmhwrgj
	aji9dQg1xOpa5yoAH37np9dcabr0qA5M3BtSTNnGo9qVcul+zYa9QqQLPBYfabu3iDc//Xo4JHS
	lslutcB7cMmxqQStEaX9CBMsSJdsuEUyO/tFkNHYEJhTbvVdQnW7l37NUO2PApnop5u/RFYA/Tk
	L6zHhGFZoSn5OUJvCi3TwVgx227XI/MjtcIYaBiN91vgzKKiavuEc2yNuQqK4Da+sgvYAgAqhZo
	wEVVh15QNCXX61CSD8tvF+85kvPU3v/tFYXaA8rBV00Ai9QyVmTgAc5FNZFK8vg==
X-Received: by 2002:a05:6402:2b94:b0:6bd:ad74:895a with SMTP id 4fb4d7f45d1cf-6ccafb60c6dmr325983a12.21.1797564525948;
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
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
Subject: [PATCH net-next v2 1/6] netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
Date: Fri, 18 Dec 2026 06:29:11 +0300
Message-ID: <20261218032916.44339-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

On P3+ adapters, nx_fw_cmd_create_tx_ctx() binds TX completion
interrupts to msi_index 0 (sds_rings[0]). Registering netxen_nic_poll()
on every RSS status ring caused secondary CPUs to bounce tx_ring and
tx_clean_lock cache lines on every RX interrupt.

Add netxen_nic_rx_poll() that processes only the receive status ring
(and checks napi_complete_done() before rearming the ring interrupt),
and register it for sds_rings[1..] on non-P2 adapters in
netxen_napi_add(). P2 adapters keep netxen_nic_poll() on all rings
because netxen_init_old_ctx() does not bind TX completions to ring 0.

Note: secondary rings no longer keep their NAPI instances scheduled
with interrupts masked when TX work is outstanding, so TX reclaim
latency depends on ring 0.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954, RX4 626 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..c098e9230252 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -55,6 +55,7 @@ static void netxen_schedule_work(struct netxen_adapter *adapter,
 		work_func_t func, int delay);
 static void netxen_cancel_fw_work(struct netxen_adapter *adapter);
 static int netxen_nic_poll(struct napi_struct *napi, int budget);
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget);
 
 static void netxen_create_sysfs_entries(struct netxen_adapter *adapter);
 static void netxen_remove_sysfs_entries(struct netxen_adapter *adapter);
@@ -172,7 +173,11 @@ netxen_napi_add(struct netxen_adapter *adapter, struct net_device *netdev)
 
 	for (ring = 0; ring < adapter->max_sds_rings; ring++) {
 		sds_ring = &recv_ctx->sds_rings[ring];
-		netif_napi_add(netdev, &sds_ring->napi, netxen_nic_poll);
+		/* TX completions are bound to msi_index 0 on P3+. */
+		netif_napi_add(netdev, &sds_ring->napi,
+			       (ring == 0 ||
+				NX_IS_REVISION_P2(adapter->ahw.revision_id)) ?
+			       netxen_nic_poll : netxen_nic_rx_poll);
 	}
 
 	return 0;
@@ -2350,11 +2355,27 @@ static int netxen_nic_poll(struct napi_struct *napi, int budget)
 	if (!tx_complete)
 		work_done = budget;
 
-	if (work_done < budget) {
-		napi_complete_done(&sds_ring->napi, work_done);
-		if (test_bit(__NX_DEV_UP, &adapter->state))
-			netxen_nic_enable_int(sds_ring);
-	}
+	if (work_done < budget &&
+	    napi_complete_done(&sds_ring->napi, work_done) &&
+	    test_bit(__NX_DEV_UP, &adapter->state))
+		netxen_nic_enable_int(sds_ring);
+
+	return work_done;
+}
+
+static int netxen_nic_rx_poll(struct napi_struct *napi, int budget)
+{
+	struct nx_host_sds_ring *sds_ring =
+		container_of(napi, struct nx_host_sds_ring, napi);
+	struct netxen_adapter *adapter = sds_ring->adapter;
+	int work_done;
+
+	work_done = netxen_process_rcv_ring(sds_ring, budget);
+
+	if (work_done < budget &&
+	    napi_complete_done(&sds_ring->napi, work_done) &&
+	    test_bit(__NX_DEV_UP, &adapter->state))
+		netxen_nic_enable_int(sds_ring);
 
 	return work_done;
 }
-- 
2.55.0

