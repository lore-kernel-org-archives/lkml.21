Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573186;
	b=soHeDyDgDWrLvZpLq6p541XMZEFz3f4uG9phiN6ITi5i8FfInJhzav7D0GxPFDFMxHt9
	 bgtq5q95N+dgYMJUJmg8Z0+F+st6xAlfYgllqieBui3lfNVEg6y/WmoKcWnUhBBWhcSqZ
	 PWCEypPI5RQa1O4mcnTPvjON25gIy8dHx5WeQ+D9kxsMAknbGl0II1Z5wgEz9wjhwAlY3
	 lTXZCaigzTQUr6f88fll4Dw0O49NuDl47hsaNKlC/utSdk+dXYCf29syn3PKyRq3HlPWS
	 madsjTHWKpodAaVk0U9Mgxc1rc7xJLtWVsAntDn7yIJVIAD7WTgeGGpsnkz7hTkgPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573186;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=J8kYDHiX1ER3tUwTkoTktYa61xDT4KVDjtRanGm+xQk=;
	b=d78HxevcHaQnQk+dDk8CzQjDrySUf724f49M8VxDBB34mufO5mkUrKODFMPyfwJaIO7W
	 3sJKHDWuCrd2NDfRHCm+EUe26tQToMvu+CNCg0MwVcNKwpusC3/SOAZPiIxg0ZKmtLWa4
	 Gfrt2kiugeb9huKtv1Zavp+sadzwy2qjwRogRcLC5tkGavFE4CtG0wvUj95qLsQYMT2md
	 KPa90IT+P7Lp26CmeA6qL+E5Rkp1fCzHBoWh84DLz1agsbsF6O+sinZEw7NcLJyVzmREG
	 W7gwM9Et9Jd1fzZlzDkKUMnppovAoMRTKcmtbkk4HhDXqL0eE+1iXsUGncO4MMkGCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Meb5ZzHG;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF34D606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF34D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Meb5ZzHG
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1111155b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:53:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573184; x=1798177984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8kYDHiX1ER3tUwTkoTktYa61xDT4KVDjtRanGm+xQk=;
        b=KFZGRadl2xRune8yrvs6JFvbc9rdRzhEn+qFotUPnz33G7KOBzONXHaPDIbBdJf69O
         kWoGnMWGcbmu0p5LsLgK4f4xt503LD5IcAoSReiY7MTOWr+Umfapli0K6vvljrOI/4dz
         ZXanDbIAnfo3rvpyEP3pbORXfgZHJqb99dZCbiLf9DrV+iYZG6z6ISU3s0lSI+92dfwV
         FnS3MONCZtXbHUPzGnJ09di39tZ5nh7B3rtx2ON8qa8yr6SZDkX20Ic2CeabnadOB+jB
         TUe2taE8b0Sb6zs/cixiDAHyhXRiCh0CCSATNUjCK4QAlq2FCnvbD4k9t7X0p3Uur+Zr
         rH9w==
X-Forwarded-Encrypted: i=1; AL+hErH5LM6SRpBGwgnoIDh2KTGskNLZ+hXNtIZFPY4/jyay7oo8n1jSq406O2fiu9BmfUUqgnsEBjBA/aZ7+lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH22bHYt/4w5/JH8wdPE5F1o1PV4AChHsNPRtF5/2ZRkzvX7CMz
	JqtwgY8Tw15pL75d584bc6zeHQClwUw31lzu64v3+xpDGOwhnZ0SCzK7FyidI/FMb7ssfsfmFgI
	dSRb7IJDfGnQynJAtF9W+ZsNLQpBEj6JtHs96peBSGgSlWBDyXCxvscCDlMbDgkHC1QNXH+x2rF
	tXwQAge09ymL3iCOjt+FmJQIHATDgnA/MmpEuRMDy4aQ0VYrd0nLbnNm8goP3eJAQBT4SW1ysn6
	E50v4gg1qlALhZLGA==
