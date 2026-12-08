Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.149.199.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732093;
	b=VDQNLM6Z5nwLyFafi/dTtOaUNRgDDWyUSJEEvIahyjPWVsG/gP9IcxjiqH+IhV3v8C9C
	 cOfcOBRXLrxQ5QkNDEWJEW3r7zNxPM0e6+reUMA9/Ucd0tfjEFEi2Q3T8hQyc0a3Xm3Ca
	 M5ntFy0qN6RfG3L5eW8rI7nqoZ/uyKfcHQXhckPhxPnN/yWe+R/w2WcuL4LIIebwKlqxL
	 stuJ9qhREWduJIvrY7CAs92jRIJUw8/pZEAc2L8fo1AmJZ1t69oyyhAFVZpEDcTA5BvJa
	 D0jDaB+FaRVQusWMu1KVN2pnJdHuX9YdTfQ6721y7O8HOjXWX6rptRb07WHbRWYruug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732093;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PiAIuF3N7A5J63lE1T536Bw3mFIiczO39db9kBEDzQI=;
	b=CZ5mHNC7nIad2afgyZ7nEiV+iWzy/mF/ZjG9tTRKHnKA8lIR8iI5KWY/OBBIxuxx6JXU
	 STW+YIQ9JtxB9pnjZniaX+jkzEIhp5v/g09meN4VG5JACP6R5SIezst5c+yV0vgpJ6wJ8
	 lyZTLXNxN56eM7jGrSt/bdfcQLDvfk4WGp/SXrwGtFAsT+n5LwCp8b90hR0rvJ/lHMSG6
	 4cdbhnfzKHbOAwvL45+aFjzlw0oieHfjajhGo3/LEtntJXEuR1sAv6sYQROzX4llBiym+
	 10ie6Fl3AfrYoPy2rrKY1aNgryMEXACsSPvHQHzntr+bq4KIbM/3eFGWx1vmzW1JsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ispras.ru;
	spf=pass smtp.mailfrom=ispras.ru;
	dkim=pass header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=l5ofp2UK;
	arc=none smtp.remote-ip=83.149.199.84
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B219606A6A2
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B219606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ispras.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ispras.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=l5ofp2UK
Received: from ubuntu-jammy.. (unknown [5.144.68.17])
	by mail.ispras.ru (Postfix) with ESMTPSA id 9F90940737CA;
	Tue,  8 Dec 2026 12:05:39 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru 9F90940737CA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1796731539;
	bh=PiAIuF3N7A5J63lE1T536Bw3mFIiczO39db9kBEDzQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l5ofp2UKbcJwbVqD2Bj7jUD5MvyzGr4AM/ahpQlbX1bUrD8PUAjR7xUQARlXdmHkz
	 noN2b7Tk+WTzQFeyvVqzQypmZaJh8ZIZ5HbkwG+BxJ39+PWl/sC2G9Yri1DamhFZEy
	 1MEEN2nujGX9l/Z+XmJjars/NdW4DYr0vVO9WbXM=
From: Dmitry Morgun <d.morgun@ispras.ru>
To: ocfs2-devel@lists.linux.dev
Cc: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com,
	heming.zhao@suse.com,
	lvc-project@linuxtesting.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] ocfs2: fix recovery error handling
Date: Tue,  8 Dec 2026 12:04:58 +0000
Message-Id: <34cf6d6fb3d82c545a3b78b39dd822b678b2f7e0.1794867222.git.d.morgun@ispras.ru>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1794867222.git.d.morgun@ispras.ru>
References: <cover.1794867222.git.d.morgun@ispras.ru>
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

If ocfs2_recover_node() returns an error, the recovery thread leaves
the node in the recovery map and immediately retries it. This allows
recovery to continue after a temporary failure, such as -ENOMEM.
However, a persistent error prevents the loop from completing.

With errors=continue, OCFS2_OSB_ERROR_FS remains set after an earlier
filesystem error. A later transient recovery failure, such as -ENOMEM,
would then stop the recovery thread, be saved in recovery_status, and
be returned to waiters instead of being retried.

Add osb_error_generation, incremented by ocfs2_error(). Snapshot it
before each recovery attempt and stop recovery only if it changes
during that failed attempt. This preserves retry behavior for a
temporary error after an earlier filesystem error.

If the error generation changed, release the super lock and stop the
recovery thread. Keep the failed node in the recovery map, since its
recovery has not completed, and save the error in recovery_status.

The existing ocfs2_wait_for_recovery() waits until the recovery map
is empty. Simply stopping the thread would therefore leave tasks
waiting indefinitely for the failed node to be recovered. Make this
function return the saved error and handle it at both call sites in
ocfs2_inode_lock_full_nested().

Prevent a new recovery thread from starting while the saved
filesystem error remains.

Fixes: ccd979bdbce9 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Morgun <d.morgun@ispras.ru>
---
 fs/ocfs2/dlmglue.c | 14 +++++++---
 fs/ocfs2/journal.c | 68 ++++++++++++++++++++++++++++++++++++++++------
 fs/ocfs2/journal.h |  2 +-
 fs/ocfs2/ocfs2.h   |  7 +++--
 fs/ocfs2/super.c   | 10 ++++++-
 5 files changed, 84 insertions(+), 17 deletions(-)

