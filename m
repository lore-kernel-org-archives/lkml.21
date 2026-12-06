Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549686;
	b=buQAG46owwVg0O2/T9hIyDRZHSQXtyJiUz/ozQAQIMmyfVxmVAh7bqCETjo3kewNiLme
	 raEtrNUPsnheTJPrfTkotHMUiWUJVLzsbpzaxcJ9e8bXW1gZt1yaLXTH3dEUaxqNeObCw
	 ajmLk3OnlpIPGjLnwZ2uzErkv1japWCopRWTjeoUBjCQZfeJGH/os7Q/NXULpj4SYRDn7
	 fqOpF+m/qKT2ngGtAOzC/CDVau0dzPD42ojITTvrqsc0jNgtSZP8nEMHBiMPE+qo5HbQS
	 nmXr0v8Qy0/smSV+6kzQtqMtD+4SSCUi9bNhsqoNZEIM2/9nJLJXd6bdaJCQWCW7kwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
	b=bRV7avPRH9Aw7JCJkpHzgXRDGmc+UYKDjy79z7LjhkRB0AN3BbIyNlYwC0cgLMIqbwTY
	 78vMcY+hw2KoyuWFY3i5b1o2/aybR7V0fYGiXo5E+GoCdn98eGCIRTuEWXP+Kdh40QTpA
	 FaFdv00yF1kTNNJA3VRKMZCvh9w6yy2SdlioEP62Q0J9JE/mJejzFEsSQutQKoeI5i7s2
	 JNdhXq/QOc2FJwXMgjA5v/BtCOB+ER7t8iFbDOss/UgJ3ii6AO6F2hathrzn72hGpHSXu
	 hcF0Wd6hDRm7xAvUODs+CTTwESpEUlcRbrLF/5nYJKqDmLhc3IBN+KV/z1Ybl1OElew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k95JoU0N;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B3A606A681
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B3A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k95JoU0N
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1299477c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549684; x=1797154484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
        b=k95JoU0Nw2n0gqoObkOo59LoEzp+pIQQpzEUuHcBLq72XAX6U1SyuW0OqUN1HlUf/T
         ADAGvOrfdh+rHRHi4mkpqb+FEOR8/Up8M5c7ec1qjF+red5mS1CSBHLMdvd8kmESNKNj
         tUEMUMCLWkhCn2cCOIFI5at/MrnHK7aqIn4Su5w4DJORkG+j09EUFus0zANmQdrBs6QA
         AcFmGObOP5WTEAGNo0DOuPI3tocGFt+5HHveXJuykQWPGqQHD+KU6nCx6eHqFX2fys5x
         EFipH8bh56PH2xJNthNjpKEcx0wcCLx+AcI4QXoMakhWIuWuUJJwpEJJ5nWiJWobkqPY
         5+OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549684; x=1797154484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DfRx+l6wLgjwktG4+cvWD6+Ccu7eM9Ij8RMeYdIr/0=;
        b=LtJmG9vUFrwBZItHZXdmR1OJWmE67G1xv2vnqM42b2uygeRNBEYesmh6W3XRNAF9Pw
         aD4rXXFml7Y8qb5B1Eucr1xYhKNAR4RcFccrAUYoN+KyzcsQtSatoltJ7r2ASYQDwKoj
         IMX1iNlnIlbj6nNW2XktHv086TNz1HcnQM6Mal/o0WXMbLh0ythCwpmrEq2z34N5ajNo
         nOali74pvnQkExc7H4q5xeZHKX7e3O3nrDm5Ik1nFGwou0HfA1nVgZH5WBkZW8R6pjMC
         jAQP4dAk/7dUdZ7A3CvzQyVfnAtgJcXHuOxC0JO9Nc1P9kKwWw/WUBOqijRxL4AU5wKs
         nJYg==
X-Forwarded-Encrypted: i=1; AL+hErEvgUQITwhdMBkZnlO1QvUqwrM2Go5B1ydPvSeVqwHXBJmKbdmzUqH1JP7a0FIbZEBZ34uoPy6zn1jLsXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeivm/yrCp2dPEOy7vVH17o38tZ4crT/9mwXEvuSj14OGZcCl0
	eS6kNiFKJG8s7ZNFiFd1Ey71StKHUBnNll/hzL0rcST3P7ZbfEuJ+2WQ
