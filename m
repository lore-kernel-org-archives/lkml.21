Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065776;
	b=5DVET6wWcsqqxYoloxPFGkZ4iLooZuyJW7ofpNq16z9P8H6v9gOxauQfMCojWm1gihjW
	 Mlc2aseiL0/XBpawPmfG3yUevD8svBe/K81C1tqwZsZ5COjimNIyUmb6pAPgQI591CJ2P
	 JdAmapA0fpo1wlXoQOraZhF7AOQ6u/+9ZYtkYv0DKA02QiSMuMvVYW13jHHj8vv10074J
	 9GXvIN9Z+0mbMmrzdzyIraEvm37f/bTr/PWL6np9RMiSxfeCAzBW9x5lkVS5TY1xGdNIw
	 M+R84yU4C20Tw9tpCeAvsQ42A/Mj/DPHkd25wGMuQXhCJO8ecFTscjjb/XgkVWpZQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065776;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=48TZJlhhFSzlqGw9i9+VVAN0XhzROuZ346VJWyg3/R0=;
	b=Jp7dOHqgnDq7PHw806UkPzUW+4Aa3MY3f17X6XgpvOAcRbGIVa9MdgGLkiwx24v40WIE
	 lExw0VaKqDSyDkm+7UEliXX+6lUHOqgfAXwuNBjHsCkkKND8hTATeLyVmky2uv8J2nOTN
	 IpmCnbeEHGtVevXaXU5wkAwlfmgJ9jB5r84CR3RWsgJFrTv1SJFiQQ5ouJPs/kWuwVfe+
	 wcJ8wuwW2Exw88EPwtnBet9FRCMDaD+xaOzAYJfaF1NSIZMejN2S2pVjRCu4LOuTlNPRl
	 BuZ3KylRMTPaT/43sA9V7U1X8gTOSPvAtUXxp6skDtMJvBz7blxC7kHFcnFzme+RoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PJGz9sB+;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38437606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38437606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PJGz9sB+
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1063787b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065775; x=1797670575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48TZJlhhFSzlqGw9i9+VVAN0XhzROuZ346VJWyg3/R0=;
        b=ST5WoEIYcAQfZ4gYQQs4COOznfbegeDTgUuX9fPBMp/Y17e8/ZjUnqmLCk3ZXf/6X3
         g4n1X0xQ89LfChgqM/pc3dITUidVnbod3JlCRW0C7CJ956xJ+7KzuJyyEVVSoxZ3mcxO
         ys7LWptg3SDZDh44LzYZgehUmf3cnQY3SljLiD0S1peyi5RQIn3HYN68qVYhGtw7rRN9
         XqqL9qTYfDAKlU2s3n3UFLbu22264gRJLeyPaM8tgpUHkdMMWuaShuGAW4kGzj4ZyABy
         sFqTrXQYaWc+V0VXH9mF13t/jFAVwFlXXlXf9mCjY/t7e35nrycTAqvJema0uXREYAxq
         WoRg==
X-Forwarded-Encrypted: i=1; AL+hErHZl8F+yQ4l7e6HZz3Bfv6oOhs6UUHHqPPtuu63S1lMvmhsG6Yt75R+IdY4eV3bAZVVsgEYpxkAzN47TDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtoKZE6hbPIYtuqXt+rreZ05LQjC+EwvOj1KUpnDnNCwppPDEQ
	IH7EPzlZ2qzYSet4YvNL+vcsW21nnrqbh+z/FPyu1Jm77I6WO4NwaVhkPfnJ/eIu0Fk2htBcqLm
	gMDrbNFglr36VAi+c264Y3GCWd6ZOTgdFPM3JxpHeCGQIQdfgd5uOODnM7KATekYmS+kTkAk+C1
	/WmVMDdBZK2U62Jhf/QxP/wcPHQ30v5GvUKR5r0n3ajXqmyy30PZ65FG1JtJAYZu14LWD5nGaPY
	IUFQju0Tu6s160eAA==