X-Gm-Gg: AZFdTZcJGuQMlZL/qsbDuSm5/KsqwjcYUEvNyWlKpSUuE6TkRC3EhWJNk9fco0d5Aq8
	QBpUlQzn/7yXV+K5dpl3QPcMXr/2SsJqpdNTe8oWwR3Mp9r3y+R34tNuLIO5HxkU7/hpyPE4K8D
	Da6/LXdOH1LUoZVYVpEkJM0+XA0AjxZJeYUV4jxgxXF+mbYWiQXsQ/ZSD/j8uThevRfPHB4hv2e
	+AGuxOpPL/iTqwQxdzwQXv4RvYjqTnAE4hWQG6LvYqixaTo+Apq3a/2Nk3/cR9rkm2GPKbwR6b0
	nUUEZwb7G9p1grm0ewZa4USpDO6dvbO/KRGudxL9/V/8iryIIHHmf2/TRR7UMcliRNuTRZ64id4
	qld2A0PlMjeOx0qa86wyer7TnWqGNJAnxLoICVlAUne/n1dbDYbDr2Z4JR+o5IL6+Y5c9iANlG1
	jLXFR0VRuq1qC05T8hFc4hm/od49lV7W2ITR5FbwWTcw==
X-Received: by 2002:a17:90b:540d:b0:3b9:3017:2b58 with SMTP id 98e67ed59e1d1-3b9702571femr3171470a91.44.1797573184222;
        Thu, 17 Dec 2026 21:53:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b95d843d56sm2418581a91.4.2026.12.17.21.53.03
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:53:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53b32627eso23848145ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573182; x=1798177982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8kYDHiX1ER3tUwTkoTktYa61xDT4KVDjtRanGm+xQk=;
        b=Meb5ZzHGXRUscHcLL6a6rLGOQK9J7Dn8iFGhz5oXBjAwWHcHGcmZkT0hhECjeR1wb4
         Q/DptuCfjUkknoWeTca5RiArWyWY83dBu7KsPiEzyt9Ng2NSlgGS1nKnFOSGxv9HDZrA
         1n8I63n6aZ4/a++/eN0uzI/xy2PaCnp9DgB08=
X-Forwarded-Encrypted: i=1; AL+hErET3WvggNUOarpfRoSPvC5hjWpml6NdKKMFD9rOk615aNNkXrG5sdLQEwPl8uDYYwvK+6HGYfoZVCbT8RM=@vger.kernel.org
X-Received: by 2002:a17:902:d4c4:b0:2f5:3278:9d2 with SMTP id d9443c01a7336-2f548c78365mr43525735ad.25.1797573182240;
        Thu, 17 Dec 2026 21:53:02 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f5:3278:9d2 with SMTP id d9443c01a7336-2f548c78365mr43525435ad.25.1797573181652;
        Thu, 17 Dec 2026 21:53:01 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:01 -0800 (PST)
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
Subject: [PATCH net-next v2 5/8] bnge: keep NQs across open and close
Date: Fri, 18 Dec 2026 11:22:22 +0530
Message-ID: <20261218055227.1230321-6-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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

Open creates the NQ structures and close frees them, so a handler can
meet a freed context and every channel-count change has to re-create
them. Allocate the NQ structs once at probe in bnge_build_nq_array() and
free them at remove in bnge_destroy_nq_array(); NQ0 was a separate
allocation before and is now bnq_array[0] in the same block. Size the
array to bnge_max_nqs() -- the ceiling L2 can reach -- so a channel-count
change never has to re-create it; only the SR-IOV path, which changes the
vector pool, does.

With NQ0 being bnq_array[0], the separate bn->nq0 pointer is redundant;
drop it and use bn->bnq_array[0] (and bnq->index == 0 to identify NQ0).

