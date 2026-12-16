Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426916;
	b=pGr43onocgI8zobNH4k3hGZzyxT0zy4S4h2JaMjFp+bufJHQUqzm3Fg+k8YttST9MbQE
	 HA06b40D1pGTe45o6p9yBAenRUVjZt/UEIkMJLs6U8KFMJJkT6rHRHmpozTk68t653yun
	 V8VhTa/Yo0+RrOvdLy9AnzGV73ZhhPekgCKER5LKGdFfbuo/Jj2kFL2xo4kYwfob/rgmy
	 PpjqpTtYbfMbxt9oBZSdGU/J0lE9qqyh+cA6x3/f6Bqnye88LzB5XDqMkLAUoqOsPruQT
	 xZGU2FjLqURcUqPEGYXryR+Z99dRZzjPBw9nwA+qFzE0DpS1DrxQxnmnyxQSno7CxzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jB2TmYftgq6C3QXv06gNF2GEfhi524/7v8NlRCbaRD4=;
	b=zhMtnFpchtPw3avz5mrPkDdghSUOzhwU8dA54XG/XcL8cnM3Cg3GRHF36yO1xzArSPaD
	 LGKwlbo1uq2epxSyF4kzs1xikvcyNq8CW7Noz+dTfW/BimYpyXY2LKemtKC5AxoO3Al0V
	 kHZa82Vxc+x/2xkFtje28SMwQ8FepchBl50Y92ejUsPXWkXOFyTVFc8l/Two+BCK2h0id
	 WrB6qfvpvQ9gJsMqlLrJAQ9P7Us4Uv3wdvWQkw9J8KUlCaGelrWzcRMlo6g5e+8XvdUw3
	 jQewKZxMstDfWQaZDXIU/IBBQqlOgxny1PjL5JZmTDwJK0O6HFQUXVEXPi0WTkkNShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mY3f+06X;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DAF606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DAF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mY3f+06X
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-864d8135184so1101335a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426915; x=1798031715; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jB2TmYftgq6C3QXv06gNF2GEfhi524/7v8NlRCbaRD4=;
        b=mY3f+06XbgxQbqYGb5iHZVy6vpSBkTpZqq1FMrParTIavGFzy+nXBQUBviKWLDa7ud
         aEI/VKpy3t3kVLRAa1kWQIBcz5PFd2WwmpcC6Y5lepIoboVQTndcwv+1lUjBICHj8A9w
         8m9CQKrd+dXZjkO1mpSI0ZqoWVXRUN3BBWLIueEjxQFUpECuTkTF+OPXhe+TOvsc6CAC
         NAOC/F01L34v1C6l4aAGzD/vAW4SvtnXPqh/tMQ4fG7abc7jXL/cxhKK8WxcJU0RUf0r
         Bd0oO91WdMvYZc7shG9EUaDUfDBXobJOqi0GgQF50bkMCMCzla5vv98VzesXTM84Fzp6
         BZcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426915; x=1798031715;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jB2TmYftgq6C3QXv06gNF2GEfhi524/7v8NlRCbaRD4=;
        b=zqGSXCU7ZxHZMACLSzhGzMCtYdWiU3Tln93kXUhLLdNKpofzCowvyqn/DIgzsShEQz
         eDAVHVTZPJbrdbru1OoYwe9wj+ADhIz3SoTRuosJMlbHzsoxZHdpFvN2xKR7n88gbl4J
         OFmuQtaohKaD8H9PtI3vvzhUctdQeO7gfWJ+BpaZrbLC4muGtTvJaCzvvlMsOeK0p3gj
         uyGm5O/JfUuCrvV9oOjCvzWdy84VPBXyfwxb17qFT1DfgCT4NcGjoMRGGwpQzQq+9Oiw
         G/JklW+/qruRPJpk3zPIj1aqWBW6ML4xtH1uLLVwr3YfG4+eqUwE7R2YW0aCitDOZmc+
         mBRA==
