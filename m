Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564530;
	b=PrMPoiSKHTFu7agtvhOAVZNU0ETU21m1DATN8igsKhn2a8AL9zhDbUkbdiYRS6OwmC0e
	 sJ/oYBHwDnBPei+XqWpaBrt7pIeYobOltZm9oMJB/ifogLlI+m0+kGnCVJEZP2HhlgbL1
	 RMLlB8+QXTmsBAhMKInGszqYjqah2lIh1ol5x4r8XZ+p1Gnod8XFzRipF4maGl1LLe0t6
	 v9eKdKlKNwRY0Pz3BkigxEGc7hXqw2S/48RJiQgaQDBb8r6lfaG8reKS6ntRDu+1P0xtJ
	 G0DHUcwEqY8vv99PhvdW+T87sHoQQbJkO/mXpVQnIivzVcVWBaMCqNK03i58MDK8zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
	b=E4rM7CFXwURP8iJC0ZquA8j33R6XOiHSR0OAFLcOQwKsY3hxhLUWer7dvPiwoHNMAsm0
	 iGc4Gw4mu7T4t3q7FTS9ttPwRc5+AcA7Wjy6kZmWVihgo5OvW2GYFNSrsjE1nQ6XHecFn
	 nCW4dcv+YVu7PmFrpSohiM0141CvR/1u484L2XCPCA2UikKizYNJWYn7IbvX7l2quDIjG
	 WNaV2AYJz1Suh4FSCXRuvwXIve7gslb0IUKjDA8g9gk6g8dAVH/4ofv1c1v69XYuT86wa
	 oeaLn51F0Bu0K6Yc/MWQl7KAYdq7bKbzoqIW5v1IpcYJCP5fPJ1aM5nIUlplvhidR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z8ZA/m3b";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6596B606A689
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6596B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8ZA/m3b
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5198302d38so249757666b.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564529; x=1798169329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
        b=z8ZA/m3b6sbnw3dvfvPY5iwdXOz26PYNJJNbdoLHqvAON6Oeh4jfRVmhLaPcV+N2tu
         GG6EKtY6GEOqAQn7p0BTlCZXtfX6f6oKuwv91HyJTEJQGyjWumcDRjjdp2qDQzIwYhLD
         4S8fWAQIaj9KIR5+mYNCxxY5ccYi6kdr/R3wfgCrdzBeFuG2hFFqZOawezD4NkXKqmOS
         9DSxh69W7rk80EpI6GnANumMef5uAmkfWNomJywbpgJijxdFNoXG4TsVBYBEJ6h9WCWj
         wTHlJdp+7RjNKvzeDQCcxa7tbtnRNzxtEW8Wb+0JlQXLjAOBxRnCpd0UyGc/l3aFbhZf
         0j0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564529; x=1798169329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LIkK05Zc+GvajRB+uERUgko3web6VdhCFW+si5QLmU=;
        b=hZdCRzdF1ykjEfDv1SjP5VWoxsSzFENnCyeO6ST5meaih5u8yogfU8oYcD5QbLSUh+
         59sUKK0VIgqq/GoQTxZlr+B94VHPZQDizjUxEgkz4yte1ZVkH7II0MiArpbFkxrp27uM
         +yy8DH2IOOLXnvWG6l/Lb8LsfX+3Ps6sSdv2xuY3Q0apButH6FtIbhuudQ0dUbjdmI06
         yHKV5eC3qYHraS/8gJJDBZJTSV+kdhEaD++9wk5MvuTygJiM4nk5dCpUYIBaNs+8ZfUj
         /Cw8T7WFUf/ohxc61D+EFa0SuFq3La1WPs4pLtEhuPSkUDIC+Qqvjh+WVn8O8ZcfTBrA
         YIcQ==
X-Forwarded-Encrypted: i=1; AL+hErHozxFXDwfLvRms2DcUX/r2SNT6+UpGZyx7EotbkhNSzvoh8EZ7epG/81lKgJl7XSoLihwEBIymto/4wPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZj6ol00WM8D8Btzwy2ci1uB1usr5gnGDIEoKaviYhYW4B6zxU
	EcJcnTWaD1phhxhGKV8mnHTaDtxYOHuv2DnP6Ae5mQz/tlM6iaF2rpk0