diff --git a/fs/ocfs2/dlmglue.c b/fs/ocfs2/dlmglue.c
index c281902e3..02e73f91b 100644
--- a/fs/ocfs2/dlmglue.c
+++ b/fs/ocfs2/dlmglue.c
@@ -2447,8 +2447,11 @@ int ocfs2_inode_lock_full_nested(struct inode *inode,
 	    ocfs2_mount_local(osb))
 		goto update;
 
-	if (!(arg_flags & OCFS2_META_LOCK_RECOVERY))
-		ocfs2_wait_for_recovery(osb);
+	if (!(arg_flags & OCFS2_META_LOCK_RECOVERY)) {
+		status = ocfs2_wait_for_recovery(osb);
+		if (status < 0)
+			goto bail;
+	}
 
 	lockres = &OCFS2_I(inode)->ip_inode_lockres;
 	level = ex ? DLM_LOCK_EX : DLM_LOCK_PR;
@@ -2471,8 +2474,11 @@ int ocfs2_inode_lock_full_nested(struct inode *inode,
 	 * the lower dlm layers. The second time though, we've
 	 * committed to owning this lock so we don't allow signals to
 	 * abort the operation. */
-	if (!(arg_flags & OCFS2_META_LOCK_RECOVERY))
-		ocfs2_wait_for_recovery(osb);
+	if (!(arg_flags & OCFS2_META_LOCK_RECOVERY)) {
+		status = ocfs2_wait_for_recovery(osb);
+		if (status < 0)
+			goto bail;
+	}
 
 update:
 	/*
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index cbb44e280..9cb2eaacb 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -183,6 +183,7 @@ int ocfs2_recovery_init(struct ocfs2_super *osb)
 	}
 
 	osb->recovery_map = rm;
+	osb->recovery_status = 0;
 
 	return 0;
 }
@@ -1244,9 +1245,32 @@ static int ocfs2_recovery_completed(struct ocfs2_super *osb)
 	return empty;
 }
 
-void ocfs2_wait_for_recovery(struct ocfs2_super *osb)
+static bool ocfs2_recovery_wait_done(struct ocfs2_super *osb,
+				     int *status)
 {
-	wait_event(osb->recovery_event, ocfs2_recovery_completed(osb));
+	bool done = false;
+
+	spin_lock(&osb->osb_lock);
+	if (!osb->recovery_map->rm_used) {
+		*status = 0;
+		done = true;
+	} else if (osb->recovery_status < 0) {
+		*status = osb->recovery_status;
+		done = true;
+	}
+	spin_unlock(&osb->osb_lock);
+
+	return done;
+}
+
+int ocfs2_wait_for_recovery(struct ocfs2_super *osb)
+{
+	int status = 0;
+
+	wait_event(osb->recovery_event,
+		   ocfs2_recovery_wait_done(osb, &status));
+
+	return status;
 }
 
 /*
@@ -1481,6 +1505,8 @@ static int __ocfs2_recovery_thread(void *arg)
 	int *rm_quota = NULL;
 	int rm_quota_used = 0, i;
 	struct ocfs2_quota_recovery *qrec;
+	bool recovery_error = false;
+	u32 error_generation = 0;
 
 	/* Whether the quota supported. */
 	int quota_enabled = OCFS2_HAS_RO_COMPAT_FEATURE(osb->sb,
@@ -1555,6 +1581,11 @@ static int __ocfs2_recovery_thread(void *arg)
 				rm_quota[rm_quota_used++] = slot_num;
 		}
 
+		recovery_error = false;
+		spin_lock(&osb->osb_lock);
+		error_generation = osb->osb_error_generation;
+		spin_unlock(&osb->osb_lock);
+
 		status = ocfs2_recover_node(osb, node_num, slot_num);
 skip_recovery:
 		if (!status) {
@@ -1564,7 +1595,16 @@ static int __ocfs2_recovery_thread(void *arg)
 			     "Error %d recovering node %d on device (%u,%u)!\n",
 			     status, node_num,
 			     MAJOR(osb->sb->s_dev), MINOR(osb->sb->s_dev));
-			mlog(ML_ERROR, "Volume requires unmount.\n");
+			spin_lock(&osb->osb_lock);
+			recovery_error =
+				   error_generation != osb->osb_error_generation;
+			spin_unlock(&osb->osb_lock);
+
+			if (recovery_error) {
+				mlog(ML_ERROR, "Volume requires unmount.\n");
+				ocfs2_super_unlock(osb, 1);
+				goto bail;
+			}
 		}
 
 		spin_lock(&osb->osb_lock);
@@ -1607,6 +1647,11 @@ static int __ocfs2_recovery_thread(void *arg)
 		mutex_unlock(&osb->recovery_lock);
 		goto restart;
 	}
