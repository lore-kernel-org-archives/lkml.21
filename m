Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550869;
	b=x0HmU/SIn65rK6AT6EZNIQKlV1O6VMNgRiSgxVUYFAH24zRhw606ZEJdeo/NFXcUD4SC
	 iQKP2yijDYowrvyhaxmYmSN6B2N5QEiOllaFSVAwlo5VsZxM3BDv8wErSaoD1R7QV3q4K
	 GUuBl4QakNriLNQCwffSrQG0QThZr1fyQ4L/YC6yMoYoBIVHyJg2poiLaXCMkDcqBHM8R
	 1h20Ia3WUCs5p5UNeGnfG/iPxFelLZ1opvR8u7yVdVFYycLYx9bsQG+uzJo8IedSehvdU
	 Yv8CQlkCtkSMUEOIJHMwWJdQifTVvsq2GvNrzPmKWMJcyg7eoeZL83F8AVjL+YTx1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
	b=2grYvQ1gi72Rdd/xJia7toRQKu6/NxgUc6JpmFY/RbF46jXcaniapMZ+vGGRq5UKOkgo
	 +UycUo0C+XdtVbHwZT/BPF87RcUMrb5jyssFUxqCKRYBl7VHfFvtsaJb6LOfXgt2BBIQb
	 cgBv43WzJsg4WRYPV+pYjjq8wp0KMeMsc4zsmiBqP09pyQoNXdZMWe7PWT31n2P+g0Xk9
	 MmHx4h0honbzzZQ6u6xRPnwUvdTdx+XwDvDDCkqauC/32wWtPgC3T0+jrYVRbbAbSPWKu
	 FfaIIY4Ca/OKwKVZ3WQ/i+aikTqn5oaGqRlO/3RQnYINdYhI8W8adodi9/s2dQOmMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipOSyt6K;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48926606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48926606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipOSyt6K
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so1725150eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550867; x=1798155667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=ipOSyt6KLYxF6cTd9xcv+SSwKol6Mtrnz36m7OJKbrTJEbAI+Kn/NFzv1suLjoFJ1P
         HT10oZ+54GRFx1JDwyk0Yy0KI4J0dcKPjOThbP7KGpuRouN5WVAXlRFiz5RXGupf5SIl
         Yg7DHMqKoJzev4e7r1knf4p8FVkX9DeyjUnMw5OJlWrHlsYgWz3egUdHhu5a3eq2WS/m
         ELna1bBAkdeHOVu8AF2v7jxGurEjCYyQl8UZ2M9blbVXNUb5+asVjOhMEtmXkz8yqeq5
         FwLS9HvkKN2vgTFzF5Os8d0TaAouCKvgbixc61IlChg+jeYO8qmsW7hSxZnL8XfaToeT
         dCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550867; x=1798155667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=OSkyp7LIsP4tX/piD3NC/w31jqW10ET8soHtm5WSwHS3R7QVBOvKpnkyv3rl55MInZ
         CotPdkcd5fz49PT+05GXeE5xzxgjGtKBmZnwSIw4zuyMmwo6/TlB7GyZuP64wyhgTErP
         ER3nXpNrd39bZmDusg/fu72dA6jlu5Qd3pEIsXoyQpcNkiWLOFHB4oWrC8cauB98utJq
         Urgl3MA8m0i+fjGBFPdKcboEYsjE44/xjqFaT25GHxnkQZCDkXJvDaYa87a13O/edjSJ
         zlnBQSVuEqwbujTHK9PhUxQqwk8iB64UpXwtQv5TuqRdqvIQp9s+9Eq29rtV+EAtVjLa
         J7tQ==
X-Forwarded-Encrypted: i=1; AL+hErEQN59vJ/I9jgaG6dYsHKesb9C6Vd/827yNgpeDF1MVn8AzWUvpzXp0o7cKTbaCrMvnyRDF0rD3cHxwJzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9KkKN9FydvY/pTyC5gdoy9/28VKVZzIiM06C5/G1b5errzF0X
	WlDdsA1tFppKlKvDyCkXYhtSEDwn5b78GgGVWf0XQpGgnjKtAK0hfy+Y
