Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067619;
	b=M7SE6ajTx+ULMIMeoHhYbadvUlr0XIgsCDrC7aGrRqCWaC6Y79qPvMocEMRH6a0bN4DE
	 qbzqLHoqXQ8IZ0mzd+5/DiYT6WKBNUYMEaOkh0tislu5hNz4dortdoDdMiks8GpZMKzfo
	 5GI0NlkSSC6Z3kUjTuodLOdlSzOLjzJN4YKTI53C6oFpkoJd//v3qOvNgtfQv865RjPAx
	 hxwoAbRvT5vi7SoR+EfUm5io6Yi6rdL+SJTMHZ+fLhe6nBfBwAfV5CMEgAAGJyrSOnXH6
	 Cbb2DfKVXLb0XddYhi6RLemzEOG0Swk0c/LrH+hz8Q8CIPIu19zEhMvXyNQgfoQsnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zUi63M+vK2Oq5luuChuWDjUJhdsHkIcNY8Wsj+XumVs=;
	b=GQB0ZeHcpBqqkfx29GAyrGKcILircIBl13B80kOa8qZbSDlkUrpNcMSElXfNp9C+xxpq
	 cKJvZ77TZCh7FwTD/DcGuzBoGDzMDw7Z4Pzag+NiX1FkIsckjlsuWX79eP//OwcXVrCTU
	 mRWi728UQDsmt37ue6rH37Hiwqs2+2cRSWi9V2anchgx55n0JFJHqo+hFboDgaqMNMbDa
	 l/nP+LD9ujS3cLrtb1hXvfAB9aZ98RBJF0VTJ8ajMR2ldDURnJirU62fyag6TxJZMImGY
	 OUPu8xsHUDD9cRyHlbPsuUWWaCHEQQgKstbTZ/AEaXsj/MjbKa9henFCpXwRGoQ/wRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/hLuLQR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D5B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/hLuLQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722D31F000D9;
	Wed, 23 Dec 2026 23:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067619;
	bh=zUi63M+vK2Oq5luuChuWDjUJhdsHkIcNY8Wsj+XumVs=;
	h=Date:From:To:Cc:Subject;
	b=m/hLuLQRamd3IqJPI//OPLshxq+uCylt+R7kFWkW7Cp57rmn09/pvTsQdRMsRETYE
	 kZnXz9dJ+8sRuVNjOyYyEv6Wq1YAhO1DUObjn6PlmNNFCSEInUMH6hDmNpQ30zSYyw
	 80PlCKqlVYrlhuF3/6PDQIarWW0hJ//bddWUSWhiJHTagD1PI8uCCYjz0479qP1XO9
	 HmReu3RRQ2rvygk1JoTSv8Q7uCe5MyTqqhp0WvBpE99iGnp0bDbMPzNCNqekc8a4V8
	 DfC+lBa7725xf+VJJbOrm88nvYUfGWPxpe3teCS6V5DCORmXascWMfPUeMi9rC9e8f
	 aNRa7n+3okGJA==
Date: Thu, 24 Dec 2026 00:13:34 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] core/rseq for v7.5-rc1
Message-ID: <179806758089.2122741.8623621352650262847.tglx@fw13>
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

please pull the latest core/rseq branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-rseq-2026-1=
2-23

up to:  ea26f18f2b1a: selftests/rseq: Test the concurrency IDs after clone3()=
 into a wider cpuset


A set of updates for restartable sequences:

  - Clear the stale yield state when starting a new time slice.

    The state can be stale when a tracer aborted the syscall so that the
    state was not consumed. This results in a wrong state for the next
    slice. Also document the validity of the rseq_sched_yield() syscall
    result clearly.

  - Plug MMCID corner cases related to exec() which can lead to CID space
    exhaustion.

    On exec() the exec()'ing task removes itself from CID management early
    and rejoins before returning. In the success case this is correct, but
    the rejoin can fail when exec() fails before all other tasks have been
    torn down.

    Cure this by moving the leave/join invocations into exec_mmap(). At
    this point the process is single threaded and the join on the new MM is
    uncontended. Any failure within exec_mmap() is fatal, so there is no
    way that the task can go back to user space without a valid CID.

  - Make the MMCID affinity management more robust

    The allowed CPUs mask of a MM CID space is set when the MM CID is
    initialized. The new task becomes visible before it joins the MMCID
    management, so any affinity change between those two points is ignored.

    Cure this by accounting the allowed CPUs of each task when it joins the
    MMCID management.

  - Serialize joins and exits of MMCID management against concurrent
    affinity changes.

    This plugs a race window in exec() when the exec()'ing tassk switches
    to the new MM, but a concurrent affinity change has a pointer to the
    old MM which can be freed before the MM CID affinity operations
    dereference it.
   =20
    Prevent this by serializing joins and exits against affinity operations
    with task::pi_lock. That's a harmless extra lock operation which is
    un-contended in the vast majority of cases, but reliably prevents the
    UAF.

  - Exclude user workers from MM CID management

    User workers never leave the kernel, but currently consume a
    CID. That's a pointless exercise and can force the process into the
    less efficient per CPU mode for no value.

  - Update the self tests to cover the above issues

  - Fix some minor build issues in the self tests

Thanks,

	tglx

------------------>
Mathieu Desnoyers (13):
      sched/mmcid: Move the execve() hooks into exec_mmap()
      sched/mmcid: Add the allowed CPUs of each joining task to the mm
      sched/mmcid: Serialize joins and exits with affinity changes by pi_lock
      sched/mmcid: Give no concurrency ID to user workers
      selftests/rseq: Test the concurrency ID after a failed execve
      selftests/rseq: Test the concurrency IDs across ownership mode switches
      selftests/rseq: Test the upper bound of the concurrency IDs
      selftests/rseq: Test an affinity change by another process during execve
      selftests/rseq: Test the concurrency IDs after the affinity is widened
      selftests/rseq: Test two race windows of the concurrency ID mode switch=
es
      selftests/rseq: Test the last user after an affinity change during exec=
ve
      selftests/rseq: Test the concurrency IDs with an io_uring SQPOLL thread
      selftests/rseq: Test the concurrency IDs after clone3() into a wider cp=
uset

Sasha Levin (3):
      selftests/rseq: Depend on librseq.so only
      selftests/rseq: Avoid an ordered comparison of function pointers
      selftests/rseq: Select only implemented architecture variants

Shawn Shao (1):
      rseq: Clear stale yield state on slice grant


 Documentation/userspace-api/rseq.rst               |   6 +
 fs/exec.c                                          |  14 +-
 include/linux/mm_types.h                           |   9 +-
 include/linux/rseq_entry.h                         |   2 +
 kernel/fork.c                                      |   2 +-
 kernel/sched/core.c                                | 106 ++-
 tools/testing/selftests/rseq/.gitignore            |   5 +
 tools/testing/selftests/rseq/Makefile              |  45 +-
 tools/testing/selftests/rseq/legacy_check.c        |   2 +-
 tools/testing/selftests/rseq/mm_cid_bound_test.c   | 932 +++++++++++++++++++=
++
 .../selftests/rseq/mm_cid_exec_affinity_test.c     | 288 +++++++
 tools/testing/selftests/rseq/mm_cid_execve_test.c  | 618 ++++++++++++++
 .../selftests/rseq/mm_cid_transition_test.c        | 388 +++++++++
 tools/testing/selftests/rseq/mm_cid_window_test.c  | 525 ++++++++++++
 14 files changed, 2891 insertions(+), 51 deletions(-)
 create mode 100644 tools/testing/selftests/rseq/mm_cid_bound_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_execve_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_transition_test.c
 create mode 100644 tools/testing/selftests/rseq/mm_cid_window_test.c

diff --git a/Documentation/userspace-api/rseq.rst b/Documentation/userspace-a=
pi/rseq.rst
index 8549a6c61531..42b6e3a4690f 100644
--- a/Documentation/userspace-api/rseq.rst
+++ b/Documentation/userspace-api/rseq.rst
@@ -191,6 +191,12 @@ leaving the critical section to relinquish the CPU. The =
kernel enforces
 this by arming a timer to prevent misbehaving userspace from abusing this
 mechanism.
=20
+The return value from ``rseq_slice_yield(2)`` is only valid when the
+syscall follows userspace observing the granted bit set at the end of the
+corresponding critical section. A call outside this sequence is invalid;
+its return value is undefined and must not be used to determine the result
+of an earlier or unrelated time slice extension request.
+
 If both the request bit and the granted bit are false when leaving the
 critical section, then this indicates that a grant was revoked and no
 further action is required by userspace.
diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..20dea1509726 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -858,6 +858,15 @@ static int exec_mmap(struct linux_binprm *bprm)
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
=20
+	/*
+	 * The below lock acquisitions can only fail due to a SIGKILL. In
+	 * that case the task will die and even PTRACE won't be able to
+	 * resurrect it. So this is the safest place to leave MM CID
+	 * management as there is no way that this will go back to user
+	 * space.
+	 */
+	sched_mm_cid_before_execve(current);
+
 	ret =3D down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
 		return ret;
@@ -883,7 +892,6 @@ static int exec_mmap(struct linux_binprm *bprm)
 	tsk->active_mm =3D mm;
 	tsk->mm =3D mm;
 	sched_cache_exec_mmap(tsk, mm);
-	mm_init_cid(mm, tsk);
 	exec_state =3D task_exec_state_replace(tsk, exec_state);
 	/*
 	 * This prevents preemption while active_mm is being loaded and
@@ -908,6 +916,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	} else {
 		mmdrop_lazy_tlb(active_mm);
 	}
+	sched_mm_cid_after_execve(current);
 	futex_exec_done(tsk);
 	return 0;
 }
@@ -1853,7 +1862,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve =3D 1;
-	sched_mm_cid_before_execve(current);
=20
 	sched_exec();
=20
@@ -1866,7 +1874,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
=20
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve =3D 0;
@@ -1885,7 +1892,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
=20
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve =3D 0;
=20
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e..d8652f169716 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1624,14 +1624,14 @@ static inline unsigned long *mm_cidmask(struct mm_str=
uct *mm)
 	return (unsigned long *)cid_bitmap;
 }
=20
-void mm_init_cid(struct mm_struct *mm, struct task_struct *p);
+void mm_init_cid(struct mm_struct *mm);
=20
-static inline int mm_alloc_cid_noprof(struct mm_struct *mm, struct task_stru=
ct *p)
+static inline int mm_alloc_cid_noprof(struct mm_struct *mm)
 {
 	mm->mm_cid.pcpu =3D alloc_percpu_noprof(struct mm_cid_pcpu);
 	if (!mm->mm_cid.pcpu)
 		return -ENOMEM;
-	mm_init_cid(mm, p);
+	mm_init_cid(mm);
 	return 0;
 }
 # define mm_alloc_cid(...)	alloc_hooks(mm_alloc_cid_noprof(__VA_ARGS__))
@@ -1651,8 +1651,7 @@ static inline unsigned int mm_cid_size(void)
 /* Use 2 * NR_CPUS as worse case for static allocation. */
 # define MM_CID_STATIC_SIZE	(2 * sizeof(cpumask_t))
 #else /* CONFIG_SCHED_MM_CID */
