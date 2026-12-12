Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065773;
	b=kuZ74c+ZeDgHJHs2ONZkn7B4M4bO0d6pMFaVptFpuJ2B1hpWi9zoMwXZ7QXYqQt9uIP0
	 qtBBXdkzysDPZ1gzTvEFMfofKkGddEDzGcPWCdgoCHDrYu/bAR12LWRumyg8B+Xk7/S/A
	 ZIgsdLy+pTQNO0KQFkVZ0CGf6fzeEZmSK9R29t8EDwmWMzYFG38ARbrOu48mwcvXrxawK
	 GdfCoU+EProne14oVCzFVtuNfhGtbDD6xby+xALn8zu7XPCXhpmtuu1EjQBpIllt4dYSK
	 sct2dAbD7TSgKOcV2IfQXpoFhXssaAzcagvqXMA8GTyb7TOB4DvJTyEFU9iYw0Krp/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065773;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=In/wadFs+2XiFGB2kkUypE1KLIrbkD3Sa/p0XG4bDec=;
	b=EomSEmBYhYvluY5pOjJLbtPYq1Zd7fWHBJ5xuOlwf09W/FWRlReiPiUv+mlRvNcY+BnR
	 gQe/pnjpxA8F8yEyGZyJE3RdnPuW6GPJqA3HFose8X4OWJhhWnenjtjq3nALxrY0kVO2s
	 qU7F1uPEThuy7n+TEGMiW1KJ1hgyuGOW1Saf7uKg0y16wzie3EjDCwPcoUoyHdtBOT38c
	 7vaQivLkvsr9zLsA2iO3ad6hY16JnFDZ8OVzb3q1m01eG/2lHN9/NnWAafrWG6Z6hZhKQ
	 sr3Co5OXjyhrGFk4+aMLZh6DVS0KFcGAaFS75XARHpIn7yFAayYHiWeQlA4ZctpS4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YqApjic8;
	arc=none smtp.remote-ip=209.85.210.99
Received: from mail-ot1-f99.google.com (mail-ot1-f99.google.com [209.85.210.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FCE606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YqApjic8
Received: by mail-ot1-f99.google.com with SMTP id 46e09a7af769-864496f9cffso1021182a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065771; x=1797670571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=In/wadFs+2XiFGB2kkUypE1KLIrbkD3Sa/p0XG4bDec=;
        b=QoGEX4LwOxwnYfeH70oYL1plS2tgJqSPm3wQnYcmkdaINAYhnXa9VaCubiSpaZCZ+U
         sBhe8JYR3SWJwK4jOblvmxCETKjR/JmoWHtd9N0nH+4jgKVVNoY02SaGdNX0a/qjIjlt
         frPpu7wjckMD5WISWSzeL+1ajgByt+5tSVPQ6c5hAu+5iEi5ljkhtaaFdw+xKYsecIif
         zxLySjXRUYuKIoO6bLWmycoTw9Bquv5ld8Z8ufUiVhRS0Wzj/G5ytYrpgKYBZLVuxAiH
         HzG3HRiu8zO+cDYg3Nhd9H1bdU/HI296sv+/LShh352Cm/Sir9uiUVY8gwyAPaCUwkKj
         phPg==
X-Forwarded-Encrypted: i=1; AL+hErElGG1ToKaMaHJI9bxTXKrp3uEZk1JNqTG9voopbZoepy/LLkHUnQERV3Tf4qSfX8nYSqsrhf1majJzCGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v24BUPVUSFnx7Jo9vUQ2VYzrZG0eWBXpoUjjVcMw9CXOGeVls
	vmeCBOiXyY2le4v861264fEuGR61qe1sUAlkVeTT1pYI8NRCx9Zt25qq6ryIPUBj7Gb6gEIs7gI
	Grr+Gl3DiNZXxEdgbjUyHBCbkpiRw1/hNE6MmRxDCisqRliufk9oR4LMVRZ9Kk7hQ2vF5YRjkNf
	+NZe5sXQ9J7xPL29lWXoJVw/sxLHwKP6iuZUYl4vgD2Lqx2z15+a/0kRwGQrs1KtJJZ3Rt8mBMn
	KoB2nSjxAQuLOV9Xg==
X-Gm-Gg: AZFdTZedagDZAcmE3G8i8/ItIM+0jm0v3qc37qDX96v6RyxR2m/e8P2UFG0EvTKbHj9
	03mdU4bunbHyQfJnj5JRKjOb9qNL8qooY3Xn/Df2+9c2/eZ2HAwMZZfZzRkjW/EUp7dwUVRYGGe
	S+X0qg8p59EB+YVW/k6Y9sLI+5boHP7FMkGRhozigeOJvRCqvGb8te4IHgZIkuHSc+86oix1BR7
	d5AHDA8NsIKUEEwYx/0zYiZqDbcS8IPC6oFeMw+vhDj/njBCkZpxiPbmfDoK5UOWJB6tgeWX8Go
	bsvmPDEbHI5JBVAEs1Q4B6mwMq7g5WfcnTTMk0i41qrLzF22nHFprRXNhhc2onvzPMqm8v4AZcz
	LwmqnJCq4h9dRWd3+j55HtotcV41xm/PUnOL8bSdrFJQrHn4eIam6Gek3hHKda9KJIuGVglM9ky
	43iOR2zL+fX/mW8lo2pnVsrFhwGySLhqI=
X-Received: by 2002:a05:6830:7199:b0:843:a64b:6e3b with SMTP id 46e09a7af769-8646c165df3mr1559240a34.32.1797065771276;
        Sat, 12 Dec 2026 00:56:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8646fd07d77sm14707a34.3.2026.12.12.00.56.10
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 00:56:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so1165432eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797065770; x=1797670570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=In/wadFs+2XiFGB2kkUypE1KLIrbkD3Sa/p0XG4bDec=;
        b=YqApjic8VsN656Z2WNDBM+vdITHR25vYpPwT7jzLwkW3sWkIIlz1W4798K8r8tnGkp
         sgvRjnD5ONW7bJnW0Lnemnc17xQCUCKRUVVCu1Fn2q++5+h5AJ9MaNtfXoVNLdERdjcb
         +VFDjPnSoUFa6Hwu0re8v50wwzstlUdPOUns0=
X-Forwarded-Encrypted: i=1; AL+hErHPuqwLE+kwVWDpSbhfRAI9JZgezqZAVFUrlmFXdyaES8Uepww7tai1C+imqGwshb1M074vsAUe/wonuac=@vger.kernel.org
X-Received: by 2002:a05:7300:fe45:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389f48c53aamr1282335eec.13.1797065768695;
        Sat, 12 Dec 2026 00:56:08 -0800 (PST)
X-Received: by 2002:a05:7300:fe45:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389f48c53aamr1282301eec.13.1797065767444;
        Sat, 12 Dec 2026 00:56:07 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm5557193eec.26.2026.12.12.00.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:56:07 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next 3/5] bnge: keep NQs across open and close
Date: Sat, 12 Dec 2026 14:25:35 +0530
Message-ID: <20261212085541.500764-4-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261212085541.500764-1-vikas.gupta@broadcom.com>
References: <20261212085541.500764-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Open and stop currently create the NQ structures on every cycle, and NQ0
is created apart from the data NQs. Keep them for the lifetime of the
resources instead.

Create the NQ structures at probe and free them at remove, so a handler
never meets a freed context. Keep one for every vector L2 may ever use,
NQ0 included, so that a later change of the channel count never creates
an NQ. Only the first bd->nq_nr_rings are in use; the others have no
IRQ, no memory and no ring map. Each NQ starts with no firmware ring, so
a walk over the NQs while the interface is down never sees ring id 0.
NQ0 allocates its descriptor memory at probe as before. The descriptor
memory of the data NQs is allocated at open and freed at close, so a
port that stays down holds only the structures. Every open starts each
data NQ from an empty ring: the firmware ring is created again at entry
0, and a consumer index left from the last run would hide the
completions NAPI waits for, including those of the ring frees at close.
The stats paths check the open state, not the NQ array.

Now that the NQs outlive the rings, build the memory of a layout apart
from them. struct bnge_dev_mem holds the ring arrays, the links between
the RX and TX rings, their completion rings and the NQs, and every
descriptor ring, page pool and RX buffer of the layout.
bnge_dev_mem_build() fills it in full and frees what it built if an
allocation fails. It reads the NQ structures, NQ0's firmware ring id and
the ring sizes. Outside struct bnge_dev_mem it writes only state that is
the same for every layout: the filter tables, which are allocated once,
and bn->max_tpa, which depends only on the firmware.
bnge_dev_mem_publish() then moves it into struct bnge_net and the NQs,
and close takes it out again with bnge_dev_mem_unpublish() and frees it.
This way a later change of the channel count can build the new layout
while the old one still carries traffic, and an allocation failure
changes nothing. NQ0 keeps its own descriptor ring; at publish it only
takes the completion rings and stats of channel 0, while its IRQ is off
and its worker is cancelled.

Normal open and close use the same build, publish and unpublish
steps, although they gain nothing from them in this patch. The point is
to have one way to attach and detach the memory of a layout, so that the
later change of the channel count can reuse it, both to bring up the new
layout and to restore the old one, instead of adding a second path.

Because the memory is built before it is published, page pool direct
recycling starts only after publish, and the RX and TX queues are tied
to their NAPI in bnge_init_napi(), after the NAPI instances are added.

Register the NQ0 handler when NQ0 is created at probe, and free it at
remove. Register the data NQ handlers at open and free them at close, so
the vectors that RoCE may claim are never held while the interface is
down. Every handler takes its NQ as dev_id, so it needs no lookup and no
check for a missing context: an NQ structure outlives its handler, and
free_irq() waits for a handler that is still running.

Give every NQ a fixed size of 4096 entries, whatever the RX, TX and
completion ring sizes. The firmware ring length, the consumer mask, the
valid-bit check and the doorbell mask all use it, so a later ring size
change never has to resize an NQ, and kept descriptor memory always
matches the ring. The completion rings are sized as before.

Data IRQs are named <ifname>-<id> when they are requested at open. NQ0
is requested at probe, before the netdev has a name, so it is named
bnge-<pci>-nq0. The aRFS affinity notifier and the CPU rmap follow the
same lifetimes: the notifier of a data NQ is installed with its IRQ at
open and removed at close, the one of NQ0 from probe to remove, and the
rmap is allocated at open and freed at close.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |    2 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 1172 +++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   51 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |   47 +
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |    8 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |   12 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |    6 +-
 10 files changed, 745 insertions(+), 604 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index 7729ab3fd50f..53a202e383d8 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -351,7 +351,7 @@ static void bnge_get_ethtool_stats(struct net_device *dev,
 	u32 tpa_stats;
 	u32 i, j = 0;
 
-	if (!bn->bnq_array) {
+	if (!test_bit(BNGE_STATE_OPEN, &bd->state)) {
 		j += bnge_get_num_ring_stats(bd);
 		goto skip_ring_stats;
 	}
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
index 9ee644567a75..fa68f64b60ca 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
@@ -1514,7 +1514,7 @@ int hwrm_ring_alloc_send_msg(struct bnge_net *bn,
 		break;
 	case HWRM_RING_ALLOC_NQ:
 		req->ring_type = RING_ALLOC_REQ_RING_TYPE_NQ;
-		req->length = cpu_to_le32(bn->cp_ring_mask + 1);
+		req->length = cpu_to_le32(rmem->nr_pages * CP_DESC_CNT);
 		req->int_mode = RING_ALLOC_REQ_INT_MODE_MSIX;
 		break;
 	default:
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 264f29a0ce05..9845b294a53b 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -84,23 +84,12 @@ static int bnge_alloc_stats_mem(struct bnge_net *bn,
 	return -ENOMEM;
 }
 
-static void bnge_free_ring_stats(struct bnge_net *bn)
+static void bnge_free_ring_stats(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnq_array)
-		return;
-
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr;
-		struct bnge_nq_info *bnq;
-
-		bnq = bn->bnq_array[i];
-		nqr = &bnq->nq_ring;
-
-		bnge_free_stats_mem(bn, &nqr->stats);
-	}
+	for (i = 0; i < dm->lay.nq_nr_rings; i++)
+		bnge_free_stats_mem(bn, &dm->nqr[i]->stats);
 }
 
 static void bnge_fill_masks(u64 *mask_arr, u64 mask, int count)
@@ -204,34 +193,23 @@ static void bnge_free_port_stats(struct bnge_net *bn)
 	bnge_free_port_ext_stats(bn);
 }
 
-static int bnge_alloc_ring_stats(struct bnge_net *bn)
+/* On failure the caller frees what was allocated, with bnge_dev_mem_free(). */
+static int bnge_alloc_ring_stats(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
-	u32 size, i;
-	int rc;
-
-	size = bd->hw_ring_stats_size;
-
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr;
-		struct bnge_nq_info *bnq;
+	u32 size = bn->bd->hw_ring_stats_size;
+	int i, rc;
 
-		bnq = bn->bnq_array[i];
-		nqr = &bnq->nq_ring;
+	for (i = 0; i < dm->lay.nq_nr_rings; i++) {
+		struct bnge_nq_ring_info *nqr = dm->nqr[i];
 
+		nqr->hw_stats_ctx_id = INVALID_STATS_CTX_ID;
 		nqr->stats.len = size;
 		rc = bnge_alloc_stats_mem(bn, &nqr->stats, !i);
 		if (rc)
-			goto err_free_ring_stats;
-
-		nqr->hw_stats_ctx_id = INVALID_STATS_CTX_ID;
+			return rc;
 	}
 
 	return 0;
-
-err_free_ring_stats:
-	bnge_free_ring_stats(bn);
-	return rc;
 }
 
 static void bnge_alloc_port_ext_stats(struct bnge_net *bn)
@@ -522,17 +500,19 @@ static int bnge_alloc_cp_desc_arr(struct bnge_cp_ring_info *cpr, int n)
 	return -ENOMEM;
 }
 
