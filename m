Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344511;
	b=tfRxibq+rXSRq/IM65Ko0VCSLhk9ILRwk2KVSXRGlFREEby+77ey7C+ivWobBm+uwdRv
	 jT773tCgxytCevw0rCjD1FIdEpcAmBE6t1rKpajgLxAjapGWllO4iHnu20s3k4d1fi3fG
	 qWK0q8K66Z3ofxCWzVNNtYCSsdMFaTXm0sbN1ecTpWvaIQCmqkznMVmdwI1orT1UL8PfR
	 A60k4J5gYXoRZbgTEIsAAuipoNUwqgWJEMMhyPPyzQqu6P9zRsWUhbugLNOsFQHP5BKqX
	 AsQyMVfnfKEv9lmSC+rTe72t1pH56fcCYV66ljTxhR/7K9zzzV/FKjbQbzrbHD5GGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y6SvBXRuPyabKFBvNXIF66WKQPDB8qf9KwNkSAELq6I=;
	b=pqVyNhXZS1EradtcXfUEGDGvmeh+Edg2E5xd1ICNN1uoNbOFFpKEW9vYzHmsX523k3pX
	 Sf04QQZrJkuL2kJNxa8odWxPsVGfnAc9Dbz0Sja1waImGToJp2kM6LJ8QMn3dKNsYkjNs
	 Wcm3Vn6NQoMZJW+x4AluyU5tcfHtxLvCMI8Rnj76G8jrYdjZzOrIT1Jkxmn5LyA4KfuOM
	 YhzDT2UReYlxg4Mxx+NvicwUFVF3dm0JgyjfDXVASWi9iLxFyLsVg/jI+qsi9O/qvdfhe
	 jIePeCecJWTJBfKT2DZHmAIO2r15QYRP8H6smBXERGIytJZKQO2dDHKfnr31ciFCpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hxcDkDyV;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9E7606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9E7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hxcDkDyV
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so637566eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796344510; x=1796949310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6SvBXRuPyabKFBvNXIF66WKQPDB8qf9KwNkSAELq6I=;
        b=hxcDkDyVtzwww0Ei4pllD8WUHFqQG76PUEaj7uljuSrKvfqi7SltOWLsuCfxrwng0m
         n/S6IDlv6zHMIgJACqMapw0ZM1Q6LeeSw0D8TKsgaad2l/Inbk4R45F8c4jpCpUA7uri
         zD3JqS3Dxb6Bks84vrYxnpsRMiY0lM2ghnhGBk9mIp6EC4l6sS6E/ticKPmnykDmNYj2
         JlZPVx+9us69y5U9xR8GF7tUQ/Oh7x5zFgvqmDdiZIDoj8kF5k0KjpZizFXT77Hont9M
         9YaR6ECzXSOgdSRtBxSiQ81Kwb/PlP5/h/jT9e2A36gKeWrGSSgMeKZ7OVkvZqa4Cd0H
         mkWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344510; x=1796949310;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y6SvBXRuPyabKFBvNXIF66WKQPDB8qf9KwNkSAELq6I=;
        b=ZA73cciinh8g2biJe5RDbwmqs0UlmQ9XkXzhACGGuIMh5KGGuGzyOEyJ6Gfj/NJNEb
         Imd5SGxU7DIWoWBGI1wr1YKYpO4e+ZyGfq5TUzZTx4SQyCjsbx8Jcr+f+Byyo0JFkRjR
         uLXxqr/5AuNfYRuDsBvqaIn23yw6QhfXaT9P43AXZVoYWEur4zVVN9DZYWYk0FRygo8a
         4sOFKZTfsjBILzVLC2C4e8/ctDg3ZKnIRv2c73V3DhUw0tR/jq4k1hhVhV4bhcSYUPfE
         E4QtWEDsIUDgGWxu47QVlMfVNWYxaqwMro8cHHCfn4LfwHzHLajGdq1iGhLVOwTlqUeU
         /jog==
X-Forwarded-Encrypted: i=1; AL+hErFoWJJB6Q6b23RxOGITT4yveMF+3rYUt4VbVxa9BQfLvJHjH7sE/ndz76lkDOwjy9aqWbWFFbN3LYXJqM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N0ZMGPgpnncZ9/Jj8RiMCNE8c6/Qx0UcQvl6Dsz7JOlWGETUJ
	8IBbOznMvw5fmVoQmaGTiCIm+FM9MFs5N4PEGZRSXwnx4MFiecknMiUJEOOnfnSjTWeoUIO110f
	NKqAk7A==
