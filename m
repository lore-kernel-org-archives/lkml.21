Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067638;
	b=kQu/z2AAGA5AtQpon0eLX/HKq2q/Xiul3QLvBmsGWu8pmqnwzYqC8e+kzyX4BvMSgHVg
	 rzpcMS8dX71WZchHuUi5pgWVzRwLKyV3MMlk1hBFnaZT9vgNdl0K3dKCqmJ9gbRbAib6K
	 KK771qJUWSuKPlZlqiYye39bAY6tabH5pWpTndIz7GJp7+Eq7WIyUNg8Ek8VTxTvcLnk7
	 vAjlPqMtxeFWs3RECybk71qBLvm+Q63ptldJIXSLw6YhBV5Gd8fOhEy4ZlQkMFxJKC++u
	 icT9bL1Kmw6Gzhkf00BaQ/IynC8uRI6ZTq7mtcO7hgNO8hMl/sKq7/59+N9dSG0pd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mBXa0hH3JI+x7ed7R08yDYcvOQLP+tXJDtWS1utlxeE=;
	b=gniy7z3DL4DjieNFbGhr9lb/gVpNZXPYF79j7p5b1eoJcrecNvo5O0acSwOECNlql3xV
	 pGFRHS3gFD9womiurqpJmTWhsBPX4vRdEL4/9Eer6LqO4B0m/lAS786TNSQInKFnfpf8n
	 nd7/hdQ/HlMnIU7WrKnu19KY3XCz9LMdsHnC2lX2vD85qH842KaO/1coo7As7p93Fue2i
	 cvjD+RX56ANZfULmzVLmqB3lfJRjDtNFxiq9Wvd14Sb6e0iTmWdn2tSRlbHvIqp7fwbtg
	 hwu6QQWQH1+PwWAj7pfBV/mO2UtwPMvXvQHWAyvBQ5/K8aIlDJVooUVjIgc+DCn08Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4EZBIOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83810606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4EZBIOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 684821F000D9;
	Wed, 23 Dec 2026 23:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067638;
	bh=mBXa0hH3JI+x7ed7R08yDYcvOQLP+tXJDtWS1utlxeE=;
	h=Date:From:To:Cc:Subject:References;
	b=A4EZBIOGwRS6/5VJU2qIMcdmdLblnufTJo+PebWBCBf7JQqibJIMgoDWxFPf5+n9i
	 EqW4jZsE3taQeTxnCY0vZYDMIyddH2a53N4m0uQh04qS/F/biSLlplZz6TN2OksaHf
	 l8U9DjwShBQliqYM5Wooak6TyYCJJzrGl1DuwmOAzPtKiHeXKeNP1cLumro5i0CW7G
	 cX+4T4zRq9eebdlM/LKyAXJtWP6YPGh1+t2gj0rvfYhgzUbJbGOuXP10WtHPWEkpyz
	 4vdw3z6FP3K3qx8/5yUCkxneH8AA1kfg5UaxtzFkirTcboL0bNqy7mR9PKc0ck5PfX
	 BRH72ekwlfJbQ==
Date: Thu, 24 Dec 2026 00:13:55 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] locking/futex for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758575.2122741.7558195792455683911.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest locking/futex branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-futex-20=
26-12-23

up to:  7e7e9aa97c23: futex/pi: Don't attach to tasks without MM


Updates for futexes:

  - Prevent attaching of a PI futex to a task without MM

    The futex code already refuses to attach a futex to a kernel thread,
    but user mode helper threads run without PF_KTHREAD set and initially
    have no MM. They acquire an MM later in exec().

    This allows a small window between the point where the user mode helper
    TID is visible and acquiring an MM in exec_mmap() where user space can
    attach a futex to such a task, which results in a NULL pointer
    dereference later when the futex state is cleaned up either in
    exec_mmap() before acquiring the new mm or on a fatal failure of the
    task before that point. Both end up in exec_pi_state_list() which tries
    to take a reference on the MM's private hash causing the NULL pointer
    fail.

    The underlying problem is not the lack of a NULL pointer check. The
    real issue is that a new task's futex state is inconsistent on
    fork(). It starts with FUTEX_STATE_OK, which is just a lie.

    Use a new state FUTEX_STATE_NOMM to start with, switch to
    FUTEX_STATE_OK only when the task acquires a MM and handle the NOMM
    case in the attachment code.

  - Various updates for the futex selftests