X-Gm-Gg: AZFdTZdSYTTS9h990n3ZdrkFLrHmYQYrtRKsXCWbgk6xQyav6LgR2sIk0+EYVfNxogI
	lP41uNPHAJDwLz08+Enrusku+YZlzy1WbrUfkm7Q74ZCJ9unHL99Q9Xm35VNidQLU58GJSHC/xU
	79Qbs03Rfu8zAJFtpmPj05LulHAJjrGTDK63FIoS3BN8LTn1iTjyEbp8eKtU9c6tJTlmMOtfyw+
	H/07jG4hWkldbTVNWEwhUQXM/KeCXG1Duhhp1BRtyBv3hcejjdnOu8olyaS0lPX1fyVFqUnRf4s
	vfY8mftRKaltxkBsqNNRXMoVtPrgBQsOFWknuYL60eglKoMgiMbVI0U01HxlKiQaOnPMzO+OWmw
	fiVhbT86xtwJTWzrRsHvklVcvvaPKz6rp4FyujyiThAovj+y85U9x/rmsZFS9eNurZTI9b5mnMp
	0SfK83peip9Bwe5fVOcVOAJFSbUVfEH2MtN6aUGGvQh0IFdM0rD5V0S36hlTBOMD+xoELA33h2f
	igU4mlRKaKUjEu+0E/I/77H+sZbPuHKAjbUJ0hZkPtawfPyXYMs45YVJK2qcAbxcfXZf2YhC/HK
	gs+nB1Zx5vXuFMFhhXKTo8yeu2dJ4vgrVmZ2O+Vs7l2PecZIbVPgXLJh2EQL37Nibw==
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr6762033eec.15.1796549683685;
        Sun, 06 Dec 2026 01:34:43 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm27279908eec.6.2026.12.06.01.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:34:43 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Mehtab Zafar <hello@mzfr.me>,
	io-uring@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/rw: update the file position when an IO completes asynchronously
Date: Sun,  6 Dec 2026 09:34:38 +0000
Message-ID: <20261206093438.2059689-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A read or write with an offset of -1 uses and advances the file
position, but kiocb_done() only writes ->ki_pos back to ->f_pos when the
IO completes inline. If ->read_iter() or ->write_iter() returns
-EIOCBQUEUED and the IO completes through ->ki_complete(), as O_DIRECT
on block devices and iomap filesystems can, ->f_pos is never updated.
Eight 4K O_DIRECT reads at offset -1 on ext4, issued one at a time, all
return the first block, and the file position stays at 0.

Write ->f_pos when the request completes, in io_req_rw_complete() and
when iopoll reaps it, not in ->ki_complete(), which can run in interrupt
context. As in kiocb_done(), a failed IO doesn't update it. A request
that will be reissued skips it, as the reissue writes it. So does a
completion run by a kthread, which only happens when the task or ring is
going away; io_uring must not touch files from kthread context [1].

Like kiocb_done(), this doesn't take f_pos_lock. Requests that complete
through ->ki_complete() now overwrite an lseek(2) done while they are in
flight.

Found, fixed and tested by Claude Code, I handled the review process.

Link: https://lore.kernel.org/all/CAHk-=wijcZGxrw8+aukW-m2YRGn5AUWfZsPSscez7w7_EqfuGQ@mail.gmail.com/ [1]
Fixes: ba04291eb66e ("io_uring: allow use of offset == -1 to mean file position")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring in a KVM guest with three cases at offset -1:
eight 4K reads issued one at a time, the same reads as one linked chain,
and eight 4K writes issued one at a time. Each case ran with O_DIRECT on
ext4, on a loop device and on null_blk, with IOPOLL on null_blk with and
without IOSQE_ASYNC, and without O_DIRECT on 9p mounted without a cache.
On ext4 and 9p they also ran with IOSQE_ASYNC, and some with
DEFER_TASKRUN or with a short read at EOF. Without the patch all 32 runs
read or write the wrong blocks and leave the file position at 0. With it
all 32 pass. Buffered IO on tmpfs and ext4 completes inline and passes
either way. liburing's fpos.t fails on 9p without the patch ("f_pos
incorrect, expected 14336 have 0") and passes with it. iopoll.t,
read-write.t and fpos.t pass on ext4 on null_blk with poll queues, and
the full liburing suite shows no new failures. Not tested: an IO that
fails after -EIOCBQUEUED, a reissue, an iopoll request that completes
inline, SQPOLL, and completions that run in a kthread.

Mehtab Zafar's "io_uring/rw: complete partial writes from io-wq" [2]
changes io_complete_rw() and io_complete_rw_iopoll() too, so the two
patches conflict. Its io_commit_partial_pos() checks REQ_F_CUR_POS, so
when they are combined it has to run before io_rw_drop_pos(). I can
rebase on it if it goes in first.