Only the descriptor memory of the data NQs stays per open. Because the
structs now persist, open restarts each data NQ from a clean state -- in
particular the NQ consumer index is zeroed, so completions from the new
firmware ring are not hidden by a value left from the last run. The stats
paths test the open state instead of the NQ array, which is now always
present.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   2 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 202 ++++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   3 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  10 +
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   1 +
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |  12 +-
 6 files changed, 129 insertions(+), 101 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index 64853c651e74..a3067488b878 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -352,7 +352,7 @@ static void bnge_get_ethtool_stats(struct net_device *dev,
 	u32 tpa_stats;
 	u32 i, j = 0;
 
-	if (!bn->bnq_array) {
+	if (!test_bit(BNGE_STATE_OPEN, &bd->state)) {
 		j += bnge_get_num_ring_stats(bd);
 		goto skip_ring_stats;
 	}
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index c70716d540a5..56f5ed28bba3 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -589,6 +589,47 @@ static int bnge_alloc_nqs(struct bnge_net *bn)
 	return rc;
 }
 
+/* Allocate the NQ pointer array and the NQ structs, NQ0 (bnq_array[0])
+ * included. They live from probe to remove; their descriptor memory is
+ * allocated per open. Keeping them means a handler never meets a freed context.
+ */
+static int bnge_build_nq_array(struct bnge_net *bn)
+{
+	int i, size, arr_size, nq_max;
+	struct bnge_dev *bd = bn->bd;
+	void *bnq;
+
+	/* Keep an NQ for every vector L2 may ever use, so that a channel
+	 * change never has to create one. bnge_max_nqs() is the ceiling L2 can
+	 * reach, so only the SR-IOV path, which changes the vector pool, ever
+	 * re-creates these. Only the first bd->nq_nr_rings are in use.
+	 */
+	nq_max = bnge_max_nqs(bd);
+	arr_size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info *) * nq_max);
+	size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info));
+	bnq = kvzalloc(arr_size + size * nq_max, GFP_KERNEL);
+	if (!bnq)
+		return -ENOMEM;
+
+	bn->bnq_array = bnq;
+	bnq += arr_size;
+	for (i = 0; i < nq_max; i++) {
+		bn->bnq_array[i] = bnq;
+		bn->bnq_array[i]->index = i;
+		bn->bnq_array[i]->bn = bn;
+		bn->bnq_array[i]->nq_ring.ring_struct.fw_ring_id =
+			INVALID_HW_RING_ID_32BIT;
+		bnq += size;
+	}
+	return 0;
+}
+
+static void bnge_destroy_nq_array(struct bnge_net *bn)
+{
+	kvfree(bn->bnq_array);
+	bn->bnq_array = NULL;
+}
+
 static void bnge_free_cp_rings(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
@@ -1215,16 +1256,16 @@ static int bnge_init_ring_grps(struct bnge_net *bn)
 	}
 	/* NQ0 stays allocated in FW across open/close */
 	bn->grp_info[0].nq_fw_ring_id =
-		(u16)bn->nq0->nq_ring.ring_struct.fw_ring_id;
+		(u16)bn->bnq_array[0]->nq_ring.ring_struct.fw_ring_id;
 
 	return 0;
 }
 
 static void bnge_nq0_clear_rings(struct bnge_net *bn)
 {
-	bn->nq0->rx_ring = NULL;
-	memset(bn->nq0->tx_ring, 0, sizeof(bn->nq0->tx_ring));
-	bn->nq0->events = 0;
+	bn->bnq_array[0]->rx_ring = NULL;
+	memset(bn->bnq_array[0]->tx_ring, 0, sizeof(bn->bnq_array[0]->tx_ring));
+	bn->bnq_array[0]->events = 0;
 }
 
 static void bnge_free_core(struct bnge_net *bn)
@@ -1248,34 +1289,28 @@ static void bnge_free_core(struct bnge_net *bn)
 	kfree(bn->rx_ring);
 	bn->rx_ring = NULL;
 	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnq_array);