X-Received: from dyctb1.prod.google.com ([2002:a05:693c:39c1:b0:386:cb77:8766])
 (user=chuyee job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf81:b0:361:167c:2364
 with SMTP id 5a478bee46e88-387520ee216mr474210eec.8.1796344509659; Thu, 03
 Dec 2026 16:35:09 -0800 (PST)
Date: Fri,  4 Dec 2026 00:35:07 +0000
In-Reply-To: <cover.1796344045.git.chuyee@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796344045.git.chuyee@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <4a186e29014b74d0bf480a70cb7e41b543758939.1796344045.git.chuyee@google.com>
Subject: [PATCH 2/2] livepatch: check task stacks against a sorted range table
From: "Zhu, Yi" <chuyee@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Dylan Hatch <dylanbhatch@google.com>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

During a transition, klp_check_stack() computes, for every task and every
patched function, the code range that must not be on the task's stack, and
scans the whole stack for it. The ranges are the same for every task, so
this repeats the same work T times and costs O(N * D) per task even without
the old O(N) klp_find_ops() walk. With thousands of patched functions and
thousands of tasks, the first transition pass runs for seconds to minutes
under read_lock(&tasklist_lock), which stalls fork() and exit()
machine-wide.

Build a table of those ranges, sorted by start address, and look up each
stack entry with bsearch(), making the per-task cost O(D log N).

klp_check_stack() also runs from __klp_sched_try_switch() on any CPU
without klp_mutex, so the table is never changed in place. A new table is
built under klp_mutex whenever the patched functions or the target state
change while a transition is in progress: when the transition starts
(including a reversed one), when a module is loaded or unloaded, and when
it completes. It's published with RCU and the old one is freed with
kvfree_rcu(). Readers already run with preemption disabled. If the table
can't be allocated, or two ranges overlap, the existing per-function check
is used.

The table may briefly be stale around module load and unload. A module
that is being loaded has not run yet, so no task can be in one of its
functions; a module that is going away only leaves extra ranges behind,
which makes the check more conservative.

Signed-off-by: "Zhu, Yi" <chuyee@google.com>
---
 kernel/livepatch/core.c       |  10 ++
 kernel/livepatch/transition.c | 190 +++++++++++++++++++++++++++++++---
 kernel/livepatch/transition.h |   1 +
 3 files changed, 189 insertions(+), 12 deletions(-)

diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index b83715272e8c..355ba2170554 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -1366,6 +1366,10 @@ int klp_module_coming(struct module *mod)
 		}
 	}
 
+	/* The transition patch may now patch functions in this module. */
+	if (klp_transition_patch)
+		klp_update_stack_ranges();
+
 	mutex_unlock(&klp_mutex);
 
 	return 0;
@@ -1380,6 +1384,8 @@ int klp_module_coming(struct module *mod)
 	mod->klp_alive = false;
 	obj->mod = NULL;
 	klp_cleanup_module_patches_limited(mod, patch);
+	if (klp_transition_patch)
+		klp_update_stack_ranges();
 	mutex_unlock(&klp_mutex);
 
 	return ret;
@@ -1401,6 +1407,10 @@ void klp_module_going(struct module *mod)
 
 	klp_cleanup_module_patches_limited(mod, NULL);
 
+	/* Drop this module's functions from the transition range table. */
+	if (klp_transition_patch)
+		klp_update_stack_ranges();
+
 	mutex_unlock(&klp_mutex);
 }
 
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index ef70ff582da1..fc35e09eff69 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -7,7 +7,11 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bsearch.h>
 #include <linux/cpu.h>
+#include <linux/rcupdate.h>
+#include <linux/slab.h>
+#include <linux/sort.h>
 #include <linux/stacktrace.h>
 #include <linux/static_call.h>
 #include "core.h"
@@ -27,6 +31,31 @@ static int klp_target_state = KLP_TRANSITION_IDLE;
 
 static unsigned int klp_signals_cnt;
 
