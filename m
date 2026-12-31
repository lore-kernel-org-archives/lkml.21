Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693423;
	b=DIginU17Gpaw6ZugyyCNNrhqYdW3rLN0lpNar/Ai11xY49ZyjFTrEmPaTxt2fn1EuIDu
	 VA5RoAOfPCpH3iDBeQIbE2s+o90fvL/DC2PB7WC/Cd+5cOba+A35Mg9sIA5jhuKo6aYu/
	 qLajl3R3WhB8mYZk0uvUjXpsVUyF/NtPo8pRrvAA9+uWvZEGDExX2nFkFPu88NqoLySO0
	 quaLH8IN9+iihxTDiGNS2cXE6hUSSGAv7M6MzGccKzcoO/QPoYPTj8iyGVN+baJsfHDXR
	 mN8cPTNPUj44d2PvYBTbywR0yFMMb8FYIkHpyUm3wh7xE6XTHJgJO1pTPRGmA9GqZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=;
	b=whJ23JvqNfB7wL+kZWwDa33oEPfM234Za1FikC+vJI4RtdvdpW0sCAiuhX27LjKzaNLK
	 ioiEhcf2Yuw9iEr5fUZ7ZqM1ApXO+hTnWE8wgkjTMw+6GTokajYBf8g+HH5mlvzQlXBw+
	 PaY+OCdP4Q/OaxafXSr+EH+vgouHBXUoOkZP26y6kvfmYe5DI+phJ9ckDI9VtOtwrnuHz
	 Z0TB91WgmYani7MrOWB2gJsq1M5DMtk6qas4wd9eEzYaIGW9PEphSmqq6l9SY6wY5b6ZC
	 RIiQRTzhqgr37tqIpntTrPeQb7eXycWw9qyMg3ENtdUH52xBeilHX5m99GmLVC7qhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rF5L/pga";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613C606A68A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6613C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF5L/pga
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce41378f809so5995369a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693423; x=1799298223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=;
        b=rF5L/pgajrKTxJnR9/gdG19uDjOHUM/kAiFBCjIXavr5fmvL4ZZ1Xlxsi9cuk/xpJG
         4CMiYw9peJPueIr9n/HREXe3HSPoUbc7Rgd73rmjaOSe408TFKecWOvgofu5aZgQW2RJ
         0+vLtNLFldGwTrt75ySKDXRjQuVw7f84pixAdFIrjkzXxJwYauD5VBJIp7leGSX0XY+w
         VlpgEahBTI8JYwIcABeBkB8bZSmTPaaJ6lHMH/XPZU6EBbOvKhGRxapJZXn7ANe2KKea
         pWT8dUmx1yjuZvHrPP6jQiGvOJhPk15CjQKTZ3UL9fM/1UsnHuHtc1pwLMRYuRS5r4VI
         cEdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693423; x=1799298223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=;
        b=fLYdMoHJMMa1+eqgEbIbUQcDAKmyDTihYqX/dmwDbgyKzZjn8yVKdH84vHLmuhsTK1
         phfWqstdpPA7cUeS5HKLiS18ePpUAH9SV4QFomJ6fnv0v04tPKiffrXYF2G6eHQENQA7
         k+xJ261W5jA0OlsTIumzzwo8HL0cxPUNDqNMWgdD90rVCN8vdA/H+BnBouPKQTkuHDFx
         r6TNz2aY/8j6wrQdAmJg+lW5dOkTKJjwMDNKzhMWcUu1Abd++2ktZPNNYIz8rRzvmwuw
         1+FnAmbPYPFpMHhAdXQ+xliB7FrH4NT1w2/2Tw58WdkpUn8gyuu++TG84pbBKtyZb8Zq
         +vww==
X-Forwarded-Encrypted: i=1; AL+hErEyHqmcLVblxUeaJOFUXKGucbWkgeB6LJGZlhJpxETD8Amwz1zQCeiv61jhLAaLVZK09ouwSujBdzYZ9Go=@vger.kernel.org
X-Gm-Message-State: AB4q+uErriZVXVwyOYVeiMs5PJ3ipRZADy9l+v2LgCmr1fiD6ur54zIQ
	jTySKASl9SkA6FnLSCckwfDh6QSCpshzV3nihXMqiYjm4z/tnDRR7RXt