+	if (status < 0 && recovery_error) {
+		spin_lock(&osb->osb_lock);
+		osb->recovery_status = status;
+		spin_unlock(&osb->osb_lock);
+	}
 
 	ocfs2_free_replay_slots(osb);
 	osb->recovery_thread_task = NULL;
@@ -1624,22 +1669,27 @@ static int __ocfs2_recovery_thread(void *arg)
 void ocfs2_recovery_thread(struct ocfs2_super *osb, int node_num)
 {
 	int was_set = -1;
+	bool recovery_failed;
 
 	mutex_lock(&osb->recovery_lock);
+
+	spin_lock(&osb->osb_lock);
+	recovery_failed = osb->recovery_status < 0;
+	spin_unlock(&osb->osb_lock);
+
 	if (osb->recovery_state < OCFS2_REC_WANT_DISABLE)
 		was_set = ocfs2_recovery_map_set(osb, node_num);
 
 	trace_ocfs2_recovery_thread(node_num, osb->node_num,
 		osb->recovery_state, osb->recovery_thread_task, was_set);
 
-	if (osb->recovery_state >= OCFS2_REC_WANT_DISABLE)
-		goto out;
-
-	if (osb->recovery_thread_task)
+	if (osb->recovery_state >= OCFS2_REC_WANT_DISABLE ||
+	    recovery_failed || osb->recovery_thread_task)
 		goto out;
 
-	osb->recovery_thread_task =  kthread_run(__ocfs2_recovery_thread, osb,
-			"ocfs2rec-%s", osb->uuid_str);
+	osb->recovery_thread_task =
+		kthread_run(__ocfs2_recovery_thread, osb,
+			    "ocfs2rec-%s", osb->uuid_str);
 	if (IS_ERR(osb->recovery_thread_task)) {
 		mlog_errno((int)PTR_ERR(osb->recovery_thread_task));
 		osb->recovery_thread_task = NULL;
diff --git a/fs/ocfs2/journal.h b/fs/ocfs2/journal.h
index 4b52bf7b0..c8e4ad042 100644
--- a/fs/ocfs2/journal.h
+++ b/fs/ocfs2/journal.h
@@ -144,7 +144,7 @@ void ocfs2_orphan_scan_start(struct ocfs2_super *osb);
 void ocfs2_orphan_scan_stop(struct ocfs2_super *osb);
 
 void ocfs2_complete_recovery(struct work_struct *work);
-void ocfs2_wait_for_recovery(struct ocfs2_super *osb);
+int ocfs2_wait_for_recovery(struct ocfs2_super *osb);
 
 int ocfs2_recovery_init(struct ocfs2_super *osb);
 void ocfs2_recovery_stop(struct ocfs2_super *osb);
diff --git a/fs/ocfs2/ocfs2.h b/fs/ocfs2/ocfs2.h
index e3bb3cc0b..a965ce393 100644
--- a/fs/ocfs2/ocfs2.h
+++ b/fs/ocfs2/ocfs2.h
@@ -357,12 +357,14 @@ struct ocfs2_super
 	u32 s_feature_incompat;
 	u32 s_feature_ro_compat;
 
-	/* Protects s_next_generation, osb_flags and s_inode_steal_slot.
-	 * Could protect more on osb as it's very short lived.
+	/* Protects s_next_generation, osb_flags, osb_error_generation
+	 * and s_inode_steal_slot. Could protect more on osb as it's
+	 * very short lived.
 	 */
 	spinlock_t osb_lock;
 	u32 s_next_generation;
 	unsigned long osb_flags;
+	u32 osb_error_generation;
 	u16 s_inode_steal_slot;
 	u16 s_meta_steal_slot;
 	atomic_t s_num_inodes_stolen;
@@ -378,6 +380,7 @@ struct ocfs2_super
 	int s_sectsize_bits;
 	int s_clustersize;
 	int s_clustersize_bits;
+	int recovery_status;
 	unsigned int s_xattr_inline_size;
 
 	atomic_t vol_state;
diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index 0781c5cbd..d210325b7 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -2484,6 +2484,14 @@ static void ocfs2_delete_osb(struct ocfs2_super *osb)
 	memset(osb, 0, sizeof(struct ocfs2_super));
 }
 
+static void ocfs2_record_error(struct ocfs2_super *osb)
+{
+	spin_lock(&osb->osb_lock);
+	osb->osb_flags |= OCFS2_OSB_ERROR_FS;
+	osb->osb_error_generation++;
+	spin_unlock(&osb->osb_lock);
+}
+
 /* Depending on the mount option passed, perform one of the following:
  * Put OCFS2 into a readonly state (default)
  * Return EIO so that only the process errs
@@ -2495,7 +2503,7 @@ static int ocfs2_handle_error(struct super_block *sb)
 	struct ocfs2_super *osb = OCFS2_SB(sb);
 	int rv = 0;
 
-	ocfs2_set_osb_flag(osb, OCFS2_OSB_ERROR_FS);
+	ocfs2_record_error(osb);
 	pr_crit("On-disk corruption discovered. "
 		"Please run fsck.ocfs2 once the filesystem is unmounted.\n");
 
-- 
2.34.1