+/*
+ * The code ranges which must not be on a task's stack for the task to switch
+ * to klp_target_state, one per patched function of klp_transition_patch,
+ * sorted by start address so that each stack entry needs one bsearch().
+ *
+ * klp_check_stack() reads the table with preemption disabled, both from
+ * transition passes (under klp_mutex) and from __klp_sched_try_switch()
+ * (without klp_mutex).  So the table is never modified in place: a new one is
+ * built under klp_mutex whenever the set of patched functions or the target
+ * state changes, and published with RCU.  A NULL table means the slow path.
+ */
+struct klp_stack_range {
+	unsigned long start;
+	unsigned long end;
+	const char *name;
+};
+
+struct klp_stack_ranges {
+	struct rcu_head rcu;
+	unsigned int nr;
+	struct klp_stack_range range[] __counted_by(nr);
+};
+
+static struct klp_stack_ranges __rcu *klp_stack_ranges;
+
 /*
  * When a livepatch is in progress, enable klp stack checking in
  * schedule().  This helps CPU-bound kthreads get patched.
@@ -145,6 +174,8 @@ static void klp_complete_transition(void)
 
 	klp_target_state = KLP_TRANSITION_IDLE;
 	klp_transition_patch = NULL;
+
+	klp_update_stack_ranges();
 }
 
 /*
@@ -199,23 +230,22 @@ void klp_update_patch_state(struct task_struct *task)
 }
 
 /*
- * Determine whether the given stack trace includes any references to a
- * to-be-patched or to-be-unpatched function.
+ * Get the code range of a to-be-patched or to-be-unpatched function, which a
+ * task must not be running or sleeping in to switch to klp_target_state.
  */