-static void bnge_free_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
+static void bnge_free_nq(struct bnge_net *bn, struct bnge_nq_ring_info *nqr)
 {
-	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
-
 	bnge_free_ring(bn->bd, &nqr->ring_struct.ring_mem);
 	bnge_free_nq_desc_arr(nqr);
 }
 
-static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
+/* Allocate the descriptor ring of NQ @bnq into @nqr. @nqr is the NQ's own
+ * ring for NQ0 and an entry of a struct bnge_dev_mem for a data NQ, which is
+ * moved into the NQ when that memory is published.
+ */
+static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_ring_info *nqr,
+			 struct bnge_nq_info *bnq)
 {
-	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	struct bnge_ring_mem_info *rmem;
 	struct bnge_ring_struct *ring;
 	int rc;
@@ -540,12 +520,12 @@ static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	ring = &nqr->ring_struct;
 	rmem = &ring->ring_mem;
 
-	rc = bnge_alloc_nq_desc_arr(nqr, bn->cp_nr_pages);
+	rc = bnge_alloc_nq_desc_arr(nqr, BNGE_NQ_NR_PAGES);
 	if (rc)
 		return rc;
 
 	nqr->bnq = bnq;
-	rmem->nr_pages = bn->cp_nr_pages;
+	rmem->nr_pages = BNGE_NQ_NR_PAGES;
 	rmem->page_size = HW_CMPD_RING_SIZE;
 	rmem->pg_arr = (void **)nqr->desc_ring;
 	rmem->dma_arr = nqr->desc_mapping;
@@ -562,54 +542,102 @@ static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	return 0;
 }
 
-static void bnge_free_nqs(struct bnge_net *bn)
+/* Descriptor memory of the data NQs. It belongs to the layout memory and is
+ * freed at close. NQ0 is not touched, it keeps its memory from probe to remove.
+ * Every data NQ starts the open from an empty ring: the firmware ring is
+ * created again and begins at entry 0, so the descriptors and the consumer
+ * index must match. A new entry of a struct bnge_dev_mem starts zeroed, so its
+ * consumer index is 0.
+ */
+static void bnge_free_nq_mem(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	bnge_for_each_open_nq(i, bd)
-		bnge_free_nq(bn, bn->bnq_array[i]);
+	for (i = BNGE_FIRST_OPEN_NQ; i < dm->lay.nq_nr_rings; i++) {
+		if (dm->nqr[i]->desc_ring)
+			bnge_free_nq(bn, dm->nqr[i]);
+	}
 }
 
