Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292964;
	b=GHZbFVg/FuhpS1gKsaGI857wDAckhhXPg5HzYILHNbMc5GG6AmiPLVmFBT9/JCJD+PxX
	 hqPVnqzk2d+XtdFKOH2B6DX0nENkubfk7H8Bt/yfI24sof9AXFf2d7rDjJVP74vkLpFXt
	 1m6osqoPyCBCTanNT5NuvvPfb+OB1vdUvJPKToydt3loWa0FyS/OkjUBeoZ62WMgVW8Lw
	 uHn8gR+d+6Zy6Nn23KoAimXCh23Rij2SgIPcvkseN/MStmlYIGAHVEJ1l5+Bkb4e5V+jG
	 AfTZipo4V+bM2rNk8PR4tuH9vAAjSxEImz2+7FP+Z7q1ySAGRSEqx7HNt0u7T52/UGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292964;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=EvmntQIb6IkNABysl2OPLpQr1ju5EXMkLPn/ukwHBzw=;
	b=4c5VSILB7JrjOAT0PRKjpBvLD2qA6/3PdzBszhwl/yd5jBUcrCirHVu5c24qIGfgCDNx
	 30VMLH8dBU8dqxcqvsr2UJh1ACp3w1/FG+RhMnT1ft8gX7q8dqVog0ygeAExWrdPnVDJt
	 oPZ+9S468oTSVWg9hu/U2ogDkP8p6eMQSKXPKu/mRuqju38wrLGsKlb19eimWW+1s2ZE0
	 ssjbKgfigCVSZ8WrKBsQE5sLEWfUef8LllnP8/XG0GcG1p0mkciUQP1wUFtVjfEmjHmxj
	 WI2D2v7a7P/Vazgm/pXhrhQfTi7zhfir+y7iyFHz9Ups/6WTccWBc5nJ3QTKgu5SuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=f+c1q7k4;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37914606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37914606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=f+c1q7k4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796292920;
	bh=EvmntQIb6IkNABysl2OPLpQr1ju5EXMkLPn/ukwHBzw=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=f+c1q7k41bZO5Zme2kMiB4BkcE4WEP/nc1ucTknAzSZ5WgTVPPWBXIJRp+ss8tGFa
	 tv1HFd5yl19BDw7DzMNvJPXfAP9gNWyP2UigVCVcudcM3+OiZHKA0BBnViZUjgaBBp
	 X60j5lxkU0xv/oQzE06Iqf61EO0lXrklUxTcmOAY=
X-QQ-mid: esmtpsz18t1796292919t01c76206
X-QQ-Originating-IP: ILLK/+Vpmo7iBD7BSc/T7LLRF/hlX7QUMv0nD5AdyKc=
Received: from LT-LIANGBAIHUI.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 18:15:16 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14687031345031812472
EX-QQ-RecipientCnt: 14
From: Baihui Liang <liangbaihui@linux.spacemit.com>
Date: Thu, 03 Dec 2026 18:15:15 +0800
Subject: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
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
Message-Id: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIADJBEWsC/33NTQ6CMBAF4KuQri2h09qCK+9hXFSYwhj5CQWCM
 dzdogtdoLN7yZvvPZjHntCzQ/RgPU7kqW1CULuI5ZVtSuRUhMwgAS0SyDjVJe9qbseh9aPvsCm
 4MQaKVCqhnWHhsevR0fxCT+d39uPlivmwSmujIj+0/f21Oom193dgElxw0OlepCqxUuHxRs04x
 76zOdY0xHlbs3Vpgo8VbtOCYCkwOs2cduCyn5b8ssBsWjJY0uo9IkCRXWDTWpblCc1rkldnAQA
 A
