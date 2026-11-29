Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980641;
	b=ZnIwQIXG54zCRA1YA3TgHIgEs/ihOX4jj9Ntk/kZvsVeL0WTIHaxDrgH9VQPZUTsD4wV
	 QNjKNgnx9Pbla8gNmjxvSOlsz9vW7CVAT0sjXuZ30ql1M65fCS8GoO7Oihpv4KvmC/FAF
	 qLtybCAt1NgX+8/NGliihjtW6Fsc4Wb8qdTNQvQkZNQqcYBkpN9+RZSdxi6WUp1eQjkll
	 MafbF893QTycZMvD5FAt/7QP5JkIn2jm5Hc/3qxkjlyQaE0ll8GpxG0enC8Q4VjfFYQr7
	 miMfKQlg/VwbvwVm2gv8fMXZ4/6ZnTgf7srKG30O5r1ZAZJhTSiGmpmiuDngo3Cry3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZgV1iyqTFkthxHZYXhGG86Kj2qdN3HRyH/wrvBG/z4A=;
	b=mYYU87v77XPTRHIa8c1etDoPb4R8lkDB5L9qkZ4F5BUq0OmXuPMYjguDs6HjVEQwq8Z9
	 I2JGxQzMVPA+39S+7urOp7V3RgI4ZNgAyfGk6DSt1zUb5EsB803qn0QZR9DH6uiXWuH34
	 15VL3l/40Fxz35iZSf0VNoQPZnbZY8pIT4on+U4XJtKMtV63mXW4qlAVHiJ3vY++mQxwk
	 1uFBAYLrKDLeTbJ2OMdAb61NfYzNywmPnRa3FsEyVg+6IcefyEomTbd4UQD5+09gyPKF/
	 sYtzF1oncpfWD84aThoZUn1VSa2czT5XEgdPBLnANupBMpASkcvsETBxt3Zyb8kGFxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3AozNsa;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AFF606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3AozNsa
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c14f7768acso7841888e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980639; x=1796585439; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgV1iyqTFkthxHZYXhGG86Kj2qdN3HRyH/wrvBG/z4A=;
        b=T3AozNsauzU0YUaDMqogxnRh+zzqbKmQ3HVhl5wtFUMXlUWlBINxwjdFQVN106kdpO
         3VRDhQ3JS9jtsbnBSgvKLZLSnDpUqdASkTYOrYkS10kV+4Pn5j+U8AtjIfrQZbyIEz2C
         L4yhPHgtWNeXtDQOmjWViNjwRh3gjUcx04YbogTnTRIiAo/Cfa9Oi+qKvst1NW0+9m/s
         +nC/iVBQg0XBblK5neSaQlOOLhvhBDq8f02f5QYbcXiHrbCofaTndRWAxYj4trXtSp3V
         oaEBDhN24e5iKJEWEXHtrtwvggYg3pfCqQZkTQTlYB0Tz+YWBjclutx2oHvlUbAeO9tY
         5ZAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980639; x=1796585439;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZgV1iyqTFkthxHZYXhGG86Kj2qdN3HRyH/wrvBG/z4A=;
        b=kyp4sZpmBsFRkXIjgWRzv2O2uwA/WhzuBrXhTzqEBSp4noGtNEZT2YyKRrhWpUDFFe
         UGVqMk5VXBdus0VyBIZWEVLgWk2SYQj2X0ppjhPYsKJgpYCvozW64fRuvZaDpmd+AcIQ
         bqYTecfwS6GeY7Jm0czra0VZ1yfVzOAf8iVVesD5z3dzHJuDa1lO+9aWuTA/LMQeu8ai
         DiKcgqB2Tk+ZzDx6c8fexJbp+hpx28daYdfm2Wulbfd45R7tOH/4mHQre+cJpsIur/x0
         VhCov+V6XzrVQhjr46C+RtR1OzxwxLsY6vCVyleb8UR7VNAYi3eXth6IXlELZ19kvwoX
         /AaQ==
X-Gm-Message-State: APuU4Z8CfB8VbCHGLz9ZKPMA/6P/7/XtbP1I4nuvI+SbbrMkavhQ4Q5f
	NW1M/jFFIAFa9o63Ch+wp1SYNlAR6OA9VyreO+K65IZWYNe4la29iZSkIKB/66v1