Thanks,

	tglx

------------------>
Andr=C3=A9 Almeida (1):
      futex: Skip test_futex_robust_unlock() if not supported

Karl Mehltretter (1):
      futex: Fix futex_do_wait() reference in kernel-doc

R=C3=A9nich Bon =C4=86iri=C4=87 (1):
      selftests/futex: Skip futex_requeue_pi on unprivileged thread creation

Sasha Levin (4):
      selftests/futex: Report failures of the functional subdirectory
      selftests/futex: Load atomic values before harness comparisons
      selftests/futex: Print tv_sec as long long
      selftests/rseq: Mark variables only some builds read as unused

Thomas Gleixner (1):
      futex/pi: Don't attach to tasks without MM


 include/linux/futex.h                              |  3 +-
 kernel/futex/core.c                                | 37 +++++++++++++++++++-=
--
 kernel/futex/pi.c                                  | 11 ++++++-
 kernel/futex/requeue.c                             |  2 +-
 tools/testing/selftests/futex/Makefile             | 32 ++++++++++++-------
 .../selftests/futex/functional/futex_requeue_pi.c  | 19 +++++++----
 .../functional/futex_requeue_pi_signal_restart.c   |  7 +++-
 .../selftests/futex/functional/robust_list.c       |  9 ++++--
 tools/testing/selftests/rseq/param_test.c          | 18 +++++------
 9 files changed, 101 insertions(+), 37 deletions(-)

