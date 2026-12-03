Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287964;
	b=E2xUHXKWTSo4H39qWD1WHpm+rf1gSh52kXMNz1k6qAZQdKNxQVE2VfQT6m5E69F7nuBD
	 BgWsKjF8ewBize7H86DvYueDw/edAleD6knbIYhLMJz6Z03lE3rUHi2L4ne6CUoaXRu2t
	 AytI5Z/+J4fRc7516uL7TGvPs2yFnq7I5RPVUGOxOyCxUKcu3RzwYymqDfw9Ju4BWRGOA
	 b1dy5gpqViekwQs/0fRfgVXfCR+nsU37EAl/0DHjw0hZRwxgRCxsbwjosrQfo0qVUcB4/
	 pc/8yFfvZeexWxogF9gjPpMe5eExcAq6k1BLX03UfU7bZ6thVGu/TsFK0ZzsAhgARZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1bGn/ecGbJYnfDqTp+vIJ6vFiyDqD/1yxExet1Kre4=;
	b=yCN4vWfKXAy8JFTV05nJ8bDNRdm4Xd4NTZvZ4mMbnvYdLXE/J52nVyFxkyD5xSeRlUTx
	 SbBXNddibnyy0xFiRRwy2cBH+2YoQI7GZzPJtNFiRc4ShVeAFZTO9QaE1dCP3aFbxxz8Y
	 S5o5Z1x0FdlN2QQxeXOW3IxL9K8USJLVTsgTrrBE8ckDt5rFlkyp5TkUUBELdiaQD+u3p
	 G3fwevFD2VyigOB25Plvhz9pSnzqOSooqPuqMewwGyyJ0AUrtcgTtnpbyPQfemCI5Ee2O
	 N7vEvAgmPLn3Z/ILlqIlywzywzDiuK9d7xNSnMRCkTGiKrD6xYGsjobXKU89oeBvtlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HP8s81H5;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117AA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HP8s81H5
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so7092626a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287963; x=1796892763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1bGn/ecGbJYnfDqTp+vIJ6vFiyDqD/1yxExet1Kre4=;
        b=HP8s81H5k7Yeh8qenc4BTC9A3vdaQsu/eIJcl2mlyZ5iNRknxX6Hq2rXQSL+HLPkl6
         5MN7yavIsVN6hZXj6dte3aocINdy1O77/AnaT8hkENGBZ30J2lM0Tgyw1TnbJF84AmMd
         iiGOI1fqM/DwKMf2AoyPXNuwKeY61KXYZbMAo2Ke54jispHChmSK/G0gSMDOAZN8gcWs
         K5uDUoXlJAXWzJFtz/rcQKn01ps+2gzbR3OszVlW9HEdPHmQReQ0iOPhwBwTfXqRF87u
         0dTjga2lmEk7cglSSAfBQmcRGcEYEyXIt06GJAhaD0NDrGSIEG75tSDrGGorOMfmoUXr
         jA/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287963; x=1796892763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1bGn/ecGbJYnfDqTp+vIJ6vFiyDqD/1yxExet1Kre4=;
        b=VeYIOzBmVkALmERosvZY92F9Tv60E/WwOuTjHPT7PK67qbsq+h08DgYxGpNTWjODAs
         QzEITLG178KR2NHYrqJuP2NqERnpsIp7O4nrauipVYSdIrT1W4EBzgMfvAEGT/EGA7wV
         XVMgPOrwJcZ9dyly5O2sHZMeiOOhiGUaxrKvHQ0saKa5hpQvG6m0syqgCsQF1Sy0bPYr
         tTtxA9leU2lHN8jFKQ8BzDVjPHEtY2WjLEW0fXWXe7g5jefJ9fikktU2JFFCQOuW/ybN
         M4kSyjlGofA1x6eOBxGqOT+7zGr3noGDX/decHkq9Lv1qhSVmhJfne0fTTs/pIRN00/x
         SZag==
X-Forwarded-Encrypted: i=1; AL+hErEitc2eA0/1XzjTfyepCXFp3NvRQ33eKnuExMsUegRwPluuaiTQjIQpD7f6ULpmYlcCv004o9O/yNF6g0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Sn1zZ6pCxgEuczWZZpcQDmXW4SQOJOTTpZ3a8bh7w3+w1wlK
	yU6jqlrDJYDb3mEhKI3grPd2/pCS3b16/N0Vr3qyURUSL2mlMFMH1Wxw
