Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887486;
	b=PLj7atCYR9gJhol2NFRTgKriZRR0J3kzNybzQhFUWFpBsLufMAEtaNZE+3HYmthyWrUz
	 xB0V5nVHHXtdMAvWuLkB7TvyfYHB0qDydSJPygTcN30ZQCxqZTWcFiN5nCbZ82U3/UYK6
	 vvPbUVoCynW8c0g19va9ajTMEc96jXI961wsdFxXPUCspLOOdMl+UHA/XYaq7499KZZZU
	 ov4LB/2UTgUVs3+KYiMFIPNN74zLCzTOrk0fTC5taQGF9kl+0ZgLna3ReoPhDsZXDzKiQ
	 lqp9mjGu1X4m+EMNWZV8dQE/BMXqiGls50JlC0KBFn5lWjHbTJ4TXU9gRHrivC87Xeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AR5LbIR91iLUHKRQXZww0prJMtjuaW0+fG2WhHEgpC4=;
	b=D+Tiz4z+NMtKp8v4cr/sdpj7nqnPipR3/KSH2F4rl1hlnq/kHYx2L8YdblS6Kc9Xr+4a
	 6rh419LfqOoRI88WOXwnj+7F4occfQLFfDKLhC4zCpgPphHFi2uDll6eL8iW05ZBIh9sm
	 10gvG6g8wIUX95Ok2Dfi8EjETF1rKNKor7Fj+WW607yYcEPzGQlvE5kdORGrKzr4xj3ju
	 KENRvYyDK2rhEfi7dzSBttnzkb9amMIvBF1PSGGPRvhAyP3W3L1ZjLusy96jAq8JVYqnn
	 rXB7TCGjXBw7WrZF3xK7g7IxsdYHXVid/l6vD48WPwCngXxO1SWb1IEzG1xh5aAYqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V7tNsqpK;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE8606A690
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE8606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V7tNsqpK
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso202615eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887486; x=1798492286; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AR5LbIR91iLUHKRQXZww0prJMtjuaW0+fG2WhHEgpC4=;
        b=V7tNsqpKGq8NIuwhJ/z88ZyfwO6Ler6sEo+sLdMqvTD8LrttYiozWzoDyrJn6xEeNF
         w1Fva165CBtq9h8xb8qLkObKCidlsfwwOHzi52mkygLqSeDHU3Ohzf3D5vVitO6xrmcW
         BatGv++icCPaydUifS4hXHFqLgIfY9+90/MzRn5FCFzgF3KS2O6FndIOe+1UcZHAxQZJ
         ffThNr8xT3F69uZKSCuNHD3uLx6W7G1o0qe7CK9MIuh6Q9kAAvEHVnRO+ryYLwjyz+i0
         tzrIgIphJIk68v8BCJ3bMyRWKoax/8xlnPDiJIOFgSc/UqMW92k+52kxGxlMXe7YIgHe
         mvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887486; x=1798492286;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR5LbIR91iLUHKRQXZww0prJMtjuaW0+fG2WhHEgpC4=;
        b=g3wTi/b3nIICDYox2RhDtd+/CC28++lVWH4UHOdQRJ+8ay0IgpLteoQ46DtP5w/LXH
         l04054br3L4QmrMegKzihD2i61ESTxtNy0t16dLRTkAdH5oVGUEeMCeeOjI/HLM6UNtN
         Iv9+eX4wwiWPCBPl+QeF67mXGPQ8jC4iX+FLxyEuyDO1pIaS7h6rn4zzuIXqW7BRg7Ly
         pTUYrPSbxC07dH8lYXkJGYaQOK3JMA84wAiqMthigPxnmS6EZZikeH7uJKYv3seYhTiy
         SmZIPuNqskFTf+FnENZQufF1SmMVn6EHImzqjO28T0x+GCD3p2VDL0gbRbxvudemjcL4
         8NrA==
X-Forwarded-Encrypted: i=1; AL+hErGl89NZaUZaNneXcIPjmx8Gpf/Xhrgi10oY4/WgWV0YsyTfnstIMURxoczkMJ7FtuxucE9Z6nTFvwXawfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1GF/StL5sHF9Vxmn50y4zoOf9QPVF5DRTJ3paKfZyl6ek47i9
	4uKcV6r5aSfWtIa+47DLr0juiDl1pS9XYA9+89qfkpa40fgjPMRLbCEXnRGu0CoHB9pqEqKJk4L
	U7+Aifew7fCkUmbtfSYWuzDL/mTJN+g==