-static int bnge_alloc_nqs(struct bnge_net *bn)
+static int bnge_alloc_nq_mem(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
 	int i, rc;
 
-	bnge_for_each_open_nq(i, bd) {
-		rc = bnge_alloc_nq(bn, bn->bnq_array[i]);
+	for (i = BNGE_FIRST_OPEN_NQ; i < dm->lay.nq_nr_rings; i++) {
+		rc = bnge_alloc_nq(bn, dm->nqr[i], bn->bnq_array[i]);
 		if (rc)
-			goto err_free_nqs;
+			return rc;
 	}
 	return 0;
-
-err_free_nqs:
-	while (--i >= BNGE_FIRST_OPEN_NQ)
-		bnge_free_nq(bn, bn->bnq_array[i]);
-	return rc;
 }
 
-static void bnge_free_cp_rings(struct bnge_net *bn)
+/* Create the NQ structs of the layout, NQ0 included. They live from probe to
+ * remove. Their descriptor memory is allocated separately.
+ */
+static int bnge_create_nqs(struct bnge_net *bn)
 {
+	int i, size, arr_size, nq_max;
 	struct bnge_dev *bd = bn->bd;
+	void *bnq;
+
+	/* Keep an NQ for every vector L2 may ever use, so that a channel
+	 * change never has to create one. Only the first bd->nq_nr_rings are
+	 * in use.
+	 */
+	nq_max = max_t(int, bnge_max_nqs(bd), bd->nq_nr_rings);
+	arr_size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info *) * nq_max);
+	size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info));
+	bnq = kvzalloc(arr_size + size * nq_max, GFP_KERNEL);
+	if (!bnq)
+		return -ENOMEM;
+
+	bn->live_nqr = kcalloc(nq_max, sizeof(*bn->live_nqr), GFP_KERNEL);
+	if (!bn->live_nqr) {
+		kvfree(bnq);
+		return -ENOMEM;
+	}
+
+	bn->bnq_array = bnq;
+	bn->nq_max = nq_max;
+	bnq += arr_size;
+	for (i = 0; i < nq_max; i++) {
+		bn->bnq_array[i] = bnq;
+		bn->bnq_array[i]->index = i;
+		bn->bnq_array[i]->bn = bn;
+		bn->bnq_array[i]->nq_ring.ring_struct.fw_ring_id =
+			INVALID_HW_RING_ID_32BIT;
+		bn->live_nqr[i] = &bn->bnq_array[i]->nq_ring;
+		bnq += size;
+	}
+	bn->nq0 = bn->bnq_array[0];
+	return 0;
+}
+
+static void bnge_destroy_nqs(struct bnge_net *bn)
+{
+	kfree(bn->live_nqr);
+	bn->live_nqr = NULL;
+	kvfree(bn->bnq_array);
+	bn->bnq_array = NULL;
+	bn->nq_max = 0;
+	bn->nq0 = NULL;
+}
+
+/* Free the descriptor memory of the CQs. The CQ arrays go with the ring map. */
+static void bnge_free_cp_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
+{
 	int i;
 
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr = &bn->bnq_array[i]->nq_ring;
+	for (i = 0; i < dm->lay.nq_nr_rings; i++) {
+		struct bnge_nq_ring_info *nqr = dm->nqr[i];
 		int j;
 
-		if (!nqr->cp_ring_arr)
-			continue;
-
-		for (j = 0; j < nqr->cp_ring_count; j++) {
+		for (j = 0; j < nqr->cp_ring_count && nqr->cp_ring_arr; j++) {
 			struct bnge_cp_ring_info *cpr = &nqr->cp_ring_arr[j];
 
-			bnge_free_ring(bd, &cpr->ring_struct.ring_mem);
+			bnge_free_ring(bn->bd, &cpr->ring_struct.ring_mem);
 			bnge_free_cp_desc_arr(cpr);
 		}
-		kfree(nqr->cp_ring_arr);
-		nqr->cp_ring_arr = NULL;
-		nqr->cp_ring_count = 0;
 	}
 }
 
@@ -641,57 +669,54 @@ static int alloc_one_cp_ring(struct bnge_net *bn,
 	return rc;
 }
 
-static int bnge_alloc_cp_rings(struct bnge_net *bn)
+/* The CQ array of every NQ of @dm and the links between the CQs, the NQs and
+ * the RX and TX rings. The CQs point at the NQ structs, which live from probe
+ * to remove. No descriptor memory is allocated here. The RX and TX ring
+ * arrays must exist. On failure the caller frees @dm.
+ */
+static int bnge_create_cp_map(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
-	int i, j, rc;
+	const struct bnge_ring_layout *lay = &dm->lay;
 	int tcs = 1;
+	int i, j;
 
-	for (i = 0, j = 0; i < bd->nq_nr_rings; i++) {
-		bool sh = !!(bd->flags & BNGE_EN_SHARED_CHNL);
+	for (i = 0, j = 0; i < lay->nq_nr_rings; i++) {
 		struct bnge_nq_info *bnq = bn->bnq_array[i];
-		struct bnge_nq_ring_info *nqr;
+		struct bnge_nq_ring_info *nqr = dm->nqr[i];
 		struct bnge_cp_ring_info *cpr;
 		int cp_count = 0, k;
 		int rx = 0, tx = 0;
 
-		nqr = &bnq->nq_ring;
-
-		if (i < bd->rx_nr_rings) {
+		if (i < lay->rx_nr_rings) {
 			cp_count++;
 			rx = 1;
 		}
 
-		if ((sh && i < bd->tx_nr_rings) ||
-		    (!sh && i >= bd->rx_nr_rings)) {
+		if ((lay->shared && i < lay->tx_nr_rings) ||
+		    (!lay->shared && i >= lay->rx_nr_rings)) {
 			cp_count += tcs;
 			tx = 1;
 		}
 
 		nqr->cp_ring_arr = kzalloc_objs(*cpr, cp_count);
-		if (!nqr->cp_ring_arr) {
-			rc = -ENOMEM;
-			goto err_free_cp_rings;
-		}
+		if (!nqr->cp_ring_arr)
+			return -ENOMEM;
 
 		nqr->cp_ring_count = cp_count;
 
 		for (k = 0; k < cp_count; k++) {
 			cpr = &nqr->cp_ring_arr[k];
-			rc = alloc_one_cp_ring(bn, cpr);
-			if (rc)
-				goto err_free_cp_rings;
-
+			cpr->ring_struct.fw_ring_id = INVALID_HW_RING_ID_32BIT;
 			cpr->bnq = bnq;
 			cpr->cp_idx = k;
 			if (!k && rx) {
-				bn->rx_ring[i].rx_cpr = cpr;
+				dm->rx_ring[i].rx_cpr = cpr;
 				cpr->cp_ring_type = BNGE_NQ_HDL_TYPE_RX;
 			} else {
 				int n, tc = k - rx;
 
-				n = BNGE_TC_TO_RING_BASE(bd, tc) + j;
-				bn->tx_ring[n].tx_cpr = cpr;
+				n = BNGE_TC_TO_RING_BASE(lay, tc) + j;
+				dm->tx_ring[n].tx_cpr = cpr;
 				cpr->cp_ring_type = BNGE_NQ_HDL_TYPE_TX;
 			}
 		}
@@ -699,10 +724,23 @@ static int bnge_alloc_cp_rings(struct bnge_net *bn)
 			j++;
 	}
 	return 0;
+}
 
-err_free_cp_rings:
-	bnge_free_cp_rings(bn);
-	return rc;
+/* Descriptor memory of the CQs of the map. On failure the caller frees @dm. */
+static int bnge_alloc_cp_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
+{
+	int i, j, rc;
+
+	for (i = 0; i < dm->lay.nq_nr_rings; i++) {
+		struct bnge_nq_ring_info *nqr = dm->nqr[i];
+
+		for (j = 0; j < nqr->cp_ring_count; j++) {
+			rc = alloc_one_cp_ring(bn, &nqr->cp_ring_arr[j]);
+			if (rc)
+				return rc;
+		}
+	}
+	return 0;
 }
 
 static bool bnge_separate_head_pool(struct bnge_rx_ring_info *rxr)
@@ -789,18 +827,21 @@ static void bnge_free_one_rx_ring_pair_bufs(struct bnge_net *bn,
 		memset(map->agg_idx_bmap, 0, sizeof(map->agg_idx_bmap));
 }
 
-static void bnge_free_rx_ring_pair_bufs(struct bnge_net *bn)
+static void bnge_free_rx_ring_pair_bufs(struct bnge_net *bn,
+					struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->rx_ring)
+	if (!dm->rx_ring)
 		return;
 
-	for (i = 0; i < bd->rx_nr_rings; i++)
-		bnge_free_one_rx_ring_pair_bufs(bn, &bn->rx_ring[i]);
+	for (i = 0; i < dm->lay.rx_nr_rings; i++)
+		bnge_free_one_rx_ring_pair_bufs(bn, &dm->rx_ring[i]);
 }
 
+/* Only for the published rings: it also resets the BQL state of the TX queues,
+ * which must not be touched while other rings still run on them.
+ */
 static void bnge_free_tx_skbs(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
@@ -851,19 +892,12 @@ static void bnge_free_tx_skbs(struct bnge_net *bn)
 	}
 }
 
-static void bnge_free_all_rings_bufs(struct bnge_net *bn)
+static void bnge_free_tpa_info(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	bnge_free_rx_ring_pair_bufs(bn);
-	bnge_free_tx_skbs(bn);
-}
-
-static void bnge_free_tpa_info(struct bnge_net *bn)
-{
-	struct bnge_dev *bd = bn->bd;
 	int i, j;
 
-	for (i = 0; i < bd->rx_nr_rings; i++) {
-		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 
 		kfree(rxr->rx_tpa_idx_map);
 		rxr->rx_tpa_idx_map = NULL;
@@ -878,7 +912,10 @@ static void bnge_free_tpa_info(struct bnge_net *bn)
 	}
 }
 
-static int bnge_alloc_tpa_info(struct bnge_net *bn)
+/* bn->max_tpa depends only on the firmware, so writing it again while the old
+ * rings run does not change what they see. On failure the caller frees @dm.
+ */
+static int bnge_alloc_tpa_info(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
 	struct bnge_dev *bd = bn->bd;
 	int i, j;
@@ -887,40 +924,36 @@ static int bnge_alloc_tpa_info(struct bnge_net *bn)
 		return 0;
 
 	bn->max_tpa = max_t(u16, bd->max_tpa_v2, MAX_TPA);
-	for (i = 0; i < bd->rx_nr_rings; i++) {
-		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 
 		rxr->rx_tpa = kzalloc_objs(struct bnge_tpa_info, bn->max_tpa);
 		if (!rxr->rx_tpa)
-			goto err_free_tpa_info;
+			return -ENOMEM;
 
 		for (j = 0; j < bn->max_tpa; j++) {
 			struct rx_agg_cmp *agg;
 
 			agg = kzalloc_objs(*agg, MAX_SKB_FRAGS);
 			if (!agg)
-				goto err_free_tpa_info;
+				return -ENOMEM;
 			rxr->rx_tpa[j].agg_arr = agg;
 		}
 		rxr->rx_tpa_idx_map = kzalloc_obj(*rxr->rx_tpa_idx_map);
 		if (!rxr->rx_tpa_idx_map)
-			goto err_free_tpa_info;
+			return -ENOMEM;
 	}
 	return 0;
-
-err_free_tpa_info:
-	bnge_free_tpa_info(bn);
-	return -ENOMEM;
 }
 
-static void bnge_free_rx_rings(struct bnge_net *bn)
+static void bnge_free_rx_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	bnge_free_tpa_info(bn);
-	for (i = 0; i < bd->rx_nr_rings; i++) {
-		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+	bnge_free_tpa_info(bn, dm);
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 		struct bnge_ring_struct *ring;
 
 		page_pool_destroy(rxr->page_pool);
@@ -1002,7 +1035,11 @@ static int bnge_alloc_rx_agg_bmap(struct bnge_net *bn,
 	return 0;
 }
 
-static int bnge_alloc_rx_rings(struct bnge_net *bn)
+/* The page pools are created here, but they only get their NAPI for direct
+ * recycling once the memory is published: until then the NAPI of the NQ may
+ * still run other rings. On failure the caller frees @dm.
+ */
+static int bnge_alloc_rx_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
 	int i, rc = 0, agg_rings = 0, cpu;
 	struct bnge_dev *bd = bn->bd;
@@ -1010,8 +1047,8 @@ static int bnge_alloc_rx_rings(struct bnge_net *bn)
 	if (bnge_is_agg_reqd(bd))
 		agg_rings = 1;
 
-	for (i = 0; i < bd->rx_nr_rings; i++) {
-		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 		struct bnge_ring_struct *ring;
 		int cpu_node;
 
@@ -1023,61 +1060,51 @@ static int bnge_alloc_rx_rings(struct bnge_net *bn)
 			   i, cpu_node);
 		rc = bnge_alloc_rx_page_pool(bn, rxr, cpu_node);
 		if (rc)
-			goto err_free_rx_rings;
-		bnge_enable_rx_page_pool(rxr);
+			return rc;
 
 		rc = bnge_alloc_ring(bd, &ring->ring_mem);
 		if (rc)
-			goto err_free_rx_rings;
+			return rc;
 
 		ring->grp_idx = i;
 		if (agg_rings) {
 			ring = &rxr->rx_agg_ring_struct;
 			rc = bnge_alloc_ring(bd, &ring->ring_mem);
 			if (rc)
-				goto err_free_rx_rings;
+				return rc;
 
 			ring->grp_idx = i;
 			rc = bnge_alloc_rx_agg_bmap(bn, rxr);
 			if (rc)
-				goto err_free_rx_rings;
+				return rc;
 		}
 	}
 
-	if (bn->priv_flags & BNGE_NET_EN_TPA) {
-		rc = bnge_alloc_tpa_info(bn);
-		if (rc)
-			goto err_free_rx_rings;
-	}
-	return rc;
-
-err_free_rx_rings:
-	bnge_free_rx_rings(bn);
+	if (bn->priv_flags & BNGE_NET_EN_TPA)
+		rc = bnge_alloc_tpa_info(bn, dm);
 	return rc;
 }
 
-static void bnge_free_tx_rings(struct bnge_net *bn)
+static void bnge_free_tx_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	for (i = 0; i < bd->tx_nr_rings; i++) {
-		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
-		struct bnge_ring_struct *ring;
+	for (i = 0; i < dm->lay.tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &dm->tx_ring[i];
 
-		ring = &txr->tx_ring_struct;
-
-		bnge_free_ring(bd, &ring->ring_mem);
+		bnge_free_ring(bn->bd, &txr->tx_ring_struct.ring_mem);
 	}
 }
 
-static int bnge_alloc_tx_rings(struct bnge_net *bn)
+/* On failure the caller frees @dm. */
+static int bnge_alloc_tx_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
+	const struct bnge_ring_layout *lay = &dm->lay;
 	struct bnge_dev *bd = bn->bd;
 	int i, j, rc;
 
-	for (i = 0, j = 0; i < bd->tx_nr_rings; i++) {
-		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
+	for (i = 0, j = 0; i < lay->tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &dm->tx_ring[i];
 		struct bnge_ring_struct *ring;
 		u8 qidx;
 
@@ -1085,32 +1112,29 @@ static int bnge_alloc_tx_rings(struct bnge_net *bn)
 
 		rc = bnge_alloc_ring(bd, &ring->ring_mem);
 		if (rc)
-			goto err_free_tx_rings;
+			return rc;
 
 		ring->grp_idx = txr->bnq->index;
 		qidx = bd->tc_to_qidx[j];
 		ring->queue_id = bd->q_info[qidx].queue_id;
-		if (BNGE_RING_TO_TC_OFF(bd, i) == (bd->tx_nr_rings_per_tc - 1))
+		if (BNGE_RING_TO_TC_OFF(lay, i) == (lay->tx_nr_rings_per_tc - 1))
 			j++;
 	}
 	return 0;
-
-err_free_tx_rings:
-	bnge_free_tx_rings(bn);
-	return rc;
 }
 
-static void bnge_free_vnic_attributes(struct bnge_net *bn)
+static void bnge_free_vnic_attributes(struct bnge_net *bn,
+				      struct bnge_dev_mem *dm)
 {
 	struct pci_dev *pdev = bn->bd->pdev;
 	struct bnge_vnic_info *vnic;
 	int i;
 
-	if (!bn->vnic_info)
+	if (!dm->vnic_info)
 		return;
 
-	for (i = 0; i < bn->nr_vnics; i++) {
-		vnic = &bn->vnic_info[i];
+	for (i = 0; i < dm->nr_vnics; i++) {
+		vnic = &dm->vnic_info[i];
 
 		kfree(vnic->uc_list);
 		vnic->uc_list = NULL;
@@ -1133,21 +1157,23 @@ static void bnge_free_vnic_attributes(struct bnge_net *bn)
 	}
 }
 
-static int bnge_alloc_vnic_attributes(struct bnge_net *bn)
+/* On failure the caller frees @dm. */
+static int bnge_alloc_vnic_attributes(struct bnge_net *bn,
+				      struct bnge_dev_mem *dm)
 {
 	struct bnge_dev *bd = bn->bd;
 	struct bnge_vnic_info *vnic;
 	int i;
 
-	for (i = 0; i < bn->nr_vnics; i++) {
-		vnic = &bn->vnic_info[i];
+	for (i = 0; i < dm->nr_vnics; i++) {
+		vnic = &dm->vnic_info[i];
 
 		if (vnic->flags & BNGE_VNIC_UCAST_FLAG) {
 			int mem_size = (BNGE_MAX_L2_FLTRS - 1) * ETH_ALEN;
 
 			vnic->uc_list = kmalloc(mem_size, GFP_KERNEL);
 			if (!vnic->uc_list)
-				goto err_free_vnic_attributes;
+				return -ENOMEM;
 		}
 
 		if (vnic->flags & BNGE_VNIC_MCAST_FLAG) {
@@ -1158,241 +1184,152 @@ static int bnge_alloc_vnic_attributes(struct bnge_net *bn)
 						   &vnic->mc_list_mapping,
 						   GFP_KERNEL);
 			if (!vnic->mc_list)
-				goto err_free_vnic_attributes;
+				return -ENOMEM;
 		}
 
 		/* Allocate rss table and hash key */
 		if (bnge_alloc_vnic_rss_table(bn, vnic))
-			goto err_free_vnic_attributes;
+			return -ENOMEM;
 	}
 	return 0;
-
-err_free_vnic_attributes:
-	bnge_free_vnic_attributes(bn);
-	return -ENOMEM;
 }
 
-static int bnge_alloc_vnics(struct bnge_net *bn)
+static int bnge_alloc_vnics(struct bnge_dev_mem *dm)
 {
 	int num_vnics = BNGE_BASE_VNICS;
 
-	bn->vnic_info = kzalloc_objs(struct bnge_vnic_info, num_vnics);
-	if (!bn->vnic_info)
+	dm->vnic_info = kzalloc_objs(struct bnge_vnic_info, num_vnics);
+	if (!dm->vnic_info)
 		return -ENOMEM;
 
-	bn->nr_vnics = num_vnics;
+	dm->nr_vnics = num_vnics;
 
 	return 0;
 }
 
-static void bnge_free_vnics(struct bnge_net *bn)
+static void bnge_free_vnics(struct bnge_dev_mem *dm)
 {
-	kfree(bn->vnic_info);
-	bn->vnic_info = NULL;
-	bn->nr_vnics = 0;
+	kfree(dm->vnic_info);
+	dm->vnic_info = NULL;
+	dm->nr_vnics = 0;
 }
 
-static void bnge_free_ring_grps(struct bnge_net *bn)
+static void bnge_free_ring_grps(struct bnge_dev_mem *dm)
 {
-	kfree(bn->grp_info);
-	bn->grp_info = NULL;
+	kfree(dm->grp_info);
+	dm->grp_info = NULL;
 }
 
-static int bnge_init_ring_grps(struct bnge_net *bn)
+static int bnge_init_ring_grps(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
-	int i;
+	int i, nq = dm->lay.nq_nr_rings;
 
-	bn->grp_info = kzalloc_objs(struct bnge_ring_grp_info, bd->nq_nr_rings);
-	if (!bn->grp_info)
+	dm->grp_info = kzalloc_objs(struct bnge_ring_grp_info, nq);
+	if (!dm->grp_info)
 		return -ENOMEM;
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		bn->grp_info[i].fw_stats_ctx = INVALID_HW_RING_ID;
-		bn->grp_info[i].fw_grp_id = INVALID_HW_RING_ID;
-		bn->grp_info[i].rx_fw_ring_id = INVALID_HW_RING_ID;
-		bn->grp_info[i].agg_fw_ring_id = INVALID_HW_RING_ID;
-		bn->grp_info[i].nq_fw_ring_id = INVALID_HW_RING_ID;
+	for (i = 0; i < nq; i++) {
+		dm->grp_info[i].fw_stats_ctx = INVALID_HW_RING_ID;
+		dm->grp_info[i].fw_grp_id = INVALID_HW_RING_ID;
+		dm->grp_info[i].rx_fw_ring_id = INVALID_HW_RING_ID;
+		dm->grp_info[i].agg_fw_ring_id = INVALID_HW_RING_ID;
+		dm->grp_info[i].nq_fw_ring_id = INVALID_HW_RING_ID;
 	}
 	/* NQ0 stays allocated in FW across open/close */
-	bn->grp_info[0].nq_fw_ring_id =
+	dm->grp_info[0].nq_fw_ring_id =
 		(u16)bn->nq0->nq_ring.ring_struct.fw_ring_id;
 
 	return 0;
 }
 
-static void bnge_nq0_clear_rings(struct bnge_net *bn)
+static void bnge_destroy_ring_map(struct bnge_dev_mem *dm)
 {
-	bn->nq0->rx_ring = NULL;
-	memset(bn->nq0->tx_ring, 0, sizeof(bn->nq0->tx_ring));
-	bn->nq0->events = 0;
-}
-
-static void bnge_free_core(struct bnge_net *bn)
-{
-	bnge_free_vnic_attributes(bn);
-	bnge_free_tx_rings(bn);
-	bnge_free_rx_rings(bn);
-	bnge_free_cp_rings(bn);
-	bnge_free_nqs(bn);
-	bnge_free_ring_stats(bn);
-	bnge_free_ring_grps(bn);
-	bnge_free_vnics(bn);
-
-	/* Free non-user filters only */
-	bnge_free_ntp_fltrs(bn, true);
+	int i;
 
-	kfree(bn->tx_ring_map);
-	bn->tx_ring_map = NULL;
-	kfree(bn->tx_ring);
-	bn->tx_ring = NULL;
-	kfree(bn->rx_ring);
-	bn->rx_ring = NULL;
-	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnq_array);
-	bn->bnq_array = NULL;
+	for (i = 0; dm->nqr && i < dm->lay.nq_nr_rings; i++) {
+		kfree(dm->nqr[i]->cp_ring_arr);
+		dm->nqr[i]->cp_ring_arr = NULL;
+		dm->nqr[i]->cp_ring_count = 0;
+	}
+	kfree(dm->tx_ring_map);
+	dm->tx_ring_map = NULL;
+	kfree(dm->tx_ring);
+	dm->tx_ring = NULL;
+	kfree(dm->rx_ring);
+	dm->rx_ring = NULL;
 }
 
-static int bnge_alloc_core(struct bnge_net *bn)
+/* The RX and TX ring arrays of @dm and the links ring -> NQ and ring <-> CQ ->
+ * NQ. The rings and CQs point at the NQ structs, which live from probe to
+ * remove; the NQs point back at the rings only once the memory is published.
+ * On failure the caller frees @dm.
+ */
+static int bnge_create_ring_map(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
-	int i, j, size, arr_size;
-	int rc = -ENOMEM;
-	void *bnq;
-
-	arr_size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info *) *
-			bd->nq_nr_rings);
-	size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info));
-	bnq = kzalloc(arr_size +
-		      size * (bd->nq_nr_rings - BNGE_FIRST_OPEN_NQ),
-		      GFP_KERNEL);
-	if (!bnq)
-		return rc;
-
-	bn->bnq_array = bnq;
-	bnq += arr_size;
-	bn->bnq_array[0] = bn->nq0;
-	bnge_for_each_open_nq(i, bd) {
-		bn->bnq_array[i] = bnq;
-		bn->bnq_array[i]->index = i;
-		bn->bnq_array[i]->bn = bn;
-		bnq += size;
-	}
+	const struct bnge_ring_layout *lay = &dm->lay;
+	int i, j;
 
