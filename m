Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067911;
	b=NeMWzKGQZjvXaOsMposASnex/vbcb/TjPBWhJ+sVWF2WV4gwevqEmiTsyobkz3cZcRzi
	 DosWguMcrFbZrG1PSpAZQIMfRo+RG3NZd8yHJScUbr5DJTWoOyRxLiA2P7Sk/cIrqlOQt
	 tYULYgCPKxRExZrb/Z97cyzh3hyHrFWvxVgL2YvuJHLOK8hDzvely4C8F+qwQo1RTCoNT
	 uUZBnHD7JcFhfboTX25ekvNFbGFkW2xjecMgMPNmf6a2e841j19vFfs1jUfR64pqZBlN6
	 HoOyOzEEiWnjvRDiE+mZqi+NGjHJgl7ZTYF+5GpeWXOmv6v1ccSssRnuFEedv6B1z7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YHtSAfFjbY7K7oK9IxS8lw1XORQLlzrYSL2RQJX5bTc=;
	b=L3jKZIMtF7mVMR0Xmv4PfL2ADhkBMxddZcYyTyVN6OfqWmw87Z6TuyAYh5yK/TIouJJ+
	 L6axOKKjAypMwWubP4yn+LAILsSVkASFQmnCt2iT77YJtSn15IqkIhfhHjRxlRgV5zNpt
	 +7OQwoHTCJRh5IsXjCui+Q3lF795tsU9ZdLd/lODHr4IxuFv5R9hpe6vyPZmwzWMsc19v
	 dxgdScQjzsHrvIz4TAGQw1veHfEewMZXTVq5WSe5b29nYDQMIRihV8EiR6j3ima2ukyiT
	 Mb/zlKC2bCfVL7flVlPTb2MhQuMlcqTYWvWXderphHq+7HEzOiVz8drXCss8oH2p6KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzyMC0pR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A39606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzyMC0pR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067911;
	b=MHjOQ3OOOzTlEuUhtfXwu1iP9QT8QX7DxFTo8CSHs769XeTLuPUrROAfUX2CmpRhAwZm
	 z5nXSGCB8JbthYTBor+qfH05mp/etSQYEClwEEZEM94qhCBOWTnu3M6N9ZfKwDkmfcaQT
	 ObGIIsiD09r83N/2X7Ie2DcjxOD1H4FHKfiX9lH6yweax4EWV25UO5NLF3AW0a63r6Vzm
	 PD59KngW0J9y4v+rc+o0jpyYZdlkuNjD9CbUpiBfHh0ttt+fqfc7VCgOQO7LoMPpouTu8
	 PAp/E5kLBThabfFDzw18eXMm5uKBUbgCrLmsTw7ERGBz93QRE/I6iXQD/XAlA1UMBqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067911;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YHtSAfFjbY7K7oK9IxS8lw1XORQLlzrYSL2RQJX5bTc=;
	b=IivQaJp2dw7tVlwvGJIwS0YQl9iizn0jxM/RnKk6ILK+ZLh6rEXrztG0nuuaDSSe+urA
	 ecoOq5MgnMmSD9E6op5y4+bl4ETXlGfcZ3qA+r8/FSPBlddz6w0AvUB+5x5bZSviIstu3
	 V74aVoPJeA1wtueDDZG7msYiDf/lHDC6jH2csspLgVREPXRQQSB1yCW/sXCyFBd0PvRRA
	 xEgPIQuxn59sANCdLbaEVv0DskEuqoMEMT3BHRnPGrkRrT8cSqUrKT8B0eXVpfvGeQINk
	 wVjLBRqrW5Md5XS3kCzjmCQgxBSXuEl+tY/vRB1Tpww/eVgta5jlAAHLqOYQeAuLtLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BDFE21F00936;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067911;
	bh=YHtSAfFjbY7K7oK9IxS8lw1XORQLlzrYSL2RQJX5bTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EzyMC0pR+JNqY9OjQz/215PTHaC/fhN6FWYtBkpYI+h2CUyw3ppFLeEnUnobnIYcH
	 bfVxkrDZmCidssQqigBXVnLFEtE1y2KeAxuL+qli6pGQXSbIfWWbKUWwXNekGum90N
	 u3imQzixUB7xcQfyceBrjWV7pt3uXGysUVsqie2/iSG3UzdrDQ/k9M+AgbcCCUytO1
	 lfaPUebdSwDaP0TRXuwN4oqZvKJf4HbQsUL7sj/oU8CPH6pZuYrJy2THsihCJ/19Pz
	 zvL+E3XYyqqcSPutYh1gyiuChDP1w+yq2ZArdq6VEPvB/KtJ7Dc0zaWW/s1N/+UMxy
	 J+fOViEYycLVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4354052D60;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:31:45 +0100
