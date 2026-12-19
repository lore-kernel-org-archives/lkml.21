Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658374;
	b=Dp+u0VRCE0sukcfevxm/bxxNBBsLUaKkLU3t4lzmoW4/akzDqYo9z8LSmKqIhCHcpeeS
	 KiFGPFkWmllAm2sUzrEHNG723zjgnoHqaRoz86SAoTXyefUApmNQlSJumSvZfenS30xi6
	 6MAhu4EEPL9PVzO1U33W1yzzjpLJaAMQqcPEQIlSDgRTXOb5zoOjZ/CyaU1pNjOkmawdK
	 cCa+1GEvvuxyW9rlBt5mTWhsrELL3aWfgztSadbqAJ0jzM7XtxaeUTxz8PJ0GgvzvJI/Y
	 I80YolVcW7zMnRbVIBNN+uQx3YC5Vga7D+3AAD/Ts6lbjr1qnbsfViO9kIq2lcuvs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vg/iPz02gVgYQUFvMW8nRXjUWE6uEaSLMOHH0OCbmk8=;
	b=i1EIAXUdUgB5BrKKMhQw4BqFcjuVpsJAxAZ5caVpv/aLDSNEcZWuXyrL2muL7dFt++wp
	 mviF826CpH76hGRcvflXT37vwO4qthmbBslGFmNA+r18saeoWJ3P0PTY5BIgVUDPTipTI
	 o9WCt3NzR4r37wom/KvIsDgiXd8+VTgWB6d7Ru2NUmcv8LfYZoCXltVZdoK3E59ZVYPir
	 JWjpZVYbjIiZU2lxTF70TCsYKEXIi6Hla4DtQ+mUd13vaeDheLSouw7WQZXiModsEgHZu
	 EWmv8aS4CFpfSFuuWzlUeTMVMiBjKspKUVB4DwJvgYWiwSxsAqpOabOhsdKt7NW8TLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3Fpak9d;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC1E606A338
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC1E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3Fpak9d
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-539edfadfa9so572641b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658372; x=1798263172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vg/iPz02gVgYQUFvMW8nRXjUWE6uEaSLMOHH0OCbmk8=;
        b=u3Fpak9dNyV8FOYbrivyTo9hFUEIq6EWjOdwXj7+BaDzh2MtcaeBCVNKqUWD6aKQmJ
         DZz2okGk9lkwHpjPjw+jn/S4hb51CeGT2L9x2l8J2LfVnoExT8t6AWC8QeFZz22bVGVo
         S+Ry1DhIJaf68fKdkee9tBodrFno/FjcyPI4e8FvvAhH6+LDtalvHlHP4Zviqb2mUntI
         5kTjLwcDciWsZ0Dg2d36EoZ8WZ4DiewMNzIGXhLhDghkkI7pQzAIEzOEZg4+mhWGvR0o
         WMybMjfgjPQyC818kohYk8VAx0JJqn0wCuj7j7NaRcVeRMaNP6aVtQzFjEzXT+DqZgRV
         52xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658372; x=1798263172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vg/iPz02gVgYQUFvMW8nRXjUWE6uEaSLMOHH0OCbmk8=;
        b=m/PZ27ITgrSYuEqsYvhMdwdPwPnV9m6gHeiHhJnCnL+ZR4FrMWhkHcSbPAhOjQJPzB
         xTE978piVB/NjXq0Ulg80LaJmmRS4K20ZBX4lPugFDu955Io7pQzNqyCJGLlLrZFWhZ4
         zzrR609o0c3OQN8MEuSvl37ertMUJDjXD6O05lmn6izHQgOEpOuPeWlof5ns38lgWcy2
         /DBb3UReVJDz82Y2fU2kn4DL9OpFjE85gkpy53sOHULHMEAk0tMaDYPEROzzeTVRB1cR
         Cea1/ty74akRds6+M5clm72GNHcwDRoWtzeneytq6KCT+aKIcb/qEMlZiaYMEc8dvv4w
         MbwA==
X-Forwarded-Encrypted: i=1; AL+hErHGVJtScw4zSFO+sFEDnOU7n50kvVvMapeF7g24Vh2ost/GwzDS/IPMlL80VrXIIa0pr66kUlmsSNOI6G4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF98281bf/IXTme6buUvthu2K9Dl6U//4JkA5wCY/b4a60IGsiX
	afNBWNRfgKoDxJveGfofD7Hu5OiMIvZ8GGXrH0/NhvmzsV1kNFtsXiI2
X-Gm-Gg: AZFdTZencA7L80i+zOGMh+dXHFNFUoQrNGSE6j+rMeMNjplFm5GjsyBxj2zdWNxHVol
	lO4fRr51WuglA0ulr2o+wokAAjLgqzYsZe+sVxHs1jBaT+HKAJNi8aZX+PsstkyhPn4vnYQREHT
	MVAcQqaYnJ8usrA0dGowoYLYm1m/AUJR3CetXS1gt7BEIH8H9L9tu7sMM0xOGvqqd+oP5Dbc9tV
	SjNe5FQ5mRJBHOMQd25SmtFqS7pMqZoZUG/T9M86JdV2kW5umzKjg5PMQfdJspQHGyCOe4iTywL
	9WFoDzwldwRo4jKnKsa9h4Crzn/P1kP2PFzDCTpctRgIR7LMsPazYhA1XMv5MLRTb92Na+Y31yN
	prBMHBGvEPMh0U4xn8ByXHHy86x6zbViKyt3ac6thOqcZ0+P16nHOekHAp4+rAlEgtZin+zTKhC
	+PnkqbTrFS0wPFjhsqe8wX/O1a8HIgJJkLCWM44cnDGqd1LVwDMcPlPwV7cZvHFgMFzn+CTOPrU
	GaDzBdl1TQqGQOrQCrIPD9TIlFYdFiUt1/duxLSIQ3ArrTSH8v+4k3KvaKMwXo14Gr4arU54BhI
	nrYCa4F5FFplxPAKeZJjmeICJeG8VmSeaEjLoIY1yzhIC6k=