X-Gm-Gg: AZFdTZeHgxKI6zgEL4tI2T09KjkQa9WxaQuty+y6ILJyX+qF/gRWkKIgHMokNkKXtHB
	0+lp6q9crfQp2ogCY/x+6apPJfN1eQG8SfGOZzyVZqROmDW5lWyMM8ascVxnvAYf17HtZ65l2U4
	6IB/SJzXKMoL/VjDF4iAuWNWvaYnyUuqdicpCj+vAAdp4IUxm12VKS54c88fNHG5jukihEGmtRK
	gGauO9mLmagc5miMC6amrV78Zjs8BchV2TjcDZXN0Lk5qEasCjhpZKBeYLmWzrxgdsmSE4qJ8Ib
	1RDp4eKYxmWcj6uXI84CEX/lTWwYN95NFwJTXh54Wp0kjYzeTEb8snThXXxz/U4pPlT4XYjfHm1
	bxg+XJiMXb5qVYUwVDw+zocTNA1H7xLsaPcC46hlOlYtp8j63QaWB/978Wt12XDR0/HbNL+r3lU
	pRQDy8nkmaxZ3DEZ5ZcfKCGSGGfUYJlb+fc7+ZXIL4B89JBB9+Z2WJdzmfyYB27bJaUww7s6033
	hZWnmjdGo8Xzw7rdByImK8mqDGHBn+pu1ej/UtPyqvRh3cuR4qwHqYunpCITrx0FT2+G7RoYaxy
	ATeZgNLrYgwe5Oj6YKBgPYY0GGJSc8ierosF3FBpJmrP95yTRarGeBlFbsaLtrmn31M2kvAIun2
	HqIhYlbviqJNakYTm/5CLU/EMQdH1PXYtEHmA64bPT5qRt8NAzKxC+4gzDUdZcDrPHbdzO1PMVU
	RsZNDwrrLnHh5vvBU4dZu2HM4=
X-Received: by 2002:a17:90b:1cc4:b0:3b3:af8e:ea98 with SMTP id 98e67ed59e1d1-3b41caeb09cmr37865194a91.37.1796287963091;
        Thu, 03 Dec 2026 00:52:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c798cf6bsm3324948a91.13.2026.12.03.00.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:42 -0800 (PST)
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
Subject: [PATCH v2] drm/amdkfd: mark destroyed events invalid for RCU readers
Date: Thu,  3 Dec 2026 16:52:36 +0800
Message-Id: <20261203085236.2391950-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
References: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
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
p->event_idr, and schedules ev for RCU freeing.  If a waiter is already
runnable when wake_up_all() runs, autoremove_wake_function() leaves it on
ev->wq, and free_waiters() later skips remove_wait_queue() because
waiter->event was cleared to NULL.

That became reachable once commit 5273e82c5f47 ("drm/amdkfd: Improve
concurrency of event handling") switched event signaling from
p->event_mutex to RCU lookup plus ev->lock, and commit 34d292d57973
("drm/amdkfd: Asynchronously free events") replaced synchronize_rcu() in
destroy_event() with kfree_rcu().  During that RCU grace period, a reader
that looked up ev before idr_remove() can still enter set_event() and
walk freed waiters on ev->wq.  While kfd_set_event() and
kfd_reset_event() check ev->type under ev->lock,
set_event_from_interrupt() checks event_can_be_gpu_signaled() and
acknowledges the interrupt slot outside ev->lock, and the non-signal RCU
event paths only check ev->type before taking ev->lock.

Introduce an internal KFD_EVENT_TYPE_INVALID state (rejected by
kfd_event_create()) and set ev->type to KFD_EVENT_TYPE_INVALID under
ev->lock in destroy_event(), keeping the previous type for
p->signal_event_count accounting.  Re-check ev->type inside ev->lock
across the RCU signaling paths so torn-down events are ignored before
acknowledging signals, updating exception data, clearing send_signal, or
calling set_event().

Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Implement Felix Kuehling's suggested KFD_EVENT_TYPE_INVALID approach under
  ev->lock instead of unlinking wait-queue entries in destroy_event().
- Save the original ev->type before invalidation so signal_event_count is
  still decremented for SIGNAL and DEBUG events, and reject
  KFD_EVENT_TYPE_INVALID in kfd_event_create().
- Move the type check and acknowledge_signal() inside ev->lock in
  set_event_from_interrupt(), and re-check ev->type under ev->lock across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event().
- Update Fixes: from 74e4071665da to 5273e82c5f47 and 34d292d57973.
- v1: https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/

I don't have AMD GPU hardware available, so I tested this in QEMU (x86_64,
KASAN + PROVE_LOCKING) using a test module that links the real kfd_events.c
with stubbed KFD process/GPUVM helpers and simulated
kfd_signal_event_interrupt() calls.  Unmodified kfd_events.c hits KASAN
slab-use-after-free in set_event(); with this patch applied, all 8 RCU
signaling paths, reused-ID slot/waitqueue checks, SIGTERM handling, and
signal_event_count checks pass with 0 KASAN or lockdep warnings.  Also
build-tested amdkfd with W=1 on x86_64 and arm64 (0 warnings).