-	bn->rx_ring = kzalloc_objs(struct bnge_rx_ring_info, bd->rx_nr_rings);
-	if (!bn->rx_ring)
-		goto err_free_bnq;
+	dm->rx_ring = kzalloc_objs(struct bnge_rx_ring_info, lay->rx_nr_rings);
+	if (!dm->rx_ring)
+		return -ENOMEM;
 
-	for (i = 0; i < bd->rx_nr_rings; i++) {
-		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+	for (i = 0; i < lay->rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 
-		rxr->rx_ring_struct.ring_mem.flags =
-			BNGE_RMEM_RING_PTE_FLAG;
+		rxr->bnq = bn->bnq_array[i];
+		rxr->rx_ring_struct.ring_mem.flags = BNGE_RMEM_RING_PTE_FLAG;
 		rxr->rx_agg_ring_struct.ring_mem.flags =
 			BNGE_RMEM_RING_PTE_FLAG;
-		rxr->bnq = bn->bnq_array[i];
-		bn->bnq_array[i]->rx_ring = &bn->rx_ring[i];
 	}
 
-	bn->tx_ring = kzalloc_objs(struct bnge_tx_ring_info, bd->tx_nr_rings);
-	if (!bn->tx_ring)
-		goto err_free_rx_ring;
-
-	bn->tx_ring_map = kcalloc(bd->tx_nr_rings, sizeof(u16),
-				  GFP_KERNEL);
-	if (!bn->tx_ring_map)
-		goto err_free_tx_ring;
-
-	if (bd->flags & BNGE_EN_SHARED_CHNL)
-		j = 0;
-	else
-		j = bd->rx_nr_rings;
+	dm->tx_ring = kzalloc_objs(struct bnge_tx_ring_info, lay->tx_nr_rings);
+	if (!dm->tx_ring)
+		return -ENOMEM;
 
-	for (i = 0; i < bd->tx_nr_rings; i++) {
-		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
-		struct bnge_nq_info *bnq2;
-		int k;
+	dm->tx_ring_map = kcalloc(lay->tx_nr_rings, sizeof(u16), GFP_KERNEL);
+	if (!dm->tx_ring_map)
+		return -ENOMEM;
 
-		txr->tx_ring_struct.ring_mem.flags = BNGE_RMEM_RING_PTE_FLAG;
-		bn->tx_ring_map[i] = i;
-		k = j + BNGE_RING_TO_TC_OFF(bd, i);
+	j = lay->shared ? 0 : lay->rx_nr_rings;
+	for (i = 0; i < lay->tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &dm->tx_ring[i];
 
-		bnq2 = bn->bnq_array[k];
+		dm->tx_ring_map[i] = i;
 		txr->txq_index = i;
-		txr->tx_nq_idx =
-			BNGE_RING_TO_TC(bd, txr->txq_index);
-		bnq2->tx_ring[txr->tx_nq_idx] = txr;
-		txr->bnq = bnq2;
+		txr->tx_nq_idx = BNGE_RING_TO_TC(lay, i);
+		txr->bnq = bn->bnq_array[j + BNGE_RING_TO_TC_OFF(lay, i)];
+		txr->tx_ring_struct.ring_mem.flags = BNGE_RMEM_RING_PTE_FLAG;
 	}
 
-	rc = bnge_alloc_ring_stats(bn);
-	if (rc)
-		goto err_free_tx_ring_map;
-
-	bnge_init_stats(bn);
-
-	rc = bnge_fltrs_mem(bn);
-	if (rc)
-		goto err_free_ring_stats;
-
-	rc = bnge_alloc_vnics(bn);
-	if (rc)
-		goto err_free_ring_stats;
-
-	rc = bnge_alloc_nqs(bn);
-	if (rc)
-		goto err_free_vnics;
-
-	bnge_init_ring_struct(bn);
-
-	rc = bnge_alloc_rx_rings(bn);
-	if (rc)
-		goto err_free_nqs;
-
-	rc = bnge_alloc_tx_rings(bn);
-	if (rc)
-		goto err_free_rx_rings;
-
-	rc = bnge_alloc_cp_rings(bn);
-	if (rc)
-		goto err_free_tx_rings;
-
-	bn->vnic_info[BNGE_VNIC_DEFAULT].flags |= BNGE_VNIC_RSS_FLAG |
-						  BNGE_VNIC_MCAST_FLAG |
-						  BNGE_VNIC_UCAST_FLAG;
-	bn->vnic_info[BNGE_VNIC_NTUPLE].flags |= BNGE_VNIC_RSS_FLAG |
-						 BNGE_VNIC_NTUPLE_FLAG;
-
-	rc = bnge_alloc_vnic_attributes(bn);
-	if (rc)
-		goto err_free_cp_rings;
-	return 0;
+	return bnge_create_cp_map(bn, dm);
+}
 
-err_free_cp_rings:
-	bnge_free_cp_rings(bn);
-err_free_tx_rings:
-	bnge_free_tx_rings(bn);
-err_free_rx_rings:
-	bnge_free_rx_rings(bn);
-err_free_nqs:
-	bnge_free_nqs(bn);
-err_free_vnics:
-	bnge_free_vnics(bn);
-err_free_ring_stats:
-	bnge_free_ring_stats(bn);
-err_free_tx_ring_map:
-	kfree(bn->tx_ring_map);
-	bn->tx_ring_map = NULL;
-err_free_tx_ring:
-	kfree(bn->tx_ring);
-	bn->tx_ring = NULL;
-err_free_rx_ring:
-	kfree(bn->rx_ring);
-	bn->rx_ring = NULL;
-err_free_bnq:
-	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnq_array);
-	bn->bnq_array = NULL;
-	return rc;
+/* Free @dm, a layout memory that was built but not published, or the memory
+ * that bnge_dev_mem_unpublish() took out of the closed datapath. A partly
+ * built @dm is fine: every step skips what was not allocated.
+ */
+static void bnge_dev_mem_free(struct bnge_net *bn, struct bnge_dev_mem *dm)
+{
+	bnge_free_rx_ring_pair_bufs(bn, dm);
+	bnge_free_vnic_attributes(bn, dm);
+	if (dm->tx_ring)
+		bnge_free_tx_rings(bn, dm);
+	if (dm->rx_ring)
+		bnge_free_rx_rings(bn, dm);
+	if (dm->nqr) {
+		bnge_free_cp_rings(bn, dm);
+		bnge_free_nq_mem(bn, dm);
+		bnge_free_ring_stats(bn, dm);
+	}
+	bnge_free_ring_grps(dm);
+	bnge_free_vnics(dm);
+	bnge_destroy_ring_map(dm);
+	/* The view of the published memory borrows bn->live_nqr. */
+	if (dm->own_nqr)
+		kfree(dm->nqr);
+	kfree(dm->nqr_store);
+	dm->nqr_store = NULL;
+	dm->nqr = NULL;
+	dm->own_nqr = false;
 }
 
 u32 bnge_cp_ring_for_rx(struct bnge_rx_ring_info *rxr)
@@ -1434,22 +1371,6 @@ static int bnge_cp_num_to_irq_num(struct bnge_net *bn, int n)
 	return nqr->ring_struct.map_idx;
 }
 
