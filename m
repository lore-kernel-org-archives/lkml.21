Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449097;
	b=VROq7smsHnpuqr/l4kGLIgcsNJF0xvYAOs7PwNWcnpkAW2bfHWRVxnesMPmRTvhvuy6L
	 pmJJCQRHzw5Cjb1cDxMudv15w0oC1uAJtPlrfQs9GTlJJe27k7+23dtwKASZXojV7RiZ7
	 fqvQhzg0tiAEn97O3gCY8mJoDrwkxqfifD/Iku3BM+U+PwHtw3YrB5caOV0XTwNRJfqju
	 ECd9wVaKUbdGZtJqxru9hlIx5TjcNJ9RksxgR8juP6Oi3q03UDOZOvBLO68KSPeBn5a1f
	 vYljFLecfA5AM7AzYwG0ScoU7AxbfrMkxdfdqJFRbs5l7Si5/2c5XW+41NXIqpBwGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W6BDxFmT8ZuGv1dNP9wEb0iU4ZOIfOy/tDSheNErqgc=;
	b=woG7q/UGtZ0Fr7y4gTrWWHmMULN2+yQ0xL8A4URjBy9QnOzEZos/gB/jqrPWg2SGm37t
	 Fw7H0dRkmmwEVnpMLOpAJNxkVPjloze53ricEAXd9GZrUyeB1kNmLCwdAx/dtdLioS1XD
	 CaYGdb1Vz5oqJgKXBpA9NNwZ/oiy2bPezarOHThLFdynb6ZDK5hAa9RhpqEs10ZCr6yyq
	 vztQUonxSlHXKjburVAVvh0AbXXyrknJY8Aib2JQOHrL4pbeGu9nm0naEY91EyqJXtjZG
	 9Ais/CvyxqFoG0OVSXmWi4Z3H9VtevOueRPq3Fsylu1AUhhNl0RW1czkMdiM+ax0/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0XkE/8jK";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB90606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XkE/8jK
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so1983286eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449096; x=1797053896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6BDxFmT8ZuGv1dNP9wEb0iU4ZOIfOy/tDSheNErqgc=;
        b=0XkE/8jKgw6aKAAMHd1xdFZnpKZdBHeknv5VQtbXMf8Jow4jOGQVQizjhDO/FFCGAp
         wtnyKmPbb1G3y/7DK3QZrdIuSkRuaQmqn94c98xlcr7cbQBvRYW1WWS+8sulNoHnuMtz
         A3SJ8vh64Wv7j3zXyQXyDvOTzzq/Z/GLSe3bb8DRf++mxxrTsHdU72hNKBggrUTdRU7P
         S96MZZTz4QdJbCFCFLwCPTh5nppVtm/KGocB/uJ5s1LjUiLeYUEFjjFtEBmdKlQ7k4UA
         +Tz6i7Bz0uXUroAE7c0q7EWx8HUG4GQE0+oO1bt0LWNGQohGzwiHBdlXVhRhE1JDjtMb
         1ZFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449096; x=1797053896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6BDxFmT8ZuGv1dNP9wEb0iU4ZOIfOy/tDSheNErqgc=;
        b=tEN5IhFQRxGlQPQxBNylvcKklNdBnrpNep5hhdupIUuuvg7OjPicZZObr2noGOEerA
         4beB9amMpJJfBaANptPJMMeMQL7tJlsPW0Okl8oShmUSHSHbrMVkuonNCu9XdRWDRC7G
         0cY79+mu8hT5Bk9ALMkMCaVl/EJONRSaa4UV+SU1tgRkzrkmaq5aI9VhTLyX4L1z1FF+
         bRlwU5rMoSJCGrY8VMNuAorGhT2t0qwXB6AJM0R/6cD3prCL8as9GVTKQt7KDkNlxFLc
         fY0MF4nQdTNaJm8NjbVoj5PzhpFuGI70h7Q+6J9/eFwNqy9NrVrhQJBhAlezR7BTyGGy
         ukbw==
X-Forwarded-Encrypted: i=1; AL+hErGNDxbinX4O+UrC3Rqd2O65tJtNCPrVBMm6PJfmnrPtDAnGCBJ7y9sEJaBpGgZbrtDOtlFSTHRMgEdUKuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeG+y0ziv+RpM1w2czu0p/NsPBU21OS+rjUr2G1CO3MHxdJRJ1
	2v17W12CPRnAgC03uQQ22bFCQipi2Eokg27lNDHuUm0keuEoH9aeOXj/
