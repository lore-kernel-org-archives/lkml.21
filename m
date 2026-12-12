Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061436;
	b=4Dt5cF6TlO8TBOR379BEfjEwO1khvdinx5KNK0Rnka+XxnqjJapkW5CPwV+AF9LpVd3H
	 xfHDlO5NwsL8pNWnZcnIIiTXuNYaZy0uKwlNVeeuP9BJMkM0IPPUFBHT3WrEP14h3+ptT
	 9ZPw7oxw64yyjG9gExlg6JT2TVWOeGoyTLO73xmWtztj3BgfBLHcyumqiieuSGokEXM6a
	 UoWUqmphFgcgZ2RygaySGmi01/ftCNPVZjsQuEJmQ0DuDsvqP+uwMJw7e6yqgHWPoSMZA
	 kq2zEFuIb6hw4ICbus7SpEMrtHiK94872zYjuL+83M82z/LXY6mezE2Jp6wYh/2MDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061436;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=+X94KkuKkFQy5ebYnoV35DNwYfOb1UtFWwQ6utvOS7o=;
	b=KO6n7G4xxV840SONWYe9cELgnkDJwszcsbqG+65hRoUm0GPDrdLInL198p2tIHptBwqr
	 c3fM27lf/IxSFwsIzG0NvMK1myX/Qk69MZCmtAZ4nP0gESAnbSuOGK8gZRmNfx1WMQ+Et
	 iC9KmIYy1SaNtIrN54omuUvsE/s/KTRav5o9qm/yVPddGlVY+GMWai5oUnfijYZLfi8gU
	 g4wX6WsG79IfvdhOEJPrjBECnilvOy8J/p/2HNYOHTmUiGC4Zpt+majuZc1C2OAzyfN0+
	 mA8lSDD2PMlbS10XWiS239UxUrU/qacjUNY7ZWw/v7yGzuNXRSVg2fsAMk5Nqhy2taA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GGi7ukI1;
	arc=none smtp.remote-ip=198.54.127.165