AI assistance: Claude and Gemini helped check the RCU signaling paths, put
together the QEMU test harness, and draft the v2 changelog.  I reviewed the
locking, event accounting, test results, and final patch myself.

 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 87 ++++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |  3 +
 2 files changed, 58 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..a0a24db5c526b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -220,16 +220,19 @@ int kfd_event_init_process(struct kfd_process *p)
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
 	struct kfd_event_waiter *waiter;
+	int type;
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&ev->lock);
+	type = ev->type;
+	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
 	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
 		WRITE_ONCE(waiter->event, NULL);
 	wake_up_all(&ev->wq);
 	spin_unlock(&ev->lock);
 
-	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev->type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p->signal_event_count--;
 
 	idr_remove(&p->event_idr, ev->event_id);
@@ -339,8 +342,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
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
 
@@ -671,12 +678,15 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 static void set_event_from_interrupt(struct kfd_process *p,
 					struct kfd_event *ev)
 {
-	if (ev && event_can_be_gpu_signaled(ev)) {
+	if (!ev)
+		return;
+
+	spin_lock(&ev->lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&ev->lock);
 		set_event(ev);
-		spin_unlock(&ev->lock);
 	}
+	spin_unlock(&ev->lock);
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -1033,15 +1043,17 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == type) {
-			send_signal = false;
-			dev_dbg(kfd_device,
+		if (READ_ONCE(ev->type) == type) {
+			spin_lock(&ev->lock);
+			if (ev->type == type) {
+				send_signal = false;
+				dev_dbg(kfd_device,
 					"Event found: id %X type %d",
 					ev->event_id, ev->type);
-			spin_lock(&ev->lock);
-			set_event(ev);
-			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
-				ev->memory_exception_data = *ev_data;
+				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
+					ev->memory_exception_data = *ev_data;
+			}
 			spin_unlock(&ev->lock);
 		}
 
@@ -1145,11 +1157,13 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&ev->lock);
-			ev->memory_exception_data = data ? *data :
+			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+				ev->memory_exception_data = data ? *data :
 							memory_exception_data;
-			set_event(ev);
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 
@@ -1218,19 +1232,23 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&p->event_idr, ev, id) {
-			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 				spin_lock(&ev->lock);
-				ev->hw_exception_data = hw_exception_data;
-				ev->hw_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+					ev->hw_exception_data = hw_exception_data;
+					ev->hw_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&ev->lock);
 			}
-			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
+			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY &&
 			    reset_cause == KFD_HW_EXCEPTION_ECC) {
 				spin_lock(&ev->lock);
-				ev->memory_exception_data = memory_exception_data;
-				ev->memory_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+					ev->memory_exception_data = memory_exception_data;
+					ev->memory_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&ev->lock);
 			}
 		}
@@ -1339,17 +1357,21 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&p->event_idr, ev, id) {
-		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 			spin_lock(&ev->lock);
-			ev->hw_exception_data = hw_exception_data;
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+				ev->hw_exception_data = hw_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&ev->lock);
-			ev->memory_exception_data = memory_exception_data;
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+				ev->memory_exception_data = memory_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 	}
@@ -1377,9 +1399,10 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_SIGNAL) {
 			spin_lock(&ev->lock);
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_SIGNAL)
+				set_event(ev);
 			spin_unlock(&ev->lock);
 		}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..6ea9a47827455 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -80,6 +80,9 @@ struct kfd_event {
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