X-Received: by 2002:a05:6808:1b90:b0:4d6:9283:1dec with SMTP id 5614622812f47-5856de4c21amr389839b6e.58.1797658371840;
        Fri, 18 Dec 2026 21:32:51 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:32:51 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:40 -0600
Subject: [PATCH v2 4/4] drm/imagination: Do the FW-requested soft reset
 outside the IRQ thread
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-4-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=4080;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=f0s/glbJmjN+feuKhb9AY+C9jNIXEV2NQe7F3xHPH5M=;
 b=cq+2wy81MJfhEkQZnTT1H77kfAg6ztGCXX0B5bQ5niamJj+ej5CNQDbrR04mt2ssMDUtO8CSN
 9go5fd+jFY1DqV56Nx5l36+gouaX5LnVdkFwQ/0Mn+KchBiIyA0Ligj
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The threaded IRQ handler runs the soft reset the firmware asks for, which
takes reset_sem. A hard reset holds reset_sem while disable_irq() waits
for that handler, so the two can deadlock. Run the soft reset from a work
item, where it can wait for the handler.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_ccb.c    |  3 ++-
 drivers/gpu/drm/imagination/pvr_device.c | 12 ++++++++++++
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_power.c  | 11 +----------
 4 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index e408df74853d..67b6e39645cc 100644
--- a/drivers/gpu/drm/imagination/pvr_ccb.c
+++ b/drivers/gpu/drm/imagination/pvr_ccb.c
@@ -143,7 +143,8 @@ process_fwccb_command(struct pvr_device *pvr_dev, struct rogue_fwif_fwccb_cmd *c
 
 	switch (cmd->cmd_type) {
 	case ROGUE_FWIF_FWCCB_CMD_REQUEST_GPU_RESTART:
-		pvr_power_reset(pvr_dev, false);
+		/* A hard reset waits for this handler with reset_sem held. */
+		queue_work(pvr_dev->sched_wq, &pvr_dev->fw_restart_work);
 		break;
 
 	case ROGUE_FWIF_FWCCB_CMD_FREELISTS_RECONSTRUCTION:
diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 35eaa54f75ed..d54189e357bb 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -272,6 +272,14 @@ static void pvr_device_safety_irq_init(struct pvr_device *pvr_dev)
 		num_ecc_rams > 0 || PVR_HAS_FEATURE(pvr_dev, watchdog_timer);
 }
 
+static void
+pvr_fw_restart_worker(struct work_struct *work)
+{
+	struct pvr_device *pvr_dev = container_of(work, struct pvr_device, fw_restart_work);
+
+	pvr_power_reset(pvr_dev, false);
+}
+
 /**
  * pvr_device_irq_init() - Initialise IRQ required by a PowerVR device
  * @pvr_dev: Target PowerVR device.
@@ -288,6 +296,7 @@ pvr_device_irq_init(struct pvr_device *pvr_dev)
 	struct platform_device *plat_dev = to_platform_device(drm_dev->dev);
 
 	init_waitqueue_head(&pvr_dev->kccb.rtn_q);
+	INIT_WORK(&pvr_dev->fw_restart_work, pvr_fw_restart_worker);
 
 	pvr_device_safety_irq_init(pvr_dev);
 
@@ -317,6 +326,9 @@ pvr_device_irq_init(struct pvr_device *pvr_dev)
 static void
 pvr_device_irq_fini(struct pvr_device *pvr_dev)
 {
+	/* The IRQ handler queues fw_restart_work, so stop it first. */
+	disable_irq(pvr_dev->irq);
+	cancel_work_sync(&pvr_dev->fw_restart_work);
 	free_irq(pvr_dev->irq, pvr_dev);
 }
 
diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index 80a112944028..c117a9936bb0 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -337,6 +337,9 @@ struct pvr_device {
 	/** @sched_wq: Workqueue for schedulers. */
 	struct workqueue_struct *sched_wq;
 
+	/** @fw_restart_work: Work item for the soft reset requested by the FW. */
+	struct work_struct fw_restart_work;
+
 	/**
 	 * @ctx_list_lock: Lock to be held when accessing the context list in
 	 *  struct pvr_file.
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913d7c..594302bfcef7 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -529,16 +529,7 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
 	}
 
 	/* Disable IRQs for the duration of the reset. */
-	if (hard_reset) {
-		disable_irq(pvr_dev->irq);
-	} else {
-		/*
-		 * Soft reset is triggered as a response to a FW command to the Host and is
-		 * processed from the threaded IRQ handler. This code cannot (nor needs to)
-		 * wait for any IRQ processing to complete.
-		 */
-		disable_irq_nosync(pvr_dev->irq);
-	}
+	disable_irq(pvr_dev->irq);
 
 	do {
 		if (hard_reset) {

-- 
2.56.1

