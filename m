Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546221;
	b=ODEv9+rON+c+3ILxYPgI2lEZR9dH/KfN5qbpIR6jkSAc5TzJUuMC8uS5V6vOwaG9OTaU
	 1XgDtsZxd9/VBpCilS5pA8JOo0IEs+uCl7HdCVYDbeZmi4GvP8aNTB3DQMFLz6/cwCiKw
	 xJZKfYpEti8rOpr+pmILiTS6KblrPnsQVpLo+5YH8tjUqNmZDi6FH7aM+XoIxGiehO+vn
	 UlI9FcSPSEVtcl0E6WnqTLe09QGwTO26LiVyQjEAy8IumOgbCZevtill12EWNmn6hS/HH
	 xFrvwmp+s76Amz9jDXlNiEJPyX1xmhxZV6WL2eSFWYjIQt5K4SIG3js0bPm3zGpGZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
	b=27viSCK8Yp+pG06Pqc0FOgBxYrAafAN9NnqNoQwn/N6nfUgYVF/KPVHiL3VS2SbCZR9F
	 8dTuMfJ41QKwSZyTEZ0iypAMPECxc9iuuQUJw5X6baTmc0xEbmIBwH2vHT+wQcK+t41Wi
	 x5CIOR8H85a6LPce8OwxJFnFTeInMHb1e4mx4JxdIlZwPmcKfWqBhc0Vqo2dFtMmV7VpW
	 XYl7YTEVzAg1jAOB/PdJDq49+Yi1Kn7DaKl5o3DN6xBPr2oXFnOhGpx0sEsqqkz7rtjfv
	 X3j82fjwaXTI9Vx9ec7y19mZbWc380NDjRIJZit/DYzFulPMK0pI7xlUtmRbB9Jefig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T1WbRNwB;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C32606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C32606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T1WbRNwB
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so18445215ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546220; x=1798151020; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
        b=T1WbRNwBLBzDXYxdtoCL/t41P9OkO+CjyZg+uWXqlQ2ChtgK0fJwQACrihGJN3Ze+j
         opu8XoaSXY6OHai8pXvh8/UPOmSQYxNO9aiWPHTGvJAMx6DzenihX/yCuSB7mCSdw1p7
         skTacB3EuQT+/fBFiv4zYEWUwoIfAsICEWx8l6CcFIlJ1AdQnMfiSR9jwk08wZKgO7Bj
         oM2vd0xLburQ907sCnXcu2Q1la4alaRWPH7U59BthzwPaSc05qAbMktEfIkKQwA7hXeX
         5/LkoGknxCBdQE6an1ITu8fWN4JZTI0oJ+ztvi0OO7xL00ZZMyxFax5Jvn9srwOFvMT8
         fuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546220; x=1798151020;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeYT77oMhUGJ5rS2Evi/eSZw+g0Y41cgON8Ydf1uaos=;
        b=efTI/fnVvUo1NSKqAVsnOTplWlh94ESlKVtm3CFmwHxoq00/QnhK8Bs0SvJOYp5ocF
         R3VR2325TYUxoZNCvKmY6byYE4Yv9HZjahEHKbGTgevHrGnL35Z/J/qkwUEjHU31HAPW
         RH7+nLKAiR++SXEmYBTbSWv9NO6PAiv4LaceH6yFZ9Y8V5DtAyNTJOGctCrClgryjHwJ
         +2PEyvmlNk1NheaoIVWGGda/dCwOPZplALoLYsuczQ44ZHsB5xAqV7DnT147lhL+cVNB
         6ZD2f1/LSk7kL4IoGGvgbPdk0R8eRPjhM9us3qMaJvg4NeZSYuZptQSWPQTB8rnoBt8C
         9+ig==
X-Forwarded-Encrypted: i=1; AL+hErHsST1NePM7a8X02GhoEFW+m0Xcoys0pMMGOJvZcCsRiTH2lRIpODPKRiOwnScalbigH6YuJZIm9iBSJYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5skTKSgKrEO+JHzcv8wCs+OkAPPCz+Gby/bp97JK3vLH97KIQ
	km5Ur1tUmXzHmneCoKwPt0bMScbzPkPJQfui8BDGnGC+NdHNeyyfkfJKky4bn/lOUJpWDG7U8yT
	a6hUJwGJ3cTPREmf/AQ/eR6OLeA==