-static inline void mm_init_cid(struct mm_struct *mm, struct task_struct *p) =
{ }
-static inline int mm_alloc_cid(struct mm_struct *mm, struct task_struct *p) =
{ return 0; }
+static inline int mm_alloc_cid(struct mm_struct *mm) { return 0; }
 static inline void mm_destroy_cid(struct mm_struct *mm) { }
 static inline unsigned int mm_cid_size(void)
 {
diff --git a/include/linux/rseq_entry.h b/include/linux/rseq_entry.h
index 31ce349ed42c..7806fd8c51bd 100644
--- a/include/linux/rseq_entry.h
+++ b/include/linux/rseq_entry.h
@@ -174,6 +174,8 @@ static __always_inline bool __rseq_grant_slice_extension(=
bool work_pending)
 	rseq_stat_inc(rseq_stats.s_granted);
=20
 	curr->rseq.slice.state.granted =3D true;
+	/* Clear stale state left by an aborted rseq_slice_yield() syscall. */
+	curr->rseq.slice.yielded =3D false;
 	/* Store expiry time for arming the timer on the way out */
 	curr->rseq.slice.expires =3D data_race(rseq_slice_ext_nsecs) + ktime_get_mo=
no_fast_ns();
 	/*
diff --git a/kernel/fork.c b/kernel/fork.c
index 8b108ed37152..7fb51cfadb2e 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1137,7 +1137,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, =
struct task_struct *p)
 	if (init_new_context(p, mm))
 		goto fail_nocontext;
=20
-	if (mm_alloc_cid(mm, p))
+	if (mm_alloc_cid(mm))
 		goto fail_cid;
=20
 	if (mm_alloc_sched(mm))
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 04b62c16fa8c..2da00eab8aa9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2811,7 +2811,7 @@ int push_cpu_stop(void *arg)
 	return 0;
 }
=20
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const cpumas=
k_t *affmask);
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk);
=20
 /*
  * sched_class::set_cpus_allowed must do the below, but is not required to
@@ -2826,7 +2826,7 @@ void set_cpus_allowed_common(struct task_struct *p, str=
uct affinity_context *ctx
=20
 	cpumask_copy(&p->cpus_mask, ctx->new_mask);
 	p->nr_cpus_allowed =3D cpumask_weight(ctx->new_mask);
-	mm_update_cpus_allowed(p->mm, ctx->new_mask);
+	mm_update_cpus_allowed(p, ctx->new_mask);
=20
 	/*
 	 * Swap in a new user_cpus_ptr if SCA_USER flag set
@@ -10649,6 +10649,11 @@ void call_trace_sched_update_nr_running(struct rq *r=
q, int count)
  *			mm_update_cpus_allowed(). Nests in mm_cid::mutex
  *			and runqueue lock.
  *
+ * task::pi_lock:	Serializes the updates of task::mm_cid::active
+ *			with mm_update_cpus_allowed(). task::mm_cid::active
+ *			is written with task::pi_lock and mm::mm_cid::lock
+ *			held. task::pi_lock is taken first.
+ *
  * The mm_cidmask bitmap is not protected by any of the mm::mm_cid locks
  * and can only be modified with atomic operations.
  *
@@ -10826,26 +10831,56 @@ static bool mm_update_max_cids(struct mm_struct *mm)
 	return true;
 }
=20
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk)
+/*
+ * Add @affmsk to the allowed CPUs of @mm. Return true if the set grew.
+ * Called from mm_update_cpus_allowed() on an affinity change of an active
+ * task, and from sched_mm_cid_add_user() when a task joins the MM CID
+ * management.
+ */
+static inline bool __mm_update_cpus_allowed(struct mm_struct *mm, const stru=
ct cpumask *affmsk)
 {
-	struct cpumask *mm_allowed;
-	struct mm_mm_cid *mc;
+	struct cpumask *mm_allowed =3D mm_cpus_allowed(mm);
+	struct mm_mm_cid *mc =3D &mm->mm_cid;
 	unsigned int weight;
=20
-	if (!mm || !READ_ONCE(mm->mm_cid.users))
-		return;
+	lockdep_assert_held(&mc->lock);
+
 	/*
 	 * mm::mm_cid::mm_cpus_allowed is the superset of each threads
 	 * allowed CPUs mask which means it can only grow.
 	 */
-	mc =3D &mm->mm_cid;
-	guard(raw_spinlock)(&mc->lock);
-	mm_allowed =3D mm_cpus_allowed(mm);
 	weight =3D cpumask_weighted_or(mm_allowed, mm_allowed, affmsk);
 	if (weight =3D=3D mc->nr_cpus_allowed)
-		return;
+		return false;
=20
 	WRITE_ONCE(mc->nr_cpus_allowed, weight);
+	return true;
+}
+
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk)
+{
+	lockdep_assert_held(&p->pi_lock);
+
+	/*
+	 * p::mm_cid::active is updated with pi_lock and mm_cid::lock held. So
+	 * pi_lock is sufficient to check the active bit. If the active bit is
+	 * not set then the task is either not involved or exiting.
+	 *
+	 * An active task leaves the MM CID management before it drops or
+	 * replaces p->mm. So while pi_lock is held, p->mm of an active task
+	 * stays valid.
+	 */
+	if (!p->mm_cid.active)
+		return;
+
+	struct mm_mm_cid *mc =3D &p->mm->mm_cid;
+
+	guard(raw_spinlock)(&mc->lock);
+
+	/* Apply the update and check whether deferred work if required */
+	if (!__mm_update_cpus_allowed(p->mm, affmsk))
+		return;
+
 	__mm_update_max_cids(mc);
 	if (!cid_on_cpu(mc->mode))
 		return;
@@ -10971,7 +11006,16 @@ static void mm_cid_fixup_tasks_to_cpus(void)
=20
 static bool sched_mm_cid_add_user(struct task_struct *t, struct mm_struct *m=
m)
 {
+	lockdep_assert_held(&t->pi_lock);
 	lockdep_assert_held(&mm->mm_cid.lock);
+	/*
+	 * Update allowed CPUs to take any affinity change, which happened
+	 * before sched_mm_cid_fork() acquired the locks, into account.
+	 * In per CPU mode, also recompute pcpu_thrs for the wider set, as
+	 * mm_update_cpus_allowed() does.
+	 */
+	if (__mm_update_cpus_allowed(mm, &t->cpus_mask) && cid_on_cpu(mm->mm_cid.mo=
de))
+		mm->mm_cid.pcpu_thrs =3D mm_cid_calc_pcpu_thrs(&mm->mm_cid);
=20
 	t->mm_cid.active =3D 1;
 	hlist_add_head(&t->mm_cid.node, &mm->mm_cid.user_list);
@@ -10984,20 +11028,27 @@ static void sched_mm_cid_fork(struct task_struct *t)
 	struct mm_struct *mm =3D t->mm;
 	bool percpu;
=20
-	if (!mm)
+	/*
+	 * A user worker (io_uring, vhost) never returns to user space and
+	 * has no rseq area. It needs no CID.
+	 */
+	if (!mm || (t->flags & PF_USER_WORKER))
 		return;
=20
 	WARN_ON_ONCE(t->mm_cid.cid !=3D MM_CID_UNSET);
=20
 	guard(mutex)(&mm->mm_cid.mutex);
-	scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
+	/* Protect against concurrent affinity changes */
+	scoped_guard(raw_spinlock_irq, &t->pi_lock) {
 		struct mm_cid_pcpu *pcp =3D this_cpu_ptr(mm->mm_cid.pcpu);
=20
+		guard(raw_spinlock)(&mm->mm_cid.lock);
+
 		/* First user ? */
 		if (!mm->mm_cid.users) {
 			sched_mm_cid_add_user(t, mm);
 			t->mm_cid.cid =3D mm_get_cid(mm);
-			/* Required for execve() */
+			/* Required for execve() as the task is running */
 			pcp->cid =3D t->mm_cid.cid;
 			return;
 		}
@@ -11026,6 +11077,7 @@ static void sched_mm_cid_fork(struct task_struct *t)
=20
 static bool sched_mm_cid_remove_user(struct task_struct *t)
 {
+	lockdep_assert_held(&t->pi_lock);
 	lockdep_assert_held(&t->mm->mm_cid.lock);
=20
 	t->mm_cid.active =3D 0;
@@ -11079,7 +11131,9 @@ void sched_mm_cid_exit(struct task_struct *t)
 	scoped_guard(mutex, &mm->mm_cid.mutex) {
 		/* mm_cid::mutex is sufficient to protect mm_cid::users */
 		if (likely(mm->mm_cid.users > 1)) {
-			scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
+			/* Protect against concurrent affinity changes */
+			scoped_guard(raw_spinlock_irq, &t->pi_lock) {
+				guard(raw_spinlock)(&mm->mm_cid.lock);
 				if (!__sched_mm_cid_exit(t))
 					return;
 				/*
@@ -11093,12 +11147,14 @@ void sched_mm_cid_exit(struct task_struct *t)
 			mm_cid_fixup_cpus_to_tasks(mm);
 			return;
 		}
+
 		/* Last user */
-		scoped_guard(raw_spinlock_irq, &mm->mm_cid.lock) {
-			/* Required across execve() */
-			if (t =3D=3D current)
-				mm_cid_transit_to_task(t, this_cpu_ptr(mm->mm_cid.pcpu));
-			/* Ignore mode change. There is nothing to do. */
+		scoped_guard(raw_spinlock_irq, &t->pi_lock) {
+			guard(raw_spinlock)(&mm->mm_cid.lock);
+			/*
+			 * Ignore mode change. There is nothing to do as the MM
+			 * is going away in the common case.
+			 */
 			sched_mm_cid_remove_user(t);
 		}
 	}
@@ -11115,7 +11171,7 @@ void sched_mm_cid_exit(struct task_struct *t)
 	cancel_work_sync(&mm->mm_cid.work);
 }
=20
-/* Deactivate MM CID allocation across execve() */
+/* Deactivate MM CID allocation across execve() switching the MM */
 void sched_mm_cid_before_execve(struct task_struct *t)
 {
 	sched_mm_cid_exit(t);
@@ -11163,11 +11219,11 @@ static void mm_cid_irq_work(struct irq_work *work)
 	schedule_work(&mm->mm_cid.work);
 }
=20
-void mm_init_cid(struct mm_struct *mm, struct task_struct *p)
+void mm_init_cid(struct mm_struct *mm)
 {
 	mm->mm_cid.max_cids =3D 0;
 	mm->mm_cid.mode =3D 0;
-	mm->mm_cid.nr_cpus_allowed =3D p->nr_cpus_allowed;
+	mm->mm_cid.nr_cpus_allowed =3D 0;
 	mm->mm_cid.users =3D 0;
 	mm->mm_cid.pcpu_thrs =3D 0;
 	mm->mm_cid.update_deferred =3D 0;
@@ -11176,11 +11232,11 @@ void mm_init_cid(struct mm_struct *mm, struct task_=
struct *p)
 	mm->mm_cid.irq_work =3D IRQ_WORK_INIT_HARD(mm_cid_irq_work);
 	INIT_WORK(&mm->mm_cid.work, mm_cid_work_fn);
 	INIT_HLIST_HEAD(&mm->mm_cid.user_list);
-	cpumask_copy(mm_cpus_allowed(mm), &p->cpus_mask);
+	cpumask_clear(mm_cpus_allowed(mm));
 	bitmap_zero(mm_cidmask(mm), num_possible_cpus());
 }
 #else /* CONFIG_SCHED_MM_CID */
-static inline void mm_update_cpus_allowed(struct mm_struct *mm, const struct=
 cpumask *affmsk) { }
+static inline void mm_update_cpus_allowed(struct task_struct *p, const struc=
t cpumask *affmsk) { }
 static inline void sched_mm_cid_fork(struct task_struct *t) { }
 #endif /* !CONFIG_SCHED_MM_CID */
=20
diff --git a/tools/testing/selftests/rseq/.gitignore b/tools/testing/selftest=
s/rseq/.gitignore
index 9b6eb6c3922f..0065f51f53ab 100644
--- a/tools/testing/selftests/rseq/.gitignore
+++ b/tools/testing/selftests/rseq/.gitignore
@@ -9,6 +9,11 @@ param_test_compare_twice
 param_test_mm_cid
 param_test_mm_cid_benchmark
 param_test_mm_cid_compare_twice
+mm_cid_bound_test
+mm_cid_execve_test
+mm_cid_transition_test
+mm_cid_exec_affinity_test
+mm_cid_window_test
 syscall_errors_test
 slice_test
 legacy_check
diff --git a/tools/testing/selftests/rseq/Makefile b/tools/testing/selftests/=
rseq/Makefile
index aba6317f6cb8..0c8384497665 100644
--- a/tools/testing/selftests/rseq/Makefile
+++ b/tools/testing/selftests/rseq/Makefile
@@ -18,10 +18,25 @@ LDLIBS +=3D -lpthread -ldl
 # still track changes to header files and depend on shared object.
 OVERRIDE_TARGETS =3D 1
=20
-TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm_cid_=
test \
-		 param_test_benchmark param_test_mm_cid_benchmark
-
-TEST_GEN_PROGS_EXTENDED =3D librseq.so \
+comma :=3D ,
+RSEQ_ARCH_SUPPORTED =3D $(shell printf '\043if defined(__x86_64__) || define=
d(__i386__) || \
+	defined(__ARMEL__) || defined(__AARCH64EL__) || \
+	defined(__PPC__) || defined(__mips__) || defined(__s390__) || \
+	defined(__or1k__) || (defined(__riscv) && __BYTE_ORDER__ =3D=3D __ORDER_LIT=
TLE_ENDIAN__)\n1\n\043endif\n' | \
+	$(filter-out -fuse-ld=3D%,$(CC)) $(filter-out -L% -Wl$(comma)%,$(CFLAGS) $(=
USERCFLAGS)) \
+	-E -P -x c - || echo 1)
+
+TEST_GEN_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RSEQ_TEST_GEN_P=
ROGS))
+TEST_GEN_PROGS_EXTENDED =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RSEQ_T=
EST_GEN_PROGS_EXTENDED))
+TEST_PROGS =3D $(if $(filter 1,$(RSEQ_ARCH_SUPPORTED)),$(RSEQ_TEST_PROGS))
+
+RSEQ_TEST_GEN_PROGS =3D basic_test basic_percpu_ops_test basic_percpu_ops_mm=
_cid_test \
+		 param_test_benchmark param_test_mm_cid_benchmark \
+		 mm_cid_execve_test mm_cid_transition_test \
+		 mm_cid_bound_test mm_cid_exec_affinity_test \
+		 mm_cid_window_test
+
+RSEQ_TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	param_test \
 	param_test_compare_twice \
 	param_test_mm_cid \
@@ -31,7 +46,7 @@ TEST_GEN_PROGS_EXTENDED =3D librseq.so \
 	slice_test \
 	check_optimized
=20
-TEST_PROGS =3D run_param_test.sh run_syscall_errors_test.sh run_legacy_check=
.sh run_timeslice_test.sh
+RSEQ_TEST_PROGS =3D run_param_test.sh run_syscall_errors_test.sh run_legacy_=
check.sh run_timeslice_test.sh
=20
 TEST_FILES :=3D settings
=20
@@ -40,38 +55,38 @@ include ../lib.mk
 $(OUTPUT)/librseq.so: rseq.c rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -shared -fPIC $< $(LDLIBS) -o $@
=20
-$(OUTPUT)/%: %.c $(TEST_GEN_PROGS_EXTENDED) rseq.h rseq-*.h
+$(OUTPUT)/%: %.c $(OUTPUT)/librseq.so rseq.h rseq-*.h
 	$(CC) $(CFLAGS) $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/basic_percpu_ops_mm_cid_test: basic_percpu_ops_test.c $(TEST_GEN_P=
ROGS_EXTENDED) rseq.h rseq-*.h
+$(OUTPUT)/basic_percpu_ops_mm_cid_test: basic_percpu_ops_test.c $(OUTPUT)/li=
brseq.so rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DBUILDOPT_RSEQ_PERCPU_MM_CID $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/param_test_benchmark: param_test.c $(TEST_GEN_PROGS_EXTENDED) \
+$(OUTPUT)/param_test_benchmark: param_test.c $(OUTPUT)/librseq.so \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DBENCHMARK $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/param_test_compare_twice: param_test.c $(TEST_GEN_PROGS_EXTENDED) \
+$(OUTPUT)/param_test_compare_twice: param_test.c $(OUTPUT)/librseq.so \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DRSEQ_COMPARE_TWICE $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/param_test_mm_cid: param_test.c $(TEST_GEN_PROGS_EXTENDED) \
+$(OUTPUT)/param_test_mm_cid: param_test.c $(OUTPUT)/librseq.so \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DBUILDOPT_RSEQ_PERCPU_MM_CID $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/param_test_mm_cid_benchmark: param_test.c $(TEST_GEN_PROGS_EXTENDE=
D) \
+$(OUTPUT)/param_test_mm_cid_benchmark: param_test.c $(OUTPUT)/librseq.so \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DBUILDOPT_RSEQ_PERCPU_MM_CID -DBENCHMARK $< $(LDLIBS) -lrs=
eq -o $@
=20
-$(OUTPUT)/param_test_mm_cid_compare_twice: param_test.c $(TEST_GEN_PROGS_EXT=
ENDED) \
+$(OUTPUT)/param_test_mm_cid_compare_twice: param_test.c $(OUTPUT)/librseq.so=
 \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) -DBUILDOPT_RSEQ_PERCPU_MM_CID -DRSEQ_COMPARE_TWICE $< $(LDL=
IBS) -lrseq -o $@
=20
-$(OUTPUT)/syscall_errors_test: syscall_errors_test.c $(TEST_GEN_PROGS_EXTEND=
ED) \
+$(OUTPUT)/syscall_errors_test: syscall_errors_test.c $(OUTPUT)/librseq.so \
 					rseq.h rseq-*.h
 	$(CC) $(CFLAGS) $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/slice_test: slice_test.c $(TEST_GEN_PROGS_EXTENDED) rseq.h rseq-*.h
+$(OUTPUT)/slice_test: slice_test.c $(OUTPUT)/librseq.so rseq.h rseq-*.h
 	$(CC) $(CFLAGS) $< $(LDLIBS) -lrseq -o $@
=20
-$(OUTPUT)/check_optimized: check_optimized.c $(TEST_GEN_PROGS_EXTENDED) rseq=
.h rseq-*.h
+$(OUTPUT)/check_optimized: check_optimized.c $(OUTPUT)/librseq.so rseq.h rse=
q-*.h
 	$(CC) $(CFLAGS) $< $(LDLIBS) -lrseq -o $@
diff --git a/tools/testing/selftests/rseq/legacy_check.c b/tools/testing/self=
tests/rseq/legacy_check.c
index 3f7de4e28303..b59c4cb874ea 100644
--- a/tools/testing/selftests/rseq/legacy_check.c
+++ b/tools/testing/selftests/rseq/legacy_check.c
@@ -38,7 +38,7 @@ FIXTURE_SETUP(legacy)
 		ASSERT_EQ(res, 0);
 	}
=20
-	ASSERT_NE(signal(SIGUSR1, sigfn), SIG_ERR);
+	ASSERT_TRUE(signal(SIGUSR1, sigfn) !=3D SIG_ERR);
 }