Subject: [PATCH 1/4] i3c: master: decouple IBI work items from controller
 slot pools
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
Message-Id: <20261212-i3c-core-v1-1-3a2b9a91ae74@microsoft.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
In-Reply-To: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>, 
 Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, linux-i3c@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Felix Marti <felixmarti@microsoft.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067906; l=18055;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=9YtV5746NwRMfnWmAUCM3YWiYZdrant9vYFaTVEiQW8=;
 b=dVUqIfrrfcMWfnIJ975QgbXFrKh+bls3wJQX8DUBjqK/4Nn7Jy6/yjeiDRF/afFXhx7vH5+G4
 Xlxgk+00evcDe8flczoDgyyyJ378RqU5Ef/MdG3KQOm9Si/aNRCzWMZ
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

Currently i3c_master_queue_ibi() queues &slot->work directly from the
controller IBI pool onto dev->ibi->wq without checking dev->ibi->enabled
or protecting dev->ibi against concurrent teardown, while
i3c_dev_enable_ibi_locked() sets dev->ibi->enabled = true only after
master->ops->enable_ibi() returns:

1. Because controller slots remain checked out across asynchronous
   ibi->wq execution, calling master->ops->free_ibi() while an IBI work
   item is still in flight (for example when disable_ibi() failed on an
   unplugged target, or during duplicate-PID DAA reattachment where
   bus.lock is held in write mode and ibi->wq cannot be flushed before
   releasing olddev's controller pool) triggers WARN_ON(nslots !=
   pool->num_slots) in i3c_generic_ibi_free_pool() and risks recycling a
   freed controller slot when i3c_master_handle_ibi() runs. Similarly,
   controllers whose interrupt handler calls i3c_master_queue_ibi()
   without synchronizing against ->free_ibi() can race kfree(dev->ibi).
2. IBIs arriving after disable continue queuing work, whereas checking
   enabled without setting it prior to ->enable_ibi() drops legitimate
   early IBIs that arrive before ->enable_ibi() returns.

Pre-allocate num_slots core IBI work items on struct i3c_device_ibi_info
so i3c_master_queue_ibi() copies the bounded IBI payload under
rcu_read_lock() + ibi->queue_lock and recycles the controller slot
synchronously before returning, defer kfree() of struct
i3c_device_ibi_info via kfree_rcu() after clearing ibi->enabled under
queue_lock, remove the unused work_struct member from struct
i3c_ibi_slot (which has no in-tree users outside drivers/i3c/master.c),
and mark dev->ibi->enabled = true under queue_lock before calling
i3c_dev_enable_ibi_controller_locked() (making repeated enable calls on
an already-enabled IBI a no-op). All in-tree IBI-capable controllers
(dw/ast2600, cdns, svc, adi, mipi-i3c-hci PIO/DMA, and i3c-hub) delegate
->recycle_ibi_slot() to i3c_generic_ibi_recycle_slot(), which uses its
own irqsave spinlock and is safe to invoke synchronously from atomic/IRQ
context.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 I3C IBI teardown
debugging. Compile-tested (W=1) across drivers/i3c/ on i3c/next, and
reproduced on an unpatched baseline and verified on an integration
kernel under 2-SMP qemu-system-arm (-M ast2600-evb,
CONFIG_PROVE_LOCKING=y; no physical I3C hardware attached) using a
loadable mock i3c_master_controller module (without this series,
duplicate-PID DAA reattachment with an in-flight IBI triggers
WARN_ON(nslots != pool->num_slots) in i3c_generic_ibi_free_pool()).

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Cc: <stable+noautosel@kernel.org> # modifies struct i3c_ibi_slot for i3c/next
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i3c/master.c       | 244 ++++++++++++++++++++++++++++++++++-----------
 include/linux/i3c/master.h |  31 ++++--
 2 files changed, 208 insertions(+), 67 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..ee4430b6a3fc 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -23,6 +23,7 @@
 #include <linux/of_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