diff --git a/include/linux/futex.h b/include/linux/futex.h
index a895d8c69d66..5cee821081f8 100644
--- a/include/linux/futex.h
+++ b/include/linux/futex.h
@@ -61,6 +61,7 @@ union futex_key {
=20
 #ifdef CONFIG_FUTEX
 enum {
+	FUTEX_STATE_NOMM,
 	FUTEX_STATE_OK,
 	FUTEX_STATE_EXITING,
 	FUTEX_STATE_DEAD,
@@ -70,7 +71,7 @@ static inline void futex_init_task(struct task_struct *tsk)
 {
 	memset(&tsk->futex, 0, sizeof(tsk->futex));
 	INIT_LIST_HEAD(&tsk->futex.pi_state_list);
-	tsk->futex.state =3D FUTEX_STATE_OK;
+	tsk->futex.state =3D tsk->mm ? FUTEX_STATE_OK : FUTEX_STATE_NOMM;
 	mutex_init(&tsk->futex.exit_mutex);
 }
=20
diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index a240638f69e5..adf512aa973b 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1549,6 +1549,25 @@ static void futex_cleanup_end(struct task_struct *tsk)
 	mutex_unlock(&tsk->futex.exit_mutex);
 }
=20
+/* This is safe lockless because all accessed state is thread local */
+static bool futex_exit_required(struct task_struct *tsk)
+{
+	switch (tsk->futex.state) {
+	case FUTEX_STATE_NOMM:
+		WARN_ON_ONCE(!list_empty(&tsk->futex.pi_state_list));
+		return false;
+	case FUTEX_STATE_OK:
+		return !WARN_ON_ONCE(!tsk->mm);
+	case FUTEX_STATE_EXITING:
+	case FUTEX_STATE_DEAD:
+		WARN_ON_ONCE(1);
+		return false;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+}
+
 /*
  * Invoked from mm_exit_exec_release() to cleanup the robust lists and pi st=
ate
  * of the outgoing task.
@@ -1564,9 +1583,17 @@ static void futex_cleanup_end(struct task_struct *tsk)
  *
  * After the task has switched to the new mm it sets it to
  * FUTEX_STATE_OK again in futex_exec_done().
+ *
+ * This also covers the case of a user mode helper, which starts with no MM =
and
+ * acquires a MM in exec(). The task's TID is visible to user space before t=
hat
+ * point, so user space could attach a PI futex to the task. That's prevente=
d in
+ * attach_to_pi_owner() due to their initial tsk::futex::state =3D=3D FUTEX_=
STATE_NOMM.
  */
 void futex_exit_exec_release(struct task_struct *tsk)
 {
+	if (!futex_exit_required(tsk))
+		return;
+
 	futex_cleanup_begin(tsk);
 	futex_cleanup(tsk);
 	futex_cleanup_end(tsk);
@@ -1581,11 +1608,13 @@ void futex_exec_done(struct task_struct *tsk)
 	 * This store does not have to take tsk::futex::exit_mutex because the
 	 * phase where waiters block on it during state FUTEX_STATE_EXITING has
 	 * been finished when futex_cleanup_end() set the state to
-	 * FUTEX_STATE_DEAD.
+	 * FUTEX_STATE_DEAD. The same applies to (user mode helper) tasks which
+	 * started with FUTEX_STATE_NOMM.
 	 *
-	 * This transitions back from FUTEX_STATE_DEAD to FUTEX_STATE_OK. The
-	 * ordering guarantee required here is that the previous store to
-	 * tsk::mm in the calling code cannot be reordered against this store.
+	 * This transitions from FUTEX_STATE_DEAD or FUTEX_STATE_NOMM to
+	 * FUTEX_STATE_OK. The ordering guarantee required here is that the
+	 * previous store to tsk::mm in the calling code cannot be reordered
+	 * against this store.
 	 */
 	guard(raw_spinlock_irq)(&tsk->pi_lock);
 	tsk->futex.state =3D FUTEX_STATE_OK;
diff --git a/kernel/futex/pi.c b/kernel/futex/pi.c
index 98f1b962e59a..ae44d5eef282 100644
--- a/kernel/futex/pi.c
+++ b/kernel/futex/pi.c
@@ -508,7 +508,16 @@ static int attach_to_pi_owner(u32 __user *uaddr, u32 uva=
l, union futex_key *key,
 			return -EBUSY;
 		}
=20
-		int ret =3D handle_exit_race(uaddr, uval);
+		int ret;
+		/*
+		 * futex::state is FUTEX_STATE_NOMM when a task starts without a
+		 * MM. Only user mode helpers should reach this point because
+		 * they do not have PF_KTHREAD set.
+		 */
+		if (p->futex.state =3D=3D FUTEX_STATE_NOMM)
+			ret =3D -EPERM;
+		else
+			ret =3D handle_exit_race(uaddr, uval);
=20
 		raw_spin_unlock_irq(&p->pi_lock);
 		put_task_struct(p);
diff --git a/kernel/futex/requeue.c b/kernel/futex/requeue.c
index 842d852302dd..77d837be978e 100644
--- a/kernel/futex/requeue.c
+++ b/kernel/futex/requeue.c
@@ -768,7 +768,7 @@ int handle_early_requeue_pi_wakeup(struct futex_hash_buck=
et *hb,
  * without one, the pi logic would not know which task to boost/deboost, if
  * there was a need to.
  *
- * We call schedule in futex_wait_queue() when we enqueue and return there
+ * We call schedule in futex_do_wait() when we enqueue and return there
  * via the following--
  * 1) wakeup on uaddr2 after an atomic lock acquisition by futex_requeue()
  * 2) wakeup on uaddr2 after a requeue
diff --git a/tools/testing/selftests/futex/Makefile b/tools/testing/selftests=
/futex/Makefile
index 78ab2cd111f6..d6923775b8d4 100644
--- a/tools/testing/selftests/futex/Makefile
+++ b/tools/testing/selftests/futex/Makefile
@@ -4,26 +4,36 @@ SUBDIRS :=3D functional
 TEST_PROGS :=3D run.sh
=20
 include ../lib.mk
+include $(selfdir)/build_report.mk
=20
 all:
-	@for DIR in $(SUBDIRS); do		\
-		BUILD_TARGET=3D$(OUTPUT)/$$DIR;	\
-		mkdir $$BUILD_TARGET  -p;	\
-		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$DIR $@;\
-		if [ -e $$DIR/$(TEST_PROGS) ]; then \
-			rsync -a $$DIR/$(TEST_PROGS) $$BUILD_TARGET/; \
-		fi \
-	done
+	@ret=3D$(if $(SUBDIRS),1,0); for DIR in $(SUBDIRS); do	\
+		BUILD_TARGET=3D$(OUTPUT)/$$DIR;			\
+		mkdir -p $$BUILD_TARGET &&			\
+		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$DIR $@;	\
+		status=3D$$?;					\
+		if [ -e $$DIR/$(TEST_PROGS) ]; then		\
+			rsync -a $$DIR/$(TEST_PROGS) $$BUILD_TARGET/ || \
+				[ $$status -ne 0 ] || status=3D1;	\
+		fi;						\
+		$(call ksft_record_build_status,all,futex/$$DIR); \
+		$(if $(FORCE_TARGETS),[ $$status -eq 0 ] || exit $$status;) \
+		[ $$status -eq 0 ] && ret=3D0;			\
+	done; exit $$ret
=20
 override define INSTALL_RULE
 	mkdir -p $(INSTALL_PATH)
 	install -t $(INSTALL_PATH) $(TEST_PROGS) $(TEST_PROGS_EXTENDED) $(TEST_FILE=
S)
=20
-	@for SUBDIR in $(SUBDIRS); do \
+	@ret=3D$(if $(SUBDIRS),1,0); for SUBDIR in $(SUBDIRS); do \
 		BUILD_TARGET=3D$(OUTPUT)/$$SUBDIR;	\
-		mkdir $$BUILD_TARGET  -p;	\
+		mkdir -p $$BUILD_TARGET &&		\
 		$(MAKE) OUTPUT=3D$$BUILD_TARGET -C $$SUBDIR INSTALL_PATH=3D$(INSTALL_PATH)=
/$$SUBDIR install; \
-	done;
+		status=3D$$?;				\
+		$(call ksft_record_build_status,install,futex/$$SUBDIR); \
+		$(if $(FORCE_TARGETS),[ $$status -eq 0 ] || exit $$status;) \
+		[ $$status -eq 0 ] && ret=3D0;		\
+	done; exit $$ret
 endef
=20
 override define CLEAN
diff --git a/tools/testing/selftests/futex/functional/futex_requeue_pi.c b/to=
ols/testing/selftests/futex/functional/futex_requeue_pi.c
index 65326cbef3a4..4bc721ec9dc4 100644
--- a/tools/testing/selftests/futex/functional/futex_requeue_pi.c
+++ b/tools/testing/selftests/futex/functional/futex_requeue_pi.c
@@ -143,6 +143,10 @@ int create_rt_thread(struct __test_metadata *_metadata, =
pthread_t *pth, void*(*f
 		TH_LOG("pthread_attr_setschedparam failed");
=20
 	ret =3D pthread_create(pth, &attr, func, arg);
+	if (ret =3D=3D EPERM) {
+		SKIP(return -EPERM,
+		     "pthread_create failed with EPERM, need CAP_SYS_NICE for SCHED_FIFO");
+	}
 	ASSERT_EQ(ret, 0)
 		TH_LOG("pthread_create failed");
=20
@@ -348,7 +352,7 @@ TEST_F(args, futex_requeue_pi)
 		secs =3D (ts.tv_nsec + timeout_ns) / 1000000000;
 		ts.tv_nsec =3D ((int64_t)ts.tv_nsec + timeout_ns) % 1000000000;
 		ts.tv_sec +=3D secs;
-		TH_LOG("ts.tv_sec  =3D %ld", ts.tv_sec);
+		TH_LOG("ts.tv_sec  =3D %lld", (long long)ts.tv_sec);
 		TH_LOG("ts.tv_nsec =3D %ld", ts.tv_nsec);
 		tsp =3D &ts;
 	}
@@ -358,8 +362,9 @@ TEST_F(args, futex_requeue_pi)
=20
 	if (third_party_owner) {
 		blocker_arg._metadata =3D _metadata;
-		create_rt_thread(_metadata, &blocker, third_party_blocker,
-				 (void *)&blocker_arg, SCHED_FIFO, 1);
+		if (create_rt_thread(_metadata, &blocker, third_party_blocker,
+				     (void *)&blocker_arg, SCHED_FIFO, 1))
+			return;
 	}
=20
 	atomic_set(&waiters_woken, 0);
@@ -368,12 +373,14 @@ TEST_F(args, futex_requeue_pi)
 		args[i].id =3D i;
 		args[i].timeout =3D tsp;
 		TH_LOG("Starting thread %d", i);
-		create_rt_thread(_metadata, &waiter[i], waiterfn, (void *)&args[i],
-				 SCHED_FIFO, 1);
+		if (create_rt_thread(_metadata, &waiter[i], waiterfn, (void *)&args[i],
+				     SCHED_FIFO, 1))
+			return;
 	}
 	waker_arg._metadata =3D _metadata;
 	waker_arg.lock =3D lock;
-	create_rt_thread(_metadata, &waker, wakerfn, (void *)&waker_arg, SCHED_FIFO=
, 1);
+	if (create_rt_thread(_metadata, &waker, wakerfn, (void *)&waker_arg, SCHED_=
FIFO, 1))
+		return;
=20
 	/* Wait for threads to finish */
 	/* Store the first error or failure encountered in waiter_ret */
diff --git a/tools/testing/selftests/futex/functional/futex_requeue_pi_signal=
_restart.c b/tools/testing/selftests/futex/functional/futex_requeue_pi_signal=
_restart.c
index 4933612a7b55..69de80790bbd 100644
--- a/tools/testing/selftests/futex/functional/futex_requeue_pi_signal_restar=
t.c
+++ b/tools/testing/selftests/futex/functional/futex_requeue_pi_signal_restar=
t.c
@@ -61,6 +61,10 @@ int create_rt_thread(struct __test_metadata *_metadata, pt=
hread_t *pth, void*(*f
 		TH_LOG("pthread_attr_setschedparam failed");
=20
 	ret =3D pthread_create(pth, &attr, func, arg);
+	if (ret =3D=3D EPERM) {
+		SKIP(return -EPERM,
+		     "pthread_create failed with EPERM, need CAP_SYS_NICE for SCHED_FIFO");
+	}
 	ASSERT_EQ(ret, 0)
 		TH_LOG("pthread_create failed");
=20
@@ -111,7 +115,8 @@ TEST(futex_requeue_pi_signal_restart)
=20
 	TH_LOG("m1:f2: %x", f2);
 	TH_LOG("Creating waiter");
-	create_rt_thread(_metadata, &waiter, waiterfn, _metadata, SCHED_FIFO, 1);
+	if (create_rt_thread(_metadata, &waiter, waiterfn, _metadata, SCHED_FIFO, 1=
))
+		return;
=20
 	TH_LOG("Calling FUTEX_LOCK_PI on f2=3D%x @ %p", f2, &f2);
 	TH_LOG("m2:f2: %x", f2);
diff --git a/tools/testing/selftests/futex/functional/robust_list.c b/tools/t=
esting/selftests/futex/functional/robust_list.c
index 87217c549361..5076a685ba97 100644
--- a/tools/testing/selftests/futex/functional/robust_list.c
+++ b/tools/testing/selftests/futex/functional/robust_list.c
@@ -669,7 +669,7 @@ TEST_F(vdso_unlock, test_robust_try_unlock_uncontended)
 	ret =3D self->vdso(futex, tid, &head.list_op_pending);
=20
 	ASSERT_EQ(ret, tid);
-	ASSERT_EQ(*futex, 0);
+	ASSERT_EQ(atomic_load(futex), 0);
=20
 	/* Check only the lower 32 bits for the 32-bit entry point */
 	if (variant->is_32) {
@@ -709,7 +709,7 @@ TEST_F(vdso_unlock, test_robust_try_unlock_contended)
 	ret =3D self->vdso(futex, tid, &head.list_op_pending);
=20
 	ASSERT_EQ(ret, tid | FUTEX_WAITERS);
-	ASSERT_EQ(*futex, tid | FUTEX_WAITERS);
+	ASSERT_EQ(atomic_load(futex), tid | FUTEX_WAITERS);
 	ASSERT_EQ(head.list_op_pending, &lock.list);
 }
=20
@@ -792,8 +792,11 @@ TEST_F(futex_op, test_futex_robust_unlock)
 	ret =3D sys_futex_robust_unlock(futex, FUTEX_ROBUST_UNLOCK | variant->op, t=
id,
 				      &head.list_op_pending, variant->val3);
=20
+	if (ret =3D=3D -1 && errno =3D=3D ENOSYS)
+		SKIP(return, "No support for FUTEX_ROBUST_UNLOCK");
+
 	ASSERT_EQ(ret, 0);
-	ASSERT_EQ(*futex, 0);
+	ASSERT_EQ(atomic_load(futex), 0);
=20
 	if (variant->op & FUTEX_ROBUST_LIST32) {
 		exp =3D (uint64_t)(unsigned long)&lock.list;
diff --git a/tools/testing/selftests/rseq/param_test.c b/tools/testing/selfte=
sts/rseq/param_test.c
index e1e98dbabe4b..d40f60f62c9e 100644
--- a/tools/testing/selftests/rseq/param_test.c
+++ b/tools/testing/selftests/rseq/param_test.c
@@ -26,22 +26,22 @@ static inline pid_t rseq_gettid(void)
 #define NR_INJECT	9
 static int loop_cnt[NR_INJECT + 1];
=20
-static int loop_cnt_1 asm("asm_loop_cnt_1") __attribute__((used));
-static int loop_cnt_2 asm("asm_loop_cnt_2") __attribute__((used));
-static int loop_cnt_3 asm("asm_loop_cnt_3") __attribute__((used));
-static int loop_cnt_4 asm("asm_loop_cnt_4") __attribute__((used));
-static int loop_cnt_5 asm("asm_loop_cnt_5") __attribute__((used));
-static int loop_cnt_6 asm("asm_loop_cnt_6") __attribute__((used));
+static int loop_cnt_1 asm("asm_loop_cnt_1") __attribute__((used, unused));
+static int loop_cnt_2 asm("asm_loop_cnt_2") __attribute__((used, unused));
+static int loop_cnt_3 asm("asm_loop_cnt_3") __attribute__((used, unused));
+static int loop_cnt_4 asm("asm_loop_cnt_4") __attribute__((used, unused));
+static int loop_cnt_5 asm("asm_loop_cnt_5") __attribute__((used, unused));
+static int loop_cnt_6 asm("asm_loop_cnt_6") __attribute__((used, unused));
=20
-static int opt_modulo, verbose;
+static int opt_modulo, verbose __attribute__((unused));
=20
-static int opt_yield, opt_signal, opt_sleep,
+static int opt_yield, opt_signal __attribute__((unused)), opt_sleep,
 		opt_disable_rseq, opt_threads =3D 200,
 		opt_disable_mod =3D 0, opt_test =3D 's';
 static bool opt_rseq_legacy;
 static long long opt_reps =3D 5000;
=20
-static __thread __attribute__((tls_model("initial-exec")))
+static __thread __attribute__((tls_model("initial-exec"), unused))
 unsigned int signals_delivered;
=20
 #ifndef BENCHMARK