-	bn->bnq_array = NULL;
 }
 
 static int bnge_alloc_core(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
-	int i, j, size, arr_size;
+	int i, j;
 	int rc = -ENOMEM;
-	void *bnq;
 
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
+	/* The NQ structs persist across open and close (bnge_build_nq_array()).
+	 * Start each data NQ from a clean state so a value left from the last
+	 * open -- above all the NQ consumer index -- cannot carry over.
+	 */
 	bnge_for_each_open_nq(i, bd) {
-		bn->bnq_array[i] = bnq;
-		bn->bnq_array[i]->index = i;
-		bn->bnq_array[i]->bn = bn;
-		bnq += size;
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
+
+		memset(&bnq->nq_ring, 0, sizeof(bnq->nq_ring));
+		bnq->nq_ring.ring_struct.fw_ring_id = INVALID_HW_RING_ID_32BIT;
+		bnq->rx_ring = NULL;
+		memset(bnq->tx_ring, 0, sizeof(bnq->tx_ring));
+		bnq->events = 0;
+		bnq->in_reset = false;
+		bnq->tx_fault = false;
 	}
 
 	bn->rx_ring = kzalloc_objs(struct bnge_rx_ring_info, bd->rx_nr_rings);
@@ -1390,8 +1425,6 @@ static int bnge_alloc_core(struct bnge_net *bn)
 	bn->rx_ring = NULL;
 err_free_bnq:
 	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnq_array);
-	bn->bnq_array = NULL;
 	return rc;
 }
 
@@ -1424,14 +1457,11 @@ static void bnge_db_cq(struct bnge_net *bn, struct bnge_db_info *db, u32 idx)
 		    DB_RING_IDX(db, idx), db->doorbell);
 }
 
-static int bnge_cp_num_to_irq_num(struct bnge_net *bn, int n)
+/* IRQ vector of NQ @bnq. */
+static unsigned int bnge_nq_vector(struct bnge_net *bn,
+				   struct bnge_nq_info *bnq)
 {
-	struct bnge_nq_info *bnq = bn->bnq_array[n];
-	struct bnge_nq_ring_info *nqr;
-
-	nqr = &bnq->nq_ring;
-
-	return nqr->ring_struct.map_idx;
+	return bn->bd->irq_tbl[bnq->nq_ring.ring_struct.map_idx].vector;
 }
 
 static void bnge_init_cp_rings(struct bnge_net *bn)
@@ -2259,9 +2289,9 @@ static void bnge_disable_int(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnq_array)
-		return;
-
+	/* The NQ structs persist; the per-ring fw_ring_id check below skips
+	 * any NQ that has no firmware ring, so no bnq_array guard is needed.
+	 */
 	for (i = 0; i < bd->nq_nr_rings; i++) {
 		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
@@ -2281,11 +2311,8 @@ static void bnge_disable_int_sync(struct bnge_net *bn)
 	int i;
 
 	bnge_disable_int(bn);
-	for (i = 0; i < bd->nq_nr_rings; i++) {
-		int map_idx = bnge_cp_num_to_irq_num(bn, i);
-
-		synchronize_irq(bd->irq_tbl[map_idx].vector);
-	}
+	for (i = 0; i < bd->nq_nr_rings; i++)
+		synchronize_irq(bnge_nq_vector(bn, bn->bnq_array[i]));
 }
 
 static void bnge_enable_int(struct bnge_net *bn)
@@ -2611,16 +2638,18 @@ static void bnge_free_cpu_rmap(struct bnge_net *bn)
 	free_irq_cpu_rmap(rmap);
 }
 