-static void bnge_init_cp_rings(struct bnge_net *bn)
-{
-	struct bnge_dev *bd = bn->bd;
-	int i, j;
-
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr = &bn->bnq_array[i]->nq_ring;
-
-		for (j = 0; j < nqr->cp_ring_count; j++) {
-			struct bnge_cp_ring_info *cpr = &nqr->cp_ring_arr[j];
-
-			cpr->ring_struct.fw_ring_id = INVALID_HW_RING_ID_32BIT;
-		}
-	}
-}
-
 static netmem_ref __bnge_alloc_rx_netmem(struct bnge_net *bn,
 					 dma_addr_t *mapping,
 					 struct bnge_rx_ring_info *rxr,
@@ -1640,9 +1561,10 @@ static int bnge_alloc_one_tpa_info_data(struct bnge_net *bn,
 	return -ENOMEM;
 }
 
-static int bnge_alloc_one_rx_ring_pair_bufs(struct bnge_net *bn, int ring_nr)
+static int bnge_alloc_one_rx_ring_pair_bufs(struct bnge_net *bn,
+					    struct bnge_rx_ring_info *rxr,
+					    int ring_nr)
 {
-	struct bnge_rx_ring_info *rxr = &bn->rx_ring[ring_nr];
 	int rc;
 
 	rc = bnge_alloc_one_rx_ring_bufs(bn, rxr, ring_nr);
@@ -1721,63 +1643,43 @@ static void bnge_init_one_agg_ring_rxbd(struct bnge_net *bn,
 	}
 }
 
-static void bnge_init_one_rx_ring_pair(struct bnge_net *bn, int ring_nr)
-{
-	struct bnge_rx_ring_info *rxr;
-
-	rxr = &bn->rx_ring[ring_nr];
-	bnge_init_one_rx_ring_rxbd(bn, rxr);
-
-	netif_queue_set_napi(bn->netdev, ring_nr, NETDEV_QUEUE_TYPE_RX,
-			     &rxr->bnq->napi);
-
-	bnge_init_one_agg_ring_rxbd(bn, rxr);
-}
-
-static int bnge_alloc_rx_ring_pair_bufs(struct bnge_net *bn)
+/* On failure the caller frees @dm, which returns the buffers to the pools. */
+static int bnge_alloc_rx_ring_pair_bufs(struct bnge_net *bn,
+					struct bnge_dev_mem *dm)
 {
 	int i, rc;
 
-	for (i = 0; i < bn->bd->rx_nr_rings; i++) {
-		rc = bnge_alloc_one_rx_ring_pair_bufs(bn, i);
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		rc = bnge_alloc_one_rx_ring_pair_bufs(bn, &dm->rx_ring[i], i);
 		if (rc)
-			goto err_free_rx_ring_pair_bufs;
+			return rc;
 	}
 	return 0;
-
-err_free_rx_ring_pair_bufs:
-	bnge_free_rx_ring_pair_bufs(bn);
-	return rc;
 }
 
-static void bnge_init_rx_rings(struct bnge_net *bn)
-{
-	int i;
-
+/* bn->rx_offset and bn->rx_dma_offset are set once at probe, so building a new
+ * layout does not write anything the running rings read.
+ */
 #define BNGE_RX_OFFSET (NET_SKB_PAD + NET_IP_ALIGN)
 #define BNGE_RX_DMA_OFFSET NET_SKB_PAD
-	bn->rx_offset = BNGE_RX_OFFSET;
-	bn->rx_dma_offset = BNGE_RX_DMA_OFFSET;
-
-	for (i = 0; i < bn->bd->rx_nr_rings; i++)
-		bnge_init_one_rx_ring_pair(bn, i);
-}
 
-static void bnge_init_tx_rings(struct bnge_net *bn)
+static void bnge_init_rx_rings(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
 	int i;
 
-	bn->tx_wake_thresh = max(bn->tx_ring_size / 2, BNGE_MIN_TX_DESC_CNT);
-
-	for (i = 0; i < bn->bd->tx_nr_rings; i++) {
-		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
-		struct bnge_ring_struct *ring = &txr->tx_ring_struct;
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		bnge_init_one_rx_ring_rxbd(bn, &dm->rx_ring[i]);
+		bnge_init_one_agg_ring_rxbd(bn, &dm->rx_ring[i]);
+	}
+}
 
-		ring->fw_ring_id = INVALID_HW_RING_ID_32BIT;
+static void bnge_init_tx_rings(struct bnge_dev_mem *dm)
+{
+	int i;
 
-		netif_queue_set_napi(bn->netdev, i, NETDEV_QUEUE_TYPE_TX,
-				     &txr->bnq->napi);
-	}
+	for (i = 0; i < dm->lay.tx_nr_rings; i++)
+		dm->tx_ring[i].tx_ring_struct.fw_ring_id =
+			INVALID_HW_RING_ID_32BIT;
 }
 
 static void bnge_init_vnics(struct bnge_net *bn)
@@ -1834,9 +1736,11 @@ static void bnge_set_db_mask(struct bnge_net *bn, struct bnge_db_info *db,
 		db->db_ring_mask = bn->rx_agg_ring_mask;
 		break;
 	case HWRM_RING_ALLOC_CMPL:
-	case HWRM_RING_ALLOC_NQ:
 		db->db_ring_mask = bn->cp_ring_mask;
 		break;
+	case HWRM_RING_ALLOC_NQ:
+		db->db_ring_mask = BNGE_NQ_RING_MASK;
+		break;
 	}
 	db->db_epoch_mask = db->db_ring_mask + 1;
 	db->db_epoch_shift = DBR_EPOCH_SFT - ilog2(db->db_epoch_mask);
@@ -2259,9 +2163,6 @@ static void bnge_disable_int(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnq_array)
-		return;
-
 	for (i = 0; i < bd->nq_nr_rings; i++) {
 		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
@@ -2478,9 +2379,6 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnq_array)
-		return;
-
 	for (i = 0; i < bd->tx_nr_rings; i++)
 		bnge_hwrm_tx_ring_free(bn, &bn->tx_ring[i], close_path);
 
@@ -2513,58 +2411,6 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	}
 }
 
-static void bnge_setup_msix(struct bnge_net *bn)
-{
-	struct net_device *dev = bn->netdev;
-	struct bnge_dev *bd = bn->bd;
-	int len, i;
-
-	len = sizeof(bd->irq_tbl[0].name);
-	bnge_for_each_open_nq(i, bd) {
-		int map_idx = bnge_cp_num_to_irq_num(bn, i);
-		char *attr;
-
-		if (bd->flags & BNGE_EN_SHARED_CHNL)
-			attr = "TxRx";
-		else if (i < bd->rx_nr_rings)
-			attr = "rx";
-		else
-			attr = "tx";
-
-		snprintf(bd->irq_tbl[map_idx].name, len, "%s-%s-%d", dev->name,
-			 attr, i);
-		bd->irq_tbl[map_idx].handler = bnge_msix;
-	}
-}
-
-static int bnge_setup_interrupts(struct bnge_net *bn)
-{
-	struct net_device *dev = bn->netdev;
-	struct bnge_dev *bd = bn->bd;
-	int rc;
-
-	bnge_setup_msix(bn);
-
-	rc = netif_set_real_num_queues(dev, bd->tx_nr_rings, bd->rx_nr_rings);
-	if (rc)
-		return rc;
-
-#ifdef CONFIG_RFS_ACCEL
-	if (bn->priv_flags & BNGE_NET_EN_NTUPLE) {
-		struct cpu_rmap *rmap = alloc_irq_cpu_rmap(bd->rx_nr_rings);
-
-		if (!rmap)
-			netdev_warn(dev, "Unable to allocate the CPU rmap, aRFS disabled\n");
-		/* Publish under rmap_lock: the NQ0 notifier reads it. */
-		mutex_lock(&bn->rmap_lock);
-		dev->rx_cpu_rmap = rmap;
-		mutex_unlock(&bn->rmap_lock);
-	}
-#endif
-
-	return rc;
-}
-
 static void bnge_hwrm_resource_free(struct bnge_net *bn, bool close_path)
 {
 	bnge_clear_vnic(bn);
@@ -2709,68 +2555,73 @@ static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
 }
 #endif
 
+/* Pin the IRQ to a CPU local to the device and remember the mask so it can
+ * be released again by bnge_irq_clear_affinity().
+ */
+static void bnge_irq_set_affinity(struct bnge_dev *bd, struct bnge_irq *irq,
+				  int cpu_idx)
+{
+	int numa_node = dev_to_node(&bd->pdev->dev);
+
+	if (!zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
+		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n", irq->vector);
+		return;
+	}
+
+	irq->have_cpumask = 1;
+	cpumask_set_cpu(cpumask_local_spread(cpu_idx, numa_node),
+			irq->cpu_mask);
+	if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
+		bnge_warn(bd, "Set affinity failed, IRQ = %d\n", irq->vector);
+}
+
+/* Free the handler of @bnq and drop its affinity hint. free_irq() waits for a
+ * handler that is still running. A data NQ calls this at close, after its FW
+ * NQ is disarmed. NQ0 calls it at remove.
+ */
 static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	struct bnge_irq *irq;
-	int map_idx;
-
-	map_idx = bnq->nq_ring.ring_struct.map_idx;
-	irq = &bn->bd->irq_tbl[map_idx];
-
-	if (irq->requested) {
-		/* Drop the affinity notifier before freeing the IRQ and the
-		 * rmap.
-		 */
-		bnge_release_irq_notifier(irq);
-		if (irq->have_cpumask) {
-			irq_update_affinity_hint(irq->vector, NULL);
-			free_cpumask_var(irq->cpu_mask);
-			irq->have_cpumask = 0;
-		}
-		free_irq(irq->vector, bnq);
-	}
 
-	irq->requested = 0;
+	irq = &bn->bd->irq_tbl[bnq->nq_ring.ring_struct.map_idx];
+
+	/* Drop the affinity notifier before freeing the IRQ and the rmap. */
+	bnge_release_irq_notifier(irq);
+	bnge_irq_clear_affinity(irq);
+	free_irq(irq->vector, bnq);
 }
 
+/* Register the handler of @bnq on the IRQ reserved for it. The NQ is its own
+ * dev_id. Its structure exists and its NAPI context is added before this runs.
+ */
 static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	int map_idx = bnq->nq_ring.ring_struct.map_idx;
 	struct bnge_dev *bd = bn->bd;
+	irq_handler_t handler;
 	struct bnge_irq *irq;
 	int rc;
 
 	irq = &bd->irq_tbl[map_idx];
-
-	rc = request_irq(irq->vector, irq->handler, 0, irq->name, bnq);
-	if (rc)
+	handler = bnq == bn->nq0 ? bnge_nq0_msix : bnge_msix;
+	bnge_irq_set_nq_name(bd, irq, bnq->index);
+	rc = request_irq(irq->vector, handler, 0, irq->name, bnq);
+	if (rc) {
+		bnge_err(bd, "request_irq failed for NQ %d: %d\n", bnq->index,
+			 rc);
 		return rc;
+	}
 
-	irq->requested = 1;
 	irq->ring_nr = bnq->index;
 
-	/* The affinity notifier keeps the aRFS rmap entry of this ring
-	 * current. It does not use cpu_mask, so install it independent of
-	 * the allocation of the hint mask below. NQ0 is requested at probe,
-	 * when it has no rx_ring yet, and its notifier must exist from then
-	 * on.
+	/* The affinity notifier keeps the aRFS rmap entry of this ring current.
+	 * NQ0 is requested at probe, when it has no rx_ring yet, and its
+	 * notifier must exist from then on.
 	 */
 	if (bnq->rx_ring || bnq == bn->nq0)
 		bnge_register_irq_notifier(bn, irq);
 
-	if (zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
-		int numa_node = dev_to_node(&bd->pdev->dev);
-
-		irq->have_cpumask = 1;
-		cpumask_set_cpu(cpumask_local_spread(bnq->index, numa_node),
-				irq->cpu_mask);
-		if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
-			bnge_warn(bd, "Set affinity failed, IRQ = %d\n",
-				  irq->vector);
-	} else {
-		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n",
-			  irq->vector);
-	}
+	bnge_irq_set_affinity(bd, irq, bnq->index);
 	return 0;
 }
 