X-Gm-Gg: AZFdTZclxRIbxfRMn2xQtHAmsMY/fRcYEqMEubDyJxBr/0NEDXdHYJ1Bd2g6+fs6kW1
	STejvTNT7H/lp1NyKKXa/Z5PTPRm6fppOZbURwJaHu99BuoM5D3eQJtFz4WvAhnuNGy8E8R8etD
	ZkHM4RUw8Z314ZkDe0Fk6PVPsLYVODFOCAZPIkoIvd14s/eBCmCO4hveYRfh7edkLnj2e/Q7T4q
	/wxS53NCEo3m/euImLfV9ZzD7I2GPaV+e++aDG0JJtNknMGlpC2lfSf9Ckg9jRrJ0opkLxEk2G4
	p/7XgOIo3v/FWXmyy9wtjE1Ui4lLCfZjODo+KEtdnIGIRUcqtb4vxK0wKceO27QZF39oXDIYIsl
	ywnwAYBGbXYXS0ldJviB0QCnMDGmxyJlK5xlyoxpFvl8DeEQPgoDfOxQLQg==
X-Received: by 2002:a17:90b:4c84:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b8ea026264mr197479a91.58.1797065775535;
        Sat, 12 Dec 2026 00:56:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bea51bd9sm2280094a91.0.2026.12.12.00.56.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 12 Dec 2026 00:56:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so134157eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797065774; x=1797670574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48TZJlhhFSzlqGw9i9+VVAN0XhzROuZ346VJWyg3/R0=;
        b=PJGz9sB+P3Y8odRSZXUjxQf8PPvIV4buH+SammA5X3ybzKYD9QS6TZ+MGXNDiyuV6V
         eu5uoC5tFcoWxfr1gdr9x2Tn8BA2L6Qib8k6JkkugZXJ5xQVJYTHWuk4CRS2DbDYM3YU
         7JERKu6b3x1+TpmBANY1pMBoRdB37oopNU8Ds=
X-Forwarded-Encrypted: i=1; AL+hErFaTj/5caY1eKE8pFcy27HVqY4A3z0aUFt5/mRt4PRB0fsqrAmsLqjY7yBc4P7qMtcoL507L0Jc/WXE2sQ=@vger.kernel.org
X-Received: by 2002:a05:7300:4347:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389fc808376mr381713eec.2.1797065773473;
        Sat, 12 Dec 2026 00:56:13 -0800 (PST)
X-Received: by 2002:a05:7300:4347:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389fc808376mr381682eec.2.1797065772739;
        Sat, 12 Dec 2026 00:56:12 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm5557193eec.26.2026.12.12.00.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:56:12 -0800 (PST)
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
Subject: [PATCH net-next 4/5] bnge: split bnge_open_core() into phases
Date: Sat, 12 Dec 2026 14:25:36 +0530
Message-ID: <20261212085541.500764-5-vikas.gupta@broadcom.com>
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

bnge_open_core() builds and publishes the memory of the layout,
programs the hardware and enables the interface in one function.
The following patches need to run these steps on their own, for
example to build a new configuration on the side before switching to
it.

Split the function along those lines:

  - bnge_nq0_suspend() and bnge_nq0_resume(): take NQ0's IRQ and
    worker out of play while the open NQs are rebuilt, and hand NQ0
    back if the bring-up fails. They were open-coded in
    bnge_open_core().
  - bnge_apply_hw_settings(): program the hardware through HWRM. This
    is the old bnge_init_chip(), renamed.
  - bnge_enable_interface(): enable NAPI, update the PHY settings,
    enable interrupts and the TX queues and start the timer.
  - bnge_open_hw(): everything after the memory is published: the
    NAPI instances, the IRQs, bnge_apply_hw_settings() and
    bnge_enable_interface(). It allocates no layout memory; it can
    still fail in the firmware, the IRQ requests, the real queue count
    and the filter setup, and it releases the NAPI instances and IRQs
    again on failure.

bnge_open_core() now runs the FUNC_DRV_IF_CHANGE handshake, builds the
memory with bnge_dev_mem_build(), publishes it with NQ0 suspended and
calls bnge_open_hw(). bnge_enable_interface() also hands NQ0 from its
worker to NAPI with bnge_nq0_wq_to_napi(), as before.

The split is not a pure move. Two things change:

  - The warning printed when the PHY update fails no longer shows the
    return value.
  - bnge_nq0_suspend() no longer clears every pending sp_event bit.
    It clears only the statistics and PHY retry bits, which the
    bring-up restarts, and bnge_enable_interface() queues the
    service worker for the link events that are left. Later patches
    run these helpers on a running interface, where the service
    worker ignores events while the interface is closed, so wiping
    them would lose link events, including the speed and
    configuration changes that refresh the ethtool link settings.