=20
 FIXTURE_TEARDOWN(legacy)
diff --git a/tools/testing/selftests/rseq/mm_cid_bound_test.c b/tools/testing=
/selftests/rseq/mm_cid_bound_test.c
new file mode 100644
index 000000000000..f6b554969cdc
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_bound_test.c
@@ -0,0 +1,932 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * The upper bound of the concurrency IDs while the thread count changes.
+ *
+ * A process grows to more threads than it has CPUs, then shrinks back to
+ * one thread. After each step every thread visits every allowed CPU and
+ * reads its mm_cid there. The largest value must stay below the number of
+ * possible CPUs. That is the upper bound of an mm_cid, and it sizes the
+ * per-CID data of user space.
+ *
+ * The kernel also aims at compact IDs. Its target is max_cids:
+ *
+ *     opt_cids =3D min(threads, allowed CPUs)
+ *     max_cids =3D min(opt_cids + opt_cids / 4, possible CPUs)
+ *
+ * The slack above opt_cids gives the switch between the two ownership
+ * modes some hysteresis. Threads that come and go near the limit then do
+ * not cause a costly mode switch each time.
+ *
+ * The test prints the steps where the largest mm_cid reaches max_cids,
+ * or reaches min(threads, allowed CPUs). These notes do not make it fail.
+ *
+ * The steps cross both ownership modes of the kernel. The tasks own the
+ * IDs at first. The CPUs own them once there are more threads than
+ * max_cids. The tasks own them again once the thread count drops below a
+ * threshold.
+ *
+ * The number of IDs follows the union of the allowed CPUs of the threads,
+ * which only grows. The affinity is therefore narrowed before the fork(2)
+ * that creates the process under test.
+ *
+ * The widening case starts three threads on two CPUs, so the CPUs own the
+ * IDs. The threads are then allowed on all CPUs. The kernel aims at giving
+ * the IDs back to the tasks, so that three threads read an mm_cid below 3.
+ * That is a target too: the case prints when it is missed.
+ *
+ * The io_uring case runs three threads and an io_uring SQPOLL thread in a
+ * cpuset of two CPUs. The SQPOLL thread is a user worker (PF_USER_WORKER).
+ * It never returns to user space and reads no mm_cid. It allows itself
+ * all online CPUs, and these must not widen the allowed CPUs of the mm.
+ * The CPUs then keep owning the IDs, and the three threads read an mm_cid
+ * below 2. That is a target as well. The case needs root and the
+ * cgroup v2 cpuset controller.
+ *
+ * The join case starts three threads in a cpuset of two CPUs, so the CPUs
+ * own the IDs. The main thread then creates a task with
+ * clone3(CLONE_VM | CLONE_VFORK | CLONE_INTO_CGROUP), into a cpuset of
+ * all CPUs. The kernel gives the new task all CPUs before it joins the mm
+ * in sched_mm_cid_fork(). So the join widens the allowed CPUs of the mm.
+ * The new task exits at once. The three threads then move to the cpuset
+ * of all CPUs. This adds no CPU to the mm: the join already added them.
+ * The kernel aims at giving the IDs back to the tasks, as in the widening
+ * case. The case prints when an mm_cid is not below 3. The case needs
+ * root and the cgroup v2 cpuset controller.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MAX_THREADS	1024
+#define MAX_STEPS	64
+#define WIDEN_THREADS	3
+#define WIDEN_MIN_CPUS	8
+#define WIDEN_SETTLE_US	20000
+#define URING_CPUS	2
+#define CHILD_SKIP	32
+
+#ifndef __NR_clone3
+#define __NR_clone3	435
+#endif
+#ifndef CLONE_INTO_CGROUP
+#define CLONE_INTO_CGROUP	0x200000000ULL
+#endif
+
+/* struct clone_args of <linux/sched.h>, up to its cgroup field. */
+struct clone_args_v2 {
+	unsigned long long flags;
+	unsigned long long pidfd;
+	unsigned long long child_tid;
+	unsigned long long parent_tid;
+	unsigned long long exit_signal;
+	unsigned long long stack;
+	unsigned long long stack_size;
+	unsigned long long tls;
+	unsigned long long set_tid;
+	unsigned long long set_tid_size;
+	unsigned long long cgroup;
+};
+_Static_assert(sizeof(struct clone_args_v2) =3D=3D 88, "struct clone_args");
+
+/*
+ * struct io_uring_params of <linux/io_uring.h>. The tools/include of
+ * these tests hides the uapi stddef.h that this header needs.
+ */
+#define IORING_SETUP_SQPOLL	(1U << 1)
+struct uring_params {
+	unsigned int	sq_entries;
+	unsigned int	cq_entries;
+	unsigned int	flags;
+	unsigned int	sq_thread_cpu;
+	unsigned int	sq_thread_idle;
+	unsigned int	features;
+	unsigned int	wq_fd;
+	unsigned int	resv[3];
+	unsigned int	sq_off[8];
+	unsigned long long sq_user_addr;
+	unsigned int	cq_off[8];
+	unsigned long long cq_user_addr;
+};
+_Static_assert(sizeof(struct uring_params) =3D=3D 120, "struct io_uring_para=
ms");
+
+/*
+ * Exit status of the process under test: a mask of the bound and of the
+ * targets exceeded.
+ */
+#define OVER_POSSIBLE	1
+#define OVER_MAX_CIDS	2
+#define OVER_STRICT	4
+#define CHILD_ERROR	64
+
+struct worker {
+	pthread_t	thread;
+	int		stop;
+	unsigned int	ack;
+	unsigned int	max_cid;
+	int		max_cpu;
+};
+
+static struct worker workers[MAX_THREADS];
+static unsigned int epoch;
+static cpu_set_t allowed;
+static cpu_set_t all_cpus;
+static int nr_allowed;
+static int nr_possible;
+
+/* Visit each allowed CPU and record the largest mm_cid read there. */
+static void tour(struct worker *w)
+{
+	cpu_set_t one;
+	int cpu;
+
+	w->max_cid =3D 0;
+	w->max_cpu =3D -1;
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		unsigned int cid;
+
+		if (!CPU_ISSET(cpu, &allowed))
+			continue;
+		CPU_ZERO(&one);
+		CPU_SET(cpu, &one);
+		if (sched_setaffinity(0, sizeof(one), &one))
+			continue;
+		cid =3D rseq_current_mm_cid();
+		if (cid >=3D w->max_cid) {
+			w->max_cid =3D cid;
+			w->max_cpu =3D cpu;
+		}
+	}
+	if (sched_setaffinity(0, sizeof(allowed), &allowed)) {
+		fprintf(stderr, "sched_setaffinity: %s\n", strerror(errno));
+		abort();
+	}
+}
+
+static void *worker_fn(void *arg)
+{
+	struct worker *w =3D arg;
+	unsigned int seen =3D RSEQ_READ_ONCE(w->ack);
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(w->stop)) {
+		/* Read allowed after the epoch that publishes it. */
+		unsigned int e =3D rseq_smp_load_acquire(&epoch);
+
+		if (e =3D=3D seen) {
+			usleep(200);
+			continue;
+		}
+		tour(w);
+		seen =3D e;
+		/* Publish max_cid and max_cpu to measure(). */
+		rseq_smp_store_release(&w->ack, e);
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/* Run one tour on every thread. Return the largest mm_cid, and its CPU. */
+static unsigned int measure(int nr_workers, int *cpu)
+{
+	unsigned int e =3D RSEQ_READ_ONCE(epoch) + 1;
+	unsigned int max_cid;
+	struct worker self;
+	int i;
+
+	/* Publish allowed to the workers with the new epoch. */
+	rseq_smp_store_release(&epoch, e);
+	tour(&self);
+	max_cid =3D self.max_cid;
+	*cpu =3D self.max_cpu;
+	for (i =3D 0; i < nr_workers; i++) {
+		while (rseq_smp_load_acquire(&workers[i].ack) !=3D e)
+			usleep(200);
+		if (workers[i].max_cid > max_cid) {
+			max_cid =3D workers[i].max_cid;
+			*cpu =3D workers[i].max_cpu;
+		}
+	}
+	return max_cid;
+}
+
+/*
+ * Create or join threads to reach @target. Return 0, or the error number
+ * after reporting it.
+ */
+static int set_workers(int *nr_workers, int target)
+{
+	int err;
+
+	while (*nr_workers < target) {
+		struct worker *w =3D &workers[*nr_workers];
+
+		w->stop =3D 0;
+		w->ack =3D RSEQ_READ_ONCE(epoch);
+		err =3D pthread_create(&w->thread, NULL, worker_fn, w);
+		if (err) {
+			fprintf(stderr, "pthread_create: %s\n", strerror(err));
+			return err;
+		}
+		(*nr_workers)++;
+	}
+	while (*nr_workers > target) {
+		struct worker *w =3D &workers[*nr_workers - 1];
+
+		RSEQ_WRITE_ONCE(w->stop, 1);
+		err =3D pthread_join(w->thread, NULL);
+		if (err) {
+			fprintf(stderr, "pthread_join: %s\n", strerror(err));
+			return err;
+		}
+		(*nr_workers)--;
+	}
+	return 0;
+}
+
+static unsigned int min_u(unsigned int a, unsigned int b)
+{
+	return a < b ? a : b;
+}
+
+/* The process under test. Return a mask of the OVER_* values. */
+static int run_child(const int *steps, int nr_steps)
+{
+	int nr_workers =3D 0, ret =3D 0, i;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	for (i =3D 0; i < nr_steps; i++) {
+		unsigned int threads =3D steps[i], opt, max_cids, strict, cid;
+		int cpu, over =3D 0, err;
+
+		err =3D set_workers(&nr_workers, threads - 1);
+		if (err) {
+			ret |=3D CHILD_ERROR;
+			break;
+		}
+		/* The first tour lets every thread schedule on every CPU. */
+		measure(nr_workers, &cpu);
+		cid =3D measure(nr_workers, &cpu);
+
+		opt =3D min_u(threads, nr_allowed);
+		strict =3D opt;
+		max_cids =3D min_u(opt + opt / 4, nr_possible);
+		if (cid >=3D (unsigned int)nr_possible)
+			over |=3D OVER_POSSIBLE;
+		if (cid >=3D max_cids)
+			over |=3D OVER_MAX_CIDS;
+		if (cid >=3D strict)
+			over |=3D OVER_STRICT;
+		ksft_print_msg(
+			"%4u threads on %d CPUs: largest mm_cid %u on CPU %d, max_cids %u, min(th=
reads, CPUs) %u%s%s%s\n",
+			       threads, nr_allowed, cid, cpu, max_cids, strict,
+			       over & OVER_STRICT ? ", reaches min(threads, CPUs)" : "",
+			       over & OVER_MAX_CIDS ? ", reaches max_cids" : "",
+			       over & OVER_POSSIBLE ? ", at or above the possible CPUs" : "");
+		ret |=3D over;
+	}
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	return ret;
+}
+
+/*
+ * The process under test of the widening case. It starts on two CPUs.
+ * Return a mask of the OVER_* values.
+ */
+static int run_child_widen(void)
+{
+	int nr_workers =3D 0, ret =3D 0, cpu, err;
+	unsigned int cid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	err =3D set_workers(&nr_workers, WIDEN_THREADS - 1);
+	if (err)
+		return CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	ksft_print_msg("%4d threads on %d CPUs: largest mm_cid %u on CPU %d\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu);
+
+	/* Each thread widens its own affinity at the end of its next tour. */
+	allowed =3D all_cpus;
+	nr_allowed =3D CPU_COUNT(&allowed);
+	if (sched_setaffinity(0, sizeof(allowed), &allowed))
+		ret |=3D CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	/* The kernel changes the owners of the IDs from a work item. */
+	usleep(WIDEN_SETTLE_US);
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	if (cid >=3D (unsigned int)nr_possible)
+		ret |=3D OVER_POSSIBLE;
+	if (cid >=3D WIDEN_THREADS)
+		ret |=3D OVER_STRICT;
+	ksft_print_msg("%4d threads widened to %d CPUs: largest mm_cid %u on CPU %d=
%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the thread count target" : "");
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	return ret;
+}
+
+/*
+ * The process under test of the io_uring case. It starts on two CPUs.
+ * Return a mask of the OVER_* values, or CHILD_SKIP without io_uring.
+ */
+static int run_child_uring(void)
+{
+	struct uring_params params;
+	int nr_workers =3D 0, ret =3D 0, cpu, fd;
+	unsigned int cid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	/*
+	 * Create the ring before tour() calls sched_setaffinity(). The SQPOLL
+	 * thread inherits the mask which sched_setaffinity() requested, and
+	 * its set_cpus_allowed_ptr() stays within it. It would then stay on
+	 * the two CPUs and not widen the mm.
+	 */
+	memset(&params, 0, sizeof(params));
+	params.flags =3D IORING_SETUP_SQPOLL;
+	params.sq_thread_idle =3D 1000;
+	fd =3D syscall(__NR_io_uring_setup, 4, &params);
+	if (fd < 0) {
+		ksft_print_msg("io_uring_setup: %s\n", strerror(errno));
+		return CHILD_SKIP;
+	}
+	if (set_workers(&nr_workers, WIDEN_THREADS - 1)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	measure(nr_workers, &cpu);
+	/* The kernel changes the owners of the IDs from a work item. */
+	usleep(WIDEN_SETTLE_US);
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	if (cid >=3D (unsigned int)nr_possible)
+		ret |=3D OVER_POSSIBLE;
+	if (cid >=3D URING_CPUS)
+		ret |=3D OVER_STRICT;
+	ksft_print_msg("%4d threads on %d CPUs and SQPOLL: largest mm_cid %u on CPU=
 %d%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the CPU count target" : "");
+out:
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	close(fd);
+	return ret;
+}
+
+static int write_file_at(int dirfd, const char *name, const char *val);
+
+/*
+ * Create a task that shares the mm, in the cgroup of the directory
+ * @cgfd, and wait until it exits. The task runs on the stack of the
+ * caller, as after vfork(2), so it exits at once without a function
+ * call. Return its pid, or -errno.
+ */
+static long clone_vm_into_cgroup(int cgfd)
+{
+	struct clone_args_v2 args =3D {
+		.flags		=3D CLONE_VM | CLONE_VFORK | CLONE_INTO_CGROUP,
+		.exit_signal	=3D SIGCHLD,
+		.cgroup		=3D cgfd,
+	};
+#if defined(__x86_64__)
+	long ret;
+
+	asm volatile ("syscall\n\t"
+		      "test %%rax, %%rax\n\t"
+		      "jnz 1f\n\t"
+		      "mov %[nr_exit], %%eax\n\t"
+		      "xor %%edi, %%edi\n\t"
+		      "syscall\n\t"
+		      "1:"
+		      : "=3Da" (ret)
+		      : "0" ((long)__NR_clone3), "D" (&args), "S" (sizeof(args)),
+			[nr_exit] "i" (__NR_exit)
+		      : "rcx", "r11", "memory");
+	return ret;
+#elif defined(__aarch64__)
+	register long x0 asm("x0") =3D (long)&args;
+	register long x1 asm("x1") =3D sizeof(args);
+	register long x8 asm("x8") =3D __NR_clone3;
+
+	asm volatile ("svc #0\n\t"
+		      "cbnz x0, 1f\n\t"
+		      "mov x8, %[nr_exit]\n\t"
+		      "svc #0\n\t"
+		      "1:"
+		      : "+r" (x0), "+r" (x8)
+		      : "r" (x1), [nr_exit] "i" (__NR_exit)
+		      : "memory");
+	return x0;
+#else
+	(void)args;
+	return -EOPNOTSUPP;
+#endif
+}
+
+/*
+ * The process under test of the join case. It starts on two CPUs, in
+ * a cpuset. @widefd is the directory of a cgroup of all CPUs. Return a
+ * mask of the OVER_* values, or CHILD_SKIP without clone3().
+ */
+static int run_child_join(int widefd)
+{
+	int nr_workers =3D 0, ret =3D 0, cpu, status;
+	unsigned int cid;
+	long pid;
+
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		return CHILD_ERROR;
+	nr_allowed =3D CPU_COUNT(&allowed);
+
+	if (set_workers(&nr_workers, WIDEN_THREADS - 1))
+		return CHILD_ERROR;
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	ksft_print_msg("%4d threads on %d CPUs: largest mm_cid %u on CPU %d\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu);
+
+	/*
+	 * The new task inherits the affinity which tour() requested last:
+	 * the two CPUs. The kernel would intersect it with the wide cpuset,
+	 * and the new task would not widen the mm. So request all CPUs. The
+	 * cpuset still keeps this thread on the two CPUs.
+	 */
+	if (sched_setaffinity(0, sizeof(all_cpus), &all_cpus)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	pid =3D clone_vm_into_cgroup(widefd);
+	if (pid < 0) {
+		ksft_print_msg("clone3: %s\n", strerror(-pid));
+		ret =3D CHILD_SKIP;
+		goto out;
+	}
+	if (waitpid(pid, &status, 0) !=3D pid) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	/* Move the process into the wide cgroup of the new task. */
+	if (write_file_at(widefd, "cgroup.procs", "0")) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	allowed =3D all_cpus;
+	nr_allowed =3D CPU_COUNT(&allowed);
+	measure(nr_workers, &cpu);
+	cid =3D measure(nr_workers, &cpu);
+	if (cid >=3D (unsigned int)nr_possible)
+		ret |=3D OVER_POSSIBLE;
+	if (cid >=3D WIDEN_THREADS)
+		ret |=3D OVER_STRICT;
+	ksft_print_msg("%4d threads after a join on %d CPUs: largest mm_cid %u on C=
PU %d%s\n",
+		       WIDEN_THREADS, nr_allowed, cid, cpu,
+		       ret & OVER_STRICT ? ", above the thread count target" : "");
+out:
+	if (set_workers(&nr_workers, 0))
+		ret |=3D CHILD_ERROR;
+	return ret;
+}
+
+/* Keep the first @nr CPUs of @src in @dst. */
+static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
+{
+	int cpu, taken =3D 0;
+
+	CPU_ZERO(dst);
+	for (cpu =3D 0; cpu < CPU_SETSIZE && taken < nr; cpu++) {
+		if (!CPU_ISSET(cpu, src))
+			continue;
+		CPU_SET(cpu, dst);
+		taken++;
+	}
+	return taken;
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total =3D 0;
+	char sep;
+	FILE *f;
+
+	f =3D fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) =3D=3D 1) {
+		last =3D first;
+		sep =3D '\n';
+		if (fscanf(f, "%c", &sep) =3D=3D 1 && sep =3D=3D '-') {
+			if (fscanf(f, "%d", &last) !=3D 1)
+				break;
+			if (fscanf(f, "%c", &sep) !=3D 1)
+				sep =3D '\n';
+		}
+		total +=3D last - first + 1;
+		if (sep !=3D ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/* Thread counts from 1 up to twice the CPUs plus two, and back to 1. */
+static int make_steps(int *steps, int cpus)
+{
+	int top =3D 2 * cpus + 2, stride =3D 1, n =3D 0, t;
+
+	if (top > MAX_THREADS)
+		top =3D MAX_THREADS;
+	/* Every count on a small set of CPUs, a fraction on a large one. */
+	while (2 * (top / stride) + 1 > MAX_STEPS)
+		stride++;
+	for (t =3D 1; t < top; t +=3D stride)
+		steps[n++] =3D t;
+	steps[n++] =3D top;
+	for (t =3D top - stride; t > 1; t -=3D stride)
+		steps[n++] =3D t;
+	steps[n++] =3D 1;
+	return n;
+}
+
+static void test_ramp(const cpu_set_t *all, int cpus, const char *name)
+{
+	int steps[MAX_STEPS + 2], nr_steps, status =3D 0;
+	cpu_set_t narrow;
+	pid_t child;
+
+	if (narrow_cpus(&narrow, all, cpus) < cpus) {
+		ksft_test_result_skip("%s: below the possible CPUs\n", name);
+		return;
+	}
+	nr_steps =3D make_steps(steps, cpus);
+
+	/* Narrowed before the fork(2): the union of allowed CPUs only grows. */
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(run_child(steps, nr_steps));
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+
+	status =3D WEXITSTATUS(status);
+	/* The targets are reported. Only the bound decides the result. */
+	if (status & OVER_MAX_CIDS)
+		ksft_print_msg("%s: some steps reach max_cids\n", name);
+	if (status & OVER_STRICT)
+		ksft_print_msg("%s: some steps reach min(threads, CPUs)\n", name);
+	ksft_test_result(!(status & OVER_POSSIBLE),
+			 "%s: below the possible CPUs\n", name);
+}
+
+static void test_widen(const cpu_set_t *all)
+{
+	const char *name =3D "widened from 2 CPUs: below the possible CPUs";
+	cpu_set_t narrow;
+	int status =3D 0;
+	pid_t child;
+
+	/* With fewer CPUs the kernel keeps the CPUs as owners of the IDs. */
+	if (CPU_COUNT(all) < WIDEN_MIN_CPUS || nr_possible < WIDEN_MIN_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", name, WIDEN_MIN_CPUS);
+		return;
+	}
+	narrow_cpus(&narrow, all, 2);
+	all_cpus =3D *all;
+	if (sched_setaffinity(0, sizeof(narrow), &narrow))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(run_child_widen());
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	/* The thread count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("widened from 2 CPUs: above the thread count target\n");
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
+/* Write @val to the file @name of the directory @dir. Return 0 or -1. */
+static int write_file(const char *dir, const char *name, const char *val)
+{
+	char path[PATH_MAX];
+	ssize_t len =3D strlen(val);
+	int fd, ret =3D 0;
+
+	snprintf(path, sizeof(path), "%s/%s", dir, name);
+	fd =3D open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	if (write(fd, val, len) !=3D len)
+		ret =3D -1;
+	close(fd);
+	return ret;
+}
+
+/* Write @val to the file @name of the directory fd @dirfd. Return 0 or -1. =
*/
+static int write_file_at(int dirfd, const char *name, const char *val)
+{
+	ssize_t len =3D strlen(val);
+	int fd, ret =3D 0;
+
+	fd =3D openat(dirfd, name, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	if (write(fd, val, len) !=3D len)
+		ret =3D -1;
+	close(fd);
+	return ret;
+}
+
+/* Read the file @name of @dir into @buf. Return 0 or -1. */
+static int read_file(const char *dir, const char *name, char *buf, size_t si=
ze)
+{
+	char path[PATH_MAX];
+	ssize_t len;
+	int fd;
+
+	snprintf(path, sizeof(path), "%s/%s", dir, name);
+	fd =3D open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
+	len =3D read(fd, buf, size - 1);
+	close(fd);
+	if (len < 0)
+		return -1;
+	buf[len] =3D '\0';
+	return 0;
+}
+
+/* Find the mount point of cgroup v2 in @root. Return 0 or -1. */
+static int find_cgroup2(char *root, size_t size)
+{
+	char line[PATH_MAX + 128], dir[PATH_MAX], type[64];
+	FILE *f =3D fopen("/proc/self/mounts", "r");
+	int ret =3D -1;
+
+	while (f && ret && fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%*s %4095s %63s", dir, type) =3D=3D 2 &&
+		    !strcmp(type, "cgroup2")) {
+			snprintf(root, size, "%s", dir);
+			ret =3D 0;
+		}
+	}
+	if (f)
+		fclose(f);
+	return ret;
+}
+
+/*
+ * Make the cpuset @cg of two CPUs of @all, under the cgroup v2 root
+ * @root. Set *@added if the cpuset controller had to be enabled. Return
+ * 0, or -1 if the system has no such cpuset.
+ */
+static int make_cpuset(const char *root, char *cg, size_t size,
+		       const cpu_set_t *all, bool *added)
+{
+	char buf[256], cpus[32];
+	cpu_set_t two;
+	int cpu, n =3D 0;
+
+	*added =3D false;
+	if (read_file(root, "cgroup.controllers", buf, sizeof(buf)) ||
+	    !strstr(buf, "cpuset"))
+		return -1;
+	if (read_file(root, "cgroup.subtree_control", buf, sizeof(buf)))
+		return -1;
+	if (!strstr(buf, "cpuset")) {
+		if (write_file(root, "cgroup.subtree_control", "+cpuset"))
+			return -1;
+		*added =3D true;
+	}
+	snprintf(cg, size, "%s/mm_cid_bound_test", root);
+	if (mkdir(cg, 0755) && errno !=3D EEXIST)
+		return -1;
+	narrow_cpus(&two, all, URING_CPUS);
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		if (CPU_ISSET(cpu, &two))
+			n +=3D snprintf(cpus + n, sizeof(cpus) - n, n ? ",%d" : "%d", cpu);
+	}
+	return write_file(cg, "cpuset.cpus", cpus);
+}
+
+static void remove_cpuset(const char *root, const char *cg, bool added)
+{
+	if (rmdir(cg))
+		ksft_print_msg("rmdir %s: %s\n", cg, strerror(errno));
+	if (added && write_file(root, "cgroup.subtree_control", "-cpuset"))
+		ksft_print_msg("the cpuset controller stays enabled\n");
+}
+
+static void test_uring(const cpu_set_t *all)
+{
+	const char *name =3D "io_uring SQPOLL thread in a cpuset of 2 CPUs: below t=
he possible CPUs";
+	char root[PATH_MAX], cg[PATH_MAX + 32] =3D "";
+	bool added =3D false;
+	int status =3D 0;
+	pid_t child;
+
+	/* No CPU outside the cpuset: the SQPOLL thread cannot widen the mm. */
+	if (CPU_COUNT(all) <=3D URING_CPUS) {
+		ksft_test_result_skip("%s: needs more than %d CPUs\n", name, URING_CPUS);
+		return;
+	}
+	/* A cpuset, not sched_setaffinity(): see run_child_uring(). */
+	if (find_cgroup2(root, sizeof(root))) {
+		ksft_test_result_skip("%s: no cgroup v2\n", name);
+		return;
+	}
+	if (make_cpuset(root, cg, sizeof(cg), all, &added)) {
+		ksft_print_msg("cpuset of 2 CPUs: %s\n", strerror(errno));
+		if (cg[0])
+			rmdir(cg);
+		if (added)
+			write_file(root, "cgroup.subtree_control", "-cpuset");
+		ksft_test_result_skip("%s: no cgroup v2 cpuset\n", name);
+		return;
+	}
+	child =3D fork();
+	if (!child) {
+		pid_t pid;
+
+		if (write_file(cg, "cgroup.procs", "0"))
+			_exit(CHILD_ERROR);
+		/*
+		 * The allowed CPUs of an mm only grow, so this one keeps all
+		 * CPUs. A new mm starts with the two CPUs of the cpuset.
+		 */
+		pid =3D fork();
+		if (!pid)
+			_exit(run_child_uring());
+		if (pid < 0 || waitpid(pid, &status, 0) !=3D pid ||
+		    !WIFEXITED(status))
+			_exit(CHILD_ERROR);
+		_exit(WEXITSTATUS(status));
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	remove_cpuset(root, cg, added);
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	if (WEXITSTATUS(status) & CHILD_SKIP) {
+		ksft_test_result_skip("%s: no io_uring\n", name);
+		return;
+	}
+	/* The CPU count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("SQPOLL in a cpuset of 2 CPUs: above the CPU count target\n=
");
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
+static void test_join(const cpu_set_t *all)
+{
+	const char *name =3D "join from a wider cpuset: below the possible CPUs";
+	char root[PATH_MAX], cg[PATH_MAX + 32] =3D "", wide[PATH_MAX + 32];
+	bool added =3D false;
+	int status =3D 0, widefd;
+	pid_t child;
+
+	/* With fewer CPUs the kernel keeps the CPUs as owners of the IDs. */
+	if (CPU_COUNT(all) < WIDEN_MIN_CPUS || nr_possible < WIDEN_MIN_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", name, WIDEN_MIN_CPUS);
+		return;
+	}
+	if (find_cgroup2(root, sizeof(root))) {
+		ksft_test_result_skip("%s: no cgroup v2\n", name);
+		return;
+	}
+	if (make_cpuset(root, cg, sizeof(cg), all, &added)) {
+		ksft_print_msg("cpuset of 2 CPUs: %s\n", strerror(errno));
+		if (cg[0])
+			rmdir(cg);
+		if (added)
+			write_file(root, "cgroup.subtree_control", "-cpuset");
+		ksft_test_result_skip("%s: no cgroup v2 cpuset\n", name);
+		return;
+	}
+	/* A cpuset with no CPUs of its own has all the CPUs of the root. */
+	snprintf(wide, sizeof(wide), "%s/mm_cid_bound_test_wide", root);
+	if (mkdir(wide, 0755) && errno !=3D EEXIST) {
+		ksft_print_msg("mkdir %s: %s\n", wide, strerror(errno));
+		remove_cpuset(root, cg, added);
+		ksft_exit_fail_msg("cannot make a cpuset of all CPUs\n");
+	}
+	widefd =3D open(wide, O_RDONLY | O_DIRECTORY);
+	if (widefd < 0) {
+		ksft_print_msg("open %s: %s\n", wide, strerror(errno));
+		rmdir(wide);
+		remove_cpuset(root, cg, added);
+		ksft_exit_fail_msg("cannot make a cpuset of all CPUs\n");
+	}
+	all_cpus =3D *all;
+
+	child =3D fork();
+	if (!child) {
+		pid_t pid;
+
+		if (write_file(cg, "cgroup.procs", "0"))
+			_exit(CHILD_ERROR);
+		/* A new mm starts with the two CPUs of the cpuset. */
+		pid =3D fork();
+		if (!pid)
+			_exit(run_child_join(widefd));
+		if (pid < 0 || waitpid(pid, &status, 0) !=3D pid ||
+		    !WIFEXITED(status))
+			_exit(CHILD_ERROR);
+		_exit(WEXITSTATUS(status));
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	close(widefd);
+	if (rmdir(wide))
+		ksft_print_msg("rmdir %s: %s\n", wide, strerror(errno));
+	remove_cpuset(root, cg, added);
+	if (!WIFEXITED(status) || (WEXITSTATUS(status) & CHILD_ERROR))
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	if (WEXITSTATUS(status) & CHILD_SKIP) {
+		ksft_test_result_skip("%s: no clone3() into a cgroup\n", name);
+		return;
+	}
+	/* The thread count is a target. Only the bound decides the result. */
+	if (WEXITSTATUS(status) & OVER_STRICT)
+		ksft_print_msg("join from a wider cpuset: above the thread count target\n"=
);
+	ksft_test_result(!(WEXITSTATUS(status) & OVER_POSSIBLE), "%s\n", name);
+}
+
+int main(void)
+{
+	cpu_set_t all;
+	int nr_all;
+
+	ksft_print_header();
+	ksft_set_plan(6);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all), &all))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+	nr_all =3D CPU_COUNT(&all);
+	ksft_print_msg("%d possible CPUs, %d allowed\n", nr_possible, nr_all);
+
+	test_ramp(&all, 2, "2 CPUs");
+	test_ramp(&all, 4, "4 CPUs");
+	test_ramp(&all, nr_all, "all CPUs");
+	test_widen(&all);
+	test_uring(&all);
+	test_join(&all);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c b/tools=
/testing/selftests/rseq/mm_cid_exec_affinity_test.c
new file mode 100644
index 000000000000..3aa82f141df4
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_exec_affinity_test.c
@@ -0,0 +1,288 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * The concurrency IDs after another process widens the affinity of a task
+ * during its execve(2).
+ *
+ * The kernel sizes the ID range of an mm from the CPUs which its threads
+ * are allowed on. A task in execve(2) cannot change its own affinity, but
+ * another task can. The new mm must count the CPUs of that change.
+ *
+ * A child allowed on one CPU runs this test again with execve(2). The
+ * parent runs on another CPU. It widens the affinity of the child to all
+ * CPUs after a delay, which starts when the child is about to call
+ * execve(2). The delay differs on each attempt, so that some changes land
+ * during the execve(2).
+ *
+ * The new program waits until it is allowed on all CPUs. It runs one
+ * thread per CPU: the main thread and spinners. It lets them spread. Then
+ * it stops all spinners but the one with the largest mm_cid. A thread
+ * whose mm_cid is not below max_cids takes a free one below it when it is
+ * scheduled in. With two threads, max_cids is 2, so both must read an
+ * mm_cid below 2. If the new mm missed the change, it counts one CPU and
+ * stays in per CPU mode. The kept spinner can then keep its large mm_cid.
+ * A first case runs the same program with all CPUs allowed from the
+ * start.
+ *
+ * The new program does not change its own affinity. Such a change would
+ * add its CPUs to the mm, and hide a lost change.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MIN_CPUS	4
+#define MAX_SPINNERS	64
+#define ATTEMPTS	60
+#define MAX_DELAY_US	1500
+#define SPREAD_US	50000
+#define SETTLE_US	50000
+#define WIDE_WAIT_US	5000000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_ERROR	2
+
+struct spinner {
+	pthread_t	thread;
+	unsigned int	cid;
+	int		stop;
+};
+
+static struct spinner spinners[MAX_SPINNERS];
+static int nap;
+
+static void *spinner_fn(void *arg)
+{
+	struct spinner *s =3D arg;
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(s->stop)) {
+		RSEQ_WRITE_ONCE(s->cid, rseq_current_mm_cid());
+		/* Sleep, so that the next read follows a schedule in. */
+		if (RSEQ_READ_ONCE(nap))
+			usleep(1000);
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/* Stop @s and join it. Return 0, or -1 after reporting a join error. */
+static int stop_spinner(struct spinner *s)
+{
+	int err;
+
+	RSEQ_WRITE_ONCE(s->stop, 1);
+	err =3D pthread_join(s->thread, NULL);
+	if (err) {
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+		return -1;
+	}
+	return 0;
+}
+
+/*
+ * The program under test, after the execve(2). Wait for @want allowed
+ * CPUs, then check the IDs of two threads. Return a CHILD_* status.
+ */
+static int check_main(int want)
+{
+	unsigned int spread_cid =3D 0, cid, own;
+	int nr =3D want < MAX_SPINNERS ? want : MAX_SPINNERS;
+	int i, err, started =3D 0, keep =3D 0, waited =3D 0, failed =3D 0;
+	cpu_set_t mask;
+
+	for (;;) {
+		if (sched_getaffinity(0, sizeof(mask), &mask))
+			return CHILD_ERROR;
+		if (CPU_COUNT(&mask) =3D=3D want)
+			break;
+		if (waited >=3D WIDE_WAIT_US) {
+			fprintf(stderr, "allowed on %d CPUs, expected %d\n",
+				CPU_COUNT(&mask), want);
+			return CHILD_ERROR;
+		}
+		usleep(100);
+		waited +=3D 100;
+	}
+	if (rseq_register_current_thread())
+		return CHILD_ERROR;
+
+	/* One thread per CPU, this one included. */
+	for (i =3D 0; i < nr - 1; i++) {
+		err =3D pthread_create(&spinners[i].thread, NULL, spinner_fn, &spinners[i]=
);
+		if (err) {
+			fprintf(stderr, "pthread_create: %s\n", strerror(err));
+			break;
+		}
+		started++;
+	}
+	if (started)
+		usleep(SPREAD_US);
+
+	/* Keep the thread with the largest mm_cid. */
+	for (i =3D 0; i < started; i++) {
+		cid =3D RSEQ_READ_ONCE(spinners[i].cid);
+		if (cid >=3D spread_cid) {
+			spread_cid =3D cid;
+			keep =3D i;
+		}
+	}
+	for (i =3D 0; i < started; i++) {
+		if (i !=3D keep && stop_spinner(&spinners[i]))
+			failed =3D 1;
+	}
+	if (failed || started < nr - 1) {
+		if (started)
+			stop_spinner(&spinners[keep]);
+		return CHILD_ERROR;
+	}
+
+	RSEQ_WRITE_ONCE(nap, 1);
+	usleep(SETTLE_US);
+	cid =3D RSEQ_READ_ONCE(spinners[keep].cid);
+	own =3D rseq_current_mm_cid();
+	if (stop_spinner(&spinners[keep]))
+		return CHILD_ERROR;
+
+	if (cid >=3D 2 || own >=3D 2) {
+		fprintf(stderr,
+			"mm_cid %u and %u with 2 threads, largest spinner mm_cid %u with %d threa=
ds\n",
+			own, cid, spread_cid, nr);
+		return CHILD_FAIL;
+	}
+	return CHILD_PASS;
+}
+
+static void busy_wait_us(int us)
+{
+	struct timespec start, now;
+
+	clock_gettime(CLOCK_MONOTONIC, &start);
+	do {
+		clock_gettime(CLOCK_MONOTONIC, &now);
+	} while ((now.tv_sec - start.tv_sec) * 1000000L +
+		 (now.tv_nsec - start.tv_nsec) / 1000 < us);
+}
+
+/*
+ * Run the program under test in a new process that starts on the CPUs in
+ * @start. Widen its affinity to @all after @delay_us, unless @delay_us is
+ * negative. Run on the CPUs in @beside meanwhile. Return a CHILD_* status.
+ */
+static int run_attempt(const cpu_set_t *start, const cpu_set_t *beside,
+		       const cpu_set_t *all, int delay_us)
+{
+	char want[16], arg0[] =3D "mm_cid_exec_affinity_test", arg1[] =3D "check";
+	char *const av[] =3D { arg0, arg1, want, NULL };
+	int go[2], status =3D 0;
+	pid_t child;
+	char c =3D 0;
+
+	snprintf(want, sizeof(want), "%d", CPU_COUNT(all));
+	if (pipe2(go, O_CLOEXEC))
+		ksft_exit_fail_msg("pipe2: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*start), start))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child) {
+		if (write(go[1], &c, 1) !=3D 1)
+			_exit(CHILD_ERROR);
+		execv("/proc/self/exe", av);
+		_exit(CHILD_ERROR);
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	/* On the CPU of the child, the change would wait for its execve(2). */
+	if (sched_setaffinity(0, sizeof(*beside), beside))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	close(go[1]);
+	if (read(go[0], &c, 1) =3D=3D 1 && delay_us >=3D 0) {
+		busy_wait_us(delay_us);
+		/* The child is in execve(2), or about to enter or leave it. */
+		if (sched_setaffinity(child, sizeof(*all), all))
+			ksft_print_msg("sched_setaffinity on the child: %s\n", strerror(errno));
+	}
+	close(go[0]);
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	return WEXITSTATUS(status);
+}
+
+int main(int argc, char **argv)
+{
+	cpu_set_t all, one, beside;
+	int status, i, cpu;
+
+	if (argc =3D=3D 3 && !strcmp(argv[1], "check"))
+		return check_main(atoi(argv[2]));
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all), &all))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	if (CPU_COUNT(&all) < MIN_CPUS) {
+		ksft_test_result_skip("all CPUs allowed before execve: fewer than %d CPUs\=
n",
+				      MIN_CPUS);
+		ksft_test_result_skip("affinity widened during execve: fewer than %d CPUs\=
n",
+				      MIN_CPUS);
+		ksft_finished();
+	}
+
+	/* The child starts on the first CPU, the parent runs on the second. */
+	CPU_ZERO(&one);
+	CPU_ZERO(&beside);
+	for (cpu =3D 0; cpu < CPU_SETSIZE; cpu++) {
+		if (!CPU_ISSET(cpu, &all))
+			continue;
+		if (!CPU_COUNT(&one)) {
+			CPU_SET(cpu, &one);
+		} else {
+			CPU_SET(cpu, &beside);
+			break;
+		}
+	}
+
+	status =3D run_attempt(&all, &all, &all, -1);
+	if (status =3D=3D CHILD_ERROR)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	ksft_test_result(status =3D=3D CHILD_PASS, "all CPUs allowed before execve\=
n");
+
+	for (i =3D 0; i < ATTEMPTS; i++) {
+		status =3D run_attempt(&one, &beside, &all, (i * 37) % MAX_DELAY_US);
+		if (status =3D=3D CHILD_ERROR)
+			ksft_exit_fail_msg("the process under test failed to run\n");
+		if (status !=3D CHILD_PASS) {
+			ksft_print_msg("attempt %d, %d us delay before the affinity change\n",
+				       i, (i * 37) % MAX_DELAY_US);
+			break;
+		}
+	}
+	ksft_test_result(status =3D=3D CHILD_PASS,
+			 "affinity widened by another process during execve\n");
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/rseq/mm_cid_execve_test.c b/tools/testin=
g/selftests/rseq/mm_cid_execve_test.c
new file mode 100644
index 000000000000..74b7ecdacd9a
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_execve_test.c
@@ -0,0 +1,618 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Check the concurrency ID that a thread reads after a failed execve(2).
+ *
+ * A failed execve(2) returns to user space in the same mm. The other
+ * threads still use CIDs of that mm. The mm_cid that the task reads must
+ * be a valid ID: below the number of possible CPUs. The kernel also aims
+ * at an ID below the number of allowed CPUs. That is a target: the test
+ * prints a note when it is missed.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", the task
+ * left the CID management of the mm in execve(2) and joined it again on
+ * failure. In per CPU mode, it then returned to user space with no CID, and
+ * read 0x80000000.
+ *
+ * A second case covers the last user of the mm. The kernel keeps per CPU
+ * mode down to one thread when the mm counts one allowed CPU. The case
+ * makes such a thread run on a second CPU, which the mm does not count.
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", this
+ * leaked a CID. The comment above run_child_widened() has the sequence as
+ * a diagram.
+ *
+ * Per CPU mode needs more threads than the mm has CIDs. The number of CIDs
+ * follows the union of the allowed CPUs of the threads, which only grows.
+ * The affinity is therefore narrowed before the fork(2) that creates the
+ * process under test. A few threads are then enough on any machine.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define NARROW_CPUS	2
+#define THREADS		4
+#define ROUNDS		100
+#define ATTEMPTS	50
+#define MOVE_EXECS	300
+
+/* Exit status of the process under test. */
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_SKIP	2
+#define CHILD_ERROR	3
+
+static int stop;
+static int nr_possible;
+
+/*
+ * Stay alive as a user of the CIDs of the mm until stop is set. A thread
+ * needs no rseq area for that.
+ */
+static void *waiter(void *arg)
+{
+	while (!RSEQ_READ_ONCE(stop))
+		(void)sched_yield();
+	return NULL;
+}
+
+/* Join @t. Return 0, or the error number after reporting it. */
+static int join_thread(pthread_t t)
+{
+	int err =3D pthread_join(t, NULL);
+
+	if (err)
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+	return err;
+}
+
+/* Remove @path. Return 0, or -1 after reporting the error. */
+static int remove_file(const char *path)
+{
+	if (unlink(path)) {
+		fprintf(stderr, "unlink %s: %s\n", path, strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+/*
+ * Return the directory of the test's executable, stored in @buf. Return "."
+ * if it cannot be read.
+ */
+static const char *test_dir(char *buf, size_t len)
+{
+	ssize_t n =3D readlink("/proc/self/exe", buf, len - 1);
+	char *slash;
+
+	if (n <=3D 0)
+		return ".";
+	buf[n] =3D '\0';
+	slash =3D strrchr(buf, '/');
+	if (!slash)
+		return ".";
+	*slash =3D '\0';
+	return slash =3D=3D buf ? "/" : buf;
+}
+
+/*
+ * Create a file that no binfmt handler recognises, and leave its path in
+ * @path. execve(2) on it fails with ENOEXEC in bprm_execve(), before
+ * begin_new_exec() kills the other threads. A path that does not exist
+ * would fail before bprm_execve(). Before "sched/mmcid: Move the execve()
+ * hooks into exec_mmap()", bprm_execve() called the CID hooks.
+ *
+ * The directory must allow execution, so try the directory of the test
+ * first, then /tmp. Run execve(2) once to check for ENOEXEC. Return 0 on
+ * success, or -1.
+ */
+static int make_unknown_format_file(char *path, size_t len)
+{
+	char self[PATH_MAX];
+	const char *const dirs[] =3D { test_dir(self, sizeof(self)), "/tmp" };
+	static const char junk[] =3D "not a binary of any known format\n";
+	unsigned int i;
+
+	for (i =3D 0; i < ARRAY_SIZE(dirs); i++) {
+		char *const av[] =3D { path, NULL };
+		bool written;
+		int fd;
+
+		snprintf(path, len, "%s/mm_cid_execve_test.XXXXXX", dirs[i]);
+		fd =3D mkstemp(path);
+		if (fd < 0)
+			continue;
+		written =3D write(fd, junk, sizeof(junk) - 1) =3D=3D (ssize_t)sizeof(junk)=
 - 1 &&
+			  !fchmod(fd, 0755);
+		/* An open file would make execve(2) fail with ETXTBSY. */
+		if (close(fd) || !written) {
+			remove_file(path);
+			continue;
+		}
+		if (execve(path, av, NULL) =3D=3D -1 && errno =3D=3D ENOEXEC)
+			return 0;
+		remove_file(path);
+	}
+	return -1;
+}
+
+/*
+ * The process under test. Start THREADS threads on a narrow set of CPUs.
+ * Then fail execve(2) in a loop and read the mm_cid after each call.
+ * Return a CHILD_* status.
+ */
+static int run_child(void)
+{
+	pthread_t thread[THREADS];
+	char path[PATH_MAX];
+	unsigned int nr_allowed, worst =3D 0;
+	cpu_set_t mask;
+	int i, err =3D 0, started =3D 0, ret =3D CHILD_PASS;
+
+	/* The kernel aims at IDs below the allowed CPUs: a target. */
+	if (sched_getaffinity(0, sizeof(mask), &mask)) {
+		fprintf(stderr, "sched_getaffinity: %s\n", strerror(errno));
+		return CHILD_ERROR;
+	}
+	nr_allowed =3D CPU_COUNT(&mask);
+
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from: %s\n",
+			strerror(errno));
+		return CHILD_SKIP;
+	}
+
+	for (i =3D 0; i < THREADS; i++) {
+		err =3D pthread_create(&thread[i], NULL, waiter, NULL);
+		if (err)
+			break;
+		started++;
+	}
+	if (started < THREADS) {
+		fprintf(stderr, "pthread_create: %s\n", strerror(err));
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	for (i =3D 0; i < ROUNDS; i++) {
+		char *const av[] =3D { path, NULL };
+		unsigned int cid;
+
+		if (!execve(path, av, NULL)) {
+			fprintf(stderr, "execve(%s) succeeded, expected ENOEXEC\n", path);
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+		if (errno !=3D ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+		cid =3D rseq_current_mm_cid();
+		if (cid > worst)
+			worst =3D cid;
+		/* The number of possible CPUs is the only bound. */
+		if (cid >=3D (unsigned int)nr_possible) {
+			fprintf(stderr, "mm_cid %u (0x%x) after a failed execve, round %d of %d\n=
",
+				cid, cid, i, ROUNDS);
+			ret =3D CHILD_FAIL;
+			goto out;
+		}
+	}
+	fprintf(stderr, "%d threads, %d failed execve, largest mm_cid %u, %d possib=
le CPUs%s\n",
+		started + 1, ROUNDS, worst, nr_possible,
+		worst >=3D nr_allowed ? ", reaches the number of allowed CPUs" : "");
+out:
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 0; i < started; i++) {
+		if (join_thread(thread[i]) && ret =3D=3D CHILD_PASS)
+			ret =3D CHILD_ERROR;
+	}
+	if (remove_file(path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+	return ret;
+}
+
+/* Run on @cpu and return the mm_cid read there. */
+static unsigned int cid_on_cpu(int cpu)
+{
+	cpu_set_t one;
+
+	CPU_ZERO(&one);
+	CPU_SET(cpu, &one);
+	if (sched_setaffinity(0, sizeof(one), &one))
+		return UINT_MAX;
+	return rseq_current_mm_cid();
+}
+
+/* What the process under test and its helper share in run_child_widened(). =
*/
+struct widen_shared {
+	int phase;
+	int widened;
+};
+
+static int widen_cpu[NARROW_CPUS];
+
+static uint64_t now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return (uint64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
+}
+
+/* Spin until @sh->phase reaches @phase. Return false after two seconds. */
+static bool widen_wait(struct widen_shared *sh, int phase)
+{
+	uint64_t end =3D now_ms() + 2000;
+
+	while (RSEQ_READ_ONCE(sh->phase) < phase) {
+		if (now_ms() > end)
+			return false;
+	}
+	return true;
+}
+
+/*
+ * The helper of run_child_widened(). @pid is the process under test, which
+ * starts on the CPU @a.
+ * - Phase 1: widen the affinity of @pid to @a and @b, @delay_us after the
+ *   start of its first execve(2) loop.
+ * - Phase 2: keep the CPU @a busy, so that the scheduler moves @pid to @b.
+ * - Phase 3: move @pid back to @a, @delay_us after the start of its second
+ *   execve(2) loop.
+ * Return the exit status of the helper.
+ */
+static int widen_helper(struct widen_shared *sh, pid_t pid, int a, int b, in=
t delay_us)
+{
+	cpu_set_t set;
+
+	/* Run beside the process under test, not on its CPU. */
+	CPU_ZERO(&set);
+	CPU_SET(b, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 1))
+		return 1;
+	usleep(delay_us);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(pid, sizeof(set), &set))
+		return 1;
+	RSEQ_WRITE_ONCE(sh->widened, 1);
+
+	if (!widen_wait(sh, 2))
+		return 1;
+	CPU_ZERO(&set);
+	CPU_SET(a, &set);
+	if (sched_setaffinity(0, sizeof(set), &set) || !widen_wait(sh, 3))
+		return 1;
+	usleep(delay_us);
+	return !!sched_setaffinity(pid, sizeof(set), &set);
+}
+
+/*
+ * Fail execve(2) on @path MOVE_EXECS times. Return 0, or -1 after reporting
+ * an error other than ENOEXEC.
+ */
+static int fail_execs(char *path)
+{
+	int i;
+
+	for (i =3D 0; i < MOVE_EXECS; i++) {
+		char *const av[] =3D { path, NULL };
+
+		if (execve(path, av, NULL) =3D=3D -1 && errno !=3D ENOEXEC) {
+			fprintf(stderr, "execve(%s): %s, expected ENOEXEC\n",
+				path, strerror(errno));
+			return -1;
+		}
+	}
+	return 0;
+}
+
+/*
+ * The second process under test, P. The test forks it with one allowed
+ * CPU, A, so its mm counts one allowed CPU. B is a second CPU. P forks a
+ * helper process, H, to make the affinity changes. A change made by P
+ * itself would reach the mm. T is a thread of P. T can run on A or on B,
+ * with the same outcome.
+ *
+ * Before "sched/mmcid: Move the execve() hooks into exec_mmap()", a failed
+ * execve(2) left the mm and rejoined it. P then leaked a CID:
+ *
+ *   CPU A                                CPU B
+ *
+ *                                        H: sched_setaffinity(H, {B})
+ *   P: execve(), fails with ENOEXEC
+ *        sched_mm_cid_before_execve()
+ *          mm_cid.users =3D 0
+ *                                        H: sched_setaffinity(P, {A, B})
+ *                                             mm_update_cpus_allowed()
+ *                                               mm_cid.users is 0: return
+ *                                               nr_cpus_allowed stays 1
+ *                                        H: spins
+ *        sched_mm_cid_after_execve()
+ *          mm_cid.users =3D 1, P gets CID 0
+ *   P: pthread_create(T)
+ *        sched_mm_cid_fork(T)
+ *          users 2 > max_cids 1: per CPU mode
+ *          A owns CID 0
+ *   T: exits
+ *        sched_mm_cid_exit(T)
+ *          users 1, not below pcpu_thrs 1:
+ *          still per CPU mode
+ *                                        H: sched_setaffinity(H, {A})
+ *   H: spins
+ *                                        P: moved to B by the scheduler
+ *                                             mm_cid_schedin(): B owns CID 1
+ *                                        P: execve(), fails with ENOEXEC
+ *                                             sched_mm_cid_before_execve()
+ *                                               mm_cid.users =3D 0
+ *                                               CID 1 freed, A keeps CID 0
+ *   H: sched_setaffinity(P, {A})
+ *   P: moved to A
+ *        sched_mm_cid_after_execve()
+ *          mm_get_cid(): CID 0 taken, so CID 1
+ *          A now owns CID 1: CID 0 leaks
+ *   P: reads mm_cid 1 on A
+ *
+ * Since that change, a failed execve(2) stays in the mm. Both changes of
+ * H then reach it.
+ *
+ * P must read 0 on both CPUs at the end. Each change of H has to land
+ * while P is inside an execve(2). So the case runs many times, each time
+ * with another delay.
+ *
+ * Return a CHILD_* status.
+ */
+static int run_child_widened(int delay_us)
+{
+	int a =3D widen_cpu[0], b =3D widen_cpu[1], i, status, ret =3D CHILD_PASS;
+	struct widen_shared *sh;
+	pid_t helper, self =3D getpid();
+	char path[PATH_MAX];
+	pthread_t thread;
+	uint64_t end;
+
+	sh =3D mmap(NULL, sizeof(*sh), PROT_READ | PROT_WRITE,
+		  MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	if (sh =3D=3D MAP_FAILED)
+		return CHILD_ERROR;
+	if (make_unknown_format_file(path, sizeof(path))) {
+		fprintf(stderr, "no directory to run an unknown format file from\n");
+		return CHILD_SKIP;
+	}
+	helper =3D fork();
+	if (helper < 0) {
+		remove_file(path);
+		return CHILD_ERROR;
+	}
+	if (!helper)
+		_exit(widen_helper(sh, self, a, b, delay_us));
+
+	RSEQ_WRITE_ONCE(sh->phase, 1);
+	if (fail_execs(path)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	end =3D now_ms() + 2000;
+	while (!RSEQ_READ_ONCE(sh->widened) && now_ms() < end)
+		;
+	if (!RSEQ_READ_ONCE(sh->widened)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	if (pthread_create(&thread, NULL, waiter, NULL)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	RSEQ_WRITE_ONCE(stop, 1);
+	if (join_thread(thread)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+
+	/* No affinity change by this process: it would reach the mm. */
+	RSEQ_WRITE_ONCE(sh->phase, 2);
+	end =3D now_ms() + 2000;
+	while (sched_getcpu() !=3D b && now_ms() < end)
+		;
+	if (sched_getcpu() !=3D b) {
+		fprintf(stderr, "the scheduler did not move the process to CPU %d\n", b);
+		ret =3D CHILD_SKIP;
+		goto out;
+	}
+
+	RSEQ_WRITE_ONCE(sh->phase, 3);
+	if (fail_execs(path)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+out:
+	if (ret !=3D CHILD_PASS)
+		kill(helper, SIGKILL);
+	if (waitpid(helper, &status, 0) !=3D helper ||
+	    (ret =3D=3D CHILD_PASS && (!WIFEXITED(status) || WEXITSTATUS(status))))
+		ret =3D CHILD_ERROR;
+	if (remove_file(path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+
+	/* The first visit lets the kernel settle, the second one is judged. */
+	for (i =3D 0; i < 2 * NARROW_CPUS && ret =3D=3D CHILD_PASS; i++) {
+		unsigned int cid =3D cid_on_cpu(widen_cpu[i % NARROW_CPUS]);
+
+		if (cid =3D=3D UINT_MAX) {
+			ret =3D CHILD_ERROR;
+		} else if (i >=3D NARROW_CPUS && cid) {
+			fprintf(stderr,
+				"single thread, mm_cid %u on CPU %d after a move from CPU %d to CPU %d\n=
",
+				cid, widen_cpu[i % NARROW_CPUS], b, a);
+			ret =3D CHILD_FAIL;
+		}
+	}
+	return ret;
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total =3D 0;
+	char sep;
+	FILE *f;
+
+	f =3D fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) =3D=3D 1) {
+		last =3D first;
+		sep =3D '\n';
+		if (fscanf(f, "%c", &sep) =3D=3D 1 && sep =3D=3D '-') {
+			if (fscanf(f, "%d", &last) !=3D 1)
+				break;
+			if (fscanf(f, "%c", &sep) !=3D 1)
+				sep =3D '\n';
+		}
+		total +=3D last - first + 1;
+		if (sep !=3D ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/* Keep the first @nr CPUs of @src in @dst. */
+static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
+{
+	int cpu, taken =3D 0;
+
+	CPU_ZERO(dst);
+	for (cpu =3D 0; cpu < CPU_SETSIZE && taken < nr; cpu++) {
+		if (!CPU_ISSET(cpu, src))
+			continue;
+		CPU_SET(cpu, dst);
+		taken++;
+	}
+	return taken;
+}
+
+/*
+ * Run @fn(@arg) in a new process and return its exit status. The affinity
+ * is @narrow when its mm is created. The union of allowed CPUs of an mm
+ * starts there and only grows.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *narrow,
+			  const cpu_set_t *allowed)
+{
+	int status =3D 0;
+	pid_t child;
+
+	if (sched_setaffinity(0, sizeof(*narrow), narrow))
+		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(fn(arg));
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*allowed), allowed))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	return WEXITSTATUS(status);
+}
+
+static void report(int status, const char *name)
+{
+	switch (status) {
+	case CHILD_PASS:
+		ksft_test_result_pass("%s\n", name);
+		break;
+	case CHILD_SKIP:
+		ksft_test_result_skip("%s\n", name);
+		break;
+	case CHILD_FAIL:
+		ksft_test_result_fail("%s\n", name);
+		break;
+	default:
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	}
+}
+
+static int run_child_threads(int unused)
+{
+	return run_child();
+}
+
+int main(void)
+{
+	static const char widened[] =3D
+		"mm_cid of a single thread after its affinity was widened during execve";
+	cpu_set_t allowed, narrow, one;
+	int status, i, cpu, nr =3D 0, passed =3D 0;
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	/* glibc before 2.35 registers no rseq area. */
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(allowed), &allowed))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+	if (!narrow_cpus(&narrow, &allowed, NARROW_CPUS))
+		ksft_exit_skip("no CPU to run on\n");
+
+	status =3D run_under_test(run_child_threads, 0, &narrow, &allowed);
+	report(status, "mm_cid after a failed execve");
+
+	for (cpu =3D 0; cpu < CPU_SETSIZE && nr < NARROW_CPUS; cpu++) {
+		if (CPU_ISSET(cpu, &narrow))
+			widen_cpu[nr++] =3D cpu;
+	}
+	if (nr < NARROW_CPUS) {
+		ksft_test_result_skip("%s: fewer than %d CPUs\n", widened, NARROW_CPUS);
+		ksft_finished();
+	}
+	narrow_cpus(&one, &allowed, 1);
+	/*
+	 * Both changes of the helper have to land inside an execve. An attempt
+	 * that skips does not end the case. The case skips only when every
+	 * attempt skips.
+	 */
+	for (i =3D 0; i < 2 * ATTEMPTS; i++) {
+		status =3D run_under_test(run_child_widened, (i * 37) % 1000, &one, &allow=
ed);
+		if (status =3D=3D CHILD_PASS)
+			passed++;
+		else if (status !=3D CHILD_SKIP)
+			break;
+	}
+	if (i =3D=3D 2 * ATTEMPTS && passed < i)
+		ksft_print_msg("%d of %d attempts skipped\n", i - passed, i);
+	if (status =3D=3D CHILD_SKIP && passed)
+		status =3D CHILD_PASS;
+	report(status, widened);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/rseq/mm_cid_transition_test.c b/tools/te=
sting/selftests/rseq/mm_cid_transition_test.c
new file mode 100644
index 000000000000..eef1a0922ca4
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_transition_test.c
@@ -0,0 +1,388 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Check the concurrency IDs while the kernel switches their ownership
+ * mode.
+ *
+ * The tasks own the IDs of an mm while there are few threads. The CPUs
+ * own them once there are more threads than IDs. The kernel switches mode
+ * when the thread count crosses a threshold. An affinity change that
+ * widens the allowed CPUs can also switch it back to per task mode.
+ *
+ * The main thread starts worker threads. It stops them after a while and
+ * waits for them to exit. Each worker does this:
+ * - It counts in an array indexed by its mm_cid, in an rseq critical
+ *   section with no lock. Two workers that run with the same mm_cid at
+ *   the same time can lose counts.
+ * - Except in case 3, worker 0 also fails execve(2) in a loop. Before
+ *   "sched/mmcid: Move the execve() hooks into exec_mmap()", each failure
+ *   left the CID management of the mm and joined it again.
+ * - Worker 1 also calls vfork(2) in a loop. The child is a user of the
+ *   CIDs of the mm until it exits.
+ *
+ * Cases 1 and 2 run rounds of 1 to 16 workers, on at most four CPUs and on
+ * all CPUs. Case 3 starts three workers on two CPUs. The main thread then
+ * widens its own affinity while the workers count.
+ *
+ * The test fails when counts are lost, or when an mm_cid is not below the
+ * number of possible CPUs. A kernel that loops in mm_get_cid() shows as a
+ * timeout.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define MAX_CIDS	CPU_SETSIZE
+#define MAX_WORKERS	16
+#define ROUNDS		200
+#define WIDEN_RUNS	100
+#define ROUND_US	500
+#define MAX_TRIES	1000000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_ERROR	2
+
+struct worker {
+	pthread_t	thread;
+	intptr_t	counted;
+	unsigned int	bad_cid;
+	bool		execs;
+	bool		vforks;
+};
+
+static intptr_t counts[MAX_CIDS];
+static struct worker workers[MAX_WORKERS];
+static int stop;
+static int nr_possible;
+static cpu_set_t all_cpus;
+static char exec_path[PATH_MAX];
+
+/*
+ * Add one to the count of the current mm_cid. Record an mm_cid not below
+ * the possible CPUs in @w instead.
+ */
+static void count_one(struct worker *w)
+{
+	for (;;) {
+		unsigned int cid =3D rseq_current_mm_cid();
+
+		if (cid >=3D (unsigned int)nr_possible || cid >=3D MAX_CIDS) {
+			w->bad_cid =3D cid;
+			return;
+		}
+		if (!rseq_addv(RSEQ_MO_RELAXED, RSEQ_PERCPU_MM_CID, &counts[cid], 1, cid))=
 {
+			w->counted++;
+			return;
+		}
+	}
+}
+
+static int join_failed;
+
+/* Join @t. Report an error and set join_failed if that fails. */
+static void join_thread(pthread_t t)
+{
+	int err =3D pthread_join(t, NULL);
+
+	if (err) {
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+		RSEQ_WRITE_ONCE(join_failed, 1);
+	}
+}
+
+/* Remove @path. Return 0, or -1 after reporting the error. */
+static int remove_file(const char *path)
+{
+	if (unlink(path)) {
+		fprintf(stderr, "unlink %s: %s\n", path, strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+static void *worker_fn(void *arg)
+{
+	struct worker *w =3D arg;
+	char *const av[] =3D { exec_path, NULL };
+	int i;
+
+	if (rseq_register_current_thread())
+		abort();
+	while (!RSEQ_READ_ONCE(stop) && w->bad_cid =3D=3D UINT_MAX) {
+		for (i =3D 0; i < 100; i++)
+			count_one(w);
+		if (w->execs && execve(exec_path, av, NULL) =3D=3D -1 && errno !=3D ENOEXE=
C) {
+			fprintf(stderr, "execve: %s, expected ENOEXEC\n", strerror(errno));
+			abort();
+		}
+		if (w->vforks) {
+			pid_t pid =3D vfork();
+
+			if (!pid)
+				_exit(0);
+			if (pid < 0 || waitpid(pid, NULL, 0) !=3D pid) {
+				fprintf(stderr, "vfork: %s\n", strerror(errno));
+				abort();
+			}
+		}
+	}
+	rseq_unregister_current_thread();
+	return NULL;
+}
+
+/*
+ * Run @nr workers for a while. Unless @widen_us is negative, widen the
+ * affinity of this thread to all CPUs @widen_us after the start. Return 0,
+ * or -1 on an error.
+ */
+static int run_round(int nr, int widen_us)
+{
+	int i, started =3D 0, widened =3D 1;
+
+	RSEQ_WRITE_ONCE(stop, 0);
+	for (i =3D 0; i < nr; i++) {
+		int err, tries =3D 0;
+
+		workers[i].execs =3D i =3D=3D 0 && exec_path[0];
+		workers[i].vforks =3D i =3D=3D 1;
+		/* clone(CLONE_FS) fails with EAGAIN while a thread is in execve. */
+		do {
+			err =3D pthread_create(&workers[i].thread, NULL, worker_fn, &workers[i]);
+			if (err =3D=3D EAGAIN)
+				sched_yield();
+		} while (err =3D=3D EAGAIN && ++tries < MAX_TRIES);
+		if (err)
+			break;
+		started++;
+	}
+	if (widen_us >=3D 0) {
+		usleep(widen_us);
+		/* The union of allowed CPUs of the mm grows. */
+		if (sched_setaffinity(0, sizeof(all_cpus), &all_cpus)) {
+			fprintf(stderr, "sched_setaffinity: %s\n", strerror(errno));
+			widened =3D 0;
+		}
+	}
+	usleep(ROUND_US);
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 0; i < started; i++)
+		join_thread(workers[i].thread);
+	return started =3D=3D nr && widened && !RSEQ_READ_ONCE(join_failed) ? 0 : -=
1;
+}
+
+/*
+ * Compare the sum of the array with the counts of the workers, and report
+ * any mm_cid not below the possible CPUs. Return a CHILD_* status.
+ */
+static int check_counts(const char *what)
+{
+	intptr_t counted =3D 0, total =3D 0;
+	int i, ret =3D CHILD_PASS;
+
+	for (i =3D 0; i < MAX_WORKERS; i++) {
+		counted +=3D workers[i].counted;
+		if (workers[i].bad_cid !=3D UINT_MAX) {
+			fprintf(stderr, "%s: mm_cid %u (0x%x), %d possible CPUs\n",
+				what, workers[i].bad_cid, workers[i].bad_cid, nr_possible);
+			ret =3D CHILD_FAIL;
+		}
+	}
+	for (i =3D 0; i < MAX_CIDS; i++)
+		total +=3D counts[i];
+	if (total !=3D counted) {
+		fprintf(stderr, "%s: %ld counts lost out of %ld: two threads ran with one =
mm_cid\n",
+			what, (long)(counted - total), (long)counted);
+		ret =3D CHILD_FAIL;
+	}
+	return ret;
+}
+
+static void init_workers(void)
+{
+	int i;
+
+	for (i =3D 0; i < MAX_WORKERS; i++)
+		workers[i].bad_cid =3D UINT_MAX;
+}
+
+/*
+ * Create a file in @dir that no binfmt handler recognises, and leave its
+ * path in exec_path. execve(2) on it fails with ENOEXEC in bprm_execve(),
+ * before the other threads are killed. Return 0, or -1.
+ */
+static int make_unknown_format_file(const char *dir)
+{
+	static const char junk[] =3D "not a binary of any known format\n";
+	char *const av[] =3D { exec_path, NULL };
+	bool written;
+	int fd;
+
+	snprintf(exec_path, sizeof(exec_path), "%s/mm_cid_transition_test.XXXXXX", =
dir);
+	fd =3D mkstemp(exec_path);
+	if (fd < 0)
+		goto fail;
+	written =3D write(fd, junk, sizeof(junk) - 1) =3D=3D (ssize_t)sizeof(junk) =
- 1 &&
+		  !fchmod(fd, 0755);
+	if (close(fd) || !written)
+		goto unlink;
+	if (execve(exec_path, av, NULL) =3D=3D -1 && errno =3D=3D ENOEXEC)
+		return 0;
+unlink:
+	remove_file(exec_path);
+fail:
+	exec_path[0] =3D '\0';
+	return -1;
+}
+
+/* Rounds of 1 to MAX_WORKERS threads: the count crosses both thresholds. */
+static int run_child_rounds(int unused)
+{
+	int round, ret;
+
+	init_workers();
+	/* Without the file the rounds run with no execve. */
+	if (make_unknown_format_file("/tmp") && make_unknown_format_file("."))
+		fprintf(stderr, "no unknown format file: the rounds run without execve\n");
+	for (round =3D 0; round < ROUNDS; round++) {
+		if (run_round(1 + (round * 7) % MAX_WORKERS, -1)) {
+			ret =3D CHILD_ERROR;
+			goto out;
+		}
+	}
+	ret =3D check_counts("thread count changes");
+out:
+	if (exec_path[0] && remove_file(exec_path) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+	return ret;
+}
+
+/* Run one round that widens the allowed CPUs @delay_us after its start. */
+static int run_child_widen(int delay_us)
+{
+	init_workers();
+	if (run_round(3, delay_us))
+		return CHILD_ERROR;
+	return check_counts("affinity change");
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total =3D 0;
+	char sep;
+	FILE *f;
+
+	f =3D fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) =3D=3D 1) {
+		last =3D first;
+		sep =3D '\n';
+		if (fscanf(f, "%c", &sep) =3D=3D 1 && sep =3D=3D '-') {
+			if (fscanf(f, "%d", &last) !=3D 1)
+				break;
+			if (fscanf(f, "%c", &sep) !=3D 1)
+				sep =3D '\n';
+		}
+		total +=3D last - first + 1;
+		if (sep !=3D ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/* Keep the first @nr CPUs of @src in @dst. */
+static int narrow_cpus(cpu_set_t *dst, const cpu_set_t *src, int nr)
+{
+	int cpu, taken =3D 0;
+
+	CPU_ZERO(dst);
+	for (cpu =3D 0; cpu < CPU_SETSIZE && taken < nr; cpu++) {
+		if (!CPU_ISSET(cpu, src))
+			continue;
+		CPU_SET(cpu, dst);
+		taken++;
+	}
+	return taken;
+}
+
+/*
+ * Run @fn(@arg) in a new process and return its exit status. The affinity
+ * is @narrow when its mm is created. The union of allowed CPUs of an mm
+ * starts there and only grows.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *narrow)
+{
+	int status =3D 0;
+	pid_t child;
+
+	if (sched_setaffinity(0, sizeof(*narrow), narrow))
+		ksft_exit_skip("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child)
+		_exit(fn(arg));
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(all_cpus), &all_cpus))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	if (WEXITSTATUS(status) > CHILD_FAIL)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	return WEXITSTATUS(status);
+}
+
+int main(void)
+{
+	cpu_set_t narrow;
+	int status, i;
+
+	ksft_print_header();
+	ksft_set_plan(3);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all_cpus), &all_cpus))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+
+	narrow_cpus(&narrow, &all_cpus, 4);
+	status =3D run_under_test(run_child_rounds, 0, &narrow);
+	ksft_test_result(status =3D=3D CHILD_PASS, "thread count changes on at most=
 4 CPUs\n");
+
+	status =3D run_under_test(run_child_rounds, 0, &all_cpus);
+	ksft_test_result(status =3D=3D CHILD_PASS, "thread count changes on all CPU=
s\n");
+
+	narrow_cpus(&narrow, &all_cpus, 2);
+	for (i =3D 0; i < WIDEN_RUNS; i++) {
+		status =3D run_under_test(run_child_widen, (i * 13) % ROUND_US, &narrow);
+		if (status !=3D CHILD_PASS)
+			break;
+	}
+	ksft_test_result(status =3D=3D CHILD_PASS, "affinity change widens the allo=
wed CPUs\n");
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/rseq/mm_cid_window_test.c b/tools/testin=
g/selftests/rseq/mm_cid_window_test.c
new file mode 100644
index 000000000000..32527fd3015f
--- /dev/null
+++ b/tools/testing/selftests/rseq/mm_cid_window_test.c
@@ -0,0 +1,525 @@
+// SPDX-License-Identifier: LGPL-2.1
+/*
+ * Two race windows of the concurrency ID mode switches.
+ *
+ * Each case drives its threads through one sequence in which the kernel
+ * used to loop in mm_get_cid(), looking for a free ID. The window is
+ * narrow, so an attempt rarely lands in it. Each attempt uses another
+ * delay. On a kernel with the bug, an attempt that misses the window
+ * passes. A kernel that loops shows as a timeout.
+ *
+ * Case 1 needs a kernel where a failed execve(2) leaves the mm and
+ * rejoins it, as before "sched/mmcid: Move the execve() hooks into
+ * exec_mmap()". The process runs on two CPUs, in per task mode. A and B
+ * are its two threads, on CPU 0 and CPU 1. C is the vfork(2) child of B,
+ * so it shares the mm. The mm uses two IDs, 0 and 1. On a machine with
+ * two possible CPUs, these are the only IDs.
+ *
+ *   CPU 0                                  CPU 1
+ *
+ *   A: execve(2)
+ *      sched_mm_cid_before_execve()
+ *        drops the ID of A
+ *                                          B: vfork(2)
+ *                                             sched_mm_cid_fork(C)
+ *                                               C takes the free ID
+ *                                          B: waits for C
+ *                                          C: spins, never schedules
+ *   A: execve(2) fails with ELOOP
+ *      sched_mm_cid_after_execve()
+ *        sched_mm_cid_fork(A): 3 users,
+ *        sets MM_CID_ONCPU | MM_CID_TRANSIT
+ *   A: is scheduled out, and in again
+ *      mm_cid_schedin()
+ *        mm_get_cid() loops: B and C
+ *        hold both IDs
+ *   A: mm_cid_fixup_tasks_to_cpus()
+ *      is never reached
+ *
+ * Only that fixup could free an ID, and it runs in A. With more possible
+ * CPUs, mm_get_cid() does not loop. It takes an ID of 2 or more. That ID is
+ * below the number of possible CPUs, the only bound, so the case prints a
+ * note and passes.
+ *
+ * Before that change, sched_mm_cid_fork() gives A no ID in per CPU mode.
+ * Unless A is scheduled out in the window, it returns to user space with
+ * no ID and reads an mm_cid of 0x80000000. Case 1 then fails on that
+ * value. Since that change, a failed execve(2) stays in the mm and the
+ * sequence cannot happen. Case 1 stays as a guard against a return of the
+ * rejoin.
+ *
+ * Case 2 is the sequence of commit 4327fb13fa47 ("sched/mmcid: Prevent
+ * live lock on task to CPU mode transition"). The diagram shows a kernel
+ * without the transit phase which that commit added. The process is
+ * allowed on all possible CPUs, so the mm has one ID per CPU. M is its
+ * main thread, on CPU 0. T1 and T2 are two of the threads which M starts,
+ * one on each other CPU.
+ *
+ *   CPU 0                     CPU 1                     CPU 2
+ *
+ *   M: starts one spinning
+ *      thread on each other
+ *      CPU: every ID is taken
+ *                             T1: spins                 T2: spins
+ *   M: pthread_create()
+ *      sched_mm_cid_fork():
+ *        one user too many,
+ *        switches to per CPU
+ *        mode
+ *                             T1: usleep(), then
+ *                                 mm_cid_schedin():
+ *                                 CPU 1 takes the
+ *                                 ID of T1
+ *                             T1: sched_setaffinity()
+ *                                 to CPU 2
+ *                                                       T2: preempted,
+ *                                                           keeps its ID
+ *                                                       T1: mm_cid_schedin()
+ *                                                           mm_get_cid()
+ *                                                           loops, with the
+ *                                                           rq lock held
+ *   M: mm_cid_fixup_tasks_to_cpus()
+ *      waits for the rq lock
+ *      of CPU 2
+ *
+ * With that commit, T1 drops its ID when it leaves CPU 1. mm_get_cid() on
+ * CPU 2 then takes it.
+ *
+ * A kernel with an added sleep inside the window hits it on every
+ * attempt. The thread which switches the mode, A in case 1 and M in case
+ * 2, would sleep in these places:
+ * - in sched_mm_cid_fork(), after the mode change and before
+ *   mm_cid_fixup_tasks_to_cpus() (both cases);
+ * - in sched_mm_cid_after_execve(), before sched_mm_cid_fork(), on a
+ *   kernel where a failed execve(2) rejoins the mm (case 1).
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <pthread.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "rseq.h"
+#include "kselftest.h"
+
+#define ATTEMPTS	40
+#define MAX_DELAY_US	400
+#define SPIN_MS		300
+#define SLOW_MS		100
+#define MAX_SPINNERS	256
+#define MOVE_WAIT_MS	2000
+
+#define CHILD_PASS	0
+#define CHILD_FAIL	1
+#define CHILD_SKIP	2
+#define CHILD_ERROR	3
+
+static int go, done, moved, ready, stop;
+static int pin_failed;
+static int delay_us;
+static int nr_possible;
+static int cpus[MAX_SPINNERS], nr_cpus;
+static char exec_path[PATH_MAX];
+
+static long long now_us(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000000LL + ts.tv_nsec / 1000;
+}
+
+static void busy_wait_us(int us)
+{
+	long long end =3D now_us() + us;
+
+	while (now_us() < end)
+		;
+}
+
+/* Join @t. Return 0, or the error number after reporting it. */
+static int join_thread(pthread_t t)
+{
+	int err =3D pthread_join(t, NULL);
+
+	if (err)
+		fprintf(stderr, "pthread_join: %s\n", strerror(err));
+	return err;
+}
+
+/* Remove @path. Return 0, or -1 after reporting the error. */
+static int remove_file(const char *path)
+{
+	if (unlink(path)) {
+		fprintf(stderr, "unlink %s: %s\n", path, strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+static int pin(int cpu)
+{
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(cpu, &set);
+	return sched_setaffinity(0, sizeof(set), &set);
+}
+
+/* Fill @cpus with the allowed CPUs. Return their number. */
+static int read_allowed_cpus(void)
+{
+	cpu_set_t set;
+	int cpu;
+
+	if (sched_getaffinity(0, sizeof(set), &set))
+		return -1;
+	nr_cpus =3D 0;
+	for (cpu =3D 0; cpu < CPU_SETSIZE && nr_cpus < MAX_SPINNERS; cpu++) {
+		if (CPU_ISSET(cpu, &set))
+			cpus[nr_cpus++] =3D cpu;
+	}
+	return CPU_COUNT(&set);
+}
+
+/*
+ * Create a script that names itself as its interpreter. execve(2) on it
+ * follows the interpreter a few times and fails with ELOOP. On a kernel
+ * where a failed execve(2) rejoins the mm, that keeps the task out of its
+ * mm longer than a file of unknown format. Return 0, or -1 if execve(2) on
+ * it does not fail with ELOOP.
+ */
+static int make_loop_script(void)
+{
+	char *const av[] =3D { exec_path, NULL };
+	FILE *f;
+
+	snprintf(exec_path, sizeof(exec_path), "/tmp/mm_cid_window_test.%d", getpid=
());
+	f =3D fopen(exec_path, "w");
+	if (!f)
+		return -1;
+	fprintf(f, "#!%s\n", exec_path);
+	if (fclose(f) || chmod(exec_path, 0755))
+		goto unlink;
+	if (execve(exec_path, av, NULL) =3D=3D -1 && errno =3D=3D ELOOP)
+		return 0;
+unlink:
+	remove_file(exec_path);
+	return -1;
+}
+
+/* Run thread B of case 1: call vfork(2) after a delay and wait for C. */
+static void *vfork_thread(void *arg)
+{
+	pid_t pid;
+
+	if (pin(cpus[1])) {
+		RSEQ_WRITE_ONCE(pin_failed, 1);
+		return NULL;
+	}
+	while (!RSEQ_READ_ONCE(go))
+		;
+	busy_wait_us(delay_us);
+	pid =3D vfork();
+	if (!pid) {
+		long long end =3D now_us() + SPIN_MS * 1000;
+
+		/* Hold an ID on this CPU without scheduling. */
+		while (!RSEQ_READ_ONCE(done) && now_us() < end)
+			;
+		_exit(0);
+	}
+	if (pid < 0 || waitpid(pid, NULL, 0) !=3D pid) {
+		fprintf(stderr, "vfork: %s\n", strerror(errno));
+		abort();
+	}
+	return NULL;
+}
+
+/*
+ * Run one attempt of case 1 in a new mm on two CPUs. Return a CHILD_*
+ * status.
+ */
+static int run_child_join(int us)
+{
+	char *const av[] =3D { exec_path, NULL };
+	long long start, end;
+	unsigned int cid;
+	pthread_t b;
+	int err, exec_errno;
+
+	delay_us =3D us;
+	if (read_allowed_cpus() !=3D 2 || pin(cpus[0]))
+		return CHILD_ERROR;
+	if (make_loop_script()) {
+		fprintf(stderr, "cannot run a script from /tmp\n");
+		return CHILD_SKIP;
+	}
+	if (pthread_create(&b, NULL, vfork_thread, NULL)) {
+		remove_file(exec_path);
+		return CHILD_ERROR;
+	}
+	usleep(200);
+	start =3D now_us();
+	RSEQ_WRITE_ONCE(go, 1);
+	execve(exec_path, av, NULL);
+	exec_errno =3D errno;
+	end =3D now_us();
+	cid =3D rseq_current_mm_cid();
+	RSEQ_WRITE_ONCE(done, 1);
+	err =3D join_thread(b);
+	if (remove_file(exec_path) || err)
+		return CHILD_ERROR;
+	if (exec_errno !=3D ELOOP) {
+		fprintf(stderr, "execve(%s): %s, expected ELOOP\n",
+			exec_path, strerror(exec_errno));
+		return CHILD_ERROR;
+	}
+
+	/* B did not run its part if it could not pin itself. */
+	if (pin_failed) {
+		fprintf(stderr, "a thread could not pin itself\n");
+		return CHILD_ERROR;
+	}
+	/* The number of possible CPUs is the only bound. Two is a target. */
+	if (cid >=3D (unsigned int)nr_possible) {
+		fprintf(stderr, "mm_cid %u after a failed execve, %d possible CPUs\n",
+			cid, nr_possible);
+		return CHILD_FAIL;
+	}
+	if (cid >=3D 2)
+		fprintf(stderr,
+			"mm_cid %u after a failed execve, reaches the 2 allowed CPUs\n",
+			cid);
+	if (end - start > SLOW_MS * 1000) {
+		fprintf(stderr, "the failed execve took %lld ms\n", (end - start) / 1000);
+		return CHILD_FAIL;
+	}
+	return CHILD_PASS;
+}
+
+/* Spin on the CPU cpus[@arg], as a thread of case 2. Thread 1 also moves. */
+static void *spinner(void *arg)
+{
+	int nr =3D (long)arg;
+
+	if (pin(cpus[nr])) {
+		RSEQ_WRITE_ONCE(pin_failed, 1);
+		return NULL;
+	}
+	__atomic_add_fetch(&ready, 1, __ATOMIC_RELAXED);
+	while (!RSEQ_READ_ONCE(stop)) {
+		if (nr !=3D 1 || !RSEQ_READ_ONCE(go) || RSEQ_READ_ONCE(moved))
+			continue;
+		busy_wait_us(delay_us);
+		/* Schedule out and in on this CPU, with the new mode set. */
+		usleep(1000);
+		/* Move to the CPU of thread 2, which still holds its own ID. */
+		if (pin(cpus[2]))
+			RSEQ_WRITE_ONCE(pin_failed, 1);
+		RSEQ_WRITE_ONCE(moved, 1);
+	}
+	return NULL;
+}
+
+static void *idler(void *arg)
+{
+	while (!RSEQ_READ_ONCE(stop))
+		usleep(1000);
+	return NULL;
+}
+
+/*
+ * Run one attempt of case 2 in a new mm on all CPUs. Return a CHILD_*
+ * status.
+ */
+static int run_child_migrate(int us)
+{
+	static pthread_t threads[MAX_SPINNERS];
+	int i, started =3D 0, waited =3D 0, ret =3D CHILD_PASS;
+	pthread_t extra;
+
+	delay_us =3D us;
+	if (read_allowed_cpus() < 3 || pin(cpus[0]))
+		return CHILD_ERROR;
+	for (i =3D 1; i < nr_cpus; i++) {
+		if (pthread_create(&threads[i], NULL, spinner, (void *)(long)i))
+			break;
+		started++;
+	}
+	if (started < nr_cpus - 1) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	/*
+	 * Wait until every thread runs on its CPU and holds an ID. A thread
+	 * whose pin failed sets pin_failed and never gets ready.
+	 */
+	while (RSEQ_READ_ONCE(ready) < started && !RSEQ_READ_ONCE(pin_failed))
+		usleep(100);
+	if (RSEQ_READ_ONCE(pin_failed))
+		goto out;
+	usleep(1000);
+	RSEQ_WRITE_ONCE(go, 1);
+	if (pthread_create(&extra, NULL, idler, NULL)) {
+		ret =3D CHILD_ERROR;
+		goto out;
+	}
+	while (!RSEQ_READ_ONCE(moved) && waited++ < MOVE_WAIT_MS)
+		usleep(1000);
+	if (!RSEQ_READ_ONCE(moved)) {
+		fprintf(stderr, "the moving thread did not move\n");
+		ret =3D CHILD_FAIL;
+	}
+	RSEQ_WRITE_ONCE(stop, 1);
+	if (join_thread(extra) && ret =3D=3D CHILD_PASS)
+		ret =3D CHILD_ERROR;
+out:
+	RSEQ_WRITE_ONCE(stop, 1);
+	for (i =3D 1; i <=3D started; i++) {
+		if (join_thread(threads[i]) && ret =3D=3D CHILD_PASS)
+			ret =3D CHILD_ERROR;
+	}
+	/* The sequence did not run as written if a thread could not pin itself. */
+	if (pin_failed) {
+		fprintf(stderr, "a thread could not pin itself\n");
+		ret =3D CHILD_ERROR;
+	}
+	return ret;
+}
+
+static int read_nr_possible(void)
+{
+	int first, last, total =3D 0;
+	char sep;
+	FILE *f;
+
+	f =3D fopen("/sys/devices/system/cpu/possible", "r");
+	if (!f)
+		return -1;
+	/* A list of ranges: "0-63" or "0,2-5". */
+	while (fscanf(f, "%d", &first) =3D=3D 1) {
+		last =3D first;
+		sep =3D '\n';
+		if (fscanf(f, "%c", &sep) =3D=3D 1 && sep =3D=3D '-') {
+			if (fscanf(f, "%d", &last) !=3D 1)
+				break;
+			if (fscanf(f, "%c", &sep) !=3D 1)
+				sep =3D '\n';
+		}
+		total +=3D last - first + 1;
+		if (sep !=3D ',')
+			break;
+	}
+	fclose(f);
+	return total;
+}
+
+/*
+ * Run @fn(@arg) in a new process that starts on the CPUs in @start, and
+ * return its exit status. The new process dies with this one.
+ */
+static int run_under_test(int (*fn)(int), int arg, const cpu_set_t *start,
+			  const cpu_set_t *all)
+{
+	int status =3D 0;
+	pid_t child;
+
+	if (sched_setaffinity(0, sizeof(*start), start))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	child =3D fork();
+	if (!child) {
+		if (prctl(PR_SET_PDEATHSIG, SIGKILL, 0, 0, 0)) {
+			fprintf(stderr, "prctl(PR_SET_PDEATHSIG): %s\n", strerror(errno));
+			_exit(CHILD_ERROR);
+		}
+		_exit(fn(arg));
+	}
+	if (child < 0)
+		ksft_exit_fail_msg("fork: %s\n", strerror(errno));
+	if (sched_setaffinity(0, sizeof(*all), all))
+		ksft_exit_fail_msg("sched_setaffinity: %s\n", strerror(errno));
+	if (waitpid(child, &status, 0) !=3D child)
+		ksft_exit_fail_msg("waitpid: %s\n", strerror(errno));
+	if (!WIFEXITED(status))
+		ksft_exit_fail_msg("the process under test was killed by signal %d\n",
+				   WTERMSIG(status));
+	if (WEXITSTATUS(status) =3D=3D CHILD_ERROR)
+		ksft_exit_fail_msg("the process under test failed to run\n");
+	return WEXITSTATUS(status);
+}
+
+static void report(int status, const char *name)
+{
+	if (status =3D=3D CHILD_SKIP)
+		ksft_test_result_skip("%s\n", name);
+	else
+		ksft_test_result(status =3D=3D CHILD_PASS, "%s\n", name);
+}
+
+int main(void)
+{
+	const char *join =3D "failed execve switches to per CPU mode";
+	const char *migrate =3D "thread migrates during the switch to per CPU mode";
+	cpu_set_t all, two;
+	int status, i, cpu, nr_all;
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (!rseq_available())
+		ksft_exit_skip("rseq is unavailable\n");
+	if (rseq_register_current_thread())
+		ksft_exit_fail_msg("rseq_register_current_thread: %s\n", strerror(errno));
+	if (!rseq_mm_cid_available())
+		ksft_exit_skip("the rseq mm_cid field is unavailable\n");
+	if (sched_getaffinity(0, sizeof(all), &all))
+		ksft_exit_fail_msg("sched_getaffinity: %s\n", strerror(errno));
+	nr_all =3D CPU_COUNT(&all);
+	nr_possible =3D read_nr_possible();
+	if (nr_possible <=3D 0)
+		ksft_exit_skip("cannot read the possible CPUs\n");
+
+	if (nr_all < 2) {
+		ksft_test_result_skip("%s: fewer than 2 CPUs\n", join);
+	} else {
+		CPU_ZERO(&two);
+		for (cpu =3D 0; cpu < CPU_SETSIZE && CPU_COUNT(&two) < 2; cpu++) {
+			if (CPU_ISSET(cpu, &all))
+				CPU_SET(cpu, &two);
+		}
+		for (i =3D 0; i < ATTEMPTS; i++) {
+			status =3D run_under_test(run_child_join, (i * 37) % MAX_DELAY_US,
+						&two, &all);
+			if (status !=3D CHILD_PASS)
+				break;
+		}
+		report(status, join);
+	}
+
+	/* Every ID is taken only when one thread spins on each possible CPU. */
+	if (nr_all < 3 || nr_all > MAX_SPINNERS || nr_all !=3D nr_possible) {
+		ksft_test_result_skip("%s: needs 3 to %d CPUs, all of them allowed\n",
+				      migrate, MAX_SPINNERS);
+	} else {
+		for (i =3D 0; i < ATTEMPTS; i++) {
+			status =3D run_under_test(run_child_migrate, (i * 37) % MAX_DELAY_US,
+						&all, &all);
+			if (status !=3D CHILD_PASS)
+				break;
+		}
+		report(status, migrate);
+	}
+	ksft_finished();
+}