+#include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -2817,20 +2818,22 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 		 */
 		mutex_lock(&olddev->ibi_lock);
 		if (olddev->ibi) {
+			unsigned long flags;
+
 			ibireq.handler = olddev->ibi->handler;
 			ibireq.max_payload_len = olddev->ibi->max_payload_len;
 			ibireq.num_slots = olddev->ibi->num_slots;
 
-			if (olddev->ibi->enabled)
-				enable_ibi = true;
 			/*
-			 * The olddev should not receive any commands on the
-			 * i3c bus as it does not exist and has been assigned
-			 * a new address. This will result in NACK or timeout.
-			 * So, update the olddev->ibi->enabled flag to false
-			 * to avoid DISEC with OldAddr.
+			 * Clear olddev->ibi->enabled before tearing down IBI
+			 * state so we do not send DISEC to the superseded
+			 * dynamic address.
 			 */
+			spin_lock_irqsave(&olddev->ibi->queue_lock, flags);
+			if (olddev->ibi->enabled)
+				enable_ibi = true;
 			olddev->ibi->enabled = false;
+			spin_unlock_irqrestore(&olddev->ibi->queue_lock, flags);
 			i3c_dev_free_ibi_locked(olddev);
 		}
 		mutex_unlock(&olddev->ibi_lock);
@@ -3657,6 +3660,49 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
 	}
 }
 
+struct i3c_core_ibi_slot {
+	struct list_head node;
+	struct work_struct work;
+	struct i3c_device_ibi_info *ibi;
+	unsigned int len;
+	void *data;
+};
+
+static void i3c_free_ibi_info(struct i3c_device_ibi_info *ibi)
+{
+	if (!ibi)
+		return;
+
+	if (ibi->wq)
+		destroy_workqueue(ibi->wq);
+	kfree(ibi->payload_buf);
+	kfree(ibi->slots);
+	kfree_rcu(ibi, rcu);
+}
+
+static void i3c_master_handle_ibi(struct work_struct *work)
+{
+	struct i3c_core_ibi_slot *cslot =
+		container_of(work, struct i3c_core_ibi_slot, work);
+	struct i3c_device_ibi_info *ibi = cslot->ibi;
+	struct i3c_device *i3cdev = READ_ONCE(ibi->i3cdev);
+	struct i3c_ibi_payload payload;
+	unsigned long flags;
+
+	payload.data = cslot->data;
+	payload.len = cslot->len;
+
+	if (i3cdev && READ_ONCE(i3cdev->desc))
+		ibi->handler(i3cdev, &payload);
+
+	spin_lock_irqsave(&ibi->queue_lock, flags);
+	list_add_tail(&cslot->node, &ibi->free_slots);
+	spin_unlock_irqrestore(&ibi->queue_lock, flags);
+
+	if (atomic_dec_and_test(&ibi->pending_ibis))
+		complete(&ibi->all_ibis_handled);
+}
+
 /* Approximate time for IBI handler to run */
 #define I3C_WAKEUP_PROCESSING_TIME_MS 100
 
@@ -3665,45 +3711,80 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
  * @dev: the device this IBI is coming from
  * @slot: the IBI slot used to store the payload
  *
- * Queue an IBI to the controller workqueue. The IBI handler attached to
- * the dev will be called from a workqueue context.
+ * Copy @slot's payload into a core IBI work item, queue it to the per-device
+ * ordered workqueue, and synchronously recycle @slot back to the controller
+ * pool before returning. The IBI handler attached to @dev is invoked from
+ * workqueue context.
+ *
+ * Context: Any context, including hard IRQ. Invokes ->recycle_ibi_slot()
+ * synchronously before returning (outside @dev->ibi->queue_lock), so callers
+ * must not hold any lock that ->recycle_ibi_slot() also acquires.
  */
 void i3c_master_queue_ibi(struct i3c_dev_desc *dev, struct i3c_ibi_slot *slot)
 {
-	if (!dev->ibi || !slot)
+	struct i3c_master_controller *master;
+	struct i3c_device_ibi_info *ibi;
+	struct i3c_core_ibi_slot *cslot;
+	struct i3c_device *i3cdev;
+	unsigned int len;
+	unsigned long flags;
+
+	if (!dev || !slot)
 		return;
 
-	if (device_may_wakeup(&dev->dev->dev))
-		pm_wakeup_event(&dev->dev->dev, I3C_WAKEUP_PROCESSING_TIME_MS);
+	master = i3c_dev_get_master(dev);
 
-	atomic_inc(&dev->ibi->pending_ibis);
-	queue_work(dev->ibi->wq, &slot->work);
-}
-EXPORT_SYMBOL_GPL(i3c_master_queue_ibi);
+	rcu_read_lock();
+	ibi = READ_ONCE(dev->ibi);
+	if (!ibi) {
+		rcu_read_unlock();
+		i3c_dev_recycle_ibi_slot_controller(dev, slot);
+		return;
+	}
 
