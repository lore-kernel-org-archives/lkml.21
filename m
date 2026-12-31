Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708378;
	b=WR4Tp1QmN5qylO7IrBo4HduqzUm7XaEtKj0EfwAb+E6ahR7yu4A05HaV8ScynoF5/I1r
	 Ekuugur3fT7Te8URv5AT06NKZ7X32xxcGAFRYBkLGsMVvWgm7O7nM5bqAcoVBbNwrU8cx
	 +WOJ8SDGogJzuOUk/Pg1T10wVKD1XK9vTGmZlGGw8Mi2q3h3po/OtKuzqIk2dGatC9q7p
	 XhOUXgXfZfhOho3g5AM3ihwA1uXW60ftqFs6iRcpC3tAbk3LV/zpk/RuQDlM8gwzwv1As
	 2L5DLXfKt7ST+aB776czl4+MuYbzuXX2BqUjq6kCnMtsxYkmyWs5bkaxVgKcn3+1NNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708378;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=gH9xLaNwOQB/2hRvTPAlOUFGJeDGeAxqtAq5yFF1J8c=;
	b=VEXafx3nxOVwDvbf/qpeTVIpAHnc5g5d9rSUX7Z3H+V9uP0/XFKXOi/++zD0jYfNjSh6
	 uNq0HaH3WNChP6BOlOp0mFPvW8BNyeXr8u5ClN4xprTywQn5vl7CvFRanMe418yVVfpdb
	 /+shzpkY1M21sd4V/e6vhmPFZF1+bNoqQS1K1x0qfO+osZIY16tL8DyI8qBxen3WiovGe
	 ZA6XCg5LSOkQR3dbd/jqIs1+zecW3HvC7jVmVkNdWVv/UP8aH3MP6m9ZgJDXROR1kqvA2
	 DysEQMl2Gx3xTcJut4ZqbqceVol/0qPh9LvnK2pFpn6pNPumC/qye/+9XpOXGQDL8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=RaQUKgBG;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F540606A688
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F540606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=RaQUKgBG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798708357;
	bh=gH9xLaNwOQB/2hRvTPAlOUFGJeDGeAxqtAq5yFF1J8c=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=RaQUKgBG7pj4+BeQqHS3YjCP2ED6fuOOXQvesb5SGzXqgFMZCWzvdt22h82QKAFHY
	 iZl4JzRoCfGBgvpe8RSwaP3V3dlqz4WkC0viJ3+GHrg67/KaokwlvNoU74MCx9CIDf
	 9wpwf/ARTxr+zUMg/vSx6+TGT71mp8qc0A4/aaMQ=
X-QQ-mid: zesmtpgz7t1798708355t4474f3b6
X-QQ-Originating-IP: Hvfs2c9Iy0hmoJo7AHOEs44pzCAQaMyX3daXY189mUI=
Received: from LT-LIANGBAIHUI.dc.com ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 17:12:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13183565530235466
EX-QQ-RecipientCnt: 14
From: Baihui Liang <liangbaihui@linux.spacemit.com>
Date: Thu, 31 Dec 2026 17:12:28 +0800
Subject: [PATCH v5] drm/imagination: re-check firmware idle state before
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
Message-Id: <20261231-img-pm-autosuspend-v5-1-6220bba7b48f@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAHscNmsC/33Ny27DIBAF0F+JWJcIBsyjq/5H1QWBIZmqfsjYV
 qrI/16cLtKF09ld6c65N1ZwJCzs9XBjIy5UqO9qaF4OLF5Cd0ZOqWYGAowU4Dm1Zz60PMxTX+Y
 yYJe4tRaSU1qabFl9HEbMdL2j7x+/ucynT4zTJm2NC5WpH7/vq4vcev8OLJJLDsY10mkRlMa3L
 +rm67EMIWJL0zH2LduWFnhY9XYtqJYGa5zPJkP2Ty31xwK7a6lqqWAaRIDkT/DU0g8LhNq1dLV
 SjsJZLb3DZtda1/UHzMwWILMBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708354; l=6409;
 i=liangbaihui@linux.spacemit.com; s=20261015; h=from:subject:message-id;
 bh=dSn2JL3LwBd52AVCK+86JPwlFxSo2NTpMlvfPJ0/V7I=;
 b=k41fN1SjxzdugUBPNJdbbUGQ0ctb2+lNHWURKPfIP1UARgvmpWG17j62p62pVPbhd2oQA126f
 5MWsZggeOqrB7b6M4IFd2WZd3JC7+gyQQaajTGVY1OxIAicsWsgc9SZ