X-Gm-Gg: AZFdTZfTXIe1rqZu+9oBsdZL7EdWBxG+3GPe2Cq/Tjk/fYziGUuGQeyE3LXyWj5hTkz
	K++wH07ThH+1hBr8i68KDjGt/NB+QLplo1MiIi+GTsC99xs6KKIXZNHa7YUvL0+OIRC+eZ1t/5x
	ph/ozE84Brn/xDTVpj9KojIFSOyFRHAS88aezY9Gb6YFm4gWPxlcuRVY1EveIFfZVgofr1dzKnC
	xQxzk0vEPnsP3KvVPkEsBWbQU2/A9pVLmCTA+2VtfBOy8pbhuKn+j7ICvx1zOqmHfVYzqcmw5WZ
	A61sRELEC8R3OIOKbtBWUZ8nSDh1vjtadZ6cd6aNfatKC4UC5RBaDHLyHQmh+uRbVyPDPPFqZyE
	9kc/jY7fUyGf/EQwd5Rk7npIT+dCvbJtNpR0f8BMvmMk1MykyDniouksTZFhkPHPt6Qignd+N7x
	l2zJEZ+8F932xH2jnRSHBGoFWBGsn7u3KhTwm18m2rdiG4fHL+ManP9rynl4yM7U11LvMb8D8YW
	ZmSmQ/D5RmfuxSd92Kz4hwoohRxWEs6KWbNpaP4DvGCUhpeJspyzQI3UzfD+9XM4Wx1ZTpcTH2K
	AQidApQwMAWKoPKwx0ywBjc+6nuYyA==
X-Received: by 2002:a05:6512:b9d:b0:5c1:4f5e:4b59 with SMTP id 2adb3069b0e04-5c1bc844972mr9381526e87.58.1795980639357;
        Sun, 29 Nov 2026 11:30:39 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:38 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] HSI: omap_ssi_port: Guard TX wake writes with runtime PM
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033707.2.16928400219194317754.pattern-ext-074.8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The first TX wake request after autosuspend queues start_tx_work(). On
OMAP3, a timeout waiting for the parent SSI module to become ready rolls
back its clock enables and causes the port's runtime resume to fail.
The worker still writes the set-wake register, and the last stop still
writes the clear-wake register. The peer may never see wake asserted,
leaving the SSI protocol client waiting for READY until it times out.

Use pm_runtime_resume_and_get() and check that a wake request is still
outstanding before asserting wake. Track the asserted wake and its PM
reference under wk_lock so the last stop or removal clears wake and drops
the reference exactly once. Disable and drain the TX wake work during
removal and keep driver data available until runtime PM is disabled.

Verification included source review,
ARM object builds with and without CONFIG_PM, git diff --check, and
checkpatch. No runtime or hardware reproduction was performed.

Fixes: 7c5d81620ecd ("HSI: omap_ssi_port: prepare start_tx/stop_tx for blocking pm_runtime calls")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/hsi/controllers/omap_ssi.h      |  4 +-
 drivers/hsi/controllers/omap_ssi_port.c | 60 +++++++++++++++++--------
 2 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi.h b/drivers/hsi/controllers/omap_ssi.h
index c72f74b5bb42a..f4fdc553b98fb 100644
--- a/drivers/hsi/controllers/omap_ssi.h
+++ b/drivers/hsi/controllers/omap_ssi.h
@@ -66,7 +66,8 @@ struct omap_ssm_ctx {
  * @wake_irq: IRQ number for incoming wake line (-1 if none)
  * @wake_gpio: GPIO number for incoming wake line (-1 if none)
  * @flags: flags to keep track of states
- * @wk_refcount: Reference count for output wake line
+ * @wk_refcount: Number of outstanding TX wake requests
+ * @tx_wake: TX wake asserted with a runtime PM reference held
  * @work: worker for starting TX
  * @sys_mpu_enable: Context for the interrupt enable register for irq 0
  * @sst: Context for the synchronous serial transmitter
@@ -93,6 +94,7 @@ struct omap_ssi_port {
 	bool			wktest:1; /* FIXME: HACK to be removed */
 	unsigned long		flags;
 	unsigned int		wk_refcount;
+	bool			tx_wake;
 	struct work_struct	work;
 	/* OMAP SSI port context */
 	u32			sys_mpu_enable; /* We use only one irq */
diff --git a/drivers/hsi/controllers/omap_ssi_port.c b/drivers/hsi/controllers/omap_ssi_port.c
index a6d654be8c4a5..65c78d036caf8 100644
--- a/drivers/hsi/controllers/omap_ssi_port.c
+++ b/drivers/hsi/controllers/omap_ssi_port.c
@@ -577,9 +577,23 @@ static void start_tx_work(struct work_struct *work)
 	struct hsi_port *port = to_hsi_port(omap_port->dev);
 	struct hsi_controller *ssi = to_hsi_controller(port->device.parent);
 	struct omap_ssi_controller *omap_ssi = hsi_controller_drvdata(ssi);
+	int err;
+
+	err = pm_runtime_resume_and_get(omap_port->pdev);
+	if (err < 0) {
+		dev_err(omap_port->pdev, "Failed to resume for TX wake: %d\n", err);
+		return;
+	}
 
-	pm_runtime_get_sync(omap_port->pdev); /* Grab clocks */
+	spin_lock_bh(&omap_port->wk_lock);
+	if (!omap_port->wk_refcount || omap_port->tx_wake) {
+		spin_unlock_bh(&omap_port->wk_lock);
+		pm_runtime_put_autosuspend(omap_port->pdev);
+		return;
+	}
 	writel(SSI_WAKE(0), omap_ssi->sys + SSI_SET_WAKE_REG(port->num));
+	omap_port->tx_wake = true;
+	spin_unlock_bh(&omap_port->wk_lock);
 }
 
 static int ssi_start_tx(struct hsi_client *cl)
@@ -590,38 +604,41 @@ static int ssi_start_tx(struct hsi_client *cl)
 	dev_dbg(&port->device, "Wake out high %d\n", omap_port->wk_refcount);
 
 	spin_lock_bh(&omap_port->wk_lock);
-	if (omap_port->wk_refcount++) {
-		spin_unlock_bh(&omap_port->wk_lock);
-		return 0;
-	}
+	if (!omap_port->wk_refcount++)
+		schedule_work(&omap_port->work);
 	spin_unlock_bh(&omap_port->wk_lock);
 
-	schedule_work(&omap_port->work);
-
 	return 0;
 }
 