@@ -2794,12 +2645,27 @@ static int bnge_request_irq(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i, rc;
 
-	rc = bnge_setup_interrupts(bn);
+	rc = netif_set_real_num_queues(bn->netdev, bd->tx_nr_rings,
+				       bd->rx_nr_rings);
 	if (rc) {
-		netdev_err(bn->netdev, "bnge_setup_interrupts err: %d\n", rc);
+		netdev_err(bn->netdev, "set real num queues err: %d\n", rc);
 		return rc;
 	}
 
+#ifdef CONFIG_RFS_ACCEL
+	if (bn->priv_flags & BNGE_NET_EN_NTUPLE) {
+		struct cpu_rmap *rmap = alloc_irq_cpu_rmap(bd->rx_nr_rings);
+
+		if (!rmap)
+			netdev_warn(bn->netdev,
+				    "Unable to allocate the CPU rmap, aRFS disabled\n");
+		/* Publish under rmap_lock: the NQ0 notifier reads it. */
+		mutex_lock(&bn->rmap_lock);
+		bn->netdev->rx_cpu_rmap = rmap;
+		mutex_unlock(&bn->rmap_lock);
+	}
+#endif
+
 	/* NQ0 is persistent (requested at probe) and is not one of the open NQs
 	 * below, so it is not re-requested here and its affinity is left
 	 * untouched. Seed the freshly allocated rmap entry of RX ring 0 from
@@ -2815,7 +2681,9 @@ static int bnge_request_irq(struct bnge_net *bn)
 	return 0;
 
 err_free_irq:
-	bnge_free_irq(bn);
+	while (--i >= BNGE_FIRST_OPEN_NQ)
+		bnge_nq_free_irq(bn, bn->bnq_array[i]);
+	bnge_free_cpu_rmap(bn);
 	return rc;
 }
 
@@ -2940,6 +2808,25 @@ static void bnge_init_napi(struct bnge_net *bn)
 		netif_napi_set_irq_locked(&bnq->napi,
 					  bd->irq_tbl[map_idx].vector);
 	}
+
+	/* napi->dev is only set by netif_napi_add_config_locked() above, so
+	 * the queue<->NAPI association below must happen after it, not from
+	 * bnge_init_rx_rings()/bnge_init_tx_rings(), which run before the
+	 * NAPI instances are added.
+	 */
+	for (i = 0; i < bd->rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
+
+		netif_queue_set_napi(bn->netdev, i, NETDEV_QUEUE_TYPE_RX,
+				     &rxr->bnq->napi);
+	}
+
+	for (i = 0; i < bd->tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
+
+		netif_queue_set_napi(bn->netdev, i, NETDEV_QUEUE_TYPE_TX,
+				     &txr->bnq->napi);
+	}
 }
 
 static void bnge_del_napi(struct bnge_net *bn)
@@ -2962,37 +2849,27 @@ static void bnge_del_napi(struct bnge_net *bn)
 	synchronize_net();
 }
 
+/* NQ0 always sits at irq_tbl[0], independent of the aux vector count. Its
+ * struct comes from bnge_create_nqs(); this allocates its memory and creates
+ * its firmware ring. Like every NQ it has the fixed size BNGE_NQ_RING_ENTRIES,
+ * so a ring size change never re-creates it.
+ */
 static int bnge_nq0_init(struct bnge_net *bn)
 {
 	struct bnge_nq_ring_info *nqr;
 	struct bnge_dev *bd = bn->bd;
 	struct bnge_nq_info *bnq;
-	struct bnge_irq *irq;
 	int rc;
 
 	/* NQ0 helpers hard-code NQ index 0 */
 	BUILD_BUG_ON(BNGE_FIRST_OPEN_NQ != 1);
 
-	bnq = kzalloc_obj(*bnq);
-	if (!bnq)
-		return -ENOMEM;
-
-	bnq->bn = bn;
-	bnq->index = 0;
-	bn->nq0 = bnq;
+	bnq = bn->nq0;
 	nqr = &bnq->nq_ring;
 
-	/* NQ0 always sits at irq_tbl[0], independent of the aux vector count.
-	 * Its ring size is fixed here; a later change to bn->cp_* must
-	 * re-create NQ0.
-	 */
-	rc = bnge_alloc_nq(bn, bnq);
+	rc = bnge_alloc_nq(bn, nqr, bnq);
 	if (rc)
-		goto err_free_bnq;
-
-	irq = &bd->irq_tbl[nqr->ring_struct.map_idx];
-	irq->handler = bnge_nq0_msix;
-	snprintf(irq->name, sizeof(irq->name), "%s-nq0", pci_name(bd->pdev));
+		return rc;
 
 	rc = bnge_nq_request_irq(bn, bnq);
 	if (rc)
@@ -3022,10 +2899,7 @@ static int bnge_nq0_init(struct bnge_net *bn)
 err_free_irq:
 	bnge_nq_free_irq(bn, bnq);
 err_free_nq:
-	bnge_free_nq(bn, bnq);
-err_free_bnq:
-	kfree(bnq);
-	bn->nq0 = NULL;
+	bnge_free_nq(bn, nqr);
 	return rc;
 }
 
@@ -3037,47 +2911,185 @@ static void bnge_nq0_quiesce(struct bnge_net *bn)
 
 static void bnge_nq0_uninit(struct bnge_net *bn)
 {
-	struct bnge_nq_info *bnq = bn->nq0;
-
 	bnge_nq0_quiesce(bn);
 
-	bnge_hwrm_nq_free(bn, bnq);
-	bnge_free_nq(bn, bnq);
-	kfree(bnq);
-	bn->nq0 = NULL;
+	bnge_hwrm_nq_free(bn, bn->nq0);
+	bnge_free_nq(bn, &bn->nq0->nq_ring);
 }
 
-static int bnge_init_nic(struct bnge_net *bn)
+/* Build all memory of the layout @dm->lay: the ring map, the descriptor rings,
+ * the page pools and the RX buffers. Nothing that the running datapath uses is
+ * changed. The build reads the NQ structs (as link targets), NQ0's firmware
+ * ring id and the ring sizes. The only state it writes outside @dm is the
+ * same for every layout: the filter tables, which are allocated only once,
+ * and bn->max_tpa, which depends only on the firmware. So a new layout can be
+ * built while the old one still carries traffic, and a failure here leaves
+ * the device unchanged. On failure everything built is freed again.
+ */
+static int bnge_dev_mem_build(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
+	int i, nq = dm->lay.nq_nr_rings;
 	int rc;
 
-	bnge_init_cp_rings(bn);
+	dm->nqr_store = kcalloc(nq, sizeof(*dm->nqr_store), GFP_KERNEL);
+	if (!dm->nqr_store)
+		return -ENOMEM;
+	dm->nqr = kcalloc(nq, sizeof(*dm->nqr), GFP_KERNEL);
+	if (!dm->nqr) {
+		kfree(dm->nqr_store);
+		dm->nqr_store = NULL;
+		return -ENOMEM;
+	}
+	for (i = 0; i < nq; i++)
+		dm->nqr[i] = &dm->nqr_store[i];
+	dm->own_nqr = true;
 
-	bnge_init_rx_rings(bn);
-	rc = bnge_alloc_rx_ring_pair_bufs(bn);
+	rc = bnge_create_ring_map(bn, dm);
 	if (rc)
-		return rc;
+		goto err_free;
 
-	bnge_init_tx_rings(bn);
+	rc = bnge_alloc_ring_stats(bn, dm);
+	if (rc)
+		goto err_free;
 
-	rc = bnge_init_ring_grps(bn);
+	rc = bnge_fltrs_mem(bn);
 	if (rc)
-		goto err_free_rx_ring_pair_bufs;
+		goto err_free;
 
-	bnge_init_vnics(bn);
+	rc = bnge_alloc_vnics(dm);
+	if (rc)
+		goto err_free;
 
-	rc = bnge_init_chip(bn);
+	bnge_init_ring_struct(bn, dm);
+
+	rc = bnge_alloc_rx_rings(bn, dm);
 	if (rc)
-		goto err_free_ring_grps;
-	return rc;
+		goto err_free;
+
+	rc = bnge_alloc_tx_rings(bn, dm);
+	if (rc)
+		goto err_free;
 
-err_free_ring_grps:
-	bnge_free_ring_grps(bn);
-err_free_rx_ring_pair_bufs:
-	bnge_free_rx_ring_pair_bufs(bn);
+	rc = bnge_alloc_cp_rings(bn, dm);
+	if (rc)
+		goto err_free;
+
+	dm->vnic_info[BNGE_VNIC_DEFAULT].flags |= BNGE_VNIC_RSS_FLAG |
+						  BNGE_VNIC_MCAST_FLAG |
+						  BNGE_VNIC_UCAST_FLAG;
+	dm->vnic_info[BNGE_VNIC_NTUPLE].flags |= BNGE_VNIC_RSS_FLAG |
+						 BNGE_VNIC_NTUPLE_FLAG;
+
+	rc = bnge_alloc_vnic_attributes(bn, dm);
+	if (rc)
+		goto err_free;
+
+	rc = bnge_alloc_nq_mem(bn, dm);
+	if (rc)
+		goto err_free;
+
+	bnge_init_rx_rings(bn, dm);
+	rc = bnge_alloc_rx_ring_pair_bufs(bn, dm);
+	if (rc)
+		goto err_free;
+
+	bnge_init_tx_rings(dm);
+
+	rc = bnge_init_ring_grps(bn, dm);
+	if (rc)
+		goto err_free;
+
+	return 0;
+
+err_free:
+	bnge_dev_mem_free(bn, dm);
 	return rc;
 }
 
+/* Move the built memory @dm into bn and the NQs. The previous datapath must be
+ * closed and its memory unpublished, the counts in bd must be those of @dm,
+ * and NQ0 must be suspended, because it gets the CQs and stats of channel 0.
+ * @dm is empty afterwards.
+ */
+static void bnge_dev_mem_publish(struct bnge_net *bn, struct bnge_dev_mem *dm)
+{
+	struct bnge_dev *bd = bn->bd;
+	int i;
+
+	WARN_ON_ONCE(dm->lay.rx_nr_rings != bd->rx_nr_rings ||
+		     dm->lay.tx_nr_rings != bd->tx_nr_rings ||
+		     dm->lay.nq_nr_rings != bd->nq_nr_rings);
+
+	bn->rx_ring = dm->rx_ring;
+	bn->tx_ring = dm->tx_ring;
+	bn->tx_ring_map = dm->tx_ring_map;
+	bn->grp_info = dm->grp_info;
+	bn->vnic_info = dm->vnic_info;
+	bn->nr_vnics = dm->nr_vnics;
+
+	for (i = 0; i < dm->lay.nq_nr_rings; i++) {
+		struct bnge_nq_ring_info *dst = &bn->bnq_array[i]->nq_ring;
+		struct bnge_nq_ring_info *src = dm->nqr[i];
+
+		if (i < BNGE_FIRST_OPEN_NQ) {
+			/* NQ0 keeps its own ring, which lives from probe on. */
+			dst->cp_ring_arr = src->cp_ring_arr;
+			dst->cp_ring_count = src->cp_ring_count;
+			dst->stats = src->stats;
+			dst->hw_stats_ctx_id = src->hw_stats_ctx_id;
+		} else {
+			*dst = *src;
+		}
+		bn->bnq_array[i]->events = 0;
+	}
+
+	for (i = 0; i < dm->lay.rx_nr_rings; i++)
+		bn->rx_ring[i].bnq->rx_ring = &bn->rx_ring[i];
+
+	for (i = 0; i < dm->lay.tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
+
+		txr->bnq->tx_ring[txr->tx_nq_idx] = txr;
+	}
+
+	kfree(dm->nqr_store);
+	kfree(dm->nqr);
+	memset(dm, 0, sizeof(*dm));
+}
+
+/* Take the published memory out of bn and the NQs and describe it in @dm, so
+ * that bnge_dev_mem_free() can free it. The datapath must be closed. Nothing is
+ * allocated here, so the close cannot fail.
+ */
+static void bnge_dev_mem_unpublish(struct bnge_net *bn,
+				   struct bnge_dev_mem *dm)
+{
+	int i;
+
+	memset(dm, 0, sizeof(*dm));
+	bnge_get_ring_layout(bn->bd, &dm->lay);
+
+	dm->rx_ring = bn->rx_ring;
+	bn->rx_ring = NULL;
+	dm->tx_ring = bn->tx_ring;
+	bn->tx_ring = NULL;
+	dm->tx_ring_map = bn->tx_ring_map;
+	bn->tx_ring_map = NULL;
+	dm->grp_info = bn->grp_info;
+	bn->grp_info = NULL;
+	dm->vnic_info = bn->vnic_info;
+	bn->vnic_info = NULL;
+	dm->nr_vnics = bn->nr_vnics;
+	bn->nr_vnics = 0;
+	dm->nqr = bn->live_nqr;
+
+	for (i = 0; i < bn->nq_max; i++) {
+		bn->bnq_array[i]->rx_ring = NULL;
+		memset(bn->bnq_array[i]->tx_ring, 0,
+		       sizeof(bn->bnq_array[i]->tx_ring));
+	}
+}
+
 static void bnge_tx_disable(struct bnge_net *bn)
 {
 	struct bnge_tx_ring_info *txr;
@@ -3151,8 +3163,9 @@ static int bnge_open_core(struct bnge_net *bn)
 {
 	struct bnge_nq_ring_info *nqr0 = &bn->nq0->nq_ring;
 	struct bnge_dev *bd = bn->bd;
+	struct bnge_dev_mem dm = {};
 	unsigned int vector0;
-	int rc;
+	int i, rc;
 
 	vector0 = bd->irq_tbl[nqr0->ring_struct.map_idx].vector;
 
@@ -3164,6 +3177,13 @@ static int bnge_open_core(struct bnge_net *bn)
 		return rc;
 	}
 
+	bnge_get_ring_layout(bd, &dm.lay);
+	rc = bnge_dev_mem_build(bn, &dm);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
+		goto err_if_change;
+	}
+
 	disable_irq(vector0);
 	cancel_work_sync(&bn->nq0_work);
 
