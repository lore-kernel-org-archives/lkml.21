Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527336;
	b=cymUsuKWuEbO6IQkIVS5uDJmcBRcFr5DkY6eYBNSKag/w2Z+GSZWHamhrbTyxMJXlgnj
	 s4+QwprB4Cpayqh+EU86X8qecb50Jq3t+KRGGt5IlZ60KcE7DWZVXs5+i3kJIRX3xtIbr
	 sm7E/ST28ag+LLd82kXUneGMcSp8kXApxjfOxmFRMike6wRFjQawn40CQeBiI9GIGQBoK
	 GhnmSRzCP1LWTncxxLsiIa+ZC2BkZlxu2jO4qcPoUflAnkA23Rmhx/YG9JFV4CsODrfvs
	 YGxTY/8HZ0AfuMjD9X/rKhgLqwJYDVaz0l5v2DAnOlxBGcDp2OcCRm391sdIgcPuZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
	b=m2+BsY07HreN6Zw90pANS5+SGNN4aPcKqep6JJIeqliOgCh6c3CQbij8kkN4CHiFaOLo
	 EGvZV9TTrnWQsQXzAmQOVnephgYV6DpIaS6rSy+t5EsNLEYP1EzrdM7oJLRHyR9NNqduu
	 FzTDINVWkcLm4pecGF9xNwca2q5WG0QHCXG1Dt+0fpMaz89cImxXrOqESXvNdvBwZUMMX
	 XiUV92hWyT++gWqdJv3IRinHgxIKvsRfPw4oqXDb+IBw76acshh36rMhQPiXqIkwRvt5y
	 QeFmNgJjHIIaolj8SMHwV5DJ03+KgLBeJCEkuR5ejs47GiJdcI0S/Py/W0JwqcWeTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jWKYOPGb;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3151606A699
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3151606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jWKYOPGb
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4aaa152fbecso1160949fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527335; x=1798132135; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=jWKYOPGbHJp4yxwOtgLCvqhrx+xrsnXJkZ1QK4enZzFLM5mY6swTf9a3wkLggXjFL/
         Hm+o8UbnvmcEFZgluO2xom3w6UjLdT7l6Xnaf6hDfl11qcMmQul//aUGQJ6W8NL5xuDx
         RLj0D2O2e1WwfzyaxxxFohvtOrvfi9xgKfzg4DIklceaKekd+Gqmdmmj950gQ6Lih/kY
         EOA94sdHn4WN06Ae2sdFjGJ5Q/cAChgyFVon/b+N0okIhfmn8XTEF4kXcQ7YE+VvSeLM
         m2Z2L5cnCHhBoiZpr0TYAA9e5vXVd+iDBSELDvz+LIXppeF27c5Ph+NpKVoKPRyvAn5Q
         FMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527335; x=1798132135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ny2a7gekK+ytf0Tds2x4FsCbTA8izSVZxk9btv2uzAw=;
        b=PFkxXIHsOKUqL9qzHGJvCDAU+vnP6uR81Ymn5VMEp19OZ8ElOupdu3rRDzv/AbijYV
         cBIvinVvt7TClmjyI6c8yUa83vuS4EEqFSqsQ9cm7E0X9o6PNArtcN3l4cJL6ae8qX4H
         6vab1bO8/NZ5G2ggtdWalsymEyZfcH+c+wjFMl5Q1cFTUbf8N40uAf4mSYyGxYaFRxqi
         kbupT60GghULRhsg1wsMiPplKIQOR7guVqFnRlI9qi+ILwZIgqeh7R8ubFmnupTYEe8Z
         xapzLKB3utx0YnuuZScq1c3h/SYUDqjubw07xtHytlaLJUXeeSo7FFOrjznY3pHyeyIr
         ptAw==
X-Forwarded-Encrypted: i=1; AL+hErEIjU8QqejnSuXoryNGEcsDSKrm3cNeiHEAZdfQ1t7g7MX5QgjXkWr1VrvFhCREYW0k+8MWjZ1HnG1LNQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmFqtJPkRIMYr3k1CacLedBT9wGrR6bXmaKClOlweeT8SxCyZs
	7pHeDlwohJXRNVu4DNtT6GABjhQhKbVSpWT2fTIA64acJ2lijLB/Rq02Bsi+RvKsx95yzlAgCUj
	ucyrK/vYioqXR29bGPg==
