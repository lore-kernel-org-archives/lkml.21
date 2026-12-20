Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738596;
	b=bYQItCaZI/ek+FF3f2ALc7YN6ESiCh+uflI4vcO+nwC4p4Ozt8kUHRZBrd8AvaVhl+gl
	 eGOeIWira7Hhkqt/DyWYP4M+lcbIoIc88tcRN14qgEXJf8xtyJXOw81m15FSWJHkh7Cyb
	 iROUtQDLbVvnR5AHKBSxmw1e9/Bpud/VjAXpQl4uBp9mDax1Kf+sXi+ZN8cKo5ueIphkV
	 y1OVLumcyfT/zBy4K7Ti9YSo3JwGiV0HAJcat4qakIdCDiQ+qLGMP+DgazAS5keCz5rhl
	 uEXEsVWOO2IOBTDyJg5mn1iPqbIXQcMfJ3bVquBIts0uPVGvdpdHdQMKblLZT0yNclQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
	b=h8ihltS03OvOzlDllV/IBNcweSvNoSq7UIjNas2UgwXhaS8uP9fO7IZ/9s6sTxsI+YzA
	 qIJ8kkwH2lnJ/iJMv7hU0pHE5RtAomWM3tFDV7bTGpNPUf46SsH9we/aJ3Sjgso2AorII
	 z6CAvllZWfL5RtVllniyK7f0mLSVGmzZH1Rea0sPfM6IG8VXzagjRXQWe7f7PKexWZj2t
	 hqAFt8zDkAxbRvV2WBM5bEKEYfNa59w5PexLegoKTwQlnzIbXMk50WmsrDTpeeMNDTZML
	 1Za1ra3+PUqa+rRGIYXzC+hPMIP7c45B0WscySa19GkodqStDtBrWoUKAbYpGD64ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cyuS2apm;
	arc=none smtp.remote-ip=209.85.210.100
