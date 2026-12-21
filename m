Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887487;
	b=1ayIcc3Vsbt4WezDNDrvs+OhLBKv6E21zlAScLqpVwV9HJdubLthiKmdFYuJlrLwI6wQ
	 Pb8GLo+r3PnK0wgLntqXZiqCYLtY+JXX0PEgIFCGteZY/u9VEeqAM+n3YCLS2Sbb//mzQ
	 6NmyjXgfeasmqY5jyhxrX866sydF9yP9wX5UX9at5BaKy//vGAYWnubdJ05nxufglI4PW
	 +Nn23kmAD5SWTbL+sLNQbdV49dc2lTzuDfcCe1rgJtBOcXJRBiBLbYNzFUHMHwfLVE6zh
	 6OxMqtCMbNmp0/SNp+AYorOZYWiVtf69MYPbKLY9GlDJOXpHGXdgjszVrL5hUqOKnWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FYzmliE7MFfcqnkDhGgOMhiRtA3DfrW9kQNSKhTlRsE=;
	b=Abzj0wF1F7J8FgOLuhKFw1f+eeFymteaeqvhDwq9UBp/O0qRiacxMy5fL6lIlcFZrAyl
	 55kTbn3NTPESUR3YztECA+bCjT/li5YzzlCLdwunrihhpy3RGJNkHrnb/Hl7uoLNe4br4
	 5jjmyr7fP50wXhLKusRP3jOhjptWtCIkdg01iJHUYAub9XJXRRx5c91hLw78IOY5GdlSA
	 4XFenYUiQ9Hsx1biGQiOnUKCXxq/J/XSOI1weOYoq4c+YLIzFNy9mimJ9UEYrMV6vYh7o
	 E4dWagJTncAUsN/cJcocPyO6wqWJYAUW+vSOL393cPP9URGPkwozN1fmGoeVWW0VrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu2pnYLO;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C27E606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C27E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu2pnYLO
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so72326c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887487; x=1798492287; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYzmliE7MFfcqnkDhGgOMhiRtA3DfrW9kQNSKhTlRsE=;
        b=cu2pnYLOB/QYg7XNh84cyZR2xcL0YHz7gQL9GbwWUFktr0SW7zfsO8zu7XzzdEbGug
         1HquW6rJ815b7K1rBM7BjhtFjL5dMpZQZO1d8zJ+l874E8zg5V/z3MOroPoDooJmTCzy
         QtuaXFEYBtkIC7kyq00CeQ3A6TV3lQYhO0lK+fOM+WMMfWHuHLKIZbCCPVjS5EAb6lhb
         nutNry78V3HoLEUs3zEbq7z0BHGU0HEwxkXI/hdbHvIfLHUA4gOBcH9KRZGizA0dBEMn
         hl4o7yKBUpj/APL5RWp9mlH++Zh5AaPBNytYqREsFKe7WddCOFKKCJ4/wC1xKJwVzB8b
         L7og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887487; x=1798492287;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYzmliE7MFfcqnkDhGgOMhiRtA3DfrW9kQNSKhTlRsE=;
        b=2GNLluHtGDlWTJjHtM8vcAX7pwBf2XSyOp1mpnLYcenD/Xvq6TDA6T/To5JzqCc7co
         nanyGq9Zk6vik3Fc/HB9rQKbxTRokEOAsdysnbLPq0YAkgQ3IcMv7MQlc/XDhQl+jXk5
         TWEQzGasPZA6tRLN0BoKrc8RjinICMdthLXHu160bz+p7HNPURONAMjsPH+fNvXvifIk
         ukhinmg8U9Sfnuz+vu3c1TudZazHrEbrP/U7yZtRXcExWuQMLlMDggWZZompFUzlPSQ8
         7HhbcXDzgtLerZNWMUZJdcAaWGYAX0ishqq1Nbb1TzmMUS++hPIFEVj4B9WP6s962+jr
         nvGQ==
X-Forwarded-Encrypted: i=1; AL+hErF+X744siBDgtVp20XuCyXbhxwHHYqsmgePoYH1+6MRHYqJcxfMT9r+pm/VErCufm38E2j+2WEqf1boSLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRvczFz/+M1hZ3MsaxDQLIeyy63oq5AyVTcg+Rl8CDG9a6gaU5
	9NiiPQknoUFeu5nHFTlLM2Kliz2rS3q7FOZEdDZJLMV7XzGG1Rs1A3tWQGRKksgQuLrxHg8PJIo
	1ztiFI2Okf8oqaA82wspCkFSAPF1nLQ==
