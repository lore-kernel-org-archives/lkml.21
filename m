Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358064;
	b=o7GTNqrRJ6nWx0xj/5C0uwYK3OBjQQW+3sm+Oi8YsflXTQwc6HQnSZx/HGSVbYxCTZzC
	 7XRMB17nnpz65VkD89FicZ7UyMH6JE2sZAxYDGmJoPIpDYUdSEFnScobNiWbl07RjJuTQ
	 0yuUfOBqYD9R3Ek/Qt6DuXBMxkdlHKZNGE7idXtIskfWtPAZ+2Qbe5xih1ubKgVwU12tE
	 cobHJgVszN0vDmOQCwF1TfB+mSIrdV1l8RBEv68UMcN/4QtOAf+PiEqeYOE+o6jT0RTD9
	 FEH49nW0EvhJySsfb0uNbspn3Tlnm9Ftc8qNgUnbO6pC00MyPv6GM4ZhkllLme/7Ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bvAFuXGc+xqKJVjUFAOYpmHIKoNK1APcPQGbmRleuFw=;
	b=c4smK5qHDvAVAI8QgQHQ1OgyrYT7CY2zRQKOwNZfZYhyUvS8RX5yyYyUhrP3msIk6Hdw
	 f+q2tmw5DgIw8Gu3/9BLbQwGCWojOOfiIfb9fU8ZVcz228fwS90tNVPAM9PdyHEBNrTIr
	 BMhQ20zH/Ci+ormP3oPyK2ttTrKyVLB9+5HsQ8Y6oqFho/vbr0jsSKzApiMcH4/Ehj33o
	 SzS2LJdQOVV9SAdh/4rKpe2YE4Mx+R2FnE40KIrCW05SHMJArd/5ARXtOhsEb7kw8vm+5
	 m1aC9clE1Mdn7D3hdZnKGxgS0meMumwGVrpZsoLGR1zfhCthOXV5SBCVVOf5qWOy4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X35fUtyi;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A69A606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A69A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X35fUtyi
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so373534b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796358064; x=1796962864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvAFuXGc+xqKJVjUFAOYpmHIKoNK1APcPQGbmRleuFw=;
        b=X35fUtyiLIC1IcGNqSCE1P71tLiC9pvs4y1ikE180a0pkSEwDP9zSwyXCBQr9C49hb
         GFQklH+tG6Vbotgk+IXNY0DUi3f4nW2YFI7GoVgD7szCr81I8S2x6aAUzzJ2Rg7bcVCE
         QxgieZmujLVAJh2R8AjjCGJTyN4bX4risYM0/hWB03XWXUKJCVP89wLyRcud9xeq5p8l
         Dh0AE1AWQ6I/E/jYozSGz0fjV9x3RLEbETal/vOjr9OOaKcXhtlLp3zNAoCI2srgH8Pt
         WUVeIN+LYruDMIqqDdSpShSKtnw25Byv2WVALCse8YZW7OdqWY1n2/jHXQGf4d77XQzw
         fJmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358064; x=1796962864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvAFuXGc+xqKJVjUFAOYpmHIKoNK1APcPQGbmRleuFw=;
        b=WyjD5zWQPnQLGFSakHvavAnPthBFy7NCaf88ug5mRmJWy8ywoBu8zx7+EjLkyO4B3N
         XNFEfoFWZa8eN74S2JLLc3a4KXYpvi/mJGOjkyFaL6seQk/mEDw7i3l1uPBgM4KDGJ8a
         txIUJCU8tKl8N1TIAW2mTJsPcMNivV/ErL6dTvtj8inIny572a2MBvyo+T8NIPaN9DCe
         PgmRiiSVz7GXJucMScSDsfNIbgaRMs1blMKzwn1/Z7Ypymgy/cMegvGoHGo+5X1KWVYD
         CtRWHiXEPsu5ujddgml3IU2D62qCFhj9GeHcghiTHFjnHK1CK2IOjWePNOEWZqaBdGTc
         jCDg==
X-Forwarded-Encrypted: i=1; AL+hErFw9Lqv2gOjwWOYPz8VSt7JvglZDI6SGazbBIBwcAsVppxQjn5Ir5LOTyfn+nC1lDPqfEkQxASZiJ1zTGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iksoEnii7NrTwN1bjkInEQkYwXnWrzI0oHtUlY4tivDxK5S9e
	GNg2+wnJpLRT9rEW8k55HfORWAsPzgIgXNu9Bl/o13MVtJqk++rSJrjV
