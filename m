Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314958;
	b=TZNFASRo+gZE4Kt5dRwhJ7leYcfMNc46x0Gd0nZICeL3HjmLHbUbV5Vx+lff9rIm8xzW
	 dVaosIxMsh9TxG3M6iZrmFtT2VgUhmgpIJc0I35DoxBwqI7a1JUtY/FpMfGwwRkdGMzUl
	 mmhTCQJKkvn2bfk1Va5ilpOYkalwxoVRdHLshq4ds4NUbHFFMBHRXYdKvdhOLyQTUdUAo
	 dP/ISC3vzL0rxBOW2u3bnXSurhJ9AxVzC+mrGR8PJ0Ggxp5M4cYed1OnDAtJb8zHd+GJb
	 fI2+xJyHOzDBP5GRu245dFYdQEZC9bfkWiv/VZhisVdvA1ml8rDtSI5cd9edHYikFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
	b=BSDa4g2QXM9K2n88tXHg2B6LlX5J0SOS9HVnjtxRm3H2874JCZGbdiHrQNnhmA+3tVtk
	 dfZTj68/DTj5Rzqk4cPifYYPV9CfkC0ZgUD59gW1nG3nOWo6G7a8mZRFATC7lH/qBydzn
	 YfwOoIKiPEV0qZtyakYlXmf5R9ow1+N5bC2VbEefaS3F7uA5zOHKGHODEIOcogIEDCJmS
	 QeyIJoVvq7SWphN9x0DoEtq+/dHjPe+vxHgbxcmHxCrNQNYaw8wpHalgVMBnlSNc3rDZH
	 H6+0rV9NRcsIxDR6I2yqQkokNfhEt3wnCKe1lcCPOJ2u3CFilwzekgYtD6ZzLU0k7JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX9tYXIg;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55549606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55549606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EX9tYXIg
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-14394530ec6so10729962c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314956; x=1796919756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=EX9tYXIgkLa9p4+FT6P0HKUPoFqWRlGuGWLcfqXlUoj4QCJxuu5EAFG1h8JCZ+K0/u
         njfsQ+YAmbyOv7NyKGffhHyXzDPbXgYyRlkIUDfvtZhyP8kWfyGiFuJjV75o+bH8pbpW
         wo28BYKQTInVnBH+6psUJJuY4fyHrqVK8dTbYGOD1kU0NZU6eurZrFoAFyA/xmbhCmLG
         LPv7YaWRBbaxxq1+M6JCu8rb0srhUsHIUYpqQSeq91Pv+sXrNMjdhy+L4YVHUcnEtsIz
         XMmLDAJmnWCBTrV2+ohjDYWl/pxtCXd5Tp/VUckbb8i02vT4iSeZ/2iZxkGmWidRknE9
         HwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314956; x=1796919756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSqrIgaUQuXo3fQQbkB49qFiUsv3luc4MsqREUVeq94=;
        b=d+Fmwy7dvTLnvF+o72FkbD9pK1Ipiu30TGmar+WyK4aCMWZWlsrcizIZa63INqtbYp
         OpDgHdDGXisesoNTBmPb4aEZXwaBA7RsNyTWC4zXHsw3dHQRAcrYV6532fcG5eNTq4qZ
         a6Q6WfEBa/jKeUShO4REdm41flQXglBYV61NzhfAi/vO3GEv6nfWQiR+yKJMOZkWFph8
         gfQ3dqHwSQrFAV4vw2Cm7w/4H1PRXRlD+1+36YsGvmI5horpkUz//vj7X0GU2PP+8AeY
         Ne17PVKv6dnxVM01lCBeBXs9shJGFoNBMNmvbIo1oH2mXPPA1ZQNQ+k84rnr6cXwpmGM
         7WXQ==