@@ -3173,11 +3193,18 @@ static int bnge_open_core(struct bnge_net *bn)
 	 */
 	WRITE_ONCE(bn->sp_event, 0);
 
-	rc = bnge_alloc_core(bn);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_alloc_core err: %d\n", rc);
-		goto err_nq0_resume;
-	}
+	/* NQ0 is quiet now, so it can take the CQs and stats of channel 0. */
+	bnge_dev_mem_publish(bn, &dm);
+
+	/* Direct recycling ties a page pool to the NAPI of its NQ. The rings
+	 * were built before they were published to the NQs, so it starts here.
+	 */
+	for (i = 0; i < bd->rx_nr_rings; i++)
+		bnge_enable_rx_page_pool(&bn->rx_ring[i]);
+
+	bn->tx_wake_thresh = max(bn->tx_ring_size / 2, BNGE_MIN_TX_DESC_CNT);
+	bnge_init_stats(bn);
+	bnge_init_vnics(bn);
 
 	bnge_init_napi(bn);
 	rc = bnge_request_irq(bn);
@@ -3186,9 +3213,9 @@ static int bnge_open_core(struct bnge_net *bn)
 		goto err_del_napi;
 	}
 
-	rc = bnge_init_nic(bn);
+	rc = bnge_init_chip(bn);
 	if (rc) {
-		netdev_err(bn->netdev, "bnge_init_nic err: %d\n", rc);
+		netdev_err(bn->netdev, "bnge_init_chip err: %d\n", rc);
 		goto err_free_irq;
 	}
 
@@ -3226,11 +3253,12 @@ static int bnge_open_core(struct bnge_net *bn)
 	bnge_free_irq(bn);
 err_del_napi:
 	bnge_del_napi(bn);
-	bnge_free_core(bn);
-err_nq0_resume:
+	bnge_dev_mem_unpublish(bn, &dm);
+	bnge_dev_mem_free(bn, &dm);
 	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
 	bnge_nq0_poll(bn);
 	enable_irq(vector0);
+err_if_change:
 	bnge_hwrm_if_change(bd, false);
 	return rc;
 }
@@ -3459,6 +3487,7 @@ static void bnge_close_core(struct bnge_net *bn)
 {
 	struct bnge_filter_base *fltr;
 	struct bnge_dev *bd = bn->bd;
+	struct bnge_dev_mem dm;
 
 	bnge_tx_disable(bn);
 
@@ -3491,11 +3520,15 @@ static void bnge_close_core(struct bnge_net *bn)
 	clear_bit(BNGE_STATE_STATS_ENABLE, &bn->state);
 	spin_unlock_bh(&bn->stats_lock);
 
-	bnge_free_all_rings_bufs(bn);
+	bnge_free_tx_skbs(bn);
 	bnge_free_irq(bn);
 	bnge_del_napi(bn);
 
-	bnge_free_core(bn);
+	/* Free non-user filters only */
+	bnge_free_ntp_fltrs(bn, true);
+
+	bnge_dev_mem_unpublish(bn, &dm);
+	bnge_dev_mem_free(bn, &dm);
 }
 
 static int bnge_close(struct net_device *dev)