-static int ssi_stop_tx(struct hsi_client *cl)
+/* Called with wk_lock held. */
+static void ssi_clear_tx_wake(struct hsi_port *port)
 {
-	struct hsi_port *port = hsi_get_port(cl);
 	struct omap_ssi_port *omap_port = hsi_port_drvdata(port);
 	struct hsi_controller *ssi = to_hsi_controller(port->device.parent);
 	struct omap_ssi_controller *omap_ssi = hsi_controller_drvdata(ssi);
 
+	if (!omap_port->tx_wake)
+		return;
+
+	writel(SSI_WAKE(0), omap_ssi->sys + SSI_CLEAR_WAKE_REG(port->num));
+	omap_port->tx_wake = false;
+	pm_runtime_put_autosuspend(omap_port->pdev);
+}
+
+static int ssi_stop_tx(struct hsi_client *cl)
+{
+	struct hsi_port *port = hsi_get_port(cl);
+	struct omap_ssi_port *omap_port = hsi_port_drvdata(port);
+
 	dev_dbg(&port->device, "Wake out low %d\n", omap_port->wk_refcount);
 
 	spin_lock_bh(&omap_port->wk_lock);
 	BUG_ON(!omap_port->wk_refcount);
-	if (--omap_port->wk_refcount) {
-		spin_unlock_bh(&omap_port->wk_lock);
-		return 0;
-	}
-	writel(SSI_WAKE(0), omap_ssi->sys + SSI_CLEAR_WAKE_REG(port->num));
+	if (!--omap_port->wk_refcount)
+		ssi_clear_tx_wake(port);
 	spin_unlock_bh(&omap_port->wk_lock);
 
-	pm_runtime_put_autosuspend(omap_port->pdev); /* Release clocks */
-
-
 	return 0;
 }
 
@@ -1217,6 +1234,7 @@ static void ssi_port_remove(struct platform_device *pd)
 #endif
 
 	cancel_delayed_work_sync(&omap_port->errqueue_work);
+	disable_work_sync(&omap_port->work);
 
 	hsi_port_unregister_clients(port);
 
@@ -1227,11 +1245,15 @@ static void ssi_port_remove(struct platform_device *pd)
 	port->stop_tx	= hsi_dummy_cl;
 	port->release	= hsi_dummy_cl;
 
-	omap_ssi->port[omap_port->port_id] = NULL;
-	platform_set_drvdata(pd, NULL);
+	spin_lock_bh(&omap_port->wk_lock);
+	ssi_clear_tx_wake(port);
+	spin_unlock_bh(&omap_port->wk_lock);
 
 	pm_runtime_dont_use_autosuspend(&pd->dev);
 	pm_runtime_disable(&pd->dev);
+
+	omap_ssi->port[omap_port->port_id] = NULL;
+	platform_set_drvdata(pd, NULL);
 }
 
 static int ssi_restore_divisor(struct omap_ssi_port *omap_port)
-- 
2.34.1