X-Change-ID: 20261029-img-pm-autosuspend-7772d83416f7
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, gye976@gmail.com, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, Brajesh.Gupta@imgtec.com, 
 Baihui Liang <liangbaihui@linux.spacemit.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796292917; l=8397;
 i=liangbaihui@linux.spacemit.com; s=20261015; h=from:subject:message-id;
 bh=TVAicS4knf6w3DcgcoNd1ANXuAW/vW+pfoRq3Kfjj3U=;
 b=jo1r6hda/gbHQFIwWACIDVM6yVnmVR6wx9r4V5sh8EwZYRc35AL2b+5+kftGczLGJ+MUzMQY0
 nCEsREOfLeiA9p6yJDj82Oc55/3tKhcqUW8eApVT10qWmB6NMkz9oLO
X-Developer-Key: i=liangbaihui@linux.spacemit.com; a=ed25519;
 pk=L9Pa1YBHFuJrRPNu/FfSW/likBvv9j2dUrR3r+YyJ5M=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MMRwY2QoRaEQVLYp5mCXkeOzvWCPTXuo5QIUVntUQ6Cd38YRU/L1fM6b
	5G2NTJ8ghe/1zUtlJqOLlcOjpzURRxT2THm+g4d4om/pZcROl/HlXQGHERWAcHrYc2OzeOj
	1FCpyXpzjH6fD+0goe7Pe6i6cryDH0iMViKfMY3Cv2WM/pOZwjrfPv7yZVekbbf07vww2yC
	8tVhF08T908o7O3CvruC3a0LyomB82o2Qn93J8PSXG0/na0dpVTWfsiNY+LvX1zwjOHN2hy
	PKxCuOIanL9FZs7p6cEf7k6JG3L+EN/KAojRakvj5HDUbXh3PnhGVIqCCBlFb4XiJlef8ky
	6g0VcSBzWjU4dI62TcP4iq/dYGiZHLY5bwmDUeytIniqG/x7qKY96wMmy8C/TvzjvNFX/aP
	dzo9WS/hsbM4a8MnyejFh0aieaeE2z2ei1sk5ohd4IjeuxHnMzYuAqKThcqUwSPmKYu5jCF
	4PHsaXyzATnap3EJapdPLMU6q1KDHX+UG4gKxbps+wDPQUn4CrQVrFAN260OGmxTMfzeF8U
	+FjTdXAI9KOf/40HSnGuUVr7cWnsfFaYoHaZSw7qyKi0j0naTFmb1JnfiHIXSjhdglqk5P6
	CpWsLKoGKcYtteAEiDON4m0xEFlUBZdCVDQa3HsfiECOCDKJPRimGAnq1wXA9FpYGhx2htX
	39fX0OSFnJRdJmPPvkH4LsV5hF7uGMv0bTsaxtPAm4BlplSQVD0htwfkuB86adGu0jYX5K8
	eglDvDC7HwO5M+uwnFwbnfSDpC+0hizus9NrNrnymhhF8CydzuvRIFMMExINKwrkQJMupK/
	JfNo5DnCFAjwntK/+LKS0KmvL/gOSfL2DhmJ2jaj/C5fWbKY7Dk3GjqKj2mIOYVVFGN6lMp
	UPwYUwlQTa7pMiNJy1/v575EmKjYjIB5Hrm+ND4NcWLHj0w292i8jA/A4o15A3rzjGtV5F5
	lxUygy24KcbIqr1S8taE7fIzGDl8a6VFVG1t5JlVsvJ96/Vk3ZhnQeRapEhPkFIWkCtJDda
	bY71q4R6B90A5Bm8UC6EldriBN46FhLnh++bh+m7oFrJnDaqovLnM0oN6zDJmVEchRDkMan
	gBAkJzW+nPcUfy089H7JtC1svGFf04+iSEzMKyVcwl/
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

pvr_power_device_idle() rejects runtime suspend while the firmware
hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
idle notification after rejection, so no further pm_runtime_put()
arrives on an idle GPU and the device stays powered indefinitely.