Received: from mail-ot1-f100.google.com (mail-ot1-f100.google.com [209.85.210.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB96606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cyuS2apm
Received: by mail-ot1-f100.google.com with SMTP id 46e09a7af769-8633b750a12so1972699a34.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:49:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738594; x=1798343394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
        b=JzAPbbf/izWS3CTH5lw4l5AUj3JpSdruNldeYzzYLVuuhM2ungLuIzFUBVEQOKbMSt
         /nxlCBKxzD4S/EYn1zwayXTkB3HZ49tJPdUf8zGNJOubdV1qEMuvTRcxlt3a8di7lDG8
         WbuXvPhkrjVzq6hWgzagpucDkLzN5P1JZ6yb72YyHA8iotyVRz8AjGfWy2JWx7aaqrYH
         THKzG64fJgc+S+DnSysBAU3y9+4ZtL89QGA2E8DA85KrUc4wbZddtMJmQg+ZvT8IMirA
         f2BFhPWdwKEC5OewGWojgc89BwMASTm5qaXoZ4rNnAlbfuo82pHi4aexylfBqYEHy+Ij
         tOcg==
X-Forwarded-Encrypted: i=1; AL+hErFtesBs0A2La1ypkrjXK6/4NxJIbGbMIN1znz/jyKY6XSA8cbD1uYj5QcqJeeuF7i6nugXFRmJNrEOemCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy3US/ZtE3ObLGXG/nbWohxc9PBbZF5LFw0Ze4+UAsjEjoKs6L
	8CoCDIXF1us0WRyMp0w1TKK4JzmpyUwLZZaUVhaYLFwPJycE/zm5U+q6rwGpa9CTPGMTpjiTcqM
	Qtvb1uNb79law9wjid+nZR9OudszC6jB4d78AVf/yH7iTrPTPzZXhAzykdyeTZqfuTah0YvZJII
	xlo8b7k9ziNU8oZbpUxGGG/GjISHq9Pc4czWxFV0CUy34CiF24629g2NWbNloDRRoChOIk4N5wU
	3pE1kBv8gP1uEA4Xg==
X-Gm-Gg: AZFdTZdN7xE5MkxkhqbYfyWS8WeZ3u9TtJ/kQXVSNVg+KjX42STuH81HRL5xWSgS3uB
	7WrrN5Yo/T3bYL6mRQWpyySCKZNElnpimczYNZI9e2aEBMkl65Eztcs5m+2RwrB77HrccUbeSRn
	grlmZxYzxhPbWhX+BreD4mvGUHF8E//3ot3ZPcWDTZW9ubdK5Pw3Cq+iIo51wICeu1DzUbhdSQ2
	no486T6BPWw7iYCsvPxCQNIhQ6m5IDaQ3uKa67+ux/Me0A8NVAOIWzgD48NoiPzF4DGTlScL9qs
	fLBm2cFD5LyBI/tWSdtClQgkdFa8ZdFGbfUE7wNDTXJM4JVytCIsldo/v2uoYshr3ouNrIs5Ru5
	Kz7DM4VzkQI5Q5OdXEcZ0ef8tvLlhNPSedcJwdp5ZmzAmw+fVmIKacxLqP0wwDRTqBUvwqc27Uj
	qiWNXDTm3ZtXjdiqtOdqupQxStfWxRKdgIWyBsK8PynQ==
X-Received: by 2002:a05:6830:264a:b0:822:978:f7bd with SMTP id 46e09a7af769-8664bad2871mr2630637a34.28.1797738594206;
        Sat, 19 Dec 2026 19:49:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8664d1ab923sm105512a34.8.2026.12.19.19.49.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 19 Dec 2026 19:49:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f250928625so381705b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797738592; x=1798343392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YhdMgLIYBSRFrH4zjSoHDjifUQN8GRDvO/mSPer8js=;
        b=cyuS2apm5Q27EKIhbbW3MCbRbmlCVg94m8sb8gVu4UL2QtytMbDkPLnd8/IxcVst3P
         jEP8XleJLIZ6OYfh7ITGQaiet0Zm4MRJeDU2Q5oSc9YEcpoqtRryp1g4tSw/pJQafWbm
         1HbFV6yencVcue/4+FfdNWZwdjbNNzRbp2p6M=
X-Forwarded-Encrypted: i=1; AL+hErHVGwP6ZrtOR7JfrajbPIx2N+n2MfdLvCGiCGl7I/A+0qku1cvDtHq9dNMIi1beYZWoH0Q1OuFqTU0czOA=@vger.kernel.org
X-Received: by 2002:a05:6a00:35ca:b0:8e9:3cca:a417 with SMTP id d2e1a72fcca58-8f2460c3167mr2433554b3a.38.1797738592502;
        Sat, 19 Dec 2026 19:49:52 -0800 (PST)
X-Received: by 2002:a05:6a00:35ca:b0:8e9:3cca:a417 with SMTP id d2e1a72fcca58-8f2460c3167mr2433542b3a.38.1797738592004;
        Sat, 19 Dec 2026 19:49:52 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm2261050b3a.46.2026.12.19.19.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:49:51 -0800 (PST)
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
Subject: [PATCH net-next] bnge: preserve additional RSS context tables
Date: Sun, 20 Dec 2026 09:19:42 +0530
Message-ID: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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

Additional RSS contexts own their indirection tables even when userspace
creates them without an explicit table. Reopening the interface must not
replace those tables with a spread based on a different RX ring count.

bnge_refill_dflt_rss_ctxs() currently resizes these contexts and then
rebuilds their tables. The resize helper sends notifications before the
rebuild, so userspace can receive a table which differs from the one
subsequently programmed into hardware. A ring count change within the
same table size silently replaces the table without a notification.
The reservation path can also delete contexts with explicit tables when
a smaller RX allocation is returned.

Preserve all additional RSS context tables across reopen. Validate their
existing table sizes and queue indices against the final RX ring count
before updating the driver ring counts. Reject an incompatible resource
allocation with -ENOSPC, keeping the contexts and their filters intact,
instead of resizing, regenerating or deleting them. The existing hardware
programming path requires each table size to match the active ring count.

Leave initialization of a new context and the default context's table
handling unchanged. Context loss reporting remains available for a
firmware context that cannot be restored.

Fixes: 9d73f8f487e9 ("bnge: add ethtool support to manage RSS contexts")
Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_resc.c    | 10 ++-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    | 88 +++++--------------
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |  3 +-
 3 files changed, 29 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
index 1fe2242df738..e6d5096f4b23 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
@@ -401,11 +401,17 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 	if (!bnge_rings_ok(&hwr))
 		return -ENOMEM;
 
+	rx_changed = rx_rings != bd->rx_nr_rings;
+	if (rx_changed) {
+		rc = bnge_check_rss_ctxs_rings(bd, rx_rings);
+		if (rc)
+			return rc;
+	}
+
 	bd->tx_nr_rings = hwr.tx;
 	if (!bd->num_tc)
 		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;
 
-	rx_changed = rx_rings != bd->rx_nr_rings;
 	if (rx_changed) {
 		dev_warn(bd->dev, "RX rings resv reduced to %d than earlier %d requested\n",
 			 rx_rings, bd->rx_nr_rings);
@@ -414,7 +420,6 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 			     (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
 			      bnge_cal_nr_rss_ctxs(rx_rings) ||
 			      bnge_get_max_rss_ring(bd) >= rx_rings);
-		bnge_check_rss_ctxs_lost(bd, rx_rings);
 	}
 
 	bd->rx_nr_rings = rx_rings;
@@ -424,7 +429,6 @@ int bnge_reserve_rings(struct bnge_dev *bd)
 		if (!bd->netdev || indir_lost ||
 		    !netif_is_rxfh_configured(bd->netdev))
 			bnge_set_dflt_rss_indir_tbl(bd, NULL);
-		bnge_refill_dflt_rss_ctxs(bd);
 	}
 
 	/* Notify only now, so the notification reports the new ring count
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index a18a2be118cd..3e81c9e4d755 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
@@ -54,9 +54,9 @@ void bnge_fill_hw_rss_tbl(struct bnge_net *bn, struct bnge_vnic_info *vnic)
 		else
 			j = bd->rss_indir_tbl[i];
 
-		/* Defensive fallback: custom contexts with stale indices are
-		 * invalidated via ethtool_rxfh_context_lost() during ring
-		 * reduction. Clamp here to prevent out-of-bounds array reads.
+		/* Ring reservation validates additional RSS contexts before
+		 * accepting a different RX ring count. Keep the index within
+		 * the allocated RX ring array here as well.
 		 */
 		if (j >= bd->rx_nr_rings)
 			j = ethtool_rxfh_indir_default(i, bd->rx_nr_rings);
@@ -245,86 +245,40 @@ void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn)
 	mutex_unlock(&bn->netdev->ethtool->rss_lock);
 }
 
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings)
+int bnge_check_rss_ctxs_rings(struct bnge_dev *bd, u16 new_rx_rings)
 {
 	struct ethtool_rxfh_context *ctx;
 	unsigned long context;
-	struct bnge_net *bn;
+	u32 tbl_size;
+	int rc = 0;
 
 	if (!bd->netdev)
-		return;
+		return 0;
 
-	bn = netdev_priv(bd->netdev);
+	tbl_size = bnge_cal_nr_rss_ctxs(new_rx_rings) * BNGE_RSS_TABLE_ENTRIES;
 	mutex_lock(&bd->netdev->ethtool->rss_lock);
 	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
-		struct bnge_rss_ctx *rss_ctx = ethtool_rxfh_context_priv(ctx);
 		u32 *indir = ethtool_rxfh_context_indir(ctx);
-		bool lost = false;
 		u32 i;
 
-		if (!ctx->indir_user_size)
-			continue;
-
-		if (bnge_cal_nr_rss_ctxs(bd->rx_nr_rings) !=
-		    bnge_cal_nr_rss_ctxs(new_rx_rings)) {
-			lost = true;
-		} else {
-			for (i = 0; i < ctx->indir_size; i++) {
-				if (indir[i] >= new_rx_rings) {
-					lost = true;
-					break;
-				}
-			}
-		}
-
-		if (lost) {
-			bnge_del_one_rss_ctx(bn, rss_ctx, true);
-			ethtool_rxfh_context_lost(bd->netdev, rss_ctx->index);
-		}
-	}
-	mutex_unlock(&bd->netdev->ethtool->rss_lock);
-}
-
-void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
-{
-	struct ethtool_rxfh_context *ctx;
-	unsigned long context;
-	bool resize = false;
-	u32 tbl_size;
-
-	if (!bd->netdev)
-		return;
-
-	tbl_size = bnge_get_rxfh_indir_size(bd);
-	mutex_lock(&bd->netdev->ethtool->rss_lock);
-	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
+		/* Hardware programming uses the table size of the active rings. */
 		if (ctx->indir_size != tbl_size) {
-			resize = true;
-			break;
+			rc = -ENOSPC;
+			goto out;
 		}
-	}
-	mutex_unlock(&bd->netdev->ethtool->rss_lock);
-
-	/* bnge_check_rss_ctxs_lost() already dropped every context with a
-	 * user table when the table size changed, even if the table could
-	 * have been folded. Only the default contexts are resized here.
-	 */
-	if (resize) {
-		if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size)) {
-			dev_warn(bd->dev,
-				 "RSS contexts cannot be resized to %u entries\n",
-				 tbl_size);
-			return;
+		for (i = 0; i < ctx->indir_size; i++) {
+			if (indir[i] >= new_rx_rings) {
+				rc = -ENOSPC;
+				goto out;
+			}
 		}
-		ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
-	}
-
-	mutex_lock(&bd->netdev->ethtool->rss_lock);
-	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
-		if (!ctx->indir_user_size)
-			bnge_set_dflt_rss_indir_tbl(bd, ctx);
 	}
+out:
+	if (rc)
+		dev_warn(bd->dev, "RSS context %lu does not fit %u RX rings\n",
+			 context, new_rx_rings);
 	mutex_unlock(&bd->netdev->ethtool->rss_lock);
+	return rc;
 }
 
 void bnge_clear_rss_ctxs(struct bnge_net *bn)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
index e615690e6b93..3c468a830c9b 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.h
@@ -88,8 +88,7 @@ void bnge_modify_rss(struct bnge_net *bn, struct ethtool_rxfh_context *ctx,
 		     const struct ethtool_rxfh_param *rxfh);
 void bnge_del_one_rss_ctx(struct bnge_net *bn, struct bnge_rss_ctx *rss_ctx,
 			  bool all);
-void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings);
-void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd);
+int bnge_check_rss_ctxs_rings(struct bnge_dev *bd, u16 new_rx_rings);
 void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn);
 void bnge_clear_rss_ctxs(struct bnge_net *bn);
 void bnge_init_vnic_mem(struct bnge_vnic_info *vnic);
-- 
2.52.0

