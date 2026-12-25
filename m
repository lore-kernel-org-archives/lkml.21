Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204856;
	b=tTuUIiQfW66J71hAhRKF3XXb2s7utTxapCODsexxdSBHPIrKqR3Wj7UJN3+j9o8MgleE
	 KH9vmWu0vXMogm2yMYx+erp5iqaq2Hdq36vb94ElH9fkmpdnQC62avFgML6/+gp05c0/r
	 Pgt3zTSKMzobCQ7TsUR0tXMbCMH0Mgz8sB7+ZrH1IOpnhLu3TkJ8moxwAdJZUztAbnALI
	 bgTY4kl62UFskchfLopdALYA62xXr8z9v7XJSjZJTP7bByLw7WVjnPuvTs1LSHRfeaQIn
	 JqqvrpqOki1npIToWC0FmEc3ZFhTXqgcfbp6B36+uDKWkYJKMqctYgUKcCpcCjqQqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
	b=ycy35j7cJN5RocRe+ajLiHSur/2CywrEXGivp8ZI5EaWpJ62sCV7G+zzmA0ADBR6M/Yk
	 dZM9StnLCdcy76dqrCzR6X8lHzG62Hmgvh5iCtRfc9UimKDsPVxRLy6fO5tSO7qnwQfF3
	 xHFu/PvADFBfDu1oBBX9xuA9qgGBT8PJI6IB/vl3TlmNwvGYl6IFDrhiyJsuzQSBtiXp1
	 CBQLXrhgXfGXjsxhxgB6c/1L9DP+k4uHMHZxNQRMY2bVIgblerFqmkbuuBEwo0zrzwdFA
	 r7xUmXgbBKq9ZzHW2ZIkgiVckXHlDSYOReVAdxhgF/EEYntFYQNwPVMw7yDI4j4JH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQi8czMc;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AEB606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQi8czMc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598f0c533fso492231266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798204854; x=1798809654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
        b=ZQi8czMcEV5JuShgOh5yfkoc/s0VO3JjFqxC5fe9sJdQ6NW1cEDAIc4zWTKIhZK3mZ
         4F2d2VeG5VUn86/PMXYSKIvdHWVFWjUgRmqqwFWItvYDwyoCGXhx607xao4XSfsVoVoC
         rJCEFonFsAZqagxq3WYnMiZWuWt8JRtCInVnsEVWZGjCOWwQPoZle7YbfpOvy32Wqo56
         4LLDlQQYFM8PTtIZEu49L40MRSYPhkMDii7upFPWx/MUS7oX5zr26YcepONd+ex4dKl4
         AB0tLNQu37f4uRISDjsSDIyeLyDCMXWyu+2vUq+/NkYvoxXA0aVQC8lBPRFZihVMhTKA
         dfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204854; x=1798809654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xjq2p5DdFn2P09TvOaErW5RbiDkqHHJfh+1I0Gn2tYo=;
        b=vY6fwP3g27+0T9KGofMJskd2QTW7XCRQDSvvsQCxKmZanfjlRJinn9denmKjcerwQq
         RmAbZdjX+Qtn6RAOvBpbYF0YYDV+HiKrXU2yUrylBh+INl7ZO0j/tb6HKA+nCLrRsKGU
         zKgBDQtdrWl62SRKzs2+om8vW3X+ZsvVvHdetYoL4zID4+gwhHHlcRN5qFJFYNb8yYlY
         wXFvA/vvLN9/gS526ro5uhkCVNkYy3v3lLjZ+hYXCkfCG7QcCLRatEr+RPutpGc4YOmT
         FKs9y8o0pjquPGkBkVKeRte9yamfXAJRVJXMOECsDrDuphIAX9nb2stCsgmshyJFUMYv
         j18Q==
X-Forwarded-Encrypted: i=1; AL+hErFgoNdSDN6hLLIvcTmmmjyxeZEr+lQo4ccfucRou//nSGvUDUgL26QG9uOEC9HuWANCEDH9d5O8zJX+QV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqsICGyUFtP3YeT4Uq6UItsW04mVFhTSWls8JtVdRx2KEFm2rs
	LQ+r8bgMttbxyR0iqOy/W0feKjeMudj6oLAve/wuZq5k7aAwGmCv63dflrIoDFzZagne+A==
X-Gm-Gg: AZFdTZexg3JhQKBa5dH3G5Fnnz5weoIECqa9rcFW1yCT8vx1EAzH4DWnyNKVtbdXgVh
	3cHGlXwZc2Cl2H5NO/Q7Wk/ISehZd3e1gLjONb4sPVhskIiQNCxntcLYS+9DXqBQZvGruJK7mOA
	UNKb6FzIwOfoIcZ7urGPRud3bmK6VX+GyfU5ZTTtb2bLBMPiyzQnFURKRCQk1r+HQR6s2JzUI1l
	98fGrHltU1xBBXx3LBuiphPA4MKvwwvkIaBcv2xc+JHJ+rcpDKl4E/9bmGiGGK6NWrSqVSJ82eG
	RFfhl9/TDdgwKhDuB8d02Q4isRp5rXNzHhThminj0NEGp36qgMsnRYfQ4a4XDOgGDH10JOwdfsL
	7G7ck+1Tq0macchicrn+uRE37esDB5O+ZrKXMVnj1Cr11166lSPJ3cPC/p0k7XuRz39ioTWfqGf
	1RCNcwOxeUu2MmuHM0Uc/j2WB/5wWQUBoUuGmwm87I1e2t9CcvtKux79DkgtLMPcsQIndKXSn05
	YP3x1MQpMJBdC4Y2+J5UCPmbB6G8iPm/XemMqSFgMiWHny7Y1maVVgP/oyENVaCCPdZMGAo/1vh
	q1LvPxItm63HJhhZQpsGbrikBM1yaCfck8MMDkuCIOuxHBQAb7wGyYvH6k05gIys2Q==
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr721051666b.0.1798204853642;
        Fri, 25 Dec 2026 05:20:53 -0800 (PST)