X-Gm-Gg: AZFdTZf/i31YaqLAaVEJb7Ptm/+sGt9Su7zN4Wggc1J038seUJrKm4dqHZw8ktoJk1r
	bNcHGdeWGr4WQJSUs8facof+HohDUycb2Bh32ST5DvFb6qsz8C0asUtiCP2ygvDrl1Su/1bWm4W
	n0tTgezNL2xWPWcbVJdWr5z559cVKIaAsdDlFi/6sw0hiRrsnSOrpNR/ncwIj8ZqgdqHDvwMZi6
	my5X6WrtcLG7UMLpGk4dylUejLwDWBfuiZiE77Ad4HWyhaay1xmnDNvrjrLh2JPhu75q+ldTgLa
	a0uJkqbW1dvm2LXQ4fCh46AYwl3N/6n9GYiIpgYkIDbjnehxSpEcGY6WXaG5877Z4OpH65Wv+rY
	m8agGUf9weZL+T4nAnHzkge9N4IEZ+RFvV+scIulQkHcEKb9atvgVDzODbt06C5q/Wzqa+uM65B
	7Q6FwckllQp4AaCYZf0HPk5XdBZvYsH+Sq5rCvgSV6IG+ylhLvvVJDeTDTZupmtIP1680Fsf6/i
	BXDm1yxNSHy4pA8Zk/LtH2nAZ9QLc5Xh6qg/rIbu6ZuJ53fTsvf/vcp8dOBX1de0QqqH34Xhfzx
	IVy8vevu8aPjaeeDKK+2TKVimh4lEvkQtuUvUJtKRo02KESkdaahWJh5Pot3yJRXLGrEjHM+iDL
	zNSwi9rugnNYaC2YnRjSC3vDHrYwN2+Vw5mBEO9oL/C8HBQ==
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3875216184emr5232939eec.10.1796449095590;
        Fri, 04 Dec 2026 21:38:15 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm14942808eec.28.2026.12.04.21.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:38:15 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Philip Yang <Philip.Yang@amd.com>,
	Oded Gabbay <oded.gabbay@gmail.com>,
	Kent Russell <kent.russell@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] drm/amdkfd: invalidate destroyed events and track all active waiters
Date: Sat,  5 Dec 2026 13:38:08 +0800
Message-Id: <20261205053808.2811171-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cb4ec6c4-897c-4652-af23-5d6a1dd35470@amd.com>
References: <cb4ec6c4-897c-4652-af23-5d6a1dd35470@amd.com>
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

Fix two event-destruction lifetime issues:

1. RCU readers can access kfd_events after they have been destroyed.
   Remove the event from p->event_idr first, mark ev->type with an
   internal KFD_EVENT_TYPE_INVALID state under ev->lock, and check the
   event type under ev->lock across the RCU signaling paths via a
   spin_lock_event_type() helper (and in set_event_from_interrupt(),
   returning false so partial-ID interrupts fall back to the full scan).

2. ev->wq.head does not track all waiters referencing an event, because
   waiters with satisfied conditions are never queued on ev->wq and
   others are auto-removed when woken.  Track all active waiters on a
   separate ev->waiters list so destroy_event() clears every stale
   waiter->event pointer and wakes any wait_for_all task still sleeping
   on another event.

Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v4:
- Shorten the commit message per Felix's summary.
- Drop the redundant changes in lookup_signaled_event_by_partial_id();
  set_event_from_interrupt() already validates ev->type under ev->lock.
- Keep wake_up_process(waiter->wait.private) when
  list_empty(&waiter->wait.entry) with a comment: in wait_for_all, a task
  whose first event was already signaled (or auto-removed) is still
  sleeping on another event's wq, so wake_up_all(&ev->wq) cannot wake it
  to return KFD_IOC_WAIT_RESULT_FAIL.
- v3: https://lore.kernel.org/r/20261204042056.411925-1-shunsheng1218@gmail.com/