Received: from out-2z4y-a165.jellyfish.systems (out-2z4y-a165.jellyfish.systems [198.54.127.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C208D606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C208D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GGi7ukI1
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmdjG6cn7z8sWS;
	Sat, 12 Dec 2026 07:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797061415;
	bh=+X94KkuKkFQy5ebYnoV35DNwYfOb1UtFWwQ6utvOS7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GGi7ukI1HOf5xz+atDf5Z9p5CDdqIK2gRx8khL2KG8AKzJfYHc8lr/AkcmqPb/0Xq
	 0UBX0yfAdAUfmBqHMahPSD+0sWsrz9P+Z2tedCU+BqDDyjC+gULdvC7jZjTMi//7CO
	 t6oYmkXzC3QdMFXE+Q9k7Ge6ARDtw7DNyj0YJvf+QXiMsn18RMehySRJAV0+kcySZ0
	 LYDzEi98Jpkx5nwcbQOfxWBDdQX6XBWgZYRQ5sNI0YtnlKFEbkivVaUOAWx3Q7lv6K
	 bp78pvlRIvdFWGxOeUMySsCIbX5wAhkw+Ylmfch948pn62fxH3fQxT7Cg68G2xtEj3
	 IUsQWQDfIFtDA==
From: Tianyi Chen <hi@tychen.cc>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Ben Segall <bsegall@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Chuck Lever <cel@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH 2/2] filelock: Hint at a throttled flock acquirer on LOCK_NB conflicts
Date: Sat, 12 Dec 2026 16:43:08 +0900
Message-ID: <20261212074308.558818-3-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212074308.558818-1-hi@tychen.cc>
References: <20261212074308.558818-1-hi@tychen.cc>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

A failed LOCK_NB request never queues behind the conflicting lock.
Use the conflict itself to request an advance for the group of the
thread that acquired an exclusive flock.

Record a pid reference and the original fd for generic flock(2)
acquisitions while the feature is in use. Check that the fd still
refers to the locked file. This rules out a parent that closed its
copy after fork, but not a shared description whose eventual unlock
will come from another thread.

Make the decision under flc_lock and allow one successful hint per
acquisition. Return unused runtime on disposal of the lock, not when
the acquirer sleeps: it may block on I/O before unlocking.

This prototype and the tests were developed with coding assistants.

Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
After fork, the parent closed its fd and the child kept the lock.
The parent's group got no advances in three runs. In a separate test
a writer held the lock for 15 seconds without releasing it. Its group
got one advance per run despite over 26,000 retries each time.

The hook takes the task and runqueue locks in turn under flc_lock.
That keeps the decision ordered against unlock, but adds work under
the inode lock. A 30 s lockdep run with concurrent quota changes
reported no warnings.

 fs/locks.c               | 69 ++++++++++++++++++++++++++++++++++++++--
 include/linux/filelock.h |  7 ++++
 2 files changed, 74 insertions(+), 2 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fce..9010d06d9 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -63,6 +63,7 @@
 #include <linux/hashtable.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
+#include <linux/sched/task.h>
 
 #define CREATE_TRACE_POINTS
 #include <trace/events/filelock.h>
@@ -1123,6 +1124,67 @@ static bool posix_locks_deadlock(struct file_lock *caller_fl,
 	return false;
 }
 
+#ifdef CONFIG_CFS_BANDWIDTH
+static void flock_copy_hint(struct file_lock *dst, struct file_lock *src)
+{
+	dst->fl_u.flock = src->fl_u.flock;
+	get_pid(dst->fl_u.flock.pid);
+}
+
+static void flock_drop_hint(struct file_lock *fl)
+{
+	if (fl->fl_u.flock.cookie)
+		sched_end_lock_advance(fl->fl_u.flock.cookie);
+	put_pid(fl->fl_u.flock.pid);
+}
+
+static const struct file_lock_operations flock_hint_ops = {
+	.fl_copy_lock = flock_copy_hint,
+	.fl_release_private = flock_drop_hint,
+};
+
+static void flock_set_hint(struct file_lock *fl, unsigned int fd)
+{
+	if (!static_branch_unlikely(&sched_lock_advance) ||
+	    fl->c.flc_type != F_WRLCK)
+		return;
+
+	fl->fl_ops = &flock_hint_ops;
+	fl->fl_u.flock.pid = get_pid(task_pid(current));
+	fl->fl_u.flock.fd = fd;
+}
+
+/*
+ * Serialize the decision with lock removal. The acquiring thread is
+ * only a hint: the file description may have been shared or passed on.
+ * Skip it if the original descriptor no longer refers to this file.
+ */
+static void flock_try_advance(struct file_lock *fl, unsigned int flags)
+{
+	struct task_struct *p;
+	struct file *file;
+
+	if (!static_branch_unlikely(&sched_lock_advance) ||
+	    (flags & (FL_ACCESS | FL_SLEEP)) || fl->fl_ops != &flock_hint_ops ||
+	    fl->fl_u.flock.cookie)
+		return;
+
+	guard(rcu)();
+	p = pid_task(fl->fl_u.flock.pid, PIDTYPE_PID);
+	if (!p)
+		return;
+
+	task_lock(p);
+	file = p->files ? files_lookup_fd_raw(p->files, fl->fl_u.flock.fd) : NULL;
+	task_unlock(p);
+	if (file == fl->c.flc_file)
+		fl->fl_u.flock.cookie = sched_try_lock_advance(p);
+}
+#else
+static inline void flock_set_hint(struct file_lock *fl, unsigned int fd) { }
+static inline void flock_try_advance(struct file_lock *fl, unsigned int flags) { }
+#endif
+
 /* Try to create a FLOCK lock on filp. We always insert new FLOCK locks
  * after any leases, but before any posix locks.
  *
@@ -1177,6 +1239,7 @@ static int flock_lock_inode(struct inode *inode, struct file_lock *request)
 	list_for_each_entry(fl, &ctx->flc_flock, c.flc_list) {
 		if (!flock_locks_conflict(&request->c, &fl->c))
 			continue;
+		flock_try_advance(fl, request->c.flc_flags);
 		error = -EAGAIN;
 		if (!(request->c.flc_flags & FL_SLEEP))
 			goto out;
@@ -2316,12 +2379,14 @@ SYSCALL_DEFINE2(flock, unsigned int, fd, unsigned int, cmd)
 	if (can_sleep)
 		fl.c.flc_flags |= FL_SLEEP;
 
-	if (fd_file(f)->f_op->flock)
+	if (fd_file(f)->f_op->flock) {
 		error = fd_file(f)->f_op->flock(fd_file(f),
 					    (can_sleep) ? F_SETLKW : F_SETLK,
 					    &fl);
-	else
+	} else {
+		flock_set_hint(&fl, fd);
 		error = locks_lock_file_wait(fd_file(f), &fl);
+	}
 
 	locks_release_private(&fl);
 	return error;
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319..472b4b5ab 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -131,6 +131,13 @@ struct file_lock {
 	const struct file_lock_operations *fl_ops;	/* Callbacks for filesystems */
 	const struct lock_manager_operations *fl_lmops;	/* Callbacks for lockmanagers */
 	union {
+#ifdef CONFIG_CFS_BANDWIDTH
+		struct {
+			struct pid *pid;
+			unsigned int fd;
+			u64 cookie;
+		} flock;
+#endif
 		struct nfs_lock_info	nfs_fl;
 		struct nfs4_lock_info	nfs4_fl;
 		struct {
-- 
2.56.1