X-Forwarded-Encrypted: i=1; AL+hErEifiUOB+iSjcqnK/Nf9hwODDXElm0sSt3J/Kj4DBEov7jn7a61ntABnrUuDcI2nB/JsRWyZwrsgQR4CGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsYnH6n5u8bCVHXgO4ephNOrP7uACIzIzk7UTKt18eYwKB/V0+
	P6l4PfJT5tpAP1igMMdMNtRRh164wAoKMfK5d4CPLY+MkatDUiJg3/gJ
X-Gm-Gg: AZFdTZcujhS7nJ7Bkk9FWMdFPaUiLzuqe/D6QxmPFOc0oCTCV7wuj1N+f07c9X3ju7p
	2UNU2rI9wmDs1vGfuiXuemTaOaXIOSTARYgUMqHhPB91bDfQo5JdnAL0Bkv4/LocXGkLCpNqLv1
	2ODNbUG+TAqPCZAzPFWvzK0T/BF8qGQHeB7ya/EA78hgXeZ1CFZyzBYeT8Q/VNB43rwdyf5EAUe
	G3NLyXXOmiKpuLcQ9u8HWfKOC1x1fuSCoxBLCK5gHIL+N+XnAjx5GLgT83bM+h7whYzPN/fwPjl
	rCh5uxINxRVh57CLBkPuHJdAaar1IsvcHewftcQbK3z3y+QjHJI7cEvTnPAT3dZ3aAGJdM8xY4P
	d8tXB02KIU5wm1YVBdy4pTa/Uwo3Hso/RRaPGEW+DIUwPUNrT7Sy9D5VEyfLerD1RSMIZIml8/i
	fJ3xOPzd91KZmrPHXU1YxXZJEUq/ICtKUABJrqTrs9kFKhmwCx74pBJkvkIBAFkfqH9iRwFiwvn
	KXc+mFC9F62L8dnO92rAekBfWv1IW7HQCR4Qmg4W155T5E11jGwCAM4onz6nPYxXiky5/kXZztD
	U5yP/YacI7LW+zIysrzszmQkoHRl4G8h4apaEVB3u1kHdl3s9dPZNmXrVjorIwxOXs0+JafMmm+
	I8rA1Q9KnP7jnjySzFWSWMiyhHeNyoubna4eOnis19q5OGYCDNdx9SX3+NhnlRoXrz1jGmZrRqT
	qsJAhfnBI5nCEdNTs=
X-Received: by 2002:a05:6830:314d:b0:864:4a4f:700 with SMTP id 46e09a7af769-8661976cc6bmr2607012a34.31.1797426914565;
        Wed, 16 Dec 2026 05:15:14 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a2b50sm5639171a34.14.2026.12.16.05.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:15:14 -0800 (PST)
Date: Wed, 16 Dec 2026 14:36:12 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: shao.mingyin@zte.com.cn
Cc: axboe@kernel.dk, linux-block@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ublk: cancel commands left pending during recovery
Message-ID: <ayKTzIMKpln-n-dD@fedora-laptop>
References: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
 <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn>

Hi Shao,

Thanks for the report and fix!

On Tue, Dec 15, 2026 at 03:06:38PM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
> 
> Commit b79225a8965f ("ublk: cancel commits arriving after the quiesce
> scan") handles a COMMIT_AND_FETCH_REQ that arrives after cancellation
> scans its tag. Two paths can still leave the server waiting for a
> completion and keep the device from reaching QUIESCED.
 
Both are real, I can reproduce them with the test in patch 2.

But they have one cause, the same as the late COMMIT fixed by
b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
ublk_wait_for_idle_io() should prevent that, and it never waits:
blk_mq_tagset_busy_iter() only walks started requests, and
ublk_count_busy_req() only counts the ones which are not started.

So I'd rather fix the wait, instead of manipulating io->flags in
->queue_rq() code path, which is too fragile to go.

Can you take a look at the following fix? Follows the core ideas:

    - quiesce the queue and wait until no request is started, then set
      ->canceling before unquiescing. A request is started as long as ublk
      server owns it or task work is queued for it, so every fetched
      command is held by the driver now. If the wait fails, nothing has
      been changed.

    - cancel with 'drained' set: after the drain a started request is only
      on its way from ublk_prep_req() to __ublk_abort_rq(), and skipping
      its command would leave it pending for ever.

    - pin ublk char device over the cancel, as ublk_stop_dev() does, so it
      can't meet the commands of a new ublk server.

    - synchronize_rcu() before the cancel, so that a command stored just
      before its request went idle is visible to the scan.


diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..cda6f5f89046 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2805,7 +2805,7 @@ static void ublk_start_cancel(struct ublk_device *ub)
 }
 
 static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