X-Gm-Gg: AZFdTZchtV0694LDbiJXmNigWkgct5+s97jGuK9fObtdR6h14tdIUk6EKYEUSx1E3I8
	xDKziuMHffAE/qnsAmDumodYPqUrEBZNCBIqtNhQce8kr063XN5UKFJHH7cd/N3IC/sFj3VZi+s
	YsXWeEBEai0+Mt8n+sm/sxJ5Nyr9pRsSsV8MYoCtHjmqYpDCl82mgzZ4nutiPe6cjkL5n7VdxtO
	bwLTWqE19zfubyuk/LBfeNdUxah/3h+NRAJ0IKoToLm/p/xe3EK07ABaqF8zKAs3geZv0blfLwL
	cYusTDRF2Z10ZwjZymBAxvNvzKivO1krOAjdmI+/p7cG87dDeHRK8TFOedvGQtUjaKBJVTSynhu
	uLZrh2hDopYMfpQKnko89jWAQRI8SJKcx+i0igY+vguMC1NVbT0rNVZ4sQQFl6aV0ZPL7ot2sXE
	RhoLzQ5z/+hCD5irhFOq6F9VvyIEZisFO1mve4xHlWWVbAGcX35LsVflUVRQf6fVGFnd7TWEdjL
	BuP17wKvJ9twNfeiM9n2iJ60I4oZBzuhzCKL+nSsKaErKgbx+lnrNgLoEZZqCiXSVr/+Rd3tzqu
	2+iBg/N9+YawQ/uHeWJ1UWh1RK8tdDbOKoE1TgZsOm/1NCGyH8n2a+V7S2ErVvvc07oGi6Ga/q/
	yJAiAcijzVwv7wksbfMvlz94xkITnSZEzDa1UvZNygKm/ofaglyJF/1vYTQHg+Q==
X-Received: by 2002:a05:6402:f22:b0:6c8:7d56:a0dd with SMTP id 4fb4d7f45d1cf-6cb35295375mr1568959a12.19.1797564528659;
        Thu, 17 Dec 2026 19:28:48 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:48 -0800 (PST)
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
Subject: [PATCH net-next v2 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
Date: Fri, 18 Dec 2026 06:29:14 +0300
Message-ID: <20261218032916.44339-5-GermanAizek@yandex.ru>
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

Eliminate redundant spinlock acquire/release cycles on RX and TX rings:
- Factor out netxen_post_rx_buffers_locked() and call it directly under
  rds_ring->lock when splicing sds_ring->free_list[ring] in
  netxen_process_rcv_ring(), avoiding an unlock followed immediately by
  a spin_trylock().
- Skip locking idle RDS rings (such as the jumbo ring under normal MTU)
  via a lockless list_empty(&rds_ring->free_list) hint inside
  netxen_post_rx_buffers_nodb().
- Return early from netxen_process_cmd_ring() before taking
  tx_clean_lock when sw_consumer == le32_to_cpu(*tx_ring->hw_consumer).

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1:
  10s 4-stream: Stock RX4 649 Mbps -> After 674 Mbps (TX4 905 -> 922)
  6s 1-stream:  TX1 642, RX1 393, RX4 635 Mbps (single-stream swing on
  the 2-core MT7621 peer is within run-to-run noise).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index a1e4472161d5..b94871cd3ae5 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,12 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
+static void
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring);
+			    struct nx_host_rds_ring *rds_ring);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);
 
 static void crb_addr_transform_setup(void)
@@ -1719,10 +1722,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 			spin_lock(&rds_ring->lock);
 			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
 						&rds_ring->free_list);
+			netxen_post_rx_buffers_locked(adapter, rds_ring);
 			spin_unlock(&rds_ring->lock);
+		} else {
+			netxen_post_rx_buffers_nodb(adapter, rds_ring);
 		}
-
-		netxen_post_rx_buffers_nodb(adapter, rds_ring);
 	}
 
 	if (count) {
@@ -1745,6 +1749,9 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	int done = 0;
 	struct nx_host_tx_ring *tx_ring = adapter->tx_ring;
 
+	if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
+		return 1;
+
 	if (!spin_trylock_bh(&adapter->tx_clean_lock))
 		return 1;
 
@@ -1864,17 +1871,14 @@ netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
 }
 
 static void
-netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
-		struct nx_host_rds_ring *rds_ring)
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring)
 {
 	struct rcv_desc *pdesc;
 	struct netxen_rx_buffer *buffer;
 	int producer, count = 0;
 	struct list_head *head;
 
-	if (!spin_trylock(&rds_ring->lock))
-		return;
-
 	producer = rds_ring->producer;
 
 	head = &rds_ring->free_list;
@@ -1904,6 +1908,19 @@ netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
 		NXWRIO(adapter, rds_ring->crb_rcv_producer,
 				(producer - 1) & (rds_ring->num_desc - 1));
 	}
+}
+
+static void
+netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
+			    struct nx_host_rds_ring *rds_ring)
+{
+	if (list_empty(&rds_ring->free_list))
+		return;
+
+	if (!spin_trylock(&rds_ring->lock))
+		return;
+
+	netxen_post_rx_buffers_locked(adapter, rds_ring);
 	spin_unlock(&rds_ring->lock);
 }
 
-- 
2.55.0