X-Received: from plkb11.prod.google.com ([2002:a17:903:fab:b0:2f5:4021:24ec])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4407:b0:2f5:5edb:7dca with SMTP id d9443c01a7336-2f55edb8706mr16069725ad.15.1797546219979;
 Thu, 17 Dec 2026 14:23:39 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:31 +0000
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-2-hramamurthy@google.com>
Subject: [PATCH net-next 1/6] gve: add mailbox mode helper and prep the reset
 path for mailbox mode
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

To add support for the new mailbox queue control plane, add a
'mailbox' pointer to the priv structure and a gve_is_mailbox_mode()
helper which indicates the mode the driver is running in.

Now that the driver knows to differentiate between mailbox mode
and adminq mode, prepare the driver's reset path to accommodate
a reset in both modes. To that effect:
- access the device status register in gve_service_task() only in
  AdminQ mode since it's only valid there.
- make gve_reset_device() and gve_recover() control plane mode agnostic
  by introducing two new ops: start/stop_ctrl_plane()

stop_ctrl_plane resets the device and stops the control plane - once
it returns the device no longer accesses memory shared with the driver.
start_ctrl_plane brings the control plane back up afterwards. Hook up
existing AdminQ functionality to this ops accordingly.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve.h        | 15 +++++++++++
 drivers/net/ethernet/google/gve/gve_adminq.c | 18 ++++++++++++++
 drivers/net/ethernet/google/gve/gve_adminq.h |  1 +
 drivers/net/ethernet/google/gve/gve_main.c   | 26 ++++++++------------
 4 files changed, 44 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 90b633eb39ea..48d78b830634 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -827,8 +827,14 @@ struct gve_device_info {
 	bool cache_rss_config;
 };
 