-static void i3c_master_handle_ibi(struct work_struct *work)
-{
-	struct i3c_ibi_slot *slot = container_of(work, struct i3c_ibi_slot,
-						 work);
-	struct i3c_dev_desc *dev = slot->dev;
-	struct i3c_ibi_payload payload;
+	spin_lock_irqsave(&ibi->queue_lock, flags);
+	if (!ibi->enabled || !ibi->wq) {
+		spin_unlock_irqrestore(&ibi->queue_lock, flags);
+		rcu_read_unlock();
+		i3c_dev_recycle_ibi_slot_controller(dev, slot);
+		return;
+	}
+	if (list_empty(&ibi->free_slots)) {
+		spin_unlock_irqrestore(&ibi->queue_lock, flags);
+		rcu_read_unlock();
+		if (master)
+			dev_warn_ratelimited(&master->dev,
+					     "No free core IBI slot, dropping IBI\n");
+		i3c_dev_recycle_ibi_slot_controller(dev, slot);
+		return;
+	}
+
+	cslot = list_first_entry(&ibi->free_slots, struct i3c_core_ibi_slot,
+				 node);
+	list_del(&cslot->node);
 
-	payload.data = slot->data;
-	payload.len = slot->len;
+	len = slot->data ? min_t(unsigned int, slot->len, ibi->max_payload_len) : 0;
+	cslot->len = len;
+	if (len)
+		memcpy(cslot->data, slot->data, len);
 
-	if (dev->dev)
-		dev->ibi->handler(dev->dev, &payload);
+	i3cdev = READ_ONCE(ibi->i3cdev);
+	if (i3cdev && device_may_wakeup(&i3cdev->dev))
+		pm_wakeup_event(&i3cdev->dev, I3C_WAKEUP_PROCESSING_TIME_MS);
+
+	atomic_inc(&ibi->pending_ibis);
+	queue_work(ibi->wq, &cslot->work);
+	spin_unlock_irqrestore(&ibi->queue_lock, flags);
+	rcu_read_unlock();
 
 	i3c_dev_recycle_ibi_slot_controller(dev, slot);
-	if (atomic_dec_and_test(&dev->ibi->pending_ibis))
-		complete(&dev->ibi->all_ibis_handled);
 }