X-Gm-Gg: AZFdTZdNV60Xwxpj6oBCmZUVtIOOHeMP6Etc9bl4CwcFLuWRbw6om1hKgLTE752Y5Xn
	OI/vUfvTcdIEh4kFXkEzOscFdlacCxqwAYAUiyJHUyBwY4r+N7QT0BvMnkV400aiKcTkIZjKJeQ
	IZCd/AtRgRmNFkoRLM3c1MnuqCHkEw6wpZsOaMLbZ9kpEEp9P17XJo+vBGDF7/8prQ+qhOm7QHT
	IKnXbdYvFx0UdMQ5+FgFBl6OFyFxHad6Grx6VjCmjZIf32QDrCj+01Ki8qKd9vap3OTz0DbjGpx
	0bn0M7R/K8sLcfmaXFoiZLetm0iPPeqFwAdKNlPc3u3bIxqQdPSm1ZDYmzS04Nyg4oiKp7U7sY6
	A0h47L3ZNiSS/4L/iPvDD+al/i6cJ4d2PNwxJpT+o/ShtmyNjzVd/qCdmy9yGvmRnH1Mbhc/WZv
	OWEJkAYttFF8jIF+fmje5fUXxO9VUKbXf3ez2cUiMBo+9a/OjSnpXhqU9syTWMN1DEVi+yqZgVQ
	AdA4xreZCC+6/dHIqMvXEEybqYKSIfiQnbj3MExVS50yES3943hkuBgrcKsPCCG5aqZ4FyyMf2h
	kRfQXdQRMgFaF631HxGG0UV8yzkEMEbOowETTuX4+Hd5lPD6NKXjUDHgUBA+OnxIhVGQCgnw3sj
	3wQPcxImQOXxRVrlAO2sTTHnrTIvN
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr3837069eec.12.1797550867222;
        Thu, 17 Dec 2026 15:41:07 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:06 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 2/2] fuse-uring: keep active rings enabled after REGISTER errors
Date: Fri, 18 Dec 2026 07:40:49 +0800
Message-Id: <20261217234049.29580-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

When fuse_uring_register() returns an error (such as -EINVAL, -EFAULT,
or -ENOMEM), fuse_uring_cmd() unconditionally clears fch->io_uring and
wakes fch->blocked_waitq without locking or checking ring->ready.

Clearing fch->io_uring on a fuse_uring_register() failure is only valid
during initial setup before ring->ready becomes true, so blocked
ordinary request allocations can fall back to /dev/fuse. Once
ring->ready is true, fiq->ops has already been switched to
&fuse_io_uring_ops and requests continue to be queued to the ring.
Since commit 1f59015e9581 ("fuse: Fix the condition to enable
over-io-uring"), which shipped in v7.3, a cleared fch->io_uring causes
all subsequent FUSE_IO_URING_CMD_COMMIT_AND_FETCH commands to fail with
-EOPNOTSUPP even when enable_uring remains enabled, leaving requests
stalled until the connection is aborted.

Checking ring->ready without synchronization also races with a
concurrent fuse_uring_do_register() finishing the final queue: fallback
can clear fch->io_uring and unblock classic /dev/fuse allocation while
the concurrent registration still switches fiq->ops and publishes
ring->ready = true, or vice versa.

Serialize startup fallback and ring activation under fch->lock so
whichever transition acquires the lock first prevents the other:
- In fuse_uring_cmd(), clear fch->io_uring with WRITE_ONCE() and wake
  fch->blocked_waitq only when fch->io_uring && !fuse_uring_ready(fch)
  under fch->lock.
- In fuse_uring_do_register(), reject registration with -EOPNOTSUPP if
  !fch->io_uring under fch->lock, and guard switching fiq->ops and
  publishing ring->ready with fch->connected && fch->io_uring &&
  !ring->ready under fch->lock.
- Pair WRITE_ONCE(fch->io_uring, 0) with READ_ONCE(fch->io_uring) in
  fuse_uring_cmd() and fuse_block_alloc().

A REGISTER that passed the admission check may still queue its entry
after fallback. Accepted registrations remain pending and cancelable
until IO_URING_F_CANCEL or channel abort (fuse_uring_abort()) drains
them.

Fixes: 3393ff964e0f ("fuse: block request allocation until io-uring init is complete")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev.c        |  3 ++-
 fs/fuse/dev_uring.c  | 50 +++++++++++++++++++++++++++++---------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729..c8067c299 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -96,7 +96,8 @@ static bool fuse_block_alloc(struct fuse_chan *fch, bool for_background)
 		return true;
 
 	return (for_background && fch->blocked) ||
-	       (fch->io_uring && fch->connected && !fuse_uring_ready(fch));
+	       (READ_ONCE(fch->io_uring) && fch->connected &&
+		!fuse_uring_ready(fch));
 }
 
 static void fuse_drop_waiting(struct fuse_chan *fch)
diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index c3a0e9dc2..08f929048 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -1365,13 +1365,15 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 	struct fuse_iqueue *fiq = &fch->iq;
 
 	spin_lock(&fch->lock);
-	/* abort teardown path is running or has run */
-	if (!fch->connected) {
+	/* abort teardown path is running or has run, or io-uring was disabled */
+	if (!fch->connected || !fch->io_uring) {
+		int err = !fch->connected ? -ECONNABORTED : -EOPNOTSUPP;
+
 		spin_unlock(&fch->lock);
 		if (atomic_dec_and_test(&ring->queue_refs))
 			wake_up_all(&ring->stop_waitq);
 		kfree(ent);
-		return -ECONNABORTED;
+		return err;
 	}
 	spin_unlock(&fch->lock);
 
@@ -1386,9 +1388,18 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 		bool ready = is_ring_ready(ring, queue->qid);
 
 		if (ready) {
-			WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
-			smp_store_release(&ring->ready, true);
-			wake_up_all(&fch->blocked_waitq);
+			bool wake = false;
+
+			spin_lock(&fch->lock);
+			if (fch->connected && fch->io_uring && !ring->ready) {
+				WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
+				/* Pairs with smp_load_acquire() in fuse_uring_ready() */
+				smp_store_release(&ring->ready, true);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 		}
 	}
 	return 0;
@@ -1679,15 +1690,12 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	if (!fch->connected)
 		return -ENOTCONN;
 
-	/* Once a connection has io-uring enabled on it, it can't be disabled */
-	if (!enable_uring && !fch->io_uring) {
-		pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
-		return -EOPNOTSUPP;
-	}
-
-	if (!fch->io_uring) {
-		pr_info_ratelimited(
-			"fuse-io-uring not enabled on this connection\n");
+	/* Disabling enable_uring at runtime does not disable an enabled channel */
+	if (!READ_ONCE(fch->io_uring)) {
+		if (!enable_uring)
+			pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
+		else
+			pr_info_ratelimited("fuse-io-uring not enabled on this connection\n");
 		return -EOPNOTSUPP;
 	}
 
@@ -1695,10 +1703,18 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	case FUSE_IO_URING_CMD_REGISTER:
 		err = fuse_uring_register(cmd, issue_flags, fch);
 		if (err) {
+			bool wake = false;
+
 			pr_info_once("FUSE_IO_URING_CMD_REGISTER failed err=%d\n",
 				     err);
-			fch->io_uring = 0;
-			wake_up_all(&fch->blocked_waitq);
+			spin_lock(&fch->lock);
+			if (fch->io_uring && !fuse_uring_ready(fch)) {
+				WRITE_ONCE(fch->io_uring, 0);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 			return err;
 		}
 		break;
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3..8eaf48f5c 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -194,8 +194,10 @@ struct fuse_chan {
 	/** Lock protecting:
 	    - devices
 	    - connected
+	    - io_uring (post-INIT fallback/activation)
 	    - ring
 	    - ring->queues[qid]
+	    - ring->ready
 	 */
 	spinlock_t lock;
 
-- 
2.53.0

