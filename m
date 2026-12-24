Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112889;
	b=jhcwAvcHvsaZoIEMfB74lhzrNhJ2TzGKhFAwZxklRKKJUK/HKH246+RfzSSmIobvZFhU
	 b2nRat37AqimjqLyVDP/SEBL4Yfu4Vg/TfqRxop6T6ZuiRzMIAkGhT2GNgpe64pPERFw0
	 z4ZJ9eCyyo1xUPj4Ia+QNnYY/efzoy1+Uac4a7B5dxYbXqDWHDWkByZ4Z/aAxnlLe9brz
	 YqyL1kk2nUq3T5Bg2wZD/JSADseDEPDwHC9NmX64k0JTEdjsvkU1UNI1DRrOLCfIV1vP3
	 ZoCtxBmUrYHLj9u6z1aEG/HROBxAQWiIGpMERi5C6VZiggnXXBBWHH+/TubsdYwiebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
	b=DomkU7s2JsgYcwKUB/rFb+SqOVH3W5pOC+gwfW0xBn5zdrr3uVQY2FOySRhSUMgaA8Qx
	 ycqsZBxlatnyKVz1W1UEqax7WbxkPUVB0ifOHaktfWz2X2rdDzV6DAvKq0vDjP7ZjxH2q
	 Ji+F81THZr9bwbW1xYTT2H65R+RyvMFK0O2FC1awAHFVyMX3ra8oQT5odUOwh2A68Ti3L
	 rMhds9Jp+WNwHSrbf83/sCXLmdK6K9zmvUbn87SsNC0x4yXpAEc5aqxcEuRSv2VhiZBw+
	 RAwiw+ZWjIWUKXZAXvviwk9QYZJam5RCxg0R802VrsKk2aru6+erZEhtcZifBXU9EzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNYWHPy6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEB5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNYWHPy6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so1300898a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112888; x=1798717688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
        b=RNYWHPy6MotoCJwbjFPVWl5KbFgGNH6wkzm9+EnwTs78jaQO1d1To68oPyg/aTolV2
         vhLG2eSidCxFr380QdIOQOE46o/mgRCCyI7SEHlQVe9+fUKJrCKqwBwqOstzEw9nQYe1
         MY5015EAxd7Ep11u7zEzD7Uly5zkqhAT59ZcVPtb/neysGfOiHsa/Llv9BOkDjTZttGc
         zLeiai92Ogr6w9dxQhcdelIXrIuA73mJSt7QlTz1+EbWD0dNIT6rxNx9hLYE4gAG2Cgo
         l4XTN1sMNixnlGv7CNZdWXoCK1Qf5AOV9wv6bo1eOBBhOQFVQEDcYKKnDgtuyb/sDPDm
         1s+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112888; x=1798717688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lApbpU0lQq6Z5LUYRIk22HMPiXNAEf0HDh1bxoZZARg=;
        b=kqC+ynVEN69wLGWHpjmQ9NaICSqG3bytTiD+AlIunR6cFgrP/uZ7A911K9L4bpITal
         30P/2W2Glj5OG/CWCeDLEpYdc/Y+bts7CSEzJVbdzKRVii7eFcV2RF3RujzKui+65/6G
         yreB1vVb4U7HwFxbixHq+nDIYVWFvellLM8W2rsMiZRYWEqvKRrnRZuiSq29H5jKS/JV
         +yjnOfHu7eQGYCTXn4Ug9Wq7tUuApQ9PlsoVB//OqTNlnGrAMYMeuC/DcKCk2HLaYUhc
         oNDBowbqeUGJwnlOGcbFQ1NUSbI1n3HBXV44Sx3INSDODqlBo+D/tqvopQ/bpyccQmwL
         rvog==
X-Gm-Message-State: AB4q+uFTyh7B0JW4yFjN2XAT5D4On0e3YWs7mWp6d8MleA2CyKsJleY4
	AsZaDfWfLisSpSZEr8Q01GMTB4gNpLn61bKZGGLMVxEtr9bay6nEFZJT