+/* IRQ vector of NQ0. NQ0 always owns the same slot, so this never changes. */
+static unsigned int bnge_nq0_vector(struct bnge_net *bn)
+{
+	return bnge_nq_vector(bn, bn->bnq_array[0]);
+}
+
 static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
 {
+	unsigned int vector = bnge_nq0_vector(bn);
 	const struct cpumask *mask;
-	unsigned int vector;
-	u16 map_idx;
 	int rc;
 
-	map_idx = bn->nq0->nq_ring.ring_struct.map_idx;
-	vector = bn->bd->irq_tbl[map_idx].vector;
-
 	mutex_lock(&bn->rmap_lock);
 	/* Prefer the mask reported by the notifier. The IRQ core may still
 	 * hold a newer affinity of NQ0 as a pending move that the applied
@@ -2719,7 +2748,7 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	int rc;
 
 	irq = &bd->irq_tbl[map_idx];
-	handler = bnq == bn->nq0 ? bnge_nq0_msix : bnge_msix;
+	handler = !bnq->index ? bnge_nq0_msix : bnge_msix;
 	bnge_irq_set_nq_name(bd, irq, bnq->index);
 	rc = request_irq(irq->vector, handler, 0, irq->name, bnq);
 	if (rc) {
@@ -2734,7 +2763,7 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	 * NQ0 is requested at probe, when it has no rx_ring yet, and its
 	 * notifier must exist from then on.
 	 */
-	if (bnq->rx_ring || bnq == bn->nq0)
+	if (bnq->rx_ring || !bnq->index)
 		bnge_register_irq_notifier(bn, irq);
 
 	bnge_irq_set_affinity(bd, irq, bnq->index);
@@ -2915,14 +2944,10 @@ static void bnge_init_napi(struct bnge_net *bn)
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		int map_idx;
-
 		bnq = bn->bnq_array[i];
-		map_idx = bnq->nq_ring.ring_struct.map_idx;
 		netif_napi_add_config_locked(bn->netdev, &bnq->napi,
 					     bnge_napi_poll, bnq->index);
-		netif_napi_set_irq_locked(&bnq->napi,
-					  bd->irq_tbl[map_idx].vector);
+		netif_napi_set_irq_locked(&bnq->napi, bnge_nq_vector(bn, bnq));
 	}
 }
 