X-Gm-Gg: AZFdTZePBmCaorNAYTUn836726cVyeMSjXgd4mZK5hlmglZsRkSScbO6+6nxG9YKeot
	16sn2OKczkB5NMxj65mEaDjzE5sny4Suwnnc0dbWN9EWwf9D7+I3Q7Z612JbbhcQs36aL6NxAxC
	TG3k/1vyKVL+IPYFkj4dEKPbsE9j1InO9OptsWBJp9W2squx0RsTeGGgzCsNby9PCPvxRN5O+dS
	6XwCy6KajD0FZnFAK5LATbW6mKmBVa51MttKlG/Wp6do1vbQJUUYba8b0B4XL4USH4LD+hE5Rz8
	GEkNexKxqCc0n2TR2PAFWs6ZQjSIOiTIUy6p2jYydXjLQDG35gNcnemEnNblKpzMUs4u7uvYXDe
	NKgwgpUguO3JoWxl747z8Q/Jyqo0tc18UX86prWTYF07n4c752pZY2Vlw17nEQWdnGZwmaOXLP2
	jwCAec00FGMegHmsqfloesxUIBOOr7Dqms2Y30dCoQdwQr6LvGDNZgViKSWsfJxeCasQsTKKC1i
	TIYAt5Tj2yAGKlTVjHpo9DQl1rxehLR0kLVmuz4EC2uhFPyFnhTc6/adwUiWYnLxZEQ84HVZVRh
	OoFCYrm19hsR+OEtTp5dYpqDv3jCkLGgnp4T+0ZPvGzyiNUiuvkvbvwq/YCoeIQEbhGycmBrT6Q
	XQBwixnYES3FbQ7q9ot4AJI9klBMwIqLUVkrt24Tczjo8rQ==
X-Received: by 2002:a17:90b:52d0:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b5e0694b5bmr670529a91.43.1796358063361;
        Thu, 03 Dec 2026 20:21:03 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm7053500a91.14.2026.12.03.20.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:21:02 -0800 (PST)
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
Subject: [PATCH v3] drm/amdkfd: invalidate destroyed events and track all active waiters
Date: Fri,  4 Dec 2026 12:20:56 +0800
Message-Id: <20261204042056.411925-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
References: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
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

destroy_event() wakes waiters on ev->wq, drops ev->lock, removes ev from
p->event_idr, and frees ev with kfree_rcu().  Two lifetime gaps leave
dangling pointers across event destruction:

First, commit 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event
handling") moved signaling to RCU lookup plus ev->lock, and commit
34d292d57973 ("drm/amdkfd: Asynchronously free events") switched
destroy_event() from synchronize_rcu() to kfree_rcu().  As a result, an
RCU reader that looked up ev before idr_remove() can still enter
set_event() after a woken waiter was left on ev->wq and later freed by
free_waiters().  Several RCU signaling paths also read ev->type or call
acknowledge_signal() outside ev->lock.

Second, destroy_event() only clears waiter->event for entries currently
on ev->wq.  A wait_for_all waiter whose event was already signaled in
init_event_waiter() (never queued on ev->wq) or detached earlier by
autoremove_wake_function() still keeps waiter->event pointing at ev
after destroy_event() returns and kfree_rcu() frees ev.  When that
waiter later exits into copy_signaled_event_data() or free_waiters(),
it dereferences freed event memory or calls set_event() on a destroyed
event.

Add an internal KFD_EVENT_TYPE_INVALID state (rejected by both
kfd_event_create() and kfd_criu_restore_event()) and track every waiter
referencing ev on a new ev->waiters list initialized on both create and
CRIU restore paths.  In destroy_event(), remove ev from p->event_idr
first so new RCU lookups skip it, then under ev->lock mark ev->type
invalid, unlink and clear waiter->event for every entry on ev->waiters
(waking any waiter not on ev->wq), wake ev->wq, and detach any
remaining entries from ev->wq.

Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
and lock-held type re-check across RCU signaling paths into a
spin_lock_event_type() helper.  Have set_event_from_interrupt() return
whether it signaled an event so kfd_signal_event_interrupt() falls back
to the exhaustive scan instead of dropping an aliased partial-ID
interrupt when a lookup hits a dying event.

Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
  and re-check into spin_lock_event_type() across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event() (Felix Kuehling).  Keep
  set_event_from_interrupt() checking the GPU-signalable event types
  directly under ev->lock.
- Track every active waiter holding waiter->event on a separate
  ev->waiters list (initialized in both kfd_event_create() and
  kfd_criu_restore_event(), with KFD_EVENT_TYPE_INVALID rejected on
  both paths).  destroy_event() unlinks and clears waiter->event across
  ev->waiters, wakes waiters that are not on ev->wq, wakes ev->wq, and
  detaches any runnable entries left on ev->wq.
