Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408832;
	b=ntON7PnkiE5v3387PjKWHq6xQUKh+zBwoD0IArLfYy6EuOim1NMTJQYU/9Z+jbW4/gy2
	 IsLDcYgSHknY30UoJE6b8XdrAxEB6WE2+jQQKrx9VudA0562xZnUEUNBa+Z+KDrRM3Zkk
	 49gh++M/uuP9XwTh8Mdz6QOP+6wyU2NW97ofQIzfBZo5n4DZgvD1SrurOCrfzD3eGl4QG
	 Jh0/nR63OD3nmzW+VCI6yIl3zg3jMYZmhMxY6JYOEjTHIXLyMQt1TOU7GuHeWrNYlyJRM
	 PWSYZcwaBiHcQcJ9kI0tSNA46zXB9wGsLpOZycGVVBEYy2EVT6aBkQiuh8j1WSLGz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=;
	b=enwJRaokPFNyo+nlqertZghh/n7TjsBRE58i/xPbeHkqMYeJylaQL80xibr5s5MUYPw6
	 sO81L8kaOJ/de8TNcZ9jeL8EjIwtFxaU0a3xPAJyIj2BcCy340ye9gkI1OsZ7aPefM9o3
	 cGwcrPcAuj2MJdGCRXcnCHYC6m1pZQcAj+iwL2YvbgfjEJQkaa6B+If43k4OSyyW2peGa
	 nAtoR/FatQ52+e5d9fUOGJzn7Z2ABoYRAaYAuTYBvJbcocxgZ6L9vwn6iBDX5/GRg58bW
	 wdBbNjYFNm7flCf8falsFNa4vfM0l5h4sP+Bo1A0cEnboYCLkv/2YFS1ac3hj83cGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0I423pq6;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35406606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35406606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0I423pq6
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1522407e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408830; x=1798013630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=;
        b=0I423pq6SUJl6UYxx9W9YKzq51Nc2f3s472ak0tnheT3HLa/vulL/vsw4tDEgluV5R
         qtCTKSq7EVk539uqU3/GH3WOUy3ScG0Xq0zePkGsk+b3VjZ6t8AlUwyd54F3VNO2U+kK
         q1y97LrB33y1uswXvVpQXQSEgK5+ODV62bPAzscli3PsdjoH1+pw2Vu9TFxqE6WPl/YM
         1OACGAvc0Gb+fxL5pfD+vK1QQsqDwhuPSQ8n+u1V6LJYx153vtBa5laa3ZuYJvh0LTU+
         kOtoeJzFbpUfa48jtLs5mnpJK3Ppk86f7HM/tQUCVion6brHu1pEZ//JtRR0kIAAEUXR
         1YXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408830; x=1798013630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MmzZdEqSWKPPCYC9W/kXoOZhGq+wUeOnEHFpAwd678=;
        b=eiE3q+rw91LWXFUX0u9W/yZp+IfAHZbsZ+uvjVJ24vBO0U++SFoHdR9A6RnLy5QDdg
         ukuuEgq6NaVM+PKPkOGm69pdM/YjXOTxuVVCOsm9wWTgUGepK/iV2R+1pbGw5qOp6T48
         WrOpLQ+ddNzZKEEuH9yofvRu9ZV6RxElggLeyQbOnxpylDSum31fGMvlXrjQhGY3DkrQ
         cbs9AW5KyQpp1ipU6CE1QaoQqzu+Kg8z3RpECgkDEL7s5tUI+kthqiBFCnwQ1YNPtC0S
         MXjzdF7okLIWesVPrTexF+ZnKvLQTXabRDjVl9RvyFrqNFxF8PKWQsdJpPSGTaUze1xV
         xPrA==
X-Forwarded-Encrypted: i=1; AL+hErE4pJNwQOc1U/ZaaxYt2XGTZBLQZs5asCtgPP6wMHj7B0f6g1IjVlmHlBkRT9I7QfnDAcAcILr/K1wX5Fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3/x2zeDcZsd9XISb7lFn6w77JHZjpLqu0II0E4V51knpPlY2H
	kkLe10S5g9LCX8BeFEzRGq6N3AC7zvFCYHs9GO8ZGpxByp5aB6XJ2K44