-static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
-				unsigned int nr_entries)
+static void klp_func_stack_range(struct klp_func *func,
+				 unsigned long *func_addr,
+				 unsigned long *func_size)
 {
-	unsigned long func_addr, func_size, address;
 	struct klp_ops *ops;
-	int i;
 
 	if (klp_target_state == KLP_TRANSITION_UNPATCHED) {
 		 /*
 		  * Check for the to-be-unpatched function
 		  * (the func itself).
 		  */
-		func_addr = (unsigned long)func->new_func;
-		func_size = func->new_size;
+		*func_addr = (unsigned long)func->new_func;
+		*func_size = func->new_size;
 	} else {
 		/*
 		 * Check for the to-be-patched function
@@ -225,17 +255,109 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (list_is_singular(&ops->func_stack)) {
 			/* original function */
-			func_addr = (unsigned long)func->old_func;
-			func_size = func->old_size;
+			*func_addr = (unsigned long)func->old_func;
+			*func_size = func->old_size;
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
 
 			prev = list_next_entry(func, stack_node);
-			func_addr = (unsigned long)prev->new_func;
-			func_size = prev->new_size;
+			*func_addr = (unsigned long)prev->new_func;
+			*func_size = prev->new_size;
+		}
+	}
+}
+
+static int klp_stack_range_cmp(const void *a, const void *b)
+{
+	const struct klp_stack_range *ra = a, *rb = b;
+
+	if (ra->start < rb->start)
+		return -1;
+	return ra->start > rb->start;
+}
+
+/*
+ * Rebuild the sorted range table for the patched functions of
+ * klp_transition_patch, or clear it if there is no transition.  Must be called
+ * whenever the set of patched functions or klp_target_state changes while a
+ * transition is in progress.  If the table can't be built, it's cleared and
+ * klp_check_stack() falls back to checking each function.
+ */
+void klp_update_stack_ranges(void)
+{
+	struct klp_stack_ranges *new = NULL, *old;
+	struct klp_object *obj;
+	struct klp_func *func;
+	unsigned int nr = 0, i = 0;
+
+	lockdep_assert_held(&klp_mutex);
+
+	if (!klp_transition_patch)
+		goto publish;
+
+	klp_for_each_object(klp_transition_patch, obj) {
+		if (!obj->patched)
+			continue;
+		klp_for_each_func(obj, func)
+			nr++;
+	}
+
+	new = kvmalloc(struct_size(new, range, nr), GFP_KERNEL);
+	if (!new)
+		goto publish;
+	new->nr = nr;
+
+	klp_for_each_object(klp_transition_patch, obj) {
+		if (!obj->patched)
+			continue;
+		klp_for_each_func(obj, func) {
+			unsigned long func_addr, func_size;
+
+			klp_func_stack_range(func, &func_addr, &func_size);
+			if (!func_size)
+				continue;
+			new->range[i].start = func_addr;
+			new->range[i].end = func_addr + func_size;
+			new->range[i].name = func->old_name;
+			i++;
 		}
 	}
+	new->nr = i;
+
+	sort(new->range, new->nr, sizeof(new->range[0]), klp_stack_range_cmp,
+	     NULL);
+
+	/* klp_stack_range_match() needs disjoint ranges. */
+	for (i = 1; i < new->nr; i++) {
+		if (new->range[i].start < new->range[i - 1].end) {
+			pr_debug("'%s': overlapping functions '%s' and '%s', not using range table\n",
+				 klp_transition_patch->mod->name,
+				 new->range[i - 1].name, new->range[i].name);
+			kvfree(new);
+			new = NULL;
+			goto publish;
+		}
+	}
+
+publish:
+	old = rcu_replace_pointer(klp_stack_ranges, new,
+				  lockdep_is_held(&klp_mutex));
+	if (old)
+		kvfree_rcu(old, rcu);
+}
+
+/*
+ * Determine whether the given stack trace includes any references to a
+ * to-be-patched or to-be-unpatched function.
+ */
+static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
+				unsigned int nr_entries)
+{
+	unsigned long func_addr, func_size, address;
+	int i;
+
+	klp_func_stack_range(func, &func_addr, &func_size);
 
 	for (i = 0; i < nr_entries; i++) {
 		address = entries[i];
@@ -247,6 +369,37 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 	return 0;
 }
 
+/* bsearch() comparator: is the address before, inside or after the range? */
+static int klp_stack_range_match(const void *key, const void *elt)
+{
+	unsigned long address = *(const unsigned long *)key;
+	const struct klp_stack_range *range = elt;
+
+	if (address < range->start)
+		return -1;
+	return address >= range->end;
+}
+
+/* Look up each stack entry in the sorted, disjoint range table. */
+static int klp_check_stack_ranges(const struct klp_stack_ranges *ranges,
+				  const unsigned long *entries,
+				  unsigned int nr_entries, const char **oldname)
+{
+	const struct klp_stack_range *range;
+	unsigned int i;
+
+	for (i = 0; i < nr_entries; i++) {
+		range = bsearch(&entries[i], ranges->range, ranges->nr,
+				sizeof(ranges->range[0]), klp_stack_range_match);
+		if (range) {
+			*oldname = range->name;
+			return -EADDRINUSE;
+		}
+	}
+
+	return 0;
+}
+
 /*
  * Determine whether it's safe to transition the task to the target patch state
  * by looking for any to-be-patched or to-be-unpatched functions on its stack.
@@ -254,6 +407,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 static int klp_check_stack(struct task_struct *task, const char **oldname)
 {
 	unsigned long *entries = this_cpu_ptr(klp_stack_entries);
+	const struct klp_stack_ranges *ranges;
 	struct klp_object *obj;
 	struct klp_func *func;
 	int ret, nr_entries;
@@ -266,6 +420,11 @@ static int klp_check_stack(struct task_struct *task, const char **oldname)
 		return -EINVAL;
 	nr_entries = ret;
 
+	ranges = rcu_dereference_sched(klp_stack_ranges);
+	if (ranges)
+		return klp_check_stack_ranges(ranges, entries, nr_entries,
+					      oldname);
+
 	klp_for_each_object(klp_transition_patch, obj) {
 		if (!obj->patched)
 			continue;
@@ -517,6 +676,13 @@ void klp_start_transition(void)
 		  klp_transition_patch->mod->name,
 		  klp_target_state == KLP_TRANSITION_PATCHED ? "patching" : "unpatching");
 
+	/*
+	 * Build the range table for klp_check_stack() before any task can be
+	 * marked TIF_PATCH_PENDING and check its stack.  This also covers a
+	 * reversed transition, whose target state just changed.
+	 */
+	klp_update_stack_ranges();
+
 	/*
 	 * Mark all normal tasks as needing a patch state update.  They'll
 	 * switch either in klp_try_complete_transition() or as they exit the
diff --git a/kernel/livepatch/transition.h b/kernel/livepatch/transition.h
index 322db16233de..49f8fd44c9bc 100644
--- a/kernel/livepatch/transition.h
+++ b/kernel/livepatch/transition.h
@@ -9,6 +9,7 @@ extern struct klp_patch *klp_transition_patch;
 void klp_init_transition(struct klp_patch *patch, int state);
 void klp_cancel_transition(void);
 void klp_start_transition(void);
+void klp_update_stack_ranges(void);
 void klp_try_complete_transition(void);
 void klp_reverse_transition(void);
 void klp_force_transition(void);
-- 
2.56.1.987.g2ec0ab4260-goog