@@ -2948,40 +2973,35 @@ static void bnge_del_napi(struct bnge_net *bn)
 
 static int bnge_nq0_init(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr;
+	struct bnge_nq_ring_info *nqr0;
 	struct bnge_dev *bd = bn->bd;
-	struct bnge_nq_info *bnq;
+	struct bnge_nq_info *bnq0;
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
-	nqr = &bnq->nq_ring;
+	/* The struct comes from bnge_build_nq_array() and lives from probe. */
+	bnq0 = bn->bnq_array[0];
+	nqr0 = &bnq0->nq_ring;
 
 	/* NQ0 always sits at irq_tbl[0], independent of the aux vector count.
 	 * Its ring size is fixed here; a later change to bn->cp_* must
 	 * re-create NQ0.
 	 */
-	rc = bnge_alloc_nq(bn, bnq);
+	rc = bnge_alloc_nq(bn, bnq0);
 	if (rc)
-		goto err_free_bnq;
+		return rc;
 
-	rc = bnge_nq_request_irq(bn, bnq);
+	rc = bnge_nq_request_irq(bn, bnq0);
 	if (rc)
 		goto err_free_nq;
 
-	rc = bnge_hwrm_nq_alloc(bn, bnq);
+	rc = bnge_hwrm_nq_alloc(bn, bnq0);
 	if (rc)
 		goto err_free_irq;
 
-	rc = bnge_hwrm_set_async_event_cr(bd, nqr->ring_struct.fw_ring_id);
+	rc = bnge_hwrm_set_async_event_cr(bd, nqr0->ring_struct.fw_ring_id);
 	if (rc) {
 		bnge_err(bd, "Failed to set async event completion ring: %d\n",
 			 rc);
@@ -2993,37 +3013,32 @@ static int bnge_nq0_init(struct bnge_net *bn)
 	 * This is the first arm, so keep it last: the unwind above does not
 	 * cancel nq0_work.
 	 */
-	BNGE_DB_NQ_ARM(bd, &nqr->nq_db, nqr->nq_raw_cons);
+	BNGE_DB_NQ_ARM(bd, &nqr0->nq_db, nqr0->nq_raw_cons);
 	return 0;
 
 err_free_hwrm:
-	bnge_hwrm_nq_free(bn, bnq);
+	bnge_hwrm_nq_free(bn, bnq0);
 err_free_irq:
-	bnge_nq_free_irq(bn, bnq);
+	bnge_nq_free_irq(bn, bnq0);
 err_free_nq:
-	bnge_free_nq(bn, bnq);
-err_free_bnq:
-	kfree(bnq);
-	bn->nq0 = NULL;
+	bnge_free_nq(bn, bnq0);
 	return rc;
 }
 
 static void bnge_nq0_quiesce(struct bnge_net *bn)
 {
-	bnge_nq_free_irq(bn, bn->nq0);
+	bnge_nq_free_irq(bn, bn->bnq_array[0]);
 	cancel_work_sync(&bn->nq0_work);
 }
 
 static void bnge_nq0_uninit(struct bnge_net *bn)
 {
-	struct bnge_nq_info *bnq = bn->nq0;
+	struct bnge_nq_info *bnq = bn->bnq_array[0];
 
 	bnge_nq0_quiesce(bn);
 
 	bnge_hwrm_nq_free(bn, bnq);
 	bnge_free_nq(bn, bnq);
-	kfree(bnq);
-	bn->nq0 = NULL;
 }
 
 static int bnge_init_nic(struct bnge_net *bn)
@@ -3119,16 +3134,13 @@ static int bnge_hwrm_if_change(struct bnge_dev *bd, bool up)
  */
 static void bnge_nq0_wq_to_napi(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr = &bn->nq0->nq_ring;
-	struct bnge_dev *bd = bn->bd;
-
 	set_bit(BNGE_STATE_NQ0_NAPI, &bn->state);
-	enable_irq(bd->irq_tbl[nqr->ring_struct.map_idx].vector);
+	enable_irq(bnge_nq0_vector(bn));
 }
 
 static int bnge_open_core(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr0 = &bn->nq0->nq_ring;
+	struct bnge_nq_ring_info *nqr0 = &bn->bnq_array[0]->nq_ring;
 	struct bnge_dev *bd = bn->bd;
 	unsigned int vector0;
 	int rc;
@@ -3417,11 +3429,7 @@ static void bnge_save_ring_stats(struct bnge_net *bn)
  */
 static void bnge_nq0_napi_to_wq(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr = &bn->nq0->nq_ring;
-	struct bnge_dev *bd = bn->bd;
-	unsigned int vector;
-
-	vector = bd->irq_tbl[nqr->ring_struct.map_idx].vector;
+	unsigned int vector = bnge_nq0_vector(bn);
 
 	disable_irq(vector);
 	/* Nothing should be pending; cancel so bnge_nq0_poll() below cannot
@@ -3500,7 +3508,8 @@ static void bnge_get_queue_stats_rx(struct net_device *dev, int i,
 	struct bnge_nq_ring_info *nqr;
 	u64 *sw;
 
-	if (!bn->bnq_array)
+	/* The NQ structs persist across close; read stats only while open. */
+	if (!test_bit(BNGE_STATE_OPEN, &bn->bd->state))
 		return;
 
 	nqr = &bn->bnq_array[i]->nq_ring;
@@ -3528,7 +3537,7 @@ static void bnge_get_queue_stats_tx(struct net_device *dev, int i,
 	struct bnge_nq_info *bnq;
 	u64 *sw;
 
-	if (!bn->tx_ring)
+	if (!test_bit(BNGE_STATE_OPEN, &bn->bd->state))
 		return;
 
 	bnq = bn->tx_ring[bn->tx_ring_map[i]].bnq;
@@ -4030,10 +4039,16 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 
 	netdev->request_ops_lock = true;
 
+	rc = bnge_build_nq_array(bn);
+	if (rc) {
+		bnge_err(bd, "NQ setup failed rc: %d\n", rc);
+		goto err_free_port_stats;
+	}
+
 	rc = bnge_nq0_init(bn);
 	if (rc) {
 		bnge_err(bd, "NQ0 init failed rc: %d\n", rc);
-		goto err_free_port_stats;
+		goto err_destroy_nq_array;
 	}
 
 	rc = register_netdev(netdev);
@@ -4046,6 +4061,8 @@ int bnge_netdev_alloc(struct bnge_dev *bd, int max_irqs)
 
 err_uninit_nq0:
 	bnge_nq0_uninit(bn);
+err_destroy_nq_array:
+	bnge_destroy_nq_array(bn);
 err_free_port_stats:
 	bnge_free_port_stats(bn);
 err_free_nq0_wq:
@@ -4070,6 +4087,7 @@ void bnge_netdev_free(struct bnge_dev *bd)
 
 	/* NQ0 can queue sp_task; destroy it before the timer and workqueue */
 	bnge_nq0_uninit(bn);
+	bnge_destroy_nq_array(bn);
 	destroy_workqueue(bn->nq0_wq);
 
 	bnge_free_ntp_fltrs(bn, false);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
index 13be4ea57555..ce61e3091d83 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -323,8 +323,7 @@ struct bnge_net {
 	u32			hash_seed;
 	u64			toeplitz_prefix;
 
-	/* Lives from probe to remove. bnq_array[0] points to it. */
-	struct bnge_nq_info		*nq0;
+	/* Live from probe to remove. bnq_array[0] is NQ0. */
 	struct bnge_nq_info		**bnq_array;
 
 	struct bnge_rx_ring_info	*rx_ring;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index d13af85147a9..be8e37ee7f23 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -50,6 +50,16 @@ static u16 bnge_l2_nq_limit(struct bnge_dev *bd)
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
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
index 476cb7b699d0..d845eb974949 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.h
@@ -82,6 +82,7 @@ bool bnge_rss_ctx_capable(struct bnge_dev *bd);
 int bnge_reserve_nq(struct bnge_dev *bd);
 int bnge_reserve_resources(struct bnge_dev *bd);
 void bnge_disable_roce(struct bnge_dev *bd);
+u16 bnge_max_nqs(struct bnge_dev *bd);
 void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id);
 int bnge_aux_alloc_msix(struct bnge_dev *bd);
 
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
index ca4b488a27f7..93581845831b 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
@@ -1419,15 +1419,15 @@ int bnge_napi_poll(struct napi_struct *napi, int budget)
  */
 void bnge_nq0_poll(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr = &bn->nq0->nq_ring;
-	u32 raw_cons = nqr->nq_raw_cons;
+	struct bnge_nq_ring_info *nqr0 = &bn->bnq_array[0]->nq_ring;
+	u32 raw_cons = nqr0->nq_raw_cons;
 
 	while (1) {
 		u32 cons = RING_CMP(bn, raw_cons);
 		struct nqe_cn *nqcmp;
 		u16 type;
 
-		nqcmp = &nqr->desc_ring[CP_RING(cons)][CP_IDX(cons)];
+		nqcmp = &nqr0->desc_ring[CP_RING(cons)][CP_IDX(cons)];
 		if (!NQ_CMP_VALID(bn, nqcmp, raw_cons))
 			break;
 
@@ -1442,9 +1442,9 @@ void bnge_nq0_poll(struct bnge_net *bn)
 		raw_cons = NEXT_RAW_CMP(raw_cons);
 	}
 
-	nqr->has_more_work = 0;
-	nqr->nq_raw_cons = raw_cons;
-	BNGE_DB_NQ_ARM(bn->bd, &nqr->nq_db, raw_cons);
+	nqr0->has_more_work = 0;
+	nqr0->nq_raw_cons = raw_cons;
+	BNGE_DB_NQ_ARM(bn->bd, &nqr0->nq_db, raw_cons);
 }
 
 void bnge_nq0_work(struct work_struct *work)
-- 
2.52.0