X-Developer-Key: i=liangbaihui@linux.spacemit.com; a=ed25519;
 pk=L9Pa1YBHFuJrRPNu/FfSW/likBvv9j2dUrR3r+YyJ5M=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MwpepRsOQ6lv426JpJZxrdN9RtvGo+W/nSxzTiWhhYyX7RRP3kcIDrsU
	GNqF/Bq7WC4dKA4FZzT1MhlEmCxksyqbA+pY/1UswvOXzrXS2bSjY3qTeDnuaO56lhvOgj/
	IL30YvTQn86QjwMj35/+inKdfBi7DlqkznKym5Hw09XR3WYlTmxKOv9rKUBKFCX2jBx5TJ6
	3Kj2qmHfHBpKjZqLIZlWRSR6I1Mhm9t3w6xHINHg8ZIAv0BnSz8xeQ4dO3jiqfdXaCeYype
	rkwcj/z14K/JrkvjW/Yiq6HMTxFSmBvPcEtppJwP0cIZL2DaZYNrxVpdCeKrkIkBgFY8B+2
	AIltWsnr7qB6i8aUiw42DIM+ivk0xgudyGsTlO6aE10dsEerG7Dt10NKkIJntFv5Pk2WGK5
	I3ryL6VEjCxCqNwVRZCseE/QqRquM6YPxlMtirgKdP/3UHwPecFVfVd1LZPFKglswyG3p+R
	rS36r9Z1i9mwwFRpRk8FEC1rbm1UEZKTu+uysjJb7dL0lzcHtX/W8+Ia3ZaUO+Gwv83xE+P
	VdmtpkUQDEVIECOyjK8wpHEHiQDiZvdZ58WMgCpNwOCw5KOihV3+cgX2fLMKlPranZmoh76
	obGDfTBhExAHvYehMPBpqlsv0GqR0xnI46Ke6Jml7PxpUSo0lqLc/CusgbHpWEugo7BbT0b
	nmGs8hvMzMVW+A+a/HCPP2vpYhQ+5ILMllsKeDgLNE1GaN1uw1iLOUTL0AcaDeRU8VKfC7J
	fnOddqirwGercXc9sdQR5pHDFV5Rc0M0fMUaPWcR1Ps/J1WgfNS56V5u3dCeRM1TWQgICyd
	yRDTCzW10dw5Ym3rGy2pdx7Hdk7wqtxWtOx42ERFQzd5avIiNdNVEHgeEmsIgBBA1lME80m
	UX41cDiSypbWsRELsIBS+AAqFbfha7/HPuboeC+s4Se5myM2UNTGVa5wNlQhFurOTHGwJTJ
	OwovOkQQD2e+loZBqATOpmUu+nromTwRXFr1VJyuQlyL27z9qZqXNNfPRH1TLtjtfC1ujSR
	FflhvY8nJFtirA/xd35582OoFQYwSajT8AHeKM+VfQMF4PA40rQ9n7ZisBPmw+WxCl0OZ/i
	H9+IJ0NJ2pS5QZIqMp9lQvjZW6AwAWcKg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

pvr_power_device_idle() rejects runtime suspend while the firmware
hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
idle notification after rejection, so no further pm_runtime_put()
arrives on an idle GPU and the device stays powered indefinitely.

Move the idle check into pvr_power_device_suspend() and return -EBUSY
after pm_runtime_mark_last_busy() so the PM core reschedules the
autosuspend timer and retries until the firmware is idle.

Skip the firmware-idle check during removal so the existing synchronous
pm_runtime_suspend() can still request forced firmware idle. This
preserves the runtime PM usage-count check and the DRM unplug guard.

Fixes: 727538a4bbff ("drm/imagination: Implement power management")
Signed-off-by: Baihui Liang <liangbaihui@linux.spacemit.com>
---
Changes in v5:
- Keep pvr_remove() on the runtime-PM path; skip only the firmware idle
  check during removal.
- Check drm_dev_enter() before the firmware idle state to avoid retrying
  autosuspend after the device has been unplugged.
- Link to v4: https://patch.msgid.link/20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com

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
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_drv.c    |  3 ++-
 drivers/gpu/drm/imagination/pvr_power.c  | 24 ++++++++++++++----------
 drivers/gpu/drm/imagination/pvr_power.h  |  1 -
 4 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index d51c57cf933..f0a1a197174 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -315,6 +315,9 @@ struct pvr_device {
 	 */
 	bool lost;
 
+	/** @removing: Skip the firmware idle check during device removal. */
+	bool removing;
+
 	/**
 	 * @reset_sem: Reset semaphore.
 	 *
diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274..a8204923a73 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -1475,6 +1475,7 @@ static void pvr_remove(struct platform_device *plat_dev)
 	xa_destroy(&pvr_dev->job_ids);
 	xa_destroy(&pvr_dev->free_list_ids);
 
+	WRITE_ONCE(pvr_dev->removing, true);
 	pm_runtime_suspend(drm_dev->dev);
 	pvr_device_fini(pvr_dev);
 	drm_dev_unplug(drm_dev);
@@ -1516,7 +1517,7 @@ static const struct of_device_id dt_match[] = {
 MODULE_DEVICE_TABLE(of, dt_match);
 
 static const struct dev_pm_ops pvr_pm_ops = {
-	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, pvr_power_device_idle)
+	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, NULL)
 };
 
 static struct platform_driver pvr_driver = {
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f..51f5a40fccd 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -378,6 +378,20 @@ pvr_power_device_suspend(struct device *dev)
 	if (!drm_dev_enter(drm_dev, &idx))
 		return -EIO;
 
+	/* Removal must still be able to request a forced firmware idle. */
+	if (!READ_ONCE(pvr_dev->removing) && READ_ONCE(pvr_dev->fw_dev.initialised) &&
+	    !pvr_power_is_idle(pvr_dev)) {
+		/*
+		 * The firmware has not drained the GPU yet. Refresh last_busy so
+		 * the PM core reschedules the autosuspend and retries this callback
+		 * until the firmware becomes idle.
+		 */
+		pm_runtime_mark_last_busy(dev);
+		drm_dev_exit(idx);
+
+		return -EBUSY;
+	}
+
 	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
 		err = pvr_power_fw_disable(pvr_dev, false, true);
 		if (err)
@@ -427,16 +441,6 @@ pvr_power_device_resume(struct device *dev)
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
index c34252bda07..7d8df45c7b1 100644
--- a/drivers/gpu/drm/imagination/pvr_power.h
+++ b/drivers/gpu/drm/imagination/pvr_power.h
@@ -18,7 +18,6 @@ bool pvr_power_is_idle(struct pvr_device *pvr_dev);
 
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