Received: from archlinux.dubki.hse.ru ([31.77.236.36])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm521189166b.32.2026.12.25.05.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:20:53 -0800 (PST)
From: Kirill Vanzha <vanzha.kirill@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: frank.li@vivo.com,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	Kirill Vanzha <vanzha.kirill@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] f2fs: flush s_error_work on early mount failures
Date: Fri, 25 Dec 2026 15:43:07 +0300
Message-ID: <20261225125358.560130-2-vanzha.kirill@gmail.com>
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

f2fs_fill_super() initializes s_error_work early, but the only
flush_work() on the mount failure paths sits at the stop_ckpt_thread
label.  Failure exits that jump to labels located after it in source
order skip the flush while still freeing raw_super and sbi, a pending
f2fs_record_error_work() can run afterwards and touch freed memory.
The same holds for sbi->devs: exits to free_devices and below destroy
the device list while the worker may still reach FDEV(i).bdev via
f2fs_commit_super() -> f2fs_hw_is_readonly().

A crafted image with a single-segment checkpoint area and zero-length
SIT/NAT/SSA areas passes sanity_check_area_boundary(), which makes
main_blkaddr == cp_blkaddr + 512.  f2fs_get_valid_checkpoint() then
reads checkpoint pack 2 at cp_blkaddr + 512,
f2fs_is_valid_blkaddr(META_GENERIC) rejects the address and calls
f2fs_handle_error(ERROR_INVALID_BLKADDR), which schedules
s_error_work.  Both checkpoint packs are unusable, the mount fails
with -EFSCORRUPTED, and the cleanup frees raw_super/sbi with the work
still queued.

Flush s_error_work at free_devices, before the device list is
destroyed, and at free_sb_buf, before raw_super and sbi are freed.
Also move INIT_WORK() above read_raw_super_block(), the
sb_set_blocksize() failure path jumps to free_sb_buf before the
current INIT_WORK() site flushing a never-initialized work.  On these
early failure paths no background threads are running and the error
worker does not requeue itself, so a plain flush_work() is sufficient
and preserves pending error recording.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: ca8b201f2854 ("f2fs: fix to avoid potential deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Kirill Vanzha <vanzha.kirill@gmail.com>
---
v2: Move flush_work() from stop_ckpt_thread to free_devices, so it
runs before destroy_device_list(), as suggested by Chao Yu

The patch is based on the bugfix/common branch of the f2fs development
tree:
https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git/log/?h=bugfix/common

 fs/f2fs/super.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74c..409960deefec 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -5326,6 +5326,7 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	init_f2fs_rwsem(&sbi->quota_sem);
 	init_waitqueue_head(&sbi->cp_wait);
 	spin_lock_init(&sbi->error_lock);
+	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 
 	for (i = 0; i < NR_INODE_TYPE; i++) {
 		INIT_LIST_HEAD(&sbi->inode_list[i]);
@@ -5356,7 +5357,6 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 		goto free_sb_buf;
 	}
 
-	INIT_WORK(&sbi->s_error_work, f2fs_record_error_work);
 	memcpy(sbi->errors, raw_super->s_errors, MAX_F2FS_ERRORS);
 	memcpy(sbi->stop_reason, raw_super->s_stop_reason, MAX_STOP_REASON);
 
@@ -5758,10 +5758,14 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	f2fs_destroy_segment_manager(sbi);
 stop_ckpt_thread:
 	f2fs_stop_ckpt_thread(sbi);
-	/* flush s_error_work before sbi destroy */
-	flush_work(&sbi->s_error_work);
 	f2fs_destroy_wq(sbi);
 free_devices:
+	/*
+	 * f2fs_record_error_work() may access sbi->devs via
+	 * f2fs_hw_is_readonly(), so flush s_error_work before
+	 * destroying the device list.
+	 */
+	flush_work(&sbi->s_error_work);
 	destroy_device_list(sbi);
 	kvfree(sbi->ckpt);
 free_compress_cache:
@@ -5789,6 +5793,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	/* no need to free dummy_enc_policy, we just keep it in ctx when failed */
 	swap(F2FS_CTX_INFO(ctx).dummy_enc_policy, F2FS_OPTION(sbi).dummy_enc_policy);
 free_sb_buf:
+	/*
+	 * s_error_work may be scheduled on early error paths that bypass
+	 * the flush at free_devices, flush it before freeing raw_super
+	 * and sbi.
+	 */
+	flush_work(&sbi->s_error_work);
 	kfree(raw_super);
 free_sbi:
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
-- 
2.56.1