@@ -3521,7 +3554,7 @@ static void bnge_get_queue_stats_rx(struct net_device *dev, int i,
 	struct bnge_nq_ring_info *nqr;
 	u64 *sw;
 
-	if (!bn->bnq_array)
+	if (!test_bit(BNGE_STATE_OPEN, &bn->bd->state))
 		return;
 
 	nqr = &bn->bnq_array[i]->nq_ring;
@@ -3549,7 +3582,7 @@ static void bnge_get_queue_stats_tx(struct net_device *dev, int i,
 	struct bnge_nq_info *bnq;
 	u64 *sw;
 
-	if (!bn->tx_ring)
+	if (!test_bit(BNGE_STATE_OPEN, &bn->bd->state))
 		return;
 
 	bnq = bn->tx_ring[bn->tx_ring_map[i]].bnq;
@@ -4024,6 +4057,8 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 	bn->rx_ring_size = BNGE_DEFAULT_RX_RING_SIZE;
 	bn->tx_ring_size = BNGE_DEFAULT_TX_RING_SIZE;
 	bn->rx_dir = DMA_FROM_DEVICE;
+	bn->rx_offset = BNGE_RX_OFFSET;
+	bn->rx_dma_offset = BNGE_RX_DMA_OFFSET;
 
 	netdev_rss_key_fill(bn->rss_hash_key, sizeof(bn->rss_hash_key));
 	bn->rss_hash_key_updated = true;
@@ -4051,10 +4086,16 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 
 	netdev->request_ops_lock = true;
 
+	rc = bnge_create_nqs(bn);
+	if (rc) {
+		bnge_err(bd, "NQ setup failed rc: %d\n", rc);
+		goto err_free_port_stats;
+	}
+
 	rc = bnge_nq0_init(bn);
 	if (rc) {
 		bnge_err(bd, "NQ0 init failed rc: %d\n", rc);
-		goto err_free_port_stats;
+		goto err_destroy_nqs;
 	}
 
 	rc = register_netdev(netdev);
@@ -4067,6 +4108,8 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 
 err_uninit_nq0:
 	bnge_nq0_uninit(bn);
+err_destroy_nqs:
+	bnge_destroy_nqs(bn);
 err_free_port_stats:
 	bnge_free_port_stats(bn);
 err_free_nq0_wq:
@@ -4091,6 +4134,7 @@ void bnge_netdev_free(struct bnge_dev *bd)
 
 	/* NQ0 can queue sp_task; destroy it before the timer and workqueue */
 	bnge_nq0_uninit(bn);
+	bnge_destroy_nqs(bn);
 	destroy_workqueue(bn->nq0_wq);
 
 	bnge_free_ntp_fltrs(bn, false);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
index 0ac455c0ccb8..07898fa55956 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -291,6 +291,45 @@ enum bnge_sp_event {
 #define BNGE_NTP_FLTR_HASH_SIZE	512
 #define BNGE_NTP_FLTR_HASH_MASK	(BNGE_NTP_FLTR_HASH_SIZE - 1)
 
+/* Ring counts of a channel layout. struct bnge_dev holds the counts of the
+ * layout in use.
+ */
+struct bnge_ring_layout {
+	u16	rx_nr_rings;
+	u16	tx_nr_rings_per_tc;
+	u16	tx_nr_rings;
+	u16	tx_nr_rings_xdp;
+	u16	nq_nr_rings;
+	bool	shared;
+};
+
+/* The datapath memory of one layout: the ring arrays, their links to the NQs
+ * and every descriptor ring, page pool and RX buffer the rings use. It is
+ * built in full before bnge_dev_mem_publish() moves it into struct bnge_net
+ * and the NQs, so it can be built while another layout still runs, and a
+ * failed allocation changes nothing. bnge_dev_mem_unpublish() takes it out
+ * again at close.
+ */
+struct bnge_dev_mem {
+	struct bnge_ring_layout		lay;
+	struct bnge_rx_ring_info	*rx_ring;
+	struct bnge_tx_ring_info	*tx_ring;
+	u16				*tx_ring_map;
+	struct bnge_ring_grp_info	*grp_info;
+	struct bnge_vnic_info		*vnic_info;
+	int				nr_vnics;
+	/* Per NQ: its descriptor ring (data NQs only), its CQs and the ring
+	 * stats. Entry i belongs to bn->bnq_array[i].
+	 */
+	struct bnge_nq_ring_info	**nqr;
+	/* Backing store of @nqr while not published; NULL when @nqr points
+	 * into the NQs (bn->live_nqr).
+	 */
+	struct bnge_nq_ring_info	*nqr_store;
+	/* @nqr was allocated by bnge_dev_mem_build() and is freed with @dm */
+	bool				own_nqr;
+};
+
 struct bnge_net {
 	struct bnge_dev		*bd;
 	struct net_device	*netdev;
@@ -311,7 +350,7 @@ struct bnge_net {
 	u32			tx_ring_mask;
 	u16			tx_nr_pages;
 
-	/* NQs and Completion rings */
+	/* Completion rings. NQs use BNGE_NQ_RING_ENTRIES instead. */
 	u32			cp_ring_size;
 	u32			cp_ring_mask;
 	u32			cp_bit;
@@ -326,6 +365,12 @@ struct bnge_net {
 	/* Lives from probe to remove. bnq_array[0] points to it. */
 	struct bnge_nq_info		*nq0;
 	struct bnge_nq_info		**bnq_array;
+	/* NQ structures allocated; the first bd->nq_nr_rings are in use. */
+	u16				nq_max;
+	/* &bnq_array[i]->nq_ring for every NQ, so that the close can describe
+	 * the published memory as a struct bnge_dev_mem without allocating.
+	 */
+	struct bnge_nq_ring_info	**live_nqr;
 
 	struct bnge_rx_ring_info	*rx_ring;
 	struct bnge_tx_ring_info	*tx_ring;
@@ -448,6 +493,10 @@ void bnge_set_ring_params(struct bnge_dev *bd);
 #define SW_TXBD_RING_SIZE		(sizeof(struct bnge_sw_tx_bd) * TX_DESC_CNT)
 #define HW_TXBD_RING_SIZE		(sizeof(struct tx_bd) * TX_DESC_CNT)
 #define HW_CMPD_RING_SIZE		(sizeof(struct tx_cmp) * CP_DESC_CNT)
+/* Every NQ has a fixed size, independent of the RX/TX/CQ ring sizes. */
+#define BNGE_NQ_RING_ENTRIES		4096
+#define BNGE_NQ_RING_MASK		(BNGE_NQ_RING_ENTRIES - 1)
+#define BNGE_NQ_NR_PAGES		DIV_ROUND_UP(BNGE_NQ_RING_ENTRIES, CP_DESC_CNT)
 #define BNGE_MAX_RX_DESC_CNT		(RX_DESC_CNT * MAX_RX_PAGES - 1)
 #define BNGE_MAX_RX_DESC_CNT_JUM_ENA	(RX_DESC_CNT * MAX_RX_PAGES_AGG_ENA - 1)
 #define BNGE_MAX_RX_JUM_DESC_CNT	(RX_DESC_CNT * MAX_RX_AGG_PAGES - 1)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 48863fad0662..f3bcb4c7e906 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -14,6 +14,7 @@
 #include "bnge_resc.h"
 #include "bnge_vnic.h"
 #include "bnge_filter.h"
+#include "bnge_txrx.h"
 
 static u16 bnge_get_max_func_irqs(struct bnge_dev *bd)
 {
@@ -50,6 +51,16 @@ static u16 bnge_l2_nq_limit(struct bnge_dev *bd)
 	return vectors > hold ? vectors - hold : 0;
 }
 
+/* Number of NQ structures to keep: the most NQs L2 can ever use. RoCE holds
+ * some vectors now, but gives them back when it unloads or is disabled, so
+ * the structures are sized for all of them. An NQ that is not in use has no
+ * IRQ, no memory and no ring map.
+ */
+u16 bnge_max_nqs(struct bnge_dev *bd)
+{
+	return bnge_avail_vectors(bd);
+}
+
 /* NQ0 owns slot 0. The data NQs are anchored at the top of the usable
  * vectors, so RoCE grows up from slot 1 and L2 grows down without either
  * having to move an IRQ the other already holds.
@@ -315,6 +326,17 @@ static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
 	return ch;
 }
 
+/* The counts of the layout in use. */
+void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay)
+{
+	lay->rx_nr_rings = bd->rx_nr_rings;
+	lay->tx_nr_rings_per_tc = bd->tx_nr_rings_per_tc;
+	lay->tx_nr_rings_xdp = bd->tx_nr_rings_xdp;
+	lay->tx_nr_rings = bd->tx_nr_rings;
+	lay->nq_nr_rings = bd->nq_nr_rings;
+	lay->shared = !!(bd->flags & BNGE_EN_SHARED_CHNL);
+}
+
 /* Fewest usable vectors (K) that let L2 load, plus RoCE when it is enabled.
  * With fewer than that RoCE cannot load, and with none the probe fails.
  */
@@ -367,6 +389,31 @@ int bnge_alloc_irqs(struct bnge_dev *bd)
 	return 0;
 }
 
+/* Drop the affinity hint and its mask. It must go before free_irq(). */
+void bnge_irq_clear_affinity(struct bnge_irq *irq)
+{
+	if (!irq->have_cpumask)
+		return;
+
+	irq_update_affinity_hint(irq->vector, NULL);
+	free_cpumask_var(irq->cpu_mask);
+	irq->have_cpumask = 0;
+}
+
+/* Name shown in /proc/interrupts for NQ @nq_id. Data NQs are requested at
+ * open and carry the netdev name. NQ0 is requested at probe, before the
+ * netdev has a name, so the PCI name tells the functions apart.
+ */
+void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id)
+{
+	if (!nq_id)
+		snprintf(irq->name, sizeof(irq->name), "bnge-%s-nq0",
+			 pci_name(bd->pdev));
+	else
+		snprintf(irq->name, sizeof(irq->name), "%s-%d",
+			 bd->netdev->name, nq_id);
+}
+
 void bnge_free_irqs(struct bnge_dev *bd)
 {
 	pci_free_irq_vectors(bd->pdev);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index f300e55ab6e1..9b3a1ba6756a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -50,12 +50,10 @@ struct bnge_hw_rings {
 	u16 rss_ctx;
 };
 
-/* "TXRX", 2 hypens, plus maximum integer */
+/* "<ifname>-<nq>" for data NQs, "bnge-<pci>-nq0" for NQ0 */
 #define BNGE_IRQ_NAME_EXTRA	17
 struct bnge_irq {
-	irq_handler_t	handler;
 	unsigned int	vector;
-	u8		requested:1;
 	u8		have_cpumask:1;
 	char		name[IFNAMSIZ + BNGE_IRQ_NAME_EXTRA];
 	cpumask_var_t	cpu_mask;
@@ -81,6 +79,10 @@ bool bnge_rss_ctx_capable(struct bnge_dev *bd);
 int bnge_reserve_nq(struct bnge_dev *bd);
 int bnge_reserve_resources(struct bnge_dev *bd);
 void bnge_disable_roce(struct bnge_dev *bd);
+u16 bnge_max_nqs(struct bnge_dev *bd);
+void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay);
+void bnge_irq_clear_affinity(struct bnge_irq *irq);
+void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id);
 int bnge_aux_alloc_msix(struct bnge_dev *bd);
 
 static inline u32
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
index 67d8f73621d8..0ab7a550bef2 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
@@ -423,21 +423,18 @@ int bnge_alloc_ctx_mem(struct bnge_dev *bd)
 	return 0;
 }
 
-void bnge_init_ring_struct(struct bnge_net *bn)
+/* Describe the descriptor memory of the RX, aggregation and TX rings of @dm.
+ * It walks the ring arrays of @dm and not the NQs, so it also works on memory
+ * that is not published yet.
+ */
+void bnge_init_ring_struct(struct bnge_net *bn, struct bnge_dev_mem *dm)
 {
-	struct bnge_dev *bd = bn->bd;
-	int i, j;
-
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_info *bnq = bn->bnq_array[i];
-		struct bnge_ring_mem_info *rmem;
-		struct bnge_rx_ring_info *rxr;
-		struct bnge_tx_ring_info *txr;
-		struct bnge_ring_struct *ring;
+	struct bnge_ring_mem_info *rmem;
+	struct bnge_ring_struct *ring;
+	int i;
 
-		rxr = bnq->rx_ring;
-		if (!rxr)
-			goto skip_rx;
+	for (i = 0; i < dm->lay.rx_nr_rings; i++) {
+		struct bnge_rx_ring_info *rxr = &dm->rx_ring[i];
 
 		ring = &rxr->rx_ring_struct;
 		rmem = &ring->ring_mem;
@@ -456,17 +453,18 @@ void bnge_init_ring_struct(struct bnge_net *bn)
 		rmem->dma_arr = rxr->rx_agg_desc_mapping;
 		rmem->vmem_size = SW_RXBD_AGG_RING_SIZE * bn->rx_agg_nr_pages;
 		rmem->vmem = (void **)&rxr->rx_agg_buf_ring;
+	}
 
-skip_rx:
-		bnge_for_each_nq_tx(j, bnq, txr) {
-			ring = &txr->tx_ring_struct;
-			rmem = &ring->ring_mem;
-			rmem->nr_pages = bn->tx_nr_pages;
-			rmem->page_size = HW_TXBD_RING_SIZE;
-			rmem->pg_arr = (void **)txr->tx_desc_ring;
-			rmem->dma_arr = txr->tx_desc_mapping;
-			rmem->vmem_size = SW_TXBD_RING_SIZE * bn->tx_nr_pages;
-			rmem->vmem = (void **)&txr->tx_buf_ring;
-		}
+	for (i = 0; i < dm->lay.tx_nr_rings; i++) {
+		struct bnge_tx_ring_info *txr = &dm->tx_ring[i];
+
+		ring = &txr->tx_ring_struct;
+		rmem = &ring->ring_mem;
+		rmem->nr_pages = bn->tx_nr_pages;
+		rmem->page_size = HW_TXBD_RING_SIZE;
+		rmem->pg_arr = (void **)txr->tx_desc_ring;
+		rmem->dma_arr = txr->tx_desc_mapping;
+		rmem->vmem_size = SW_TXBD_RING_SIZE * bn->tx_nr_pages;
+		rmem->vmem = (void **)&txr->tx_buf_ring;
 	}
 }
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.h b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.h
index bb0c79a1ee60..22e27b85bed9 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.h
@@ -7,6 +7,7 @@
 struct bnge_ctx_mem_type;
 struct bnge_dev;
 struct bnge_net;
+struct bnge_dev_mem;
 
 #define PTU_PTE_VALID             0x1UL
 #define PTU_PTE_LAST              0x2UL
@@ -197,6 +198,6 @@ int bnge_alloc_ring(struct bnge_dev *bd, struct bnge_ring_mem_info *rmem);
 void bnge_free_ring(struct bnge_dev *bd, struct bnge_ring_mem_info *rmem);
 int bnge_alloc_ctx_mem(struct bnge_dev *bd);
 void bnge_free_ctx_mem(struct bnge_dev *bd);
-void bnge_init_ring_struct(struct bnge_net *bn);
+void bnge_init_ring_struct(struct bnge_net *bn, struct bnge_dev_mem *dm);
 
 #endif /* _BNGE_RMEM_H_ */
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
index ca4b488a27f7..0cec7f16417d 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
@@ -33,12 +33,10 @@ irqreturn_t bnge_msix(int irq, void *dev_instance)
 {
 	struct bnge_nq_info *bnq = dev_instance;
 	struct bnge_nq_ring_info *nqr;
-	struct bnge_net *bn;
 	u32 cons;
 
-	bn = bnq->bn;
 	nqr = &bnq->nq_ring;
-	cons = RING_CMP(bn, nqr->nq_raw_cons);
+	cons = NQ_RING_CMP(nqr->nq_raw_cons);
 
 	prefetch(&nqr->desc_ring[CP_RING(cons)][CP_IDX(cons)]);
 	napi_schedule(&bnq->napi);
@@ -1357,10 +1355,10 @@ int bnge_napi_poll(struct napi_struct *napi, int budget)
 	while (1) {
 		u16 type;
 
-		cons = RING_CMP(bn, raw_cons);
+		cons = NQ_RING_CMP(raw_cons);
 		nqcmp = &nqr->desc_ring[CP_RING(cons)][CP_IDX(cons)];
 
-		if (!NQ_CMP_VALID(bn, nqcmp, raw_cons)) {
+		if (!NQ_CMP_VALID(nqcmp, raw_cons)) {
 			if (nqr->has_more_work)
 				break;
 
@@ -1423,12 +1421,12 @@ void bnge_nq0_poll(struct bnge_net *bn)
 	u32 raw_cons = nqr->nq_raw_cons;
 
 	while (1) {
-		u32 cons = RING_CMP(bn, raw_cons);
+		u32 cons = NQ_RING_CMP(raw_cons);
 		struct nqe_cn *nqcmp;
 		u16 type;
 
 		nqcmp = &nqr->desc_ring[CP_RING(cons)][CP_IDX(cons)];
-		if (!NQ_CMP_VALID(bn, nqcmp, raw_cons))
+		if (!NQ_CMP_VALID(nqcmp, raw_cons))
 			break;
 
 		/* The valid test of the entry must be done first before
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
index a99063bad8d8..a9fe348533c3 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
@@ -86,8 +86,9 @@ static inline void bnge_db_write_relaxed(struct bnge_net *bn,
 	(!!((agg)->rx_agg_cmp_v & cpu_to_le32(RX_AGG_CMP_V)) ==	\
 	 !((raw_cons) & (bn)->cp_bit))
 
-#define NQ_CMP_VALID(bn, nqcmp, raw_cons)				\
-	(!!((nqcmp)->v & cpu_to_le32(NQ_CN_V)) == !((raw_cons) & (bn)->cp_bit))
+#define NQ_CMP_VALID(nqcmp, raw_cons)					\
+	(!!((nqcmp)->v & cpu_to_le32(NQ_CN_V)) ==			\
+	 !((raw_cons) & BNGE_NQ_RING_ENTRIES))
 
 #define TX_CMP_TYPE(txcmp)					\
 	(le32_to_cpu((txcmp)->tx_cmp_flags_type) & CMP_TYPE)
@@ -108,6 +109,7 @@ static inline void bnge_db_write_relaxed(struct bnge_net *bn,
 #define NEXT_RAW_CMP(idx)	ADV_RAW_CMP(idx, 1)
 #define RING_CMP(bn, idx)	((idx) & (bn)->cp_ring_mask)
 #define NEXT_CMP(bn, idx)	RING_CMP(bn, ADV_RAW_CMP(idx, 1))
+#define NQ_RING_CMP(idx)	((idx) & BNGE_NQ_RING_MASK)
 
 #define RX_CMP_ITYPES(rxcmp)					\
 	(le32_to_cpu((rxcmp)->rx_cmp_len_flags_type) & RX_CMP_FLAGS_ITYPES_MASK)
-- 
2.52.0