+EXPORT_SYMBOL_GPL(i3c_master_queue_ibi);
 
 static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
 				     struct i3c_ibi_slot *slot)
 {
 	slot->dev = dev;
-	INIT_WORK(&slot->work, i3c_master_handle_ibi);
 }
 
 struct i3c_generic_ibi_slot {
@@ -3813,8 +3894,8 @@ EXPORT_SYMBOL_GPL(i3c_generic_ibi_alloc_pool);
  *
  * Invoke the current controller's IBI slot recycling callback.
  *
- * Context: Called from the generic IBI work handler in workqueue context.
- * No bus lock is taken here: the controller owns its IBI pool and is
+ * Context: Called from i3c_master_queue_ibi() in atomic/IRQ or process
+ * context. No bus lock is taken here: the controller owns its IBI pool and is
  * responsible for synchronizing access to it. The generic pool
  * implementation uses its own spinlock.
  */
@@ -4181,18 +4262,24 @@ EXPORT_SYMBOL_GPL(i3c_dev_disable_ibi_controller_locked);
  */
 int i3c_dev_disable_ibi_locked(struct i3c_dev_desc *dev)
 {
+	unsigned long flags;
 	int ret;
 
+	if (!dev->ibi)
+		return -EINVAL;
+
 	ret = i3c_dev_disable_ibi_controller_locked(dev);
 	if (ret)
 		return ret;
 
+	spin_lock_irqsave(&dev->ibi->queue_lock, flags);
+	dev->ibi->enabled = false;
+	spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+
 	reinit_completion(&dev->ibi->all_ibis_handled);
 	if (atomic_read(&dev->ibi->pending_ibis))
 		wait_for_completion(&dev->ibi->all_ibis_handled);
 
-	dev->ibi->enabled = false;
-
 	return 0;
 }
 EXPORT_SYMBOL_GPL(i3c_dev_disable_ibi_locked);
@@ -4239,11 +4326,26 @@ EXPORT_SYMBOL_GPL(i3c_dev_enable_ibi_controller_locked);
  */
 int i3c_dev_enable_ibi_locked(struct i3c_dev_desc *dev)
 {
+	unsigned long flags;
 	int ret;
 
+	if (!dev->ibi)
+		return -EINVAL;
+
+	spin_lock_irqsave(&dev->ibi->queue_lock, flags);
+	if (dev->ibi->enabled) {
+		spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+		return 0;
+	}
+	dev->ibi->enabled = true;
+	spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+
 	ret = i3c_dev_enable_ibi_controller_locked(dev);
-	if (!ret)
-		dev->ibi->enabled = true;
+	if (ret) {
+		spin_lock_irqsave(&dev->ibi->queue_lock, flags);
+		dev->ibi->enabled = false;
+		spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+	}
 
 	return ret;
 }
@@ -4295,6 +4397,7 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 {
 	struct i3c_master_controller *master = i3c_dev_get_master(dev);
 	struct i3c_device_ibi_info *ibi;
+	unsigned int i;
 	int ret;
 
 	if (!master->ops->request_ibi)
@@ -4307,31 +4410,52 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 	if (!ibi)
 		return -ENOMEM;
 
-	ibi->wq = alloc_ordered_workqueue(dev_name(i3cdev_to_dev(dev->dev)),
-					  WQ_MEM_RECLAIM | WQ_HIGHPRI);
-	if (!ibi->wq) {
-		kfree(ibi);
-		return -ENOMEM;
-	}
-
+	spin_lock_init(&ibi->queue_lock);
+	INIT_LIST_HEAD(&ibi->free_slots);
 	atomic_set(&ibi->pending_ibis, 0);
 	init_completion(&ibi->all_ibis_handled);
 	ibi->handler = req->handler;
 	ibi->max_payload_len = req->max_payload_len;
 	ibi->num_slots = req->num_slots;
+	ibi->i3cdev = dev->dev;
+
+	ibi->slots = kcalloc(req->num_slots, sizeof(*ibi->slots), GFP_KERNEL);
+	if (!ibi->slots) {
+		i3c_free_ibi_info(ibi);
+		return -ENOMEM;
+	}
+
+	if (req->max_payload_len) {
+		ibi->payload_buf = kcalloc(req->num_slots, req->max_payload_len,
+					   GFP_KERNEL);
+		if (!ibi->payload_buf) {
+			i3c_free_ibi_info(ibi);
+			return -ENOMEM;
+		}
+	}
 
-	dev->ibi = ibi;
+	for (i = 0; i < req->num_slots; i++) {
+		ibi->slots[i].ibi = ibi;
+		INIT_WORK(&ibi->slots[i].work, i3c_master_handle_ibi);
+		if (req->max_payload_len)
+			ibi->slots[i].data = ibi->payload_buf +
+					     (i * req->max_payload_len);
+		list_add_tail(&ibi->slots[i].node, &ibi->free_slots);
+	}
+
+	ibi->wq = alloc_ordered_workqueue(dev_name(i3cdev_to_dev(dev->dev)),
+					  WQ_MEM_RECLAIM | WQ_HIGHPRI);
+	if (!ibi->wq) {
+		i3c_free_ibi_info(ibi);
+		return -ENOMEM;
+	}
+
+	/* Pairs with READ_ONCE(dev->ibi) in i3c_master_queue_ibi() */
+	smp_store_release(&dev->ibi, ibi);
 	ret = i3c_dev_request_ibi_controller_locked(dev, req);
 	if (ret) {
-		/*
-		 * The controller request callback failed, so tear down the
-		 * workqueue allocated above before freeing the IBI object.
-		 * This is the owner of the workqueue, so it must destroy it
-		 * here to avoid leaking it on the error path.
-		 */
-		destroy_workqueue(ibi->wq);
-		kfree(ibi);
-		dev->ibi = NULL;
+		WRITE_ONCE(dev->ibi, NULL);
+		i3c_free_ibi_info(ibi);
 	}
 
 	return ret;
@@ -4389,15 +4513,17 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 			dev_err(&master->dev, "Failed to disable IBI before freeing\n");
 	}
 
-	i3c_dev_free_ibi_controller_locked(dev);
+	{
+		struct i3c_device_ibi_info *ibi = dev->ibi;
+		unsigned long qflags;
 
-	if (dev->ibi->wq) {
-		destroy_workqueue(dev->ibi->wq);
-		dev->ibi->wq = NULL;
+		spin_lock_irqsave(&ibi->queue_lock, qflags);
+		ibi->enabled = false;
+		spin_unlock_irqrestore(&ibi->queue_lock, qflags);
+		i3c_dev_free_ibi_controller_locked(dev);
+		WRITE_ONCE(dev->ibi, NULL);
+		i3c_free_ibi_info(ibi);
 	}
-
-	kfree(dev->ibi);
-	dev->ibi = NULL;
 }
 EXPORT_SYMBOL_GPL(i3c_dev_free_ibi_locked);
 
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index b04fdadbbe69..455d8256e02c 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -99,8 +99,6 @@ struct i2c_dev_desc {
 
 /**
  * struct i3c_ibi_slot - I3C IBI (In-Band Interrupt) slot
- * @work: work associated to this slot. The IBI handler will be called from
- *	  there
  * @dev: the I3C device that has generated this IBI
  * @len: length of the payload associated to this IBI
  * @data: payload buffer
@@ -115,12 +113,13 @@ struct i2c_dev_desc {
  * simple kmalloc-based allocation, the generic IBI slot pool can be used.
  */
 struct i3c_ibi_slot {
-	struct work_struct work;
 	struct i3c_dev_desc *dev;
 	unsigned int len;
 	void *data;
 };
 
+struct i3c_core_ibi_slot;
+
 /**
  * struct i3c_device_ibi_info - IBI information attached to a specific device
  * @all_ibis_handled: used to be informed when no more IBIs are waiting to be
@@ -134,10 +133,17 @@ struct i3c_ibi_slot {
  *		     time. All messages IBIs exceeding this limit should be
  *		     rejected by the master
  * @num_slots: number of IBI slots reserved for this device
+ * @queue_lock: serializes @enabled and @free_slots with i3c_master_queue_ibi()
  * @enabled: reflect the IBI status
+ * @free_slots: free list of core IBI work items owned by this object
+ * @slots: array of @num_slots core IBI work items
+ * @payload_buf: backing buffer for @slots payloads
+ * @i3cdev: target &struct i3c_device passed to @handler
  * @wq: workqueue used to execute IBI handlers.
+ * @rcu: RCU head deferring kfree() until in-flight i3c_master_queue_ibi()
+ *	 readers complete
  * @handler: IBI handler specified at i3c_device_request_ibi() call time. This
- *	     handler will be called from the controller workqueue, and as such
+ *	     handler will be called from @wq, and as such
  *	     is allowed to sleep (though it is recommended to process the IBI
  *	     as fast as possible to not stall processing of other IBIs queued
  *	     on the same workqueue).
@@ -157,8 +163,15 @@ struct i3c_device_ibi_info {
 	atomic_t pending_ibis;
 	unsigned int max_payload_len;
 	unsigned int num_slots;
+	/* Serializes enabled state and free_slots with i3c_master_queue_ibi() */
+	spinlock_t queue_lock;
 	unsigned int enabled;
+	struct list_head free_slots;
+	struct i3c_core_ibi_slot *slots;
+	void *payload_buf;
+	struct i3c_device *i3cdev;
 	struct workqueue_struct *wq;
+	struct rcu_head rcu;
 	void (*handler)(struct i3c_device *dev,
 			const struct i3c_ibi_payload *payload);
 };
@@ -467,10 +480,12 @@ struct i3c_bus {
  *		 flag set and then deactivate the hardware IRQ on the
  *		 controller end.
  *		 This method is mandatory only if ->request_ibi is not NULL.
- * @recycle_ibi_slot: recycle an IBI slot. Called every time an IBI has been
- *		      processed by its handler. The IBI slot should be put back
- *		      in the IBI slot pool so that the controller can re-use it
- *		      for a future IBI
+ * @recycle_ibi_slot: recycle an IBI slot. Called synchronously from
+ *		      i3c_master_queue_ibi() once the core has copied or
+ *		      dropped the IBI payload, including from atomic/IRQ
+ *		      context under any lock the caller holds across
+ *		      i3c_master_queue_ibi(). The IBI slot should be put back
+ *		      in the IBI slot pool for future IBIs.
  *		      This method is mandatory only if ->request_ibi is not
  *		      NULL.
  * @enable_hotjoin: enable hot join event detect.

-- 
Git-157)