The patch applies to 7.4-rc and 7.3.y but doesn't build there without
io_req_clear_flags() (3e5dd5a14521).

[2] https://lore.kernel.org/io-uring/20261128133400.62759-1-hello@mzfr.me/

 io_uring/rw.c | 40 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 3ecb842147a4..cba1e896ea92 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -551,6 +551,34 @@ static void __io_complete_rw_common(struct io_kiocb *req, long res)
 	}
 }
 
+/*
+ * ->ki_pos can't be trusted if ->{read,write}_iter() failed, see
+ * kiocb_done(). Don't let a failed request update the file position.
+ */
+static inline void io_rw_drop_pos(struct io_kiocb *req, long res)
+{
+	if (unlikely(res < 0) && !(req->flags & REQ_F_REISSUE))
+		io_req_clear_flags(req, REQ_F_CUR_POS);
+}
+
+/*
+ * An IO that used and must advance the file position completed
+ * asynchronously, update ->f_pos like kiocb_done() does for inline
+ * completions. Not from a kthread: the file position must not be touched
+ * from kthread context, and a kthread only completes requests of a task or
+ * ring that is going away.
+ */
+static inline void io_rw_update_pos(struct io_kiocb *req)
+{
+	struct io_rw *rw = io_kiocb_to_cmd(req, struct io_rw);
+
+	if ((req->flags & (REQ_F_CUR_POS | REQ_F_REISSUE)) != REQ_F_CUR_POS)
+		return;
+	if (current->flags & PF_KTHREAD)
+		return;
+	req->file->f_pos = rw->kiocb.ki_pos;
+}
+
 static inline int io_fixup_rw_res(struct io_kiocb *req, long res)
 {
 	struct io_async_rw *io = req->async_data;
@@ -570,6 +598,7 @@ void io_req_rw_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 	struct io_kiocb *req = tw_req.req;
 
 	io_req_io_notify(req);
+	io_rw_update_pos(req);
 
 	if (req->flags & (REQ_F_BUFFER_SELECTED|REQ_F_BUFFER_RING))
 		req->cqe.flags |= io_put_kbuf(req, max(req->cqe.res, 0), NULL);
@@ -590,6 +619,7 @@ static void io_complete_rw(struct kiocb *kiocb, long res)
 		io_req_end_write(req);
 
 	__io_complete_rw_common(req, res);
+	io_rw_drop_pos(req, res);
 	io_req_set_res(req, io_fixup_rw_res(req, res), 0);
 	req->io_task_work.func = io_req_rw_complete;
 	__io_req_task_work_add(req, IOU_F_TWQ_LAZY_WAKE);
@@ -610,6 +640,7 @@ static void io_complete_rw_iopoll(struct kiocb *kiocb, long res)
 		req_set_fail(req);
 		req->cqe.res = final_res;
 	}
+	io_rw_drop_pos(req, res);
 
 	/* order with io_iopoll_complete() checking ->iopoll_completed */
 	smp_store_release(&req->iopoll_completed, 1);
@@ -639,8 +670,11 @@ static int kiocb_done(struct io_kiocb *req, ssize_t ret,
 	struct io_rw *rw = io_kiocb_to_cmd(req, struct io_rw);
 	unsigned final_ret = io_fixup_rw_res(req, ret);
 
-	if (ret >= 0 && req->flags & REQ_F_CUR_POS)
+	if (ret >= 0 && req->flags & REQ_F_CUR_POS) {
 		req->file->f_pos = rw->kiocb.ki_pos;
+		/* don't write it again when an iopoll request is reaped */
+		io_req_clear_flags(req, REQ_F_CUR_POS);
+	}
 	if (ret >= 0 && !(req->flags & REQ_F_IOPOLL)) {
 		u32 cflags = 0;
 
@@ -1377,8 +1411,10 @@ int io_do_iopoll(struct io_ring_ctx *ctx, bool force_nonspin)
 		wq_list_add_tail(&req->comp_list, &ctx->submit_state.compl_reqs);
 		nr_events++;
 		req->cqe.flags |= io_put_kbuf(req, max(req->cqe.res, 0), NULL);
-		if (!io_is_uring_cmd(req))
+		if (!io_is_uring_cmd(req)) {
+			io_rw_update_pos(req);
 			io_req_rw_cleanup(req, 0);
+		}
 	}
 	if (nr_events)
 		__io_submit_flush_completions(ctx);

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