Move the idle check into pvr_power_device_suspend() and return -EBUSY
after pm_runtime_mark_last_busy() so the PM core reschedules the
autosuspend timer and retries until the firmware is idle.

Factor the power-off sequence into a helper and call it from the
removal path with runtime PM disabled, bypassing the idle check.
Power off before destroying the job and free-list ID arrays, since
the IRQ handler can still process firmware commands during shutdown
and look up free-list IDs.

Fixes: 727538a4bbff ("drm/imagination: Implement power management")
Signed-off-by: Baihui Liang <liangbaihui@linux.spacemit.com>
---
Tested on SpacemiT K3 (PowerVR Rogue BXM-4-64) by running vulkaninfo
repeatedly in a loop. Without this change the device intermittently
stayed runtime-active after the last user went away, because the
firmware had not yet reached ROGUE_FWIF_POW_IDLE when the idle check
ran. With the change the device reliably suspends.

Changes in v4:
- Inline pvr_power_device_shutdown() into pvr_remove() and drop the
  interface; move drm_dev_enter() into pvr_power_device_off().
- Destroy the job and free-list ID arrays after pvr_device_fini(), so
  they outlive the IRQ handler when power-off fails.
- Guard the fwif_sysdata access in pvr_power_is_idle() with initialised.
- Add the missing Fixes tag and the K3 reproduction steps.
- Link to v3: https://patch.msgid.link/20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com

Changes in v3:
- Factor the shared power-off sequence out of the runtime suspend callback.
- On driver removal, disable runtime PM and bypass the firmware idle check.
  Power off the GPU before destroying the job and free-list ID arrays.
- Link to v2: https://patch.msgid.link/20261111-img-pm-autosuspend-v2-1-427689f6f2f9@linux.spacemit.com

Changes in v2:
- Move the pvr_power_is_idle() check into pvr_power_device_suspend()
  and return -EBUSY after pm_runtime_mark_last_busy().
- Drop pvr_power_device_idle() and pass NULL in RUNTIME_PM_OPS().
- Link to v1: https://patch.msgid.link/20261029-img-pm-autosuspend-v1-1-26851840a34e@linux.spacemit.com
---
 drivers/gpu/drm/imagination/pvr_drv.c   | 28 +++++++++++++++++---
 drivers/gpu/drm/imagination/pvr_power.c | 47 +++++++++++++++++++++------------
 drivers/gpu/drm/imagination/pvr_power.h |  2 +-
 3 files changed, 55 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274..36ba30f859b 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -24,6 +24,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
+#include <drm/drm_print.h>
 
 #include <linux/err.h>
 #include <linux/export.h>
@@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *plat_dev)
 	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
 	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
 
+	pm_runtime_disable(drm_dev->dev);
+
 	WARN_ON(!xa_empty(&pvr_dev->job_ids));
 	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
 
-	xa_destroy(&pvr_dev->job_ids);
-	xa_destroy(&pvr_dev->free_list_ids);
+	/*
+	 * Power the device off before teardown. If this fails the IRQ may remain
+	 * enabled and its handler can still process firmware commands and look
+	 * up free-list IDs, so the ID arrays must outlive pvr_device_fini(),
+	 * which releases the IRQ.
+	 */
+	if (!pm_runtime_status_suspended(drm_dev->dev)) {
+		int err = pvr_power_device_off(pvr_dev);
+
+		if (!err)
+			pm_runtime_set_suspended(drm_dev->dev);
+		else
+			drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
+	}
 
-	pm_runtime_suspend(drm_dev->dev);
 	pvr_device_fini(pvr_dev);
 	drm_dev_unplug(drm_dev);
 	pvr_watchdog_fini(pvr_dev);
 	pvr_queue_device_fini(pvr_dev);
 	pvr_context_device_fini(pvr_dev);
 	pvr_power_domains_fini(pvr_dev);