Link events that arrive while the interface is down are replayed by
the service worker after open. If the PHY update in
bnge_enable_interface() fails and a retry is pending, rewriting
eth_link_info from the link state would drop the settings the user
asked for. bnge_sp_task() therefore leaves eth_link_info alone while a
PHY retry is pending.

Host memory is still allocated in bnge_apply_hw_settings(): the L2
filters set up there can fail with -ENOMEM, and the error is passed
up as before.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 160 +++++++++++-------
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   3 +-
 2 files changed, 103 insertions(+), 60 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 9845b294a53b..06bd384e4616 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -432,7 +432,9 @@ static void bnge_sp_task(struct work_struct *work)
 			netdev_err(bn->netdev, "SP task cannot update link (rc: %d)\n",
 				   rc);
 
-		if (speed_chng || cfg_chng)
+		/* Keep the requested settings until the PHY retry completes. */
+		if ((speed_chng || cfg_chng) &&
+		    !READ_ONCE(bd->link_info.phy_retry))
 			bnge_init_ethtool_link_settings(bn);
 	}
 
@@ -2708,7 +2710,7 @@ static int bnge_set_tpa(struct bnge_net *bn, bool set_tpa)
 	return 0;
 }
 
-static int bnge_init_chip(struct bnge_net *bn)
+static int bnge_apply_hw_settings(struct bnge_net *bn)
 {
 	struct bnge_vnic_info *vnic = &bn->vnic_info[BNGE_VNIC_DEFAULT];
 	struct bnge_dev *bd = bn->bd;
@@ -3159,72 +3161,44 @@ static void bnge_nq0_wq_to_napi(struct bnge_net *bn)
 	enable_irq(bd->irq_tbl[nqr->ring_struct.map_idx].vector);
 }
 
-static int bnge_open_core(struct bnge_net *bn)
+/* Take NQ0's IRQ and worker out of play while the open NQs are rebuilt.
+ * Undo with bnge_nq0_wq_to_napi() once NAPI is up, or with
+ * bnge_nq0_resume() if the bring-up fails.
+ */
+static void bnge_nq0_suspend(struct bnge_net *bn)
 {
-	struct bnge_nq_ring_info *nqr0 = &bn->nq0->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bn->nq0->nq_ring;
 	struct bnge_dev *bd = bn->bd;
-	struct bnge_dev_mem dm = {};
-	unsigned int vector0;
-	int i, rc;
-
-	vector0 = bd->irq_tbl[nqr0->ring_struct.map_idx].vector;
-
-	netif_carrier_off(bn->netdev);
-
-	rc = bnge_hwrm_if_change(bd, true);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_hwrm_if_change err: %d\n", rc);
-		return rc;
-	}
 
-	bnge_get_ring_layout(bd, &dm.lay);
-	rc = bnge_dev_mem_build(bn, &dm);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
-		goto err_if_change;
-	}
-
-	disable_irq(vector0);
+	disable_irq(bd->irq_tbl[nqr->ring_struct.map_idx].vector);
 	cancel_work_sync(&bn->nq0_work);
 
-	/* Clear sp_event bits left by events seen while down. Nothing can set
-	 * them here: NQ0's IRQ is off, nq0_work is cancelled and the timer is
-	 * stopped. Link state is read again at the end of open.
+	/* Bring-up restarts stats polling and retries the PHY update. Keep
+	 * pending firmware link events for the service worker.
 	 */
-	WRITE_ONCE(bn->sp_event, 0);
-
-	/* NQ0 is quiet now, so it can take the CQs and stats of channel 0. */
-	bnge_dev_mem_publish(bn, &dm);
-
-	/* Direct recycling ties a page pool to the NAPI of its NQ. The rings
-	 * were built before they were published to the NQs, so it starts here.
-	 */
-	for (i = 0; i < bd->rx_nr_rings; i++)
-		bnge_enable_rx_page_pool(&bn->rx_ring[i]);
+	clear_bit(BNGE_PERIODIC_STATS_SP_EVENT, &bn->sp_event);
+	clear_bit(BNGE_UPDATE_PHY_SP_EVENT, &bn->sp_event);
+}
 