X-Forwarded-Encrypted: i=1; AL+hErGz5FMwOl5zZGji5Pp7qCJeSNadbSNWVs009A2mYRYZW6CmDu7BfWl9UfopCnXlEg1xFY87t6DGsCErwLw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aJfLtRaDeAgnAX70B7LKKc2J4OqJfY8JmM/YW7RAVeKyqCXWc
	2gVwHzGRXSoi9o6hbiqhNb5rkhRk8Bgajm3qVeskH5zHqXfVujj3rEJZ
X-Gm-Gg: AZFdTZeltk7R6bFABqTZIu2/LDZ+6789GB9ARZpEUh+jSpaxB8azfCIqgKDR/Tw36VW
	CcoAtvoDCFW/ktg0X50poZv0SOgRNafJtiQZKjaMqo/jR9yPEnCDk44VYxwRgPdw0cMZ15POEDx
	PzrTgj09H44jTj1WsdN5mLfdw8yICHHSobV7ns0SWhhSY/veoO/lP2tz5YgI8FR2FXt22oDdoaf
	jVVgSQsVx/wkLuix1sedQeXFqFVjgykbrZc58kuDnAY3UgMiVbOYzUX1nNl9LhEzkJ/Q6hUIdYP
	PxNdETslebBCbCuaaEgAhuC5dAM+CssA10BGXrAIru0FqXxtM6eo5Tc1JBdENNiusOC12DcOapY
	YJGgnf48ZMsSPyZZDqDjYRyibpXN+VpAFWpP4zs5TPohSDEp+3gDyKDfp0z2SPEG5mjQS1fckwZ
	tCL+52ieXuRYQTBVv+s5rThoM6ZpIlOl3jT5KVYMxCoLtHlBN0gRpWFNtJEhjHFHkQQuFNchddr
	PC1rfiThWGg3oTbJjWZmeTWI5P4qremz95pHvPDB9O8RMFhXzB5ZtNO2PS7bVypXLFt67ogn/N/
	10PXcxmTRzaUvh8nsOpVTyBDeTOS8PahCCc+ap6k
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr2693057eec.35.1796314956139;
        Thu, 03 Dec 2026 08:22:36 -0800 (PST)