Tested in QEMU (x86_64, KASAN + PROVE_LOCKING) with a test module
linking the real kfd_events.c (no AMD GPU hardware available): all RCU
signaling, waiter-lifetime, CIK partial-ID, and CRIU tests pass with 0
KASAN/lockdep warnings.  For wait_for_all with an already-signaled or
auto-removed event destroyed while waiting on a second event (2000 ms
timeout, no signals), destroy_event() wakes the waiter in <=1 ms with
wake_up_process(), whereas removing it stalls for the full 2000 ms
timeout.  Build-tested on x86_64 and arm64 with W=1 (0 warnings).

AI assistance: Claude and Gemini helped with the test harness and v4
edits; I reviewed the code, test results, and final diff myself.
 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 122 +++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
 2 files changed, 84 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..662476645a56a 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -41,6 +41,7 @@
  */
 struct kfd_event_waiter {
 	wait_queue_entry_t wait;
+	struct list_head event_list; /* Link on ev->waiters */
 	struct kfd_event *event; /* Event to wait for */
 	bool activated;		 /* Becomes true when event is signaled */
 	bool event_age_enabled;  /* set to true when last_event_age is non-zero */
@@ -219,20 +220,31 @@ int kfd_event_init_process(struct kfd_process *p)
 
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
-	struct kfd_event_waiter *waiter;
+	struct kfd_event_waiter *waiter, *tmp;
+	int type = ev->type;
+
+	/* Remove from IDR first so new RCU lookups skip the dying event. */
+	idr_remove(&p->event_idr, ev->event_id);
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&ev->lock);
-	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
+	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
+	list_for_each_entry_safe(waiter, tmp, &ev->waiters, event_list) {
+		list_del_init(&waiter->event_list);
 		WRITE_ONCE(waiter->event, NULL);
+		/* A wait_for_all task may still be sleeping on another event. */
+		if (list_empty(&waiter->wait.entry))
+			wake_up_process(waiter->wait.private);
+	}
 	wake_up_all(&ev->wq);
+	list_for_each_entry_safe(waiter, tmp, &ev->wq.head, wait.entry)
+		remove_wait_queue(&ev->wq, &waiter->wait);
 	spin_unlock(&ev->lock);
 
-	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev->type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p->signal_event_count--;
 
-	idr_remove(&p->event_idr, ev->event_id);
 	kfree_rcu(ev, rcu);
 }
 
@@ -264,6 +276,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
 	return ev->type == KFD_EVENT_TYPE_SIGNAL;
 }
 