X-Gm-Gg: AZFdTZdm7nWg0aWisoU8zkSPRVLxhVruzEkjpOdZj7Ib1OXGwRMgHFWfoNsKQGHSiVt
	phtBzFGBthVfAGPWIg2UeVUUQo3IOCBDCmbRTLF1tZP2vEFbSNKNRSoWZxJwG2/FamdFP0bDkP5
	stmMjKZc0tDXMoVT+FwH38RafuTcNkykE2+ppmuIPMRM6C1mzg00rv3p3ZrYexwALj5fsMG2akh
	ur8i+oSDU7Oh44cnsRrSeUb1BmK1sZ0ydQXnUc8jZ/NYdbxa1UYst9M7Bq4U0rPYZa0pP5Hz7ES
	JI6ODdhQ8Ir8QAww49/ZqnGKsP4izBFNTwngD8cprYaaccO9gqP6Ilgayhc/oGL3BV6gyMSFGLj
	+PTpXMi5N/1IiwdDbRQPVEUw+BfKbQ9Z4YxoNFMQBL06JIW86vKNjb8NOGpX2vQdGU1FobUXgkl
	ENf9Z8ozrCu7154KYkZM6O4Pehn3RbiN67Z86kym4l2xmjVeDLabDJjcWr4FnBu/h+9MgvT+83F
	dzPxVA0Fg7Lw20ZBz4CKMGJCM41NRUMbpvMYTnfHvXoV7WVMoI6L8TN3X425l6x3nvLU2ysc9IP
	FVwzbNs4stPT/PuRZFzenVuh0mj9P1Z0n8vyL5JOFQOC8oQYke3X5UGgBETrMtVlaCL35G9aG77
	Fve/12EVQLbsBXtNrpEjUlK1hObj5li+ipshfNY73b3L9GGXc/X8oj0twc5RuiNH5QUNXPRDzQW
	pcyrU6fcRHwUNIZDmTz2PMzTkGTTaktGzkeWEeQFRxeriEUWg9E6Fc7JZ8ti+HatR/bnB4LYsXq
	1hHlCXrlFZOJ5fLwzlw5aFH+m5jvoFv9Q==
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr24489597a91.45.1798693422556;
        Wed, 30 Dec 2026 21:03:42 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:42 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-tcp: cancel pending TLS handshakes on teardown
Date: Thu, 31 Dec 2026 13:03:17 +0800
Message-ID: <20261231050317.452-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231050317.452-1-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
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

Queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE do not have
nvmet_tcp_state_change() installed and hold an extra handshake kref
along with a delayed timeout work (tls_handshake_tmo_work) queued on
nvmet_wq.

nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit() only call
kernel_sock_shutdown(), which neither cancels pending TLS handshakes
nor disarms tls_handshake_tmo_work, allowing nvmet_tcp to unload while
the delayed work still points into unloaded module memory.  Also,
nvmet_tcp_tls_handshake() queues tls_handshake_tmo_work after
tls_server_hello_psk() publishes the request without holding a local
queue reference or rechecking queue->state, so an immediate handshake
failure can release and free the queue before queue_delayed_work() runs.

Fix this by:
- Calling nvmet_tcp_schedule_release_queue() after
  kernel_sock_shutdown() in a unified nvmet_tcp_shutdown_queue() helper
  used by both nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit(),
  and guarding nvmet_tcp_tls_key_lookup() against overwriting
  NVMET_TCP_Q_DISCONNECTING.
- Checking the return value of tls_handshake_cancel() in
  nvmet_tcp_schedule_release_queue() (now reachable via
  nvmet_tcp_shutdown_queue()) and dropping the extra handshake reference
  only when cancellation succeeds.
- Holding a local queue reference across tls_server_hello_psk() and
  arming tls_handshake_tmo_work under queue->state_lock only while the
  queue is still in NVMET_TCP_Q_TLS_HANDSHAKE, and propagating the
  handshake submission error in nvmet_tcp_alloc_queue().
- Holding lock_sock() around the sk_state check and callback setup in
  nvmet_tcp_set_queue_sock() so inet_shutdown() cannot race past
  callback installation.
- Waiting for nvmet_tcp_queue_list to drain in nvmet_tcp_exit() via
  wait_event() with lockless list_empty_careful() before flushing
  nvmet_wq.

Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/nvme/target/tcp.c | 63 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index d8c59ca..9047d37 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -246,6 +246,7 @@ struct nvmet_tcp_port {
 static DEFINE_IDA(nvmet_tcp_queue_ida);
 static LIST_HEAD(nvmet_tcp_queue_list);
 static DEFINE_MUTEX(nvmet_tcp_queue_mutex);
+static DECLARE_WAIT_QUEUE_HEAD(nvmet_tcp_queue_wq);
 
 static struct workqueue_struct *nvmet_tcp_wq;
 static const struct nvmet_fabrics_ops nvmet_tcp_ops;
@@ -1484,16 +1485,33 @@ static void nvmet_tcp_release_queue(struct kref *kref)
 
 static void nvmet_tcp_schedule_release_queue(struct nvmet_tcp_queue *queue)
 {
+	bool canceled = false;
+
 	spin_lock_bh(&queue->state_lock);
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		/* Socket closed during handshake */
-		tls_handshake_cancel(queue->sock->sk);
+		/*
+		 * If tls_handshake_cancel() fails, either no request is
+		 * pending or we lost the race with
+		 * nvmet_tcp_tls_handshake_done() or
+		 * nvmet_tcp_tls_handshake_timeout().  Callers reaching here
+		 * in NVMET_TCP_Q_TLS_HANDSHAKE have already shut down
+		 * queue->sock, so a winning completion will fail in
+		 * nvmet_tcp_set_queue_sock() and release the queue.
+		 */
+		if (!tls_handshake_cancel(queue->sock->sk)) {
+			spin_unlock_bh(&queue->state_lock);
+			return;
+		}
+		canceled = true;
 	}
 	if (queue->state != NVMET_TCP_Q_DISCONNECTING) {
 		queue->state = NVMET_TCP_Q_DISCONNECTING;
 		kref_put(&queue->kref, nvmet_tcp_release_queue);
 	}
 	spin_unlock_bh(&queue->state_lock);
+
+	if (canceled)
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 }
 
 static inline void nvmet_tcp_arm_queue_deadline(struct nvmet_tcp_queue *queue)