Received: from fedora ([2409:4070:8e95:7706:a0da:ff07:8e64:44dc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm115614113eec.19.2026.12.03.08.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:35 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Subject: [PATCH v2] vhost_task: avoid hanging in vhost_task_stop() when worker is frozen
Date: Thu,  3 Dec 2026 21:51:42 +0530
Message-ID: <20261203162142.787153-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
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

vhost_task_stop() currently waits for the worker thread to exit by calling
wait_for_completion(&vtsk->exited). But, vhost_task workers run as
PF_USER_WORKER threads and call get_signal() when a signal or freeze
request is pending.

This causes an indefinite hang in the following scenarios:
1. A process holding a vhost_task worker (for example, KVM's
   kvm-nx-lpage-recovery thread) is frozen via cgroup v1 (__refrigerator),
   cgroup v2 (do_freezer_trap), or stopped via SIGSTOP (do_signal_stop).
2. Another unfrozen process closes the last reference to the VM/device and
   calls vhost_task_stop().
3. vhost_task_stop() sets VHOST_TASK_FLAGS_STOP and wakes the worker, but
   get_signal() immediately loops back into the freeze/stop trap without
   returning to vhost_task_fn().
4. complete(&vtsk->exited) is never reached, so vhost_task_stop() blocks
   forever in D state.

Fix this strictly in the signal_pending() slow path by adding a single
internal state bit, VHOST_TASK_FLAGS_IN_SIGNAL, serialized under the
existing exit_mutex:

- Before entering get_signal(), vhost_task_fn() acquires exit_mutex. If
  VHOST_TASK_FLAGS_STOP is already set, it breaks out and exits via the
  normal completion path without entering get_signal(); otherwise it sets
  VHOST_TASK_FLAGS_IN_SIGNAL and releases exit_mutex.
- In vhost_task_stop(), while holding exit_mutex to set
  VHOST_TASK_FLAGS_STOP, check VHOST_TASK_FLAGS_IN_SIGNAL. If set, the
  worker is guaranteed to be inside get_signal() (not running vtsk->fn()),
  so return immediately and transfer vtsk cleanup ownership to the worker.
- When the worker later returns from get_signal() (after thaw, SIGCONT, or
  SIGKILL), it re-acquires exit_mutex. If VHOST_TASK_FLAGS_STOP is set, it
  releases vtsk->task, frees vtsk, and calls do_exit(0) directly without
  invoking vtsk->fn() or handle_sigkill(). Otherwise it clears
  VHOST_TASK_FLAGS_IN_SIGNAL and continues normally.

Because VHOST_TASK_FLAGS_IN_SIGNAL and VHOST_TASK_FLAGS_STOP are paired
under exit_mutex, exactly one side frees vtsk, and the worker can never
access vtsk->data after vhost_task_stop() returns. The !signal_pending()
hot path and non-frozen teardown remain completely unchanged.

Reported-by: syzbot+f59eab881ec20d423ab0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f59eab881ec20d423ab0
Fixes: f9010dbdce91 ("fork, vhost: Use CLONE_THREAD to fix freezer/ps regression")
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
Changes in v2:
- Removed per-iteration exit_mutex locking in vhost_task_fn() and
  refcount_t on struct vhost_task per Michael S. Tsirkin's feedback.
- Restricted synchronization to the signal_pending() slow path using
  VHOST_TASK_FLAGS_IN_SIGNAL under the existing exit_mutex.

Tested with the syzbot cgroup v1 reproducer, custom cgroup v2 and SIGSTOP
(SIGCONT/SIGKILL) reproducers, and a 50-iteration race loop under KASAN,
Lockdep, and KCSAN with no vhost_task warnings or leaked worker threads.

 kernel/vhost_task.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/kernel/vhost_task.c b/kernel/vhost_task.c
index 3717885a5..4fd38e092 100644
--- a/kernel/vhost_task.c
+++ b/kernel/vhost_task.c
@@ -11,6 +11,7 @@
 enum vhost_task_flags {
 	VHOST_TASK_FLAGS_STOP,
 	VHOST_TASK_FLAGS_KILLED,
+	VHOST_TASK_FLAGS_IN_SIGNAL,
 };
 
 struct vhost_task {
@@ -33,8 +34,29 @@ static int vhost_task_fn(void *data)
 
 		if (signal_pending(current)) {
 			struct ksignal ksig;
+			bool dead;
 
-			if (get_signal(&ksig))
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				break;
+			}
+			set_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			dead = get_signal(&ksig);
+
+			mutex_lock(&vtsk->exit_mutex);
+			if (test_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags)) {
+				mutex_unlock(&vtsk->exit_mutex);
+				put_task_struct(vtsk->task);
+				kfree(vtsk);
+				do_exit(0);
+			}
+			clear_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
+			mutex_unlock(&vtsk->exit_mutex);
+
+			if (dead)
 				break;
 		}
 
@@ -88,13 +110,19 @@ EXPORT_SYMBOL_GPL(vhost_task_wake);
  */
 void vhost_task_stop(struct vhost_task *vtsk)
 {
+	bool in_signal = false;
+
 	mutex_lock(&vtsk->exit_mutex);
 	if (!test_bit(VHOST_TASK_FLAGS_KILLED, &vtsk->flags)) {
 		set_bit(VHOST_TASK_FLAGS_STOP, &vtsk->flags);
+		in_signal = test_bit(VHOST_TASK_FLAGS_IN_SIGNAL, &vtsk->flags);
 		vhost_task_wake(vtsk);
 	}
 	mutex_unlock(&vtsk->exit_mutex);
 
+	if (in_signal)
+		return;
+
 	/*
 	 * Make sure vhost_task_fn is no longer accessing the vhost_task before
 	 * freeing it below.
-- 
2.56.1