-		unsigned int issue_flags)
+		unsigned int issue_flags, bool drained)
 {
 	struct ublk_io *io = &ubq->ios[tag];
 	struct ublk_device *ub = ubq->dev;
@@ -2825,9 +2825,13 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	 * then this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * @drained: no request was started when ->canceling got set, so no
+	 * such task work exists, and a request seen started here is only
+	 * heading to __ublk_abort_rq(). Don't skip its command.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
 		return;
 
 	spin_lock(&ubq->cancel_lock);
@@ -2944,7 +2948,7 @@ static void ublk_uring_cmd_cancel_fn(struct io_uring_cmd *cmd,
 	/* NULL if a cancel from the control path took it meanwhile */
 	cur = READ_ONCE(io->cmd);
 	WARN_ON_ONCE(cur && cur != cmd);
-	ublk_cancel_cmd(ubq, pdu->tag, issue_flags);
+	ublk_cancel_cmd(ubq, pdu->tag, issue_flags, false);
 }
 
 static inline bool ublk_queue_ready(const struct ublk_queue *ubq)
@@ -2957,7 +2961,7 @@ static inline bool ublk_dev_ready(const struct ublk_device *ub)
 	return ub->nr_queue_ready == ub->dev_info.nr_hw_queues;
 }
 
-static void ublk_cancel_queue(struct ublk_queue *ubq)
+static void ublk_cancel_queue(struct ublk_queue *ubq, bool drained)
 {
 	u16 i;
 
@@ -2967,16 +2971,16 @@ static void ublk_cancel_queue(struct ublk_queue *ubq)
 	}
 
 	for (i = 0; i < ubq->q_depth; i++)
-		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED);
+		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED, drained);
 }
 
 /* Cancel all pending commands, must be called after del_gendisk() returns */
-static void ublk_cancel_dev(struct ublk_device *ub)
+static void ublk_cancel_dev(struct ublk_device *ub, bool drained)
 {
 	u16 i;
 
 	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
-		ublk_cancel_queue(ublk_get_queue(ub, i));
+		ublk_cancel_queue(ublk_get_queue(ub, i), drained);
 }
 
 static bool ublk_check_inflight_rq(struct request *rq, void *data)
@@ -3100,7 +3104,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 
 	/* wake a START_DEV waiting for the device to get ready */
 	wake_up_var(&ub->nr_queue_ready);
-	ublk_cancel_dev(ub);
+	ublk_cancel_dev(ub, false);
 	__fput_sync(file);
 }
 
@@ -5372,37 +5376,30 @@ static int ublk_ctrl_set_size(struct ublk_device *ub, const struct ublksrv_ctrl_
 	return ret;
 }
 
-struct count_busy {
-	const struct ublk_queue *ubq;
-	u16 nr_busy;
-};
-
-static bool ublk_count_busy_req(struct request *rq, void *data)
+static bool ublk_req_started(struct request *rq, void *data)
 {
-	struct count_busy *idle = data;
-
-	if (!blk_mq_request_started(rq) && rq->mq_hctx->driver_data == idle->ubq)
-		idle->nr_busy += 1;
-	return true;
+	*(bool *)data = true;
+	return false;
 }
 
-/* uring_cmd is guaranteed to be active if the associated request is idle */
-static bool ubq_has_idle_io(const struct ublk_queue *ubq)
+/* blk_mq_tagset_busy_iter() only walks started requests */
+static bool ublk_has_started_req(struct ublk_device *ub)
 {
-	struct count_busy data = {
-		.ubq = ubq,
-	};
+	bool started = false;
 
-	blk_mq_tagset_busy_iter(&ubq->dev->tag_set, ublk_count_busy_req, &data);
-	return data.nr_busy < ubq->q_depth;
+	blk_mq_tagset_busy_iter(&ub->tag_set, ublk_req_started, &started);
+	return started;
 }
 