X-Received: from dlgu13-n1.prod.google.com ([2002:a05:701a:cc0d:10b0:1c4:f7b8:8e9e])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:8157:10b0:1b7:7922:68b6 with SMTP id a92af1059eb24-1c1be237316mr7218975c88.2.1797887486328;
 Mon, 21 Dec 2026 13:11:26 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:20 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-5-samagazaryan@google.com>
Subject: [PATCH v3 4/4] i3c: master: Preserve IBI workqueue across DAA
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

When DAA re-adds a device that is already known,
__i3c_master_add_i3c_dev_locked() runs with the bus maintenance lock
held and calls i3c_dev_free_ibi_locked() on the old descriptor. That
destroys its IBI workqueue, which waits for any handler still running.
If that handler starts a private transfer, as mctp_i3c_ibi_handler()
does, it blocks on the bus lock and the two deadlock:

  INFO: task i3c-hub-detecto:895 blocked for more than 120 seconds.
  Call trace:
   __flush_workqueue+0x104/0x3a8
   drain_workqueue+0xb4/0x158
   destroy_workqueue+0x5c/0x2c8
   i3c_dev_free_ibi_locked+0x50/0x88
   i3c_master_add_i3c_dev_locked+0x248/0x3b8
   hci_cmd_v1_daa+0x214/0x448
   i3c_hci_daa+0x1c/0x30
   i3c_master_do_daa+0x58/0x130

  INFO: task kworker/u16:1:141099 blocked for more than 121 seconds.
  Workqueue: 10-20a0168000f i3c_master_handle_ibi
  Call trace:
   rwsem_down_read_slowpath+0x21c/0x528
   down_read+0x48/0xd0
   i3c_bus_normaluse_lock+0x18/0x28
   i3c_device_do_priv_xfers+0x7c/0xb8
   mctp_i3c_ibi_handler+0x170/0x308
   i3c_master_handle_ibi+0x60/0xe0

Free only the controller IBI resources of the old descriptor and move
its IBI info, workqueue included, to the new one.

If requesting controller IBI resources for the new descriptor fails,
keep the IBI info on it anyway, marked as having no controller
resources. A handler may still be running on its workqueue, and keeping
it there means i3c_device_free_ibi() still waits for that handler when
the driver unbinds. Enabling IBIs on such a device fails with -ENODEV,
and disabling or freeing them skips the controller.