- Remove ev from p->event_idr before invalidating ev->type in
  destroy_event(), skip KFD_EVENT_TYPE_INVALID in
  lookup_signaled_event_by_partial_id(), and have
  set_event_from_interrupt() return bool so kfd_signal_event_interrupt()
  falls back to the exhaustive scan instead of dropping an aliased CIK
  partial-ID interrupt when a lookup races with destroy_event().
- v2: https://lore.kernel.org/r/20261203085236.2391950-1-shunsheng1218@gmail.com/
- v1: https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/

I don't have AMD GPU hardware available, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) using a test module that links the real
kfd_events.c with stubbed KFD process/GPUVM helpers and simulated
interrupt calls.  On v2, wait_for_all with an already-signaled or
autoremove-detached event hits KASAN slab-use-after-free in
set_event()/copy_signaled_event_data()/free_waiters(), and an 8-bit
partial-ID lookup racing with destroy_event() drops wakeups for an
aliased live event.  With v3 applied, those cases pass with 0 KASAN or
lockdep warnings, along with all spin_lock_event_type() signaling paths,
reused-ID checks, SIGTERM/signal_event_count accounting, a 300-round
stress run, duplicate-ID waits, partial-init rollback, timeout cleanup,
and CRIU restore (both valid events and rejecting
KFD_EVENT_TYPE_INVALID).  Also build-tested on x86_64 and arm64 with
W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the unqueued waiter and
partial-ID races, extend the QEMU test harness, and draft the v3
changelog.  I reviewed the spin_lock_event_type() refactor, waiter
invariants, test logs, and final diff myself.
 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 132 +++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
 2 files changed, 91 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..5ac673ff2e460 100644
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
@@ -126,20 +127,25 @@ static struct kfd_event *lookup_signaled_event_by_partial_id(
 	 */
 	if (bits > 31 || (1U << bits) >= KFD_SIGNAL_EVENT_LIMIT) {
 		if (signal_mailbox_updated &&
-		    p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		    READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			return NULL;
 
-		return idr_find(&p->event_idr, id);
+		ev = idr_find(&p->event_idr, id);
+		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
+			return NULL;
+		return ev;
 	}
 
 	/* General case for partial IDs: Iterate over all matching IDs
 	 * and find the first one that has signaled.
 	 */
 	for (ev = NULL; id < KFD_SIGNAL_EVENT_LIMIT && !ev; id += 1U << bits) {
-		if (p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		if (READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			continue;
 
 		ev = idr_find(&p->event_idr, id);
+		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
+			ev = NULL;
 	}
 
 	return ev;
@@ -219,20 +225,30 @@ int kfd_event_init_process(struct kfd_process *p)
 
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
 
@@ -264,6 +280,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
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
@@ -339,8 +367,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
 
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
+
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -350,6 +382,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	*event_page_offset = 0;
 
@@ -414,7 +447,8 @@ int kfd_criu_restore_event(struct file *devkfd,
 	}
 	*priv_data_offset += sizeof(*ev_priv);
 
-	if (ev_priv->event_id > INT_MAX) {
+	if (ev_priv->event_id > INT_MAX ||
+	    (int)ev_priv->type == KFD_EVENT_TYPE_INVALID) {
 		ret = -EINVAL;
 		goto exit;
 	}
@@ -431,6 +465,7 @@ int kfd_criu_restore_event(struct file *devkfd,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	mutex_lock(&p->event_mutex);
 	switch (ev->type) {
@@ -668,15 +703,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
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
@@ -700,9 +743,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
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
@@ -754,8 +795,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
 	if (!event_waiters)
 		return NULL;
 
-	for (i = 0; i < num_events; i++)
+	for (i = 0; i < num_events; i++) {
 		init_wait(&event_waiters[i].wait);
+		INIT_LIST_HEAD(&event_waiters[i].event_list);
+	}
 
 	return event_waiters;
 }
@@ -771,6 +814,7 @@ static int init_event_waiter(struct kfd_process *p,
 
 	spin_lock(&ev->lock);
 	waiter->event = ev;
+	list_add_tail(&waiter->event_list, &ev->waiters);
 	waiter->activated = ev->signaled;
 	ev->signaled = ev->signaled && !ev->auto_reset;
 
@@ -886,16 +930,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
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
@@ -1033,12 +1081,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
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
@@ -1145,10 +1191,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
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
@@ -1218,16 +1263,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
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
@@ -1339,15 +1382,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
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
@@ -1377,8 +1418,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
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