-/* Wait until each hw queue has at least one idle IO */
+/*
+ * Wait until no request is started; the caller keeps the queue quiesced.
+ * A request stays started while ublk server owns it or task work is queued
+ * for it, so afterwards every fetched command is held by the driver.
+ */
 static int ublk_wait_for_idle_io(struct ublk_device *ub,
 				 unsigned int timeout_ms)
 {
 	unsigned int elapsed = 0;
-	int ret;
 
 	/*
 	 * For UBLK_F_BATCH_IO ublk server can get notified with existing
@@ -5411,34 +5408,15 @@ static int ublk_wait_for_idle_io(struct ublk_device *ub,
 	if (ublk_dev_support_batch_io(ub))
 		return 0;
 
-	while (elapsed < timeout_ms && !signal_pending(current)) {
-		u16 i, queues_cancelable = 0;
-
-		for (i = 0; i < ub->dev_info.nr_hw_queues; i++) {
-			struct ublk_queue *ubq = ublk_get_queue(ub, i);
-
-			queues_cancelable += !!ubq_has_idle_io(ubq);
-		}
-
-		/*
-		 * Each queue needs at least one active command for
-		 * notifying ublk server
-		 */
-		if (queues_cancelable == ub->dev_info.nr_hw_queues)
-			break;
-
+	while (ublk_has_started_req(ub)) {
+		if (signal_pending(current))
+			return -EINTR;
+		if (elapsed >= timeout_ms)
+			return -EBUSY;
 		msleep(UBLK_REQUEUE_DELAY_MS);
 		elapsed += UBLK_REQUEUE_DELAY_MS;
 	}
-
-	if (signal_pending(current))
-		ret = -EINTR;
-	else if (elapsed >= timeout_ms)
-		ret = -EBUSY;
-	else
-		ret = 0;
-
-	return ret;
+	return 0;
 }
 
 static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
@@ -5446,6 +5424,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 {
 	/* zero means wait forever */
 	u64 timeout_ms = header->data[0];
+	struct file *file = NULL;
 	struct gendisk *disk;
 	int ret = -ENODEV;
 
@@ -5464,25 +5443,40 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (ub->dev_info.state != UBLK_S_DEV_LIVE)
 		goto put_disk;
 
-	/* Mark the device as canceling */
-	mutex_lock(&ub->cancel_mutex);
-	blk_mq_quiesce_queue(disk->queue);
-	ublk_set_canceling(ub, true);
-	blk_mq_unquiesce_queue(disk->queue);
-	mutex_unlock(&ub->cancel_mutex);
-
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
+
+	/*
+	 * Commands are canceled once, so drain the requests owned by ublk
+	 * server first: a command sent for one of them later would never
+	 * be canceled. Stay quiesced until ->canceling is set, so none is
+	 * handed out in between; a failed drain changes nothing.
+	 */
+	blk_mq_quiesce_queue(disk->queue);
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
+	if (!ret) {
+		mutex_lock(&ub->cancel_mutex);
+		ublk_set_canceling(ub, true);
+		mutex_unlock(&ub->cancel_mutex);
+		/* no release, so no new ublk server, until the cancel is done */
+		file = ublk_get_ch_file(ub);
+	}
+	blk_mq_unquiesce_queue(disk->queue);
 
 put_disk:
 	ublk_put_disk(disk);
 unlock:
 	mutex_unlock(&ub->mutex);
 
-	/* Cancel pending uring_cmd */
-	if (!ret)
-		ublk_cancel_dev(ub);
+	/* Cancel pending uring_cmd, without ub->mutex: see ublk_stop_dev() */
+	if (!ret) {
+		/* make a command stored before its request went idle visible */
+		if (file)
+			synchronize_rcu();
+		ublk_cancel_dev(ub, !!file);
+	}
+	if (file)
+		fput(file);
 	return ret;
 }
 


Thanks,
Ming