+static int spin_lock_event_type(struct kfd_event *ev, int type)
+{
+	if (READ_ONCE(ev->type) != type)
+		return -EINVAL;
+	spin_lock(&ev->lock);
+	if (ev->type != type) {
+		spin_unlock(&ev->lock);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int kfd_event_page_set(struct kfd_process *p, void *kernel_address,
 		       uint64_t size, uint64_t user_handle)
 {
@@ -339,8 +363,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
+
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
 
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -350,6 +378,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	*event_page_offset = 0;
 
@@ -414,7 +443,8 @@ int kfd_criu_restore_event(struct file *devkfd,
 	}
 	*priv_data_offset += sizeof(*ev_priv);
 
-	if (ev_priv->event_id > INT_MAX) {
+	if (ev_priv->event_id > INT_MAX ||
+	    (int)ev_priv->type == KFD_EVENT_TYPE_INVALID) {
 		ret = -EINVAL;
 		goto exit;
 	}
@@ -431,6 +461,7 @@ int kfd_criu_restore_event(struct file *devkfd,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	mutex_lock(&p->event_mutex);
 	switch (ev->type) {
@@ -668,15 +699,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 	WRITE_ONCE(p->signal_page[ev->event_id], UNSIGNALED_EVENT_SLOT);
 }
 
-static void set_event_from_interrupt(struct kfd_process *p,
-					struct kfd_event *ev)
+static bool set_event_from_interrupt(struct kfd_process *p,
+				     struct kfd_event *ev)
 {
-	if (ev && event_can_be_gpu_signaled(ev)) {
+	bool signaled = false;
+
+	if (!ev)
+		return false;
+
+	spin_lock(&ev->lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&ev->lock);
 		set_event(ev);
-		spin_unlock(&ev->lock);
+		signaled = true;
 	}
+	spin_unlock(&ev->lock);
+
+	return signaled;
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -700,9 +739,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 		ev = lookup_signaled_event_by_partial_id(p, partial_id,
 							 valid_id_bits,
 							 signal_mailbox_updated);
-	if (ev) {
-		set_event_from_interrupt(p, ev);
-	} else if (p->signal_page) {
+	if (!(ev && set_event_from_interrupt(p, ev)) && p->signal_page) {
 		/*
 		 * Partial ID lookup failed. Assume that the event ID
 		 * in the interrupt payload was invalid and do an
@@ -754,8 +791,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
 	if (!event_waiters)
 		return NULL;
 
-	for (i = 0; i < num_events; i++)
+	for (i = 0; i < num_events; i++) {
 		init_wait(&event_waiters[i].wait);
+		INIT_LIST_HEAD(&event_waiters[i].event_list);
+	}
 
 	return event_waiters;
 }
@@ -771,6 +810,7 @@ static int init_event_waiter(struct kfd_process *p,
 
 	spin_lock(&ev->lock);
 	waiter->event = ev;
+	list_add_tail(&waiter->event_list, &ev->waiters);
 	waiter->activated = ev->signaled;
 	ev->signaled = ev->signaled && !ev->auto_reset;
 
@@ -886,16 +926,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
 {
 	uint32_t i;
 
-	for (i = 0; i < num_events; i++)
-		if (waiters[i].event) {
-			spin_lock(&waiters[i].event->lock);
-			remove_wait_queue(&waiters[i].event->wq,
-					  &waiters[i].wait);
+	for (i = 0; i < num_events; i++) {
+		struct kfd_event *ev = waiters[i].event;
+
+		if (ev) {
+			spin_lock(&ev->lock);
+			list_del_init(&waiters[i].event_list);
+			remove_wait_queue(&ev->wq, &waiters[i].wait);
 			if (undo_auto_reset && waiters[i].activated &&
-			    waiters[i].event && waiters[i].event->auto_reset)
-				set_event(waiters[i].event);
-			spin_unlock(&waiters[i].event->lock);
+			    ev->type != KFD_EVENT_TYPE_INVALID &&
+			    ev->auto_reset)
+				set_event(ev);
+			spin_unlock(&ev->lock);
 		}
+	}
 
 	kfree(waiters);
 }
@@ -1033,12 +1077,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == type) {
+		if (!spin_lock_event_type(ev, type)) {
 			send_signal = false;
-			dev_dbg(kfd_device,
-					"Event found: id %X type %d",
-					ev->event_id, ev->type);
-			spin_lock(&ev->lock);
+			dev_dbg(kfd_device, "Event found: id %X type %d",
+				ev->event_id, ev->type);
 			set_event(ev);
 			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
 				ev->memory_exception_data = *ev_data;
@@ -1145,10 +1187,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev->memory_exception_data = data ? *data :
-							memory_exception_data;
+						memory_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
@@ -1218,16 +1259,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&p->event_idr, ev, id) {
-			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-				spin_lock(&ev->lock);
+			if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 				ev->hw_exception_data = hw_exception_data;
 				ev->hw_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
 				spin_unlock(&ev->lock);
 			}
-			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
-			    reset_cause == KFD_HW_EXCEPTION_ECC) {
-				spin_lock(&ev->lock);
+			if (reset_cause == KFD_HW_EXCEPTION_ECC &&
+			    !spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 				ev->memory_exception_data = memory_exception_data;
 				ev->memory_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
@@ -1339,15 +1378,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&p->event_idr, ev, id) {
-		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 			ev->hw_exception_data = hw_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
 
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev->memory_exception_data = memory_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
@@ -1377,8 +1414,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_SIGNAL)) {
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..3ef593d24a71e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -60,7 +60,8 @@ struct kfd_event {
 	int type;
 
 	spinlock_t lock;
-	wait_queue_head_t wq; /* List of event waiters. */
+	wait_queue_head_t wq; /* List of sleeping event waiters. */
+	struct list_head waiters; /* All active waiters referencing ev. */
 
 	/* type specific data */
 	union {
@@ -80,6 +81,9 @@ struct kfd_event {
 #define KFD_EVENT_TYPE_DEBUG 5
 #define KFD_EVENT_TYPE_MEMORY 8
 
+/* Internal state for events being torn down */
+#define KFD_EVENT_TYPE_INVALID (-1)
+
 extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 				       uint32_t valid_id_bits,
 				       bool signal_mailbox_updated);
-- 
2.34.1