@@ -1692,6 +1710,8 @@ static void nvmet_tcp_release_queue_work(struct work_struct *w)
 
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 
 	nvmet_tcp_restore_socket_callbacks(queue);
@@ -1813,6 +1833,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		ip_sock_set_tos(sock->sk, inet->rcv_tos);
 
 	ret = 0;
+	lock_sock(sock->sk);
 	write_lock_bh(&sock->sk->sk_callback_lock);
 	if (sock->sk->sk_state != TCP_ESTABLISHED) {
 		/*
@@ -1833,6 +1854,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		queue_work_on(queue_cpu(queue), nvmet_tcp_wq, &queue->io_work);
 	}
 	write_unlock_bh(&sock->sk->sk_callback_lock);
+	release_sock(sock->sk);
 
 	return ret;
 }
@@ -1896,7 +1918,8 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 		pr_warn("%s: queue %d failed to lookup key %x\n",
 			__func__, queue->idx, peerid);
 		spin_lock_bh(&queue->state_lock);
-		queue->state = NVMET_TCP_Q_FAILED;
+		if (queue->state != NVMET_TCP_Q_DISCONNECTING)
+			queue->state = NVMET_TCP_Q_FAILED;
 		spin_unlock_bh(&queue->state_lock);
 		status = PTR_ERR(tls_key);
 	} else {
@@ -1972,6 +1995,13 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
 		return -EINVAL;
 	}
 
+	/*
+	 * Take one reference for the handshake callback and one local
+	 * reference to keep @queue alive across tls_server_hello_psk() and
+	 * timeout arming in case completion and release finish before
+	 * submission returns.
+	 */
+	kref_get(&queue->kref);
 	kref_get(&queue->kref);
 	pr_debug("queue %d: TLS ServerHello\n", queue->idx);
 	memset(&args, 0, sizeof(args));
@@ -1983,11 +2013,17 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
 
 	ret = tls_server_hello_psk(&args, GFP_KERNEL);
 	if (ret) {
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 		kref_put(&queue->kref, nvmet_tcp_release_queue);
 		pr_err("failed to start TLS, err=%d\n", ret);
 	} else {
-		queue_delayed_work(nvmet_wq, &queue->tls_handshake_tmo_work,
-				   (unsigned long)timeout * HZ);
+		spin_lock_bh(&queue->state_lock);
+		if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE)
+			queue_delayed_work(nvmet_wq,
+					   &queue->tls_handshake_tmo_work,
+					   (unsigned long)timeout * HZ);
+		spin_unlock_bh(&queue->state_lock);
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 	}
 	return ret;
 }
@@ -2065,7 +2101,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
 		sk->sk_data_ready = port->data_ready;
 		write_unlock_bh(&sk->sk_callback_lock);
 		if (!nvmet_tcp_try_peek_pdu(queue)) {
-			if (!nvmet_tcp_tls_handshake(queue))
+			ret = nvmet_tcp_tls_handshake(queue);
+			if (!ret)
 				return;
 			/* TLS handshake failed, terminate the connection */
 			goto out_destroy_sq;
@@ -2083,6 +2120,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
 out_destroy_sq:
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 	nvmet_sq_destroy(&queue->nvme_sq);
 out_free_connect:
@@ -2221,6 +2260,12 @@ err_port:
 	return ret;
 }
 
+static void nvmet_tcp_shutdown_queue(struct nvmet_tcp_queue *queue)
+{
+	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+	nvmet_tcp_schedule_release_queue(queue);
+}
+
 static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 {
 	struct nvmet_tcp_queue *queue;
@@ -2228,7 +2273,7 @@ static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
 		if (queue->port == port)
-			kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+			nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 }
 
@@ -2369,8 +2414,10 @@ static void __exit nvmet_tcp_exit(void)
 	flush_workqueue(nvmet_wq);
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
-		kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+		nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
+	wait_event(nvmet_tcp_queue_wq,
+		   list_empty_careful(&nvmet_tcp_queue_list));
 	flush_workqueue(nvmet_wq);
 
 	destroy_workqueue(nvmet_tcp_wq);
-- 
2.43.0