This depends on the previous patch, since the controller now frees the
old IBI pool while a handler may still be running. IBIs queued for the
old descriptor that have not started are dropped, and a handler that is
already running completes against the new one.

Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Changes in v3:
    - No code changes; rebased on i3c/next.
    
    Changes in v2:
    - If requesting controller IBI resources for the new descriptor fails,
      keep the IBI info on it, marked as having no controller resources,
      instead of destroying its workqueue from a system workqueue. Driver
      teardown then still waits for a running handler.
    - Drop the destroy_work member this made unnecessary.

 drivers/i3c/master.c       | 52 ++++++++++++++++++++++++++++++--------
 include/linux/i3c/master.h |  5 ++++
 2 files changed, 46 insertions(+), 11 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index bfc55a74f396..c497e9cddd28 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2773,6 +2773,7 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 					    u8 addr, bool probe)
 {
 	struct i3c_device_info info = { .dyn_addr = addr };
+	struct i3c_device_ibi_info *old_ibi = NULL;
 	struct i3c_dev_desc *newdev, *olddev;
 	u8 old_dyn_addr = addr, expected_dyn_addr;
 	struct i3c_ibi_setup ibireq = { };
@@ -2815,10 +2816,9 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 			newdev->dev->desc = newdev;
 
 		/*
-		 * We need to restore the IBI state too, so let's save the
-		 * IBI information and try to restore them after olddev has
-		 * been detached+released and its IBI has been stopped and
-		 * the associated resources have been freed.
+		 * We need to restore the IBI state too, so save the IBI
+		 * information and move it to newdev once olddev has been
+		 * detached and released.
 		 */
 		mutex_lock(&olddev->ibi_lock);
 		if (olddev->ibi) {
@@ -2834,9 +2834,21 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 			 * a new address. This will result in NACK or timeout.
 			 * So, update the olddev->ibi->enabled flag to false
 			 * to avoid DISEC with OldAddr.
+			 *
+			 * Free only the controller IBI resources and hand
+			 * olddev->ibi, workqueue included, over to newdev.
+			 * Destroying the workqueue here would wait for any
+			 * running IBI handler while we hold the bus
+			 * maintenance lock, and the handler may be waiting
+			 * for that lock.
 			 */
 			olddev->ibi->enabled = false;
-			i3c_dev_free_ibi_locked(olddev);
+			if (olddev->ibi->has_controller_resources) {
+				i3c_dev_free_ibi_controller_locked(olddev);
+				olddev->ibi->has_controller_resources = false;
+			}
+			old_ibi = olddev->ibi;
+			olddev->ibi = NULL;
 		}
 		mutex_unlock(&olddev->ibi_lock);
 
@@ -2890,9 +2902,16 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 	 * should request the IBI again instead of trying to hide that from
 	 * him.
 	 */
-	if (ibireq.handler) {
+	if (old_ibi) {
 		mutex_lock(&newdev->ibi_lock);
-		ret = i3c_dev_request_ibi_locked(newdev, &ibireq);
+		/*
+		 * Keep the IBI info on newdev even if the controller request
+		 * fails. A handler may still be running on its workqueue, and
+		 * the driver's i3c_device_free_ibi() must wait for it.
+		 */
+		newdev->ibi = old_ibi;
+		ret = i3c_dev_request_ibi_controller_locked(newdev, &ibireq);
+		newdev->ibi->has_controller_resources = !ret;
 		if (ret) {
 			dev_err(&master->dev,
 				"Failed to request IBI on device %d-%llx",
@@ -4322,9 +4341,14 @@ int i3c_dev_disable_ibi_locked(struct i3c_dev_desc *dev)
 {
 	int ret;
 
-	ret = i3c_dev_disable_ibi_controller_locked(dev);
-	if (ret)
-		return ret;
+	if (!dev->ibi)
+		return -EINVAL;
+
+	if (dev->ibi->has_controller_resources) {
+		ret = i3c_dev_disable_ibi_controller_locked(dev);
+		if (ret)
+			return ret;
+	}
 
 	reinit_completion(&dev->ibi->all_ibis_handled);
 	if (atomic_read(&dev->ibi->pending_ibis))
@@ -4380,6 +4404,9 @@ int i3c_dev_enable_ibi_locked(struct i3c_dev_desc *dev)
 {
 	int ret;
 
+	if (dev->ibi && !dev->ibi->has_controller_resources)
+		return -ENODEV;
+
 	ret = i3c_dev_enable_ibi_controller_locked(dev);
 	if (!ret)
 		dev->ibi->enabled = true;
@@ -4471,6 +4498,8 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 		destroy_workqueue(ibi->wq);
 		kfree(ibi);
 		dev->ibi = NULL;
+	} else {
+		ibi->has_controller_resources = true;
 	}
 
 	return ret;
@@ -4528,7 +4557,8 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 			dev_err(&master->dev, "Failed to disable IBI before freeing\n");
 	}
 
-	i3c_dev_free_ibi_controller_locked(dev);
+	if (dev->ibi->has_controller_resources)
+		i3c_dev_free_ibi_controller_locked(dev);
 
 	if (dev->ibi->wq) {
 		destroy_workqueue(dev->ibi->wq);
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index f0b8fe89a3cc..fb1384149d63 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -136,6 +136,10 @@ struct i3c_ibi_slot {
  *		     rejected by the master
  * @num_slots: number of IBI slots reserved for this device
  * @enabled: reflect the IBI status
+ * @has_controller_resources: the controller holds IBI resources for this
+ *			      device, set up by its ->request_ibi() hook. Only
+ *			      false after DAA re-added the device and the
+ *			      controller failed to set them up again
  * @wq: workqueue used to execute IBI handlers.
  * @handler: IBI handler specified at i3c_device_request_ibi() call time. This
  *	     handler will be called from the controller workqueue, and as such
@@ -159,6 +163,7 @@ struct i3c_device_ibi_info {
 	unsigned int max_payload_len;
 	unsigned int num_slots;
 	unsigned int enabled;
+	bool has_controller_resources;
 	struct workqueue_struct *wq;
 	void (*handler)(struct i3c_device *dev,
 			const struct i3c_ibi_payload *payload);
-- 
2.98.0.rc2.307.g244b56dba8-goog