-	bn->tx_wake_thresh = max(bn->tx_ring_size / 2, BNGE_MIN_TX_DESC_CNT);
-	bnge_init_stats(bn);
-	bnge_init_vnics(bn);
+/* Failed bring-up: hand NQ0 back to nq0_work. */
+static void bnge_nq0_resume(struct bnge_net *bn)
+{
+	struct bnge_nq_ring_info *nqr = &bn->nq0->nq_ring;
+	struct bnge_dev *bd = bn->bd;
 
-	bnge_init_napi(bn);
-	rc = bnge_request_irq(bn);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_request_irq err: %d\n", rc);
-		goto err_del_napi;
-	}
+	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
+	bnge_nq0_poll(bn);
+	enable_irq(bd->irq_tbl[nqr->ring_struct.map_idx].vector);
+}
 
-	rc = bnge_init_chip(bn);
-	if (rc) {
-		netdev_err(bn->netdev, "bnge_init_chip err: %d\n", rc);
-		goto err_free_irq;
-	}
+static void bnge_enable_interface(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
 
 	bnge_enable_napi(bn);
 
-	rc = bnge_update_phy_setting(bn);
-	if (rc) {
-		netdev_warn(bn->netdev, "failed to update PHY settings (rc: %d)\n",
-			    rc);
+	if (bnge_update_phy_setting(bn)) {
+		netdev_warn(bn->netdev, "failed to update PHY settings\n");
 		WRITE_ONCE(bd->link_info.phy_retry_expires, jiffies + 5 * HZ);
 		WRITE_ONCE(bd->link_info.phy_retry, true);
 	} else {
@@ -3246,18 +3220,86 @@ static int bnge_open_core(struct bnge_net *bn)
 
 	bnge_hwrm_realloc_rss_ctx_vnic(bn);
 	bnge_cfg_usr_fltrs(bn);
+	/* The service worker may have left events pending while down. */
+	if (READ_ONCE(bn->sp_event))
+		__bnge_queue_sp_work(bn);
+}
+
+/* The part of the bring-up that needs the published memory: the NAPI contexts,
+ * the IRQs and the firmware rings, VNICs and filters. No layout memory is
+ * allocated here. What can still fail is the firmware, the IRQ requests, the
+ * real queue count and the small filter allocations. On failure the NAPI
+ * contexts and IRQs are released again, and the caller frees the memory.
+ */
+static int bnge_open_hw(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
+	int i, rc;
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
 
+	bnge_init_napi(bn);
+	rc = bnge_request_irq(bn);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_request_irq err: %d\n", rc);
+		goto err_del_napi;
+	}
+
+	rc = bnge_apply_hw_settings(bn);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_apply_hw_settings err: %d\n", rc);
+		goto err_free_irq;
+	}
+
+	bnge_enable_interface(bn);
 	return 0;
 
 err_free_irq:
 	bnge_free_irq(bn);
 err_del_napi:
 	bnge_del_napi(bn);
+	return rc;
+}
+
+static int bnge_open_core(struct bnge_net *bn)
+{
+	struct bnge_dev *bd = bn->bd;
+	struct bnge_dev_mem dm = {};
+	int rc;
+
+	netif_carrier_off(bn->netdev);
+
+	rc = bnge_hwrm_if_change(bd, true);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_hwrm_if_change err: %d\n", rc);
+		return rc;
+	}
+
+	bnge_get_ring_layout(bd, &dm.lay);
+	rc = bnge_dev_mem_build(bn, &dm);
+	if (rc) {
+		netdev_err(bn->netdev, "bnge_dev_mem_build err: %d\n", rc);
+		goto err_if_change;
+	}
+
+	bnge_nq0_suspend(bn);
+	bnge_dev_mem_publish(bn, &dm);
+
+	rc = bnge_open_hw(bn);
+	if (!rc)
+		return 0;
+
 	bnge_dev_mem_unpublish(bn, &dm);
 	bnge_dev_mem_free(bn, &dm);
-	/* Drop CQ notifications left by the failed bring-up; re-arms NQ0 */
-	bnge_nq0_poll(bn);
-	enable_irq(vector0);
+	bnge_nq0_resume(bn);
 err_if_change:
 	bnge_hwrm_if_change(bd, false);
 	return rc;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
index a18a2be118cd..e10eed09a582 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
@@ -131,7 +131,8 @@ static int bnge_alloc_and_setup_vnic(struct bnge_net *bn,
 	}
 
 	/* If bnge_setup_vnic() fails, the VNIC allocated above is not freed
-	 * here; the caller (bnge_init_chip) unwinds via its err_out path.
+	 * here; the caller (bnge_apply_hw_settings) unwinds via its err_out
+	 * path.
 	 */
 	return bnge_setup_vnic(bn, vnic);
 }
-- 
2.52.0