X-Received: from oabze15.prod.google.com ([2002:a05:6871:6a0f:b0:50b:9dbd:9b0a])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:9d8d:b0:507:3119:12f with SMTP id 586e51a60fabf-50c8de32f42mr1838222fac.13.1797527334622;
 Thu, 17 Dec 2026 09:08:54 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:41 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-3-penghuang@google.com>
Subject: [RFC PATCH v3 2/6] btrfs: Use rwsem_disown_read()/rwsem_own_read()
 for io_uring reads
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_encoded_read() acquires inode->vfs_inode.i_rwsem for read,
submits the encoded read BIOs in btrfs_uring_read_extent(), and hands
off the unlock to btrfs_uring_read_finished() which may run in another
task.

Replace the btrfs-local btrfs_lockdep_inode_{release,acquire}() macros
with the generic rwsem_disown_read() / rwsem_own_read() helpers.  Call
rwsem_disown_read() before submitting the BIO (reclaiming ownership
with rwsem_own_read() on synchronous failure) so neither lockdep nor
per-task rwsem boost tracking races with completion or holds a stale
reference after the lock is released by another task.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c   | 21 +++++++++++----------
 fs/btrfs/locking.h | 10 ----------
 2 files changed, 11 insertions(+), 20 deletions(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..742923771f6a 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4626,7 +4626,7 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 	ssize_t ret;
 
 	/* The inode lock has already been acquired in btrfs_encoded_read(). */
-	btrfs_lockdep_inode_acquire(inode, i_rwsem);
+	rwsem_own_read(&inode->vfs_inode.i_rwsem);
 
 	if (priv->err) {
 		ret = priv->err;
@@ -4725,24 +4725,25 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Hand off i_rwsem read ownership before submitting the BIO: once
+	 * queued, btrfs_uring_read_finished() may run in another task and
+	 * release the inode lock, and we return to userspace with it held.
+	 */
+	rwsem_disown_read(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
-	if (ret && ret != -EIOCBQUEUED)
+	if (ret && ret != -EIOCBQUEUED) {
+		rwsem_own_read(&inode->vfs_inode.i_rwsem);
 		goto out_fail;
+	}
 
 	/*
 	 * If we return -EIOCBQUEUED, we're deferring the cleanup to
 	 * btrfs_uring_read_finished(), which will handle unlocking the extent
 	 * and inode and freeing the allocations.
 	 */
-
-	/*
-	 * We're returning to userspace with the inode lock held, and that's
-	 * okay - it'll get unlocked in a worker thread.  Call
-	 * btrfs_lockdep_inode_release() to avoid confusing lockdep.
-	 */
-	btrfs_lockdep_inode_release(inode, i_rwsem);
-
 	return -EIOCBQUEUED;
 
 out_fail:
diff --git a/fs/btrfs/locking.h b/fs/btrfs/locking.h
index a4673e7d95d7..5d9f5ed39c2b 100644
--- a/fs/btrfs/locking.h
+++ b/fs/btrfs/locking.h
@@ -128,16 +128,6 @@ enum btrfs_lockdep_trans_states {
 #define btrfs_lockdep_release(owner, lock)					\
 	rwsem_release(&owner->lock##_map, _THIS_IP_)
 
-/*
- * Used to account for the fact that when doing io_uring encoded I/O, we can
- * return to userspace with the inode lock still held.
- */
-#define btrfs_lockdep_inode_acquire(owner, lock)				\
-	rwsem_acquire_read(&owner->vfs_inode.lock.dep_map, 0, 0, _THIS_IP_)
-
-#define btrfs_lockdep_inode_release(owner, lock)				\
-	rwsem_release(&owner->vfs_inode.lock.dep_map, _THIS_IP_)
-
 /*
  * Macros for the transaction states wait events, similar to the generic wait
  * event macros.
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