X-Gm-Gg: AZFdTZfY1TwgNT04oX1CZMkEEGKtC/4ndnMFoTt99tz8KxRR9Kf57JyLXNzKHojZhIe
	zEZ5uoAoRd0ERnqLqZzXyLGpN0tFSxd3a30gNXo1d1JZ2nqhQOsoB+wUp04faE465MGn/xUPsX3
	+EUre48OQ9EW3VWc1JMof0KctGlPWl/aLJMZiPQGjmk3GyOkB3h7H6L1HkV34UCkZIkc3SwNUH8
	AaaEb+QDIhAa1EDXKbFjRFQSfEpIVWaR777s1h4Mg9azhsQSBD1XeMG2ijsJA0dx2fB3y1SQ3DD
	EyezBPntZcj/51Ez3RK/BRZ9CS+TTXbyyyxYqI6aoGzejZLGPfYiu6HW7VI2YqxjMBUpC0M2Ufy
	1ccTrPjTSdLLHb8E6OQpacTRb31HsYcHKWQpt2jxqUJU0STKTVEPc69KRoOoAQLt06hMLKQuj/b
	/yw8aVgjhTD8p8TUzGOnHC7czSSAZun1oc3n6NAvM3CroW3LHjC6zlH+l9WaA5FfPVq2X5O5euQ
	pwaOQJVCLzYE2UvZUti8D+w2WXJfhosMyLuTzvOPOp+DqbjwglYceJp86hy4NxaUP3dKWAQuzKQ
	o7IPGjID9BuJ9CbuDjBvRDaxEBu+OIXJ3qGLQeUewUzulpEnfeXjgUdnwHt4cBKxwSZCR8DidoU
	r9o/0jxFmzcuAqcSZwhD5EXr0+y6ieXvu
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr6979392a91.16.1798112888248;
        Thu, 24 Dec 2026 03:48:08 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:3498:76f4:97ae:214d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm11680222a91.11.2026.12.24.03.48.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 03:48:07 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	mathieu.desnoyers@efficios.com
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH] locking: yield optimistic spinning to sleep when local rq is congested
Date: Thu, 24 Dec 2026 19:47:44 +0800
Message-ID: <20261224114744.51171-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Since the last latency spikes caused by the optimistic spinning [0], we
recently encounter another case that was caused by the
os_acquire_rwlock_write() in the nvidia driver[1]. The detail for this
case is:

When user tasks are running on the GPUs, another monitor tool is trying
to collect the GPU util. Since the os_acquire_rwlock_write is already
held by the user tasks and it is running, the monitor tool has to
spinning for a long time. However, the CPU of the monitor tool is
running on is pinned by anther user task and this tasks is pinned on the
single CPU, so the user task can't be migrated and has to wait on the
rq. Although there is cond_resched() in the optimistic spinning, the
user task still has to wait for at most base_slice_ns. Each time the
user task is running with a small slice and sleep, and then the monitor
tool will be runing again, and next time the user task is waked up, it
will wait for anothr base_slice_ns. Finnaly, the latency spike occurred.

To improve this situation, the nr running is also checked in optimistic
spinning. When the local CPU runqueue has other runnable tasks (!single_task_running()),
immediately abort optimistic spinning for the current task across mutex and
rwsem (both writer and reader owner paths) so it enters the sleep queue and
yields the CPU without affecting lock-wide spin flags or other idle CPUs.

The result is as follows with my reproducer,

With the default base_slice_ns (2.8ms)

- before this change

  test_spin_yield result: samples=5134, avg_lat=738 us, max_lat=2760 us

- after this change

  test_spin_yield result: samples=6670, avg_lat=16 us, max_lat=222 u

And after adjust the base_slice_ns to 10ms

- before this change

  test_spin_yield result: samples=1994, avg_lat=3685 us, max_lat=10019 us

- after this change

  test_spin_yield result: samples=6670, avg_lat=13 us, max_lat=215 us

Link: https://lore.kernel.org/all/20260311115250.78488-1-laoar.shao@gmail.com/ [0]
Link: https://github.com/NVIDIA/open-gpu-kernel-modules [1]
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/locking/mutex.c | 3 ++-
 kernel/locking/rwsem.c | 7 ++++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..22e92262dc47 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -24,6 +24,7 @@
 #include <linux/sched/rt.h>
 #include <linux/sched/wake_q.h>
 #include <linux/sched/debug.h>
+#include <linux/sched/stat.h>
 #include <linux/export.h>
 #include <linux/spinlock.h>
 #include <linux/interrupt.h>
@@ -403,7 +404,7 @@ bool mutex_spin_on_owner(struct mutex *lock, struct task_struct *owner,
 		/*
 		 * Use vcpu_is_preempted to detect lock holder preemption issue.
 		 */
-		if (!owner_on_cpu(owner) || need_resched()) {
+		if (!owner_on_cpu(owner) || need_resched() || !single_task_running()) {
 			ret = false;
 			break;
 		}
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..a215e9127cfb 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -24,6 +24,7 @@
 #include <linux/sched/wake_q.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/clock.h>
+#include <linux/sched/stat.h>
 #include <linux/export.h>
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
@@ -801,7 +802,7 @@ rwsem_spin_on_owner(struct rw_semaphore *sem)
 		 */
 		barrier();
 
-		if (need_resched() || !owner_on_cpu(owner)) {
+		if (need_resched() || !owner_on_cpu(owner) || !single_task_running()) {
 			state = OWNER_NONSPINNABLE;
 			break;
 		}
@@ -941,6 +942,10 @@ static bool rwsem_optimistic_spin(struct rw_semaphore *sem)
 		}
 		prev_owner_state = owner_state;
 
+		if (!single_task_running()) {
+			break;
+		}
+
 		/*
 		 * The cpu_relax() call is a compiler barrier which forces
 		 * everything in this loop to be re-loaded. We don't need
-- 
2.52.0