X-Received: from dlgz11-n2.prod.google.com ([2002:a05:7023:d20b:20b0:1b6:2d7f:3c34])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4660:20b0:1b2:4e79:bfb0 with SMTP id a92af1059eb24-1c1c351d065mr7264827c88.23.1797887485277;
 Mon, 21 Dec 2026 13:11:25 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:19 +0000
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
Message-ID: <20261221211120.3778774-4-samagazaryan@google.com>
Subject: [PATCH v3 3/4] i3c: master: Drain IBI slot pool before freeing
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

When DAA re-adds a device that is already known, as on a Hot-Join after
a target reset, __i3c_master_add_i3c_dev_locked() clears
olddev->ibi->enabled before calling i3c_dev_free_ibi_locked(). That
skips the wait for pending IBIs, so the controller frees its IBI pool
while slot work is still queued or running on dev->ibi->wq. The handler
then recycles its slot through the controller, whose per-device IBI
data is already gone:

  Internal error: Oops: 0000000096000004 [#1] SMP
  Workqueue: 10-20a0168000f i3c_master_handle_ibi
  pc : hci_dma_recycle_ibi_slot+0x1c/0x38
  lr : i3c_hci_recycle_ibi_slot+0x2c/0x40
  Call trace:
   hci_dma_recycle_ibi_slot+0x1c/0x38 (P)
   i3c_hci_recycle_ibi_slot+0x2c/0x40
   i3c_master_handle_ibi+0x78/0xe0
   process_one_work+0x154/0x3b0
   worker_thread+0x28c/0x3a0

A controller can also free the pool while it still holds a slot it has
not queued yet. mipi-i3c-hci in PIO mode, for example, keeps a slot
across interrupts until the whole IBI payload has arrived.

Make the pool safe to free while slots are in use. Each slot now records
its pool, and i3c_master_queue_ibi() records the IBI info and device the
handler needs, so i3c_master_handle_ibi() no longer uses slot->dev and
returns the slot straight to its pool. The pool counts the slots it has
handed out. i3c_generic_ibi_free_pool() stops handing out slots and
cancels IBI work that has not started, and the pool is freed when its
last slot comes back: in i3c_generic_ibi_free_pool() itself, when the
controller returns a slot it still held, or when a running handler
finishes.

This assumes every slot passed to i3c_master_queue_ibi() comes from a
generic IBI pool, which is true for all in-tree drivers. A slot that a
controller never returns now keeps its pool allocated, where
i3c_generic_ibi_free_pool() used to warn and free the pool anyway.

Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---

Notes:
    Changes in v3:
    - No code changes; collected Frank's Reviewed-by. Removing the now-unused
      ->recycle_ibi_slot() hook and its check_ops() requirement will follow
      as a separate cleanup series.
    
    Changes in v2:
    - Count slots in use and free the pool when the last one comes back,
      instead of from a work item on the IBI workqueue. This also covers a
      slot the controller has taken but not queued yet.
    - Use guard() and scoped_guard() for the pool lock.
    - Track queued slots on the existing pool->pending list.
    - Document the pool and slot structures, including what the lock
      protects.
    - Update the IBI slot API documentation now that the core returns slots
      to their generic pool itself.

 drivers/i3c/master.c       | 178 +++++++++++++++++++++++++++++--------
 include/linux/i3c/master.h |  12 +--
 2 files changed, 149 insertions(+), 41 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 458063798acc..bfc55a74f396 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3691,14 +3691,41 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
 /* Approximate time for IBI handler to run */
 #define I3C_WAKEUP_PROCESSING_TIME_MS 100
 
+/**
+ * struct i3c_generic_ibi_slot - slot of a generic IBI pool
+ * @node: entry in the free_slots or pending list of @pool
+ * @base: the slot handed to the controller driver
+ * @pool: the pool this slot belongs to
+ * @ibi: IBI info of the device the queued IBI came from
+ * @i3cdev: device passed to the IBI handler
+ */
 struct i3c_generic_ibi_slot {
 	struct list_head node;
 	struct i3c_ibi_slot base;
+	struct i3c_generic_ibi_pool *pool;
+	struct i3c_device_ibi_info *ibi;
+	struct i3c_device *i3cdev;
 };
 
+/**
+ * struct i3c_generic_ibi_pool - generic IBI slot pool
+ * @lock: protects @num_in_use, @stopping, both slot lists, and the @ibi and
+ *	  @i3cdev members of each slot
+ * @num_slots: number of entries in @slots
+ * @num_in_use: slots handed out and not returned yet
+ * @stopping: set by i3c_generic_ibi_free_pool(). The pool is freed once
+ *	      @num_in_use drops to 0
+ * @payload_buf: payload storage shared by all slots
+ * @free_slots: slots available to the controller driver
+ * @pending: slots queued to the device IBI workqueue whose handler has not
+ *	     started yet
+ * @slots: the slots
+ */
 struct i3c_generic_ibi_pool {
 	spinlock_t lock;
 	unsigned int num_slots;
+	unsigned int num_in_use;
+	bool stopping;
 	void *payload_buf;
 	struct list_head free_slots;
 	struct list_head pending;
@@ -3715,14 +3742,32 @@ struct i3c_generic_ibi_pool {
  */
 void i3c_master_queue_ibi(struct i3c_dev_desc *dev, struct i3c_ibi_slot *slot)
 {
-	if (!dev->ibi || !slot)
+	struct i3c_generic_ibi_slot *gslot;
+	struct i3c_generic_ibi_pool *pool;
+
+	if (!slot)
 		return;
 
-	if (device_may_wakeup(&dev->dev->dev))
-		pm_wakeup_event(&dev->dev->dev, I3C_WAKEUP_PROCESSING_TIME_MS);
+	gslot = container_of(slot, struct i3c_generic_ibi_slot, base);
+	pool = gslot->pool;
+
+	scoped_guard(spinlock_irqsave, &pool->lock) {
+		if (!pool->stopping && dev->ibi && dev->ibi->wq) {
+			if (device_may_wakeup(&dev->dev->dev))
+				pm_wakeup_event(&dev->dev->dev,
+						I3C_WAKEUP_PROCESSING_TIME_MS);
+
+			gslot->ibi = dev->ibi;
+			gslot->i3cdev = READ_ONCE(dev->dev);
+			list_add_tail(&gslot->node, &pool->pending);
+			atomic_inc(&dev->ibi->pending_ibis);
+			queue_work(dev->ibi->wq, &slot->work);
+			return;
+		}
+	}
 
-	atomic_inc(&dev->ibi->pending_ibis);
-	queue_work(dev->ibi->wq, &slot->work);
+	/* The pool or the device IBI is being torn down, drop this IBI. */
+	i3c_generic_ibi_recycle_slot(pool, slot);
 }
 EXPORT_SYMBOL_GPL(i3c_master_queue_ibi);
 
@@ -3730,18 +3775,35 @@ static void i3c_master_handle_ibi(struct work_struct *work)
 {
 	struct i3c_ibi_slot *slot = container_of(work, struct i3c_ibi_slot,
 						 work);
-	struct i3c_dev_desc *dev = slot->dev;
+	struct i3c_generic_ibi_slot *gslot =
+		container_of(slot, struct i3c_generic_ibi_slot, base);
+	struct i3c_generic_ibi_pool *pool = gslot->pool;
+	struct i3c_device_ibi_info *ibi;
+	struct i3c_device *i3cdev;
 	struct i3c_ibi_payload payload;
 
+	scoped_guard(spinlock_irqsave, &pool->lock) {
+		list_del(&gslot->node);
+		ibi = gslot->ibi;
+		i3cdev = gslot->i3cdev;
+	}
+
 	payload.data = slot->data;
 	payload.len = slot->len;
 
-	if (dev->dev)
-		dev->ibi->handler(dev->dev, &payload);
+	if (i3cdev)
+		ibi->handler(i3cdev, &payload);
+
+	/*
+	 * Recycle the slot directly into its pool rather than through
+	 * i3c_dev_recycle_ibi_slot_controller(slot->dev, slot), as slot->dev
+	 * may have been detached and freed during DAA while the handler slept.
+	 * This can free the pool, so the slot must not be used afterwards.
+	 */
+	i3c_generic_ibi_recycle_slot(pool, slot);
 
-	i3c_dev_recycle_ibi_slot_controller(dev, slot);
-	if (atomic_dec_and_test(&dev->ibi->pending_ibis))
-		complete(&dev->ibi->all_ibis_handled);
+	if (atomic_dec_and_test(&ibi->pending_ibis))
+		complete(&ibi->all_ibis_handled);
 }
 
 static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
@@ -3751,13 +3813,7 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
 	INIT_WORK(&slot->work, i3c_master_handle_ibi);
 }
 
-/**
- * i3c_generic_ibi_free_pool() - Free a generic IBI pool
- * @pool: the IBI pool to free
- *
- * Free all IBI slots allated by a generic IBI pool.
- */
-void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
+static void i3c_generic_ibi_destroy_pool(struct i3c_generic_ibi_pool *pool)
 {
 	struct i3c_generic_ibi_slot *slot;
 	unsigned int nslots = 0;
@@ -3778,6 +3834,42 @@ void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
 	kfree(pool->payload_buf);
 	kfree(pool);
 }
+
+/**
+ * i3c_generic_ibi_free_pool() - Free a generic IBI pool
+ * @pool: the IBI pool to free
+ *
+ * Stop handing out slots from a generic IBI pool and cancel IBI work that
+ * has not started yet. The pool is freed once all its slots are back: right
+ * away if none is in use, otherwise when the controller or a running IBI
+ * handler returns the last one.
+ */
+void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
+{
+	struct i3c_generic_ibi_slot *slot, *tmp;
+	struct i3c_device_ibi_info *ibi;
+	bool destroy;
+
+	scoped_guard(spinlock_irqsave, &pool->lock) {
+		pool->stopping = true;
+		list_for_each_entry_safe(slot, tmp, &pool->pending, node) {
+			/* A handler that has started returns its own slot. */
+			if (!cancel_work(&slot->base.work))
+				continue;
+
+			ibi = slot->ibi;
+			slot->ibi = NULL;
+			list_move_tail(&slot->node, &pool->free_slots);
+			pool->num_in_use--;
+			if (atomic_dec_and_test(&ibi->pending_ibis))
+				complete(&ibi->all_ibis_handled);
+		}
+		destroy = !pool->num_in_use;
+	}
+
+	if (destroy)
+		i3c_generic_ibi_destroy_pool(pool);
+}
 EXPORT_SYMBOL_GPL(i3c_generic_ibi_free_pool);
 
 /**
@@ -3819,6 +3911,7 @@ i3c_generic_ibi_alloc_pool(struct i3c_dev_desc *dev,
 
 	for (i = 0; i < req->num_slots; i++) {
 		slot = &pool->slots[i];
+		slot->pool = pool;
 		i3c_master_init_ibi_slot(dev, &slot->base);
 
 		if (req->max_payload_len)
@@ -3844,10 +3937,10 @@ EXPORT_SYMBOL_GPL(i3c_generic_ibi_alloc_pool);
  *
  * Invoke the current controller's IBI slot recycling callback.
  *
- * Context: Called from the generic IBI work handler in workqueue context.
- * No bus lock is taken here: the controller owns its IBI pool and is
- * responsible for synchronizing access to it. The generic pool
- * implementation uses its own spinlock.
+ * Context: The generic IBI work handler no longer calls this, it returns
+ * slots to their generic pool directly. No bus lock is taken here: the
+ * controller owns its IBI pool and is responsible for synchronizing access to
+ * it. The generic pool implementation uses its own spinlock.
  */
 void i3c_dev_recycle_ibi_slot_controller(struct i3c_dev_desc *dev,
 					 struct i3c_ibi_slot *slot)
@@ -3867,22 +3960,27 @@ EXPORT_SYMBOL_GPL(i3c_dev_recycle_ibi_slot_controller);
  * The slot should be returned to the pool using i3c_generic_ibi_recycle_slot()
  * when it's no longer needed.
  *
- * Return: a pointer to a free slot, or NULL if there's no free slot available.
+ * Return: a pointer to a free slot, or NULL if there's no free slot available
+ * or the pool is being freed.
  */
 struct i3c_ibi_slot *
 i3c_generic_ibi_get_free_slot(struct i3c_generic_ibi_pool *pool)
 {
 	struct i3c_generic_ibi_slot *slot;
-	unsigned long flags;
 
-	spin_lock_irqsave(&pool->lock, flags);
+	guard(spinlock_irqsave)(&pool->lock);
+	if (pool->stopping)
+		return NULL;
+
 	slot = list_first_entry_or_null(&pool->free_slots,
 					struct i3c_generic_ibi_slot, node);
-	if (slot)
-		list_del(&slot->node);
-	spin_unlock_irqrestore(&pool->lock, flags);
+	if (!slot)
+		return NULL;
+
+	list_del(&slot->node);
+	pool->num_in_use++;
 
-	return slot ? &slot->base : NULL;
+	return &slot->base;
 }
 EXPORT_SYMBOL_GPL(i3c_generic_ibi_get_free_slot);
 
@@ -3891,22 +3989,32 @@ EXPORT_SYMBOL_GPL(i3c_generic_ibi_get_free_slot);
  * @pool: the pool to return the IBI slot to
  * @s: IBI slot to recycle
  *
- * Add an IBI slot back to its generic IBI pool. Should be called from the
- * master driver struct_master_controller_ops->recycle_ibi() method.
+ * Add an IBI slot back to its generic IBI pool. The core calls this once the
+ * IBI handler has run. A controller driver calls it to return a slot it took
+ * with i3c_generic_ibi_get_free_slot() but did not queue. If
+ * i3c_generic_ibi_free_pool() has been called and this was the last slot in
+ * use, the pool is freed.
  */
 void i3c_generic_ibi_recycle_slot(struct i3c_generic_ibi_pool *pool,
 				  struct i3c_ibi_slot *s)
 {
 	struct i3c_generic_ibi_slot *slot;
-	unsigned long flags;
+	bool destroy;
 
 	if (!s)
 		return;
 
 	slot = container_of(s, struct i3c_generic_ibi_slot, base);
-	spin_lock_irqsave(&pool->lock, flags);
-	list_add_tail(&slot->node, &pool->free_slots);
-	spin_unlock_irqrestore(&pool->lock, flags);
+	scoped_guard(spinlock_irqsave, &pool->lock) {
+		slot->ibi = NULL;
+		list_add_tail(&slot->node, &pool->free_slots);
+		pool->num_in_use--;
+		destroy = pool->stopping && !pool->num_in_use;
+	}
+
+	/* The last slot is back after i3c_generic_ibi_free_pool(). */
+	if (destroy)
+		i3c_generic_ibi_destroy_pool(pool);
 }
 EXPORT_SYMBOL_GPL(i3c_generic_ibi_recycle_slot);
 
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index b04fdadbbe69..f0b8fe89a3cc 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -111,8 +111,9 @@ struct i2c_dev_desc {
  * slot in its IBI slot pool, retrieve the IBI payload and queue the IBI using
  * i3c_master_queue_ibi().
  *
- * How IBI slots are allocated is left to the I3C master driver, though, for
- * simple kmalloc-based allocation, the generic IBI slot pool can be used.
+ * IBI slots must come from a generic IBI slot pool, see
+ * i3c_generic_ibi_alloc_pool(). Once the IBI handler has run, the core returns
+ * the slot to its pool.
  */
 struct i3c_ibi_slot {
 	struct work_struct work;
@@ -467,10 +468,9 @@ struct i3c_bus {
  *		 flag set and then deactivate the hardware IRQ on the
  *		 controller end.
  *		 This method is mandatory only if ->request_ibi is not NULL.
- * @recycle_ibi_slot: recycle an IBI slot. Called every time an IBI has been
- *		      processed by its handler. The IBI slot should be put back
- *		      in the IBI slot pool so that the controller can re-use it
- *		      for a future IBI
+ * @recycle_ibi_slot: recycle an IBI slot. The core no longer calls this: it
+ *		      returns IBI slots to their generic pool itself once the
+ *		      IBI handler has run.
  *		      This method is mandatory only if ->request_ibi is not
  *		      NULL.
  * @enable_hotjoin: enable hot join event detect.
-- 
2.98.0.rc2.307.g244b56dba8-goog