X-Gm-Gg: AZFdTZcBFBEVOcxCcu2CY2um5Mmb0wjRKr+pOlOgI7X2/RrszAqphYjXNzEVMq5oAyk
	0GrxHUenVdM2Hy/pu8wRxHI+IT16SKOFBy2GLZSeKVuyAqUIE3JczQ7JsWOmTlRyOER1XFAeHFF
	43bqSsrOoUGVC7UJfRb0DqoyvPgFO3IdmGIpJeSsJ582zC6yvesE0IgAcpnHJccUBvz9p+4jA0f
	vVy/5B+2LS8ixx9eUQb2Vt4Y7TfWc3co+cM4TKF4YyYhQUlE6tqM/tySKovpOvOnskwQW5/Sef1
	g5/Gmw/gEiH9ZRnOGwG3XOavBQ83D48qMO/T7NIa7smirWhSuJIPFYb79+26X0fHg00+pFFdXRf
	MCQwuE1veDuUm9K9y89D/+xqPxRswOa2tX4dD509jjn23ccro/DnMIdVvOS83qsQEFYfx//j1rh
	0TPsH7I1F3kWWhlYMD6/7Z22G0ooBsis2JagkWrH51Cn+Aa/MHA8YNIlQsXiqFLCeazr0BJHKVC
	vuAjoYXINIyiVmkxAlozzY+2i+jSa1t7Lgg5uOc/MF7hj9XlG2BaHyjsc3VpBhiUql+23oUrWLA
	hFIQSW/InCxI8yTaCS9yrtLpNPoBfWjxDyK9ywlWYWvzBnlXENGtGE59UBK+va+0hsFZ662HfgR
	jaKef+OqHnhR4CkZ+uTAcqloiZWRZ
X-Received: by 2002:a05:6512:684:b0:5c3:b24a:1e34 with SMTP id 2adb3069b0e04-5c54bee48cemr511527e87.35.1797408830184;
        Wed, 16 Dec 2026 00:13:50 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2580sm1067638e87.25.2026.12.16.00.13.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 00:13:49 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Seongjae Jeong <jsjlee1020@gmail.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: [PATCH] f2fs: wait for node writeback completion under FSYNC_MODE_STRICT
Date: Wed, 16 Dec 2026 16:13:36 +0800
Message-Id: <20261216081336.21537-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