+
+	/* The IRQ is gone now, so the handlers can no longer look these up. */
+	xa_destroy(&pvr_dev->job_ids);
+	xa_destroy(&pvr_dev->free_list_ids);
+
+	pm_runtime_enable(drm_dev->dev);
 }
 
 static const struct pvr_device_data pvr_device_data_manual = {
@@ -1516,7 +1536,7 @@ static const struct of_device_id dt_match[] = {
 MODULE_DEVICE_TABLE(of, dt_match);
 
 static const struct dev_pm_ops pvr_pm_ops = {
-	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, pvr_power_device_idle)
+	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, NULL)
 };
 
 static struct platform_driver pvr_driver = {
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f..857e0c5cc0e 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -152,6 +152,10 @@ pvr_power_fw_enable(struct pvr_device *pvr_dev, bool rpm_resume)
 bool
 pvr_power_is_idle(struct pvr_device *pvr_dev)
 {
+	/* Nothing to drain before the firmware is up, or after it is gone. */
+	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
+		return true;
+
 	/*
 	 * FW power state can be out of date if a KCCB command has been submitted but the FW hasn't
 	 * started processing it yet. So also check the KCCB status.
@@ -367,12 +371,10 @@ const struct pvr_power_sequence_ops pvr_power_sequence_ops_pwrseq = {
 };
 
 int
-pvr_power_device_suspend(struct device *dev)
+pvr_power_device_off(struct pvr_device *pvr_dev)
 {
-	struct platform_device *plat_dev = to_platform_device(dev);
-	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
-	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
-	int err = 0;
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	int err;
 	int idx;
 
 	if (!drm_dev_enter(drm_dev, &idx))
@@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
 	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
 		err = pvr_power_fw_disable(pvr_dev, false, true);
 		if (err)
-			goto err_drm_dev_exit;
+			goto out;
 	}
 
 	err = pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
 
-err_drm_dev_exit:
+out:
 	drm_dev_exit(idx);
 
 	return err;
 }
 
+int
+pvr_power_device_suspend(struct device *dev)
+{
+	struct platform_device *plat_dev = to_platform_device(dev);
+	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
+	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
+
+	if (!pvr_power_is_idle(pvr_dev)) {
+		/*
+		 * The firmware has not drained the GPU yet. Refresh last_busy so
+		 * the PM core reschedules the autosuspend and retries this callback
+		 * until the firmware becomes idle.
+		 */
+		pm_runtime_mark_last_busy(dev);
+
+		return -EBUSY;
+	}
+
+	return pvr_power_device_off(pvr_dev);
+}
+
 int
 pvr_power_device_resume(struct device *dev)
 {
@@ -427,16 +450,6 @@ pvr_power_device_resume(struct device *dev)
 	return err;
 }
 
-int
-pvr_power_device_idle(struct device *dev)
-{
-	struct platform_device *plat_dev = to_platform_device(dev);
-	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
-	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
-
-	return pvr_power_is_idle(pvr_dev) ? 0 : -EBUSY;
-}
-
 static int
 pvr_power_clear_error(struct pvr_device *pvr_dev)
 {
diff --git a/drivers/gpu/drm/imagination/pvr_power.h b/drivers/gpu/drm/imagination/pvr_power.h
index c34252bda07..54c3ebd7fcd 100644
--- a/drivers/gpu/drm/imagination/pvr_power.h
+++ b/drivers/gpu/drm/imagination/pvr_power.h
@@ -16,9 +16,9 @@ void pvr_device_lost(struct pvr_device *pvr_dev);
 
 bool pvr_power_is_idle(struct pvr_device *pvr_dev);
 
+int pvr_power_device_off(struct pvr_device *pvr_dev);
 int pvr_power_device_suspend(struct device *dev);
 int pvr_power_device_resume(struct device *dev);
-int pvr_power_device_idle(struct device *dev);
 
 int pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset);
 

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261029-img-pm-autosuspend-7772d83416f7

Best regards,
--  
Baihui Liang <liangbaihui@linux.spacemit.com>

