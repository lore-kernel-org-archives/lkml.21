Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491212;
	b=4JNduoPCk4jmuSFE/6dtdATL05Yk00LUMkIOVXDuMR+K6fP9t4VStEmmkBJ+ibyEJ/MJ
	 IW5uHVv45UbKzt621kfUbZUIxzsXe1dZyB9oIME9hOr2cdb/NjzQgVlGzPhZvvRV6101O
	 uLe334VXiRdpXegcJqHrj6LtT5xWpr3O/XEQO/dYHGwhc5KcnmB60qYNLEhGUH7BIHjTd
	 sNkhI3lTyeRF3dQ75Jz8uOHlf/AqVSvG1FqWmGIh/8nrUOCgtTvNnpy2dxjtHBrGzw9yC
	 EmM3GJQEGjV8OlXga4bs+G50djZgm4B3wCnR0ta5Xz8aFPkNTv7PzYbgFF+3PEx+bVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lW9mjEMJ/uZCFFw2Aa9EIQFj5T12kkIFNHexv/KTHaM=;
	b=a4ChUjvLdUVAHoJlvBfA4BBrrDExEBmxGgouNw8XFnE7bEzQkzxDMOaonm3MPlsns3lZ
	 C0kgnS3Pz1mom50n7PHodCXU8w/NMCUGPZvdM8Hj91kEuGyhN4O4cPI9u1cUfj78BWiA6
	 QdQFIG6mdEorzhyzddxC+4XDX5mok+t8KgkjVfHsHZsDdzJli3g5T9dbFr+4In+pgvwdW
	 azVNwUh1MPwca3KCc/ljBGw0TdOlL3XGDmzcjAjuMrzYDkgvNQf3tRSbrOA4Yb6ROmdjC
	 PmMODkkX7iN1kGUrCWacW1CzpBQmxhESQvW6lfLULLqLeuEoNSZtd/Uq9N4tbxOgXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PiVpikzO;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE876606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE876606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PiVpikzO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=lW9mj
	EMJ/uZCFFw2Aa9EIQFj5T12kkIFNHexv/KTHaM=; b=PiVpikzOQSkldi2uW/A3O
	wlNFXW0+d1erFMHU3l+9S2OT+dxYnAASoyLY3hX56khdZhwIVxbBgOjN1PJ4uqw3
	lswHxgKPXxqlBzAoaVzSTCeo1uGzEWHPgZg7MrEwSLqIsYiPPAcvJZtLEkY2mxXB
	wN6d5Hyu6BSc4h918RcvqE=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQC3FrxBzDJrY8oqAA--.13506S2;
	Tue, 29 Dec 2026 04:53:21 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Alessio Belle <alessio.belle@imgtec.com>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	imagination@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/imagination: Avoid deadlocks between GPU reset and the watchdog
Date: Tue, 29 Dec 2026 04:53:19 +0800
Message-ID: <20261228205319.69717-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yQQGZQC3FrxBzDJrY8oqAA--.13506S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF15tw1UKw1fGF1kCF4xXrb_yoW5uFyrpr
	Z3Casxt3yxXF4IqrsFq3WkZa48ua10ya47Jr15Kr9a9a15Wr95tr1Fqa4UJFWrArZ7Z3y3
	Xr1avrWrZFWjgF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtV
	WrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	W7MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWx
	JVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jfsqXUUUUU
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

A firmware-requested soft reset runs in the threaded IRQ handler and
calls pvr_power_reset(pvr_dev, false), which holds reset_sem for writing
while pvr_power_fw_disable() calls cancel_delayed_work_sync() on the
watchdog. If pvr_watchdog_worker() detects a KCCB stall and calls
pvr_power_reset(pvr_dev, true), it blocks on down_write(&reset_sem) and
deadlocks with cancel_delayed_work_sync(). Conversely, if a hard reset
takes reset_sem first and calls disable_irq(pvr_dev->irq), it waits for
the IRQ thread while the IRQ thread blocks on reset_sem.

Use non-blocking cancel_delayed_work() in pvr_power_fw_disable() when
called under reset_sem (!rpm_suspend), and guard KCCB stall polling in
pvr_watchdog_worker() with down_read_trylock(&pvr_dev->reset_sem) and a
!pvr_dev->lost check so an in-flight watchdog poll skips KCCB checks
while a reset holds reset_sem or after a failed reset marks the device
lost. On a hard reset, call disable_irq(pvr_dev->irq) before acquiring
reset_sem (re-enabling it if the device is already marked lost) so the
IRQ thread cannot block on reset_sem while disable_irq() waits for it.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/gpu/drm/imagination/pvr_power.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913..62ddbee42 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -96,7 +96,10 @@ pvr_power_fw_disable(struct pvr_device *pvr_dev, bool hard_reset, bool rpm_suspe
 	int err;
 
 	if (!hard_reset) {
-		cancel_delayed_work_sync(&pvr_dev->watchdog.work);
+		if (rpm_suspend)
+			cancel_delayed_work_sync(&pvr_dev->watchdog.work);
+		else
+			cancel_delayed_work(&pvr_dev->watchdog.work);
 
 		err = pvr_power_request_idle(pvr_dev);
 		if (err)
@@ -217,10 +220,13 @@ pvr_watchdog_worker(struct work_struct *work)
 	if (pm_runtime_get_if_in_use(from_pvr_device(pvr_dev)->dev) <= 0)
 		goto out_requeue;
 
-	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
+	if (!down_read_trylock(&pvr_dev->reset_sem))
 		goto out_pm_runtime_put;
 
-	stalled = pvr_watchdog_kccb_stalled(pvr_dev);
+	stalled = !pvr_dev->lost &&
+		  READ_ONCE(pvr_dev->fw_dev.initialised) &&
+		  pvr_watchdog_kccb_stalled(pvr_dev);
+	up_read(&pvr_dev->reset_sem);
 
 	if (stalled) {
 		drm_err(from_pvr_device(pvr_dev), "FW stalled, trying hard reset");
@@ -521,17 +527,20 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
 	 */
 	WARN_ON(pvr_power_get_clear(pvr_dev));
 
+	if (hard_reset)
+		disable_irq(pvr_dev->irq);
+
 	down_write(&pvr_dev->reset_sem);
 
 	if (pvr_dev->lost) {
+		if (hard_reset)
+			enable_irq(pvr_dev->irq);
 		err = -EIO;
 		goto err_up_write;
 	}
 
 	/* Disable IRQs for the duration of the reset. */
-	if (hard_reset) {
-		disable_irq(pvr_dev->irq);
-	} else {
+	if (!hard_reset) {
 		/*
 		 * Soft reset is triggered as a response to a FW command to the Host and is
 		 * processed from the threaded IRQ handler. This code cannot (nor needs to)
-- 
2.25.1