Commit 278799151646 ("f2fs: fix to force keeping write barrier for strict
fsync mode") and commit a9a497935abc ("f2fs: fix to use atomic write for
strict fsync on the inode update path") overwrite the local `atomic`
parameter to `true` inside f2fs_do_sync_file() so that
f2fs_fsync_node_caches() submits the last dnode bio with
REQ_PREFLUSH | REQ_FUA.

However, mutating `atomic` for regular fsync()/fdatasync() calls also
causes f2fs_do_sync_file() to skip two required steps later in the same
function:

1. `if (!atomic)` skips f2fs_wait_on_node_caches_writeback(sbi, seq_id).
   Because f2fs_fsync_node_caches() submits the node bio asynchronously,
   fsync()/fdatasync() returns 0 to userspace before the
   REQ_PREFLUSH | REQ_FUA node bio (or its emulated PREFLUSH -> WRITE ->
   POSTFLUSH sequence on devices without native FUA such as virtio-blk)
   completes on media. A sudden power loss right after fsync() returns 0
   silently loses the acknowledged append, and any -EIO writeback error
   surfaced upon bio completion via f2fs_cp_error() in
   f2fs_wait_on_node_caches_writeback() is never reported.

2. At `flush_out:`, `if (!atomic && ...)` skips f2fs_issue_flush() even
   when last_fsync_dnode() returned NULL (seq_id unchanged, e.g.
   background writeback already flushed the dirty node page without
   REQ_FUA, including on a `goto sync_nodes;` retry pass after
   f2fs_need_inode_block_update()).

This can be reproduced on QEMU microvm with an asynchronous throttled
virtio-blk device (`cache=none,aio=threads,throttling.iops-write=5`)
mounted with `-o fsync_mode=strict`:
- Before this patch (with a9a497935abc): fsync() after a 16 KiB append
  returns 0 in ~200 ms (data writeback only, 0 ms wait for the node bio).
  An immediate hard power-cut (SIGKILL) right after fsync() returns 0
  leaves the file at 64 bytes instead of 16448 bytes after remount.
- After this patch: fsync() blocks ~400 ms until the node bio completes,
  and an immediate hard power-cut preserves all 16448 bytes while keeping
  strict OPU write-barrier ordering intact.

Keep `atomic` untouched for regular fsync()/fdatasync() and pass a
separate `bool atomic_node = atomic` to f2fs_fsync_node_caches(), so
f2fs_wait_on_node_caches_writeback() always executes. Track
`fua_submitted = atomic_node && seq_id != prev_seq_id` per `sync_nodes:`
pass so `flush_out:` elides f2fs_issue_flush() only when the final pass
actually submitted a REQ_PREFLUSH | REQ_FUA node bio.

Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
Fixes: a9a497935abc ("f2fs: fix to use atomic write for strict fsync on the inode update path")
Cc: stable@kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Notes for maintainers / stable backports (not part of commit message):

- Base tree: jaegeuk/f2fs.git `dev` (0d74b4b56758, 2026-12-16).
- Empirical testbed: QEMU latency & SIGKILL verification ran on Linux
  6.12.122 with a9a497935abc and 4c9dc6e8b04f applied; the identical
  control flow in f2fs_do_sync_file() was verified against
  jaegeuk/f2fs.git `dev` (0d74b4b56758).
- Stable 6.12.y note: backporting a9a497935abc together with this fix
  also requires commit 4c9dc6e8b04f ("f2fs: wait for node writeback on
  the first fsync after a checkpoint", changing `sbi->fsync_seg_id++` to
  `++sbi->fsync_seg_id`) so the very first strict fsync after a
  checkpoint receives a non-zero `seq_id` and is waited on.

 fs/f2fs/file.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c30..e3901f3 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -408,7 +408,10 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	int ret = 0;
 	enum cp_reason_type cp_reason = 0;
 	unsigned int seq_id = 0;
+	unsigned int prev_seq_id;
 	bool has_append;
+	bool atomic_node = atomic;
+	bool fua_submitted = false;
 
 	if (unlikely(f2fs_readonly(inode->i_sb)))
 		return 0;
@@ -442,7 +445,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 */
 	if (!atomic && has_append &&
 	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT)
-		atomic = true;
+		atomic_node = true;
 
 	/* if the inode is dirty, let's recover all the time */
 	if (!f2fs_skip_inode_update(inode, datasync)) {
@@ -489,11 +492,13 @@ go_write:
 		goto out;
 	}
 sync_nodes:
+	prev_seq_id = seq_id;
 	atomic_inc(&sbi->wb_sync_req[NODE]);
-	ret = f2fs_fsync_node_caches(sbi, inode, atomic, &seq_id);
+	ret = f2fs_fsync_node_caches(sbi, inode, atomic_node, &seq_id);
 	atomic_dec(&sbi->wb_sync_req[NODE]);
 	if (ret)
 		goto out;
+	fua_submitted = atomic_node && seq_id != prev_seq_id;
 
 	/* if cp_error was enabled, we should avoid infinite loop */
 	if (unlikely(f2fs_cp_error(sbi))) {
@@ -533,7 +538,8 @@ sync_nodes:
 	f2fs_remove_ino_entry(sbi, ino, APPEND_INO);
 	clear_inode_flag(inode, FI_APPEND_WRITE);
 flush_out:
-	if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
+	if (!atomic && !fua_submitted &&
+	    F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
 		ret = f2fs_issue_flush(sbi, inode->i_ino);
 	if (!ret) {
 		f2fs_remove_ino_entry(sbi, ino, UPDATE_INO);
-- 
2.40.0