+struct gve_mailbox;
+
 /**
  * struct gve_ctrl_ops - Control plane operations structure
+ * @stop_ctrl_plane: Reset the device and stop the control plane. Once this
+ *		     returns, the device no longer accesses any memory it
+ *		     shares with the driver.
+ * @start_ctrl_plane: Bring the control plane back up after @stop_ctrl_plane.
  * @map_db_bar: Maps the doorbell BAR for the device and store in @priv.
  * @unmap_db_bar: Unmaps the doorbell BAR previously mapped by @map_db_bar.
  * @set_num_queues: Sets default and max TX/RX queues into allocation
@@ -850,6 +856,8 @@ struct gve_device_info {
  * @report_link_speed: Set link speed into @priv->link_speed
  */
 struct gve_ctrl_ops {
+	void (*stop_ctrl_plane)(struct gve_priv *priv);
+	int (*start_ctrl_plane)(struct gve_priv *priv);
 	int (*map_db_bar)(struct gve_priv *priv);
 	void (*unmap_db_bar)(struct gve_priv *priv);
 	void (*set_num_queues)(struct gve_priv *priv);
@@ -950,6 +958,8 @@ struct gve_priv {
 	u32 adminq_cfg_rss_cnt;
 	u32 adminq_query_rss_cnt;
 
+	struct gve_mailbox *mailbox;
+
 	/* Global stats */
 	u32 interface_up_cnt; /* count of times interface turned up since last reset */
 	u32 interface_down_cnt; /* count of times interface turned down since last reset */
@@ -1173,6 +1183,11 @@ static inline void gve_clear_report_stats(struct gve_priv *priv)
 	clear_bit(GVE_PRIV_FLAGS_REPORT_STATS, &priv->ethtool_flags);
 }
 
+static inline bool gve_is_mailbox_mode(const struct gve_priv *priv)
+{
+	return priv->mailbox;
+}
+
 /* Returns the address of the ntfy_blocks irq doorbell
  */
 static inline __be32 __iomem *gve_irq_doorbell(struct gve_priv *priv,
diff --git a/drivers/net/ethernet/google/gve/gve_adminq.c b/drivers/net/ethernet/google/gve/gve_adminq.c
index d0e0d9ace3bc..ac730eada635 100644
--- a/drivers/net/ethernet/google/gve/gve_adminq.c
+++ b/drivers/net/ethernet/google/gve/gve_adminq.c
@@ -408,6 +408,24 @@ void gve_adminq_free(struct gve_priv *priv)
 	gve_clear_admin_queue_ok(priv);
 }
 
+int gve_adminq_start_ctrl_plane(struct gve_priv *priv)
+{
+	int err;
+
+	err = gve_adminq_init(priv);
+	if (err) {
+		dev_err(&priv->pdev->dev,
+			"Failed to alloc admin queue: err=%d\n", err);
+		return err;
+	}
+
+	err = gve_adminq_verify_driver_compatibility(priv);
+	if (err)
+		dev_err(&priv->pdev->dev,
+			"Could not verify driver compatibility: err=%d\n", err);
+	return err;
+}
+
 static void gve_adminq_kick_cmd(struct gve_priv *priv, u32 prod_cnt)
 {
 	iowrite32be(prod_cnt, &priv->reg_bar0->adminq_doorbell);
diff --git a/drivers/net/ethernet/google/gve/gve_adminq.h b/drivers/net/ethernet/google/gve/gve_adminq.h
index 8daac5fd685a..8b583e7be19d 100644
--- a/drivers/net/ethernet/google/gve/gve_adminq.h
+++ b/drivers/net/ethernet/google/gve/gve_adminq.h
@@ -621,6 +621,7 @@ static_assert(sizeof(union gve_adminq_command) == 64);
 
 int gve_adminq_init(struct gve_priv *priv);
 void gve_adminq_free(struct gve_priv *priv);
+int gve_adminq_start_ctrl_plane(struct gve_priv *priv);
 int gve_adminq_describe_device(struct gve_priv *priv);
 int gve_adminq_configure_device_resources(struct gve_priv *priv,
 					  dma_addr_t counter_array_bus_addr,
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5156259232b2..b364afcf2911 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -860,13 +860,13 @@ static void gve_teardown_control_plane_resources(struct gve_priv *priv)
  * Once this returns, the device is guaranteed not to access any memory it
  * shares with the driver, so it is safe for the caller to recycle it. Device
  * commands in gve_teardown_control_plane_resources() can fail, in which case
- * the hardware reset triggered by gve_adminq_free() is the only such
+ * the hardware reset triggered by the stop_ctrl_plane op is the only such
  * guarantee.
  */
 static void gve_reset_device(struct gve_priv *priv)
 {
 	gve_teardown_control_plane_resources(priv);
-	gve_adminq_free(priv);
+	priv->ctrl_ops->stop_ctrl_plane(priv);
 }
 
 static void gve_teardown_device(struct gve_priv *priv)
@@ -2422,9 +2422,11 @@ static void gve_service_task(struct work_struct *work)
 	struct gve_priv *priv = container_of(work, struct gve_priv,
 					     service_task);
 	const struct gve_ctrl_ops *ops = priv->ctrl_ops;
-	u32 status = ioread32be(&priv->reg_bar0->device_status);
 
-	gve_handle_status(priv, status);
+	/* The device status register is only present in AdminQ mode */
+	if (!gve_is_mailbox_mode(priv))
+		gve_handle_status(priv,
+				  ioread32be(&priv->reg_bar0->device_status));
 
 	gve_handle_reset(priv);
 
@@ -2547,6 +2549,8 @@ static int gve_setup_device(struct gve_priv *priv)
 }
 
 static const struct gve_ctrl_ops gve_adminq_ops = {
+	.stop_ctrl_plane	= gve_adminq_free,
+	.start_ctrl_plane	= gve_adminq_start_ctrl_plane,
 	.map_db_bar		= gve_adminq_map_db_bar,
 	.unmap_db_bar		= gve_adminq_unmap_db_bar,
 	.set_num_queues		= gve_adminq_set_num_queues,
@@ -2632,19 +2636,9 @@ static int gve_recover(struct gve_priv *priv, bool setup_queues)
 {
 	int err;
 
-	err = gve_adminq_init(priv);
-	if (err) {
-		dev_err(&priv->pdev->dev,
-			"Failed to alloc admin queue: err=%d\n", err);
-		goto teardown_device;
-	}
-
-	err = gve_adminq_verify_driver_compatibility(priv);
-	if (err) {
-		dev_err(&priv->pdev->dev,
-			"Could not verify driver compatibility: err=%d\n", err);
+	err = priv->ctrl_ops->start_ctrl_plane(priv);
+	if (err)
 		goto teardown_device;
-	}
 
 	err = gve_setup_device(priv);
 	if (err)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

