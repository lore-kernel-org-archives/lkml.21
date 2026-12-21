Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870082;
	b=YXLHuyUsdznATgZU9piDmjBcje88iF9n/QfaZ+qUXfzPZ2eDxn3C1y1+MbqSf7d83iP8
	 c3zPA6dKDcUtt0X8NmMl55ATjUaP4YiFaWx3DqoPx7l1Eql1T0TnTkQR3Ep4aL+QNdKX2
	 CJvht++Wc1pw+0v+/QkjE2rB/X0owWPlR/PMynYWXZpUUcxJbXCZvO+Osf7YNvJrQUlnL
	 811HIOUF1zb7/cTxWXhyPQrQFtrFaeoHWNKNeVBM9Y4c1SwBHxj//Nq6Z+HCWYfd9/+0m
	 XtcfYXphA0UH8YXItcF+dDi5lJb1KFD4rrdjZkzLNK0nEogptWSPQJnsALYT0dvoUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870082;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=kStEss9RLG8ETfKohorK6oM1Si1a1p4RiutLl2lwGOg=;
	b=g0PkWzgoDksUxCPhxJ6i2PiRYsuoWhthSW7L34XOExGwlE4e2Zoy04yJIGTkgQH8ZWYs
	 yoWMtppHYY4gF7Y213OPTTe+/WJNWM5V4yXBMRUkZiAcsHRKhxmNXNc70AYVP0/l8XvRY
	 g8mwv76ozaUmQVO+7eyaqiPqcgWKWuBWbcGXuCHkzUMDs/jNk9nfdIdgBiDiZLcG7OvpG
	 iEN5Zd//kQv8UycyYF5op044icFUbZQZKQP5wJ3AJHXXR2GACWHNa7qpsUR+WVgErwpQ1
	 TyBhTACDeT/hu+gmcgiSr1/qEIieQxjvGmMq4MoAca0jZAz9HkmcQfU6qGda1Sezolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=3MJPHQve;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABAC606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=3MJPHQve
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 31AF31A1472;
	Mon, 21 Dec 2026 16:21:13 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 3E5E418;
	Mon, 21 Dec 2026 16:21:11 +0000 (UTC)
Date: Mon, 21 Dec 2026 11:21:09 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Mark Rutland <mark.rutland@arm.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Song Liu <song@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, pengdonglin <pengdonglin@xiaomi.com>
Subject: [GIT PULL] ftrace: Updates for v7.5
Message-ID: <20261221112110.4f0bce30@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3E5E418
X-Stat-Signature: u4boon1ehtdxzek78t784j5kkfkhrnxu
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/mnMcaasxe0a4LxTchGBBbk1N4t5qEaBk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=kStEss9RLG8ETfKohorK6oM1Si1a1p4RiutLl2lwGOg=; b=3MJPHQveMlnCLjDlTQ0F1eaOMuay4j5+FYntydrl4YDhTvQGIj+a0QXWkHT359RMxibCLrmSqQDob7PeNoXXNQfqreZHmaZVL4xRBCMVoWjSnzLOlzngvxxdD5Yow0e0X3LDwmnjRYrZM4CKfSTWBFGCB9zQJTFy8CIvDSn0Mjw=
X-HE-Tag: 1797870071-430873
X-HE-Meta: U2FsdGVkX1/rbaV30L5CPLKwlaMWuWKnj4kuEPb+ZM+XzgvzDsayywtzkOrSVDIlwSw1vqNNFIgHgZxeEu0ujafWh+pqMUs+rPMUbdIFDRwf5i7fouIPaZ595emDfc0N0d129EQ4lVIuCWUeeHBaKbVVd/CaBKeitNGK7B/5iNJ0CVv/VVwaM6b2oESTtfhtAkM/HDepsRtf+ukqf3lvlMF0rsx6MgIL99rw4K1IH7N0qP8vZ99kRgH12yy1cehohuI15EOis/ju8ylL/cPnGmnDomFwgIdQA3JxYufJuqr6579muT7CJOeEzWFnSrth+uw95L04gwvtChzEVQpy6GJoiLNySP0n


Linus,

ftrace updates for v7.5:

- Format function graph return errors as negative integers

  The output of the function graph return can show the values of the
  function return. If BTF is available, use it to determine if the
  returned value is a pointer and if so, if it is an ERR_PTR() then
  instead of showing the hex value, show the negative integer.

  Instead of "ret=0xffffffffffffffea" show "ret=-22"

- Speed up module load with binary search of module symbols

  To detect weak functions in modules to avoid adding them to the ftrace
  table, each function marked for ftrace tracing in the module is
  validated with test_for_valid_rec(). This resolves the ip via kallsym
  lookup which does a linear walk of module symbols looking for it.
  Modules use find_kallsyms_symbol() for the lookup where as the core
  kernel uses get_symbol_pos() which is a binary search and doesn't pay
  the price that modules do.

  Fix this by creating a temporary array of all the modules symbols
  once, sorting it, then do a binary search for the validation on this
  array.

  The total time of loading amdgpu.ko that has 17,282 records and
  55,332 symbols went from 12.242 seconds down to 2.87 seconds.

- Keep preemption disabled while recursion bit is set

  The tracing system has a recursion detection mechanism that allows for
  recursion in different contexts. An event that happened in a softirq
  context may recurse an event that happened in a task one. Same for hard
  interrupts and NMIs. The recursion detection uses a bit mask to denote
  which context it is in and checks the bit to know if the recursion
  happened in the same context or not.

  For events that happen in interrupt context (like function tracing)
  where the event can happen before the preempt_count updates the context,
  a transition bit is used (otherwise the event will think it's in the
  previous context and not the interrupt and think its recursing).

  The issue is that preemption is disabled after the bit is updated. If
  preemption occurs right after the bit is set and the task is migrated,
  the scheduler event will see the current context bit set and set the
  transition bit. If an interrupt were to occur at this point, both the
  transition bit and the previous context bit is set and the event is
  dropped due to the recursion detection.

  Prevent this by disabling preemption before setting the bit and enable
  it after the bit is cleared again. Note the down side of this is that
  there's no protection against preempt_disable_notrace() itself causing
  recursion.

- Make function graph helper functions __always_inline

  There's an effort to detach "notrace" from "inline". To do so, functions
  that must not be traced by ftrace should be annotated with either
  "notrace" or "__always_inline". There's a few function graph helper
  functions in the header that is currently marked as "inline". Update
  them to be "__always_inline". No functional change on this one.


Please pull the latest ftrace-v7.5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
ftrace-v7.5

Tag SHA1: de22ce6b3cac3d975aa4d3fbaf89e60bfe25f853
Head SHA1: 886df0f6456f8287c801c21f688171715022ddf5


Karl Mehltretter (1):
      tracing: Keep preemption disabled until the recursion bit is cleared

Song Liu (1):
      ftrace: Make function_graph_enter() and related helpers __always_inline

Yaxiong Tian (1):
      ftrace: Speed up module enable by binary searching module symbols

pengdonglin (1):
      fgraph: Format error pointers as signed errno values

----
 include/linux/ftrace.h          |   8 +--
 include/linux/trace_recursion.h |   6 +-
 kernel/trace/ftrace.c           | 124 +++++++++++++++++++++++++++++++++++++++-
 kernel/trace/trace_btf.c        |   7 +++
 4 files changed, 137 insertions(+), 8 deletions(-)
---------------------------
diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index 1c2056a1a68b..cc65767c972c 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -166,7 +166,7 @@ struct ftrace_regs {
  * arch_ftrace_get_regs() where it only returns pt_regs *if* it is fully
  * populated. It should return NULL otherwise.
  */
-static inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
+static __always_inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
 {
 	return &arch_ftrace_regs(fregs)->regs;
 }
@@ -1298,8 +1298,8 @@ function_graph_enter_regs(unsigned long ret, unsigned long func,
 			  unsigned long frame_pointer, unsigned long *retp,
 			  struct ftrace_regs *fregs);
 
-static inline int function_graph_enter(unsigned long ret, unsigned long func,
-				       unsigned long fp, unsigned long *retp)
+static __always_inline int function_graph_enter(unsigned long ret, unsigned long func,
+						unsigned long fp, unsigned long *retp)
 {
 	return function_graph_enter_regs(ret, func, fp, retp, NULL);
 }
@@ -1334,7 +1334,7 @@ extern void unregister_ftrace_graph(struct fgraph_ops *ops);
  */
 DECLARE_STATIC_KEY_FALSE(kill_ftrace_graph);
 
-static inline bool ftrace_graph_is_dead(void)
+static __always_inline bool ftrace_graph_is_dead(void)
 {
 	return static_branch_unlikely(&kill_ftrace_graph);
 }
diff --git a/include/linux/trace_recursion.h b/include/linux/trace_recursion.h
index e6ca052b2a85..95c3a066dab7 100644
--- a/include/linux/trace_recursion.h
+++ b/include/linux/trace_recursion.h
@@ -149,12 +149,12 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
 		}
 	}
 
+	preempt_disable_notrace();
+
 	val |= 1 << bit;
 	current->trace_recursion = val;
 	barrier();
 
-	preempt_disable_notrace();
-
 	return bit;
 }
 
@@ -163,9 +163,9 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
  */
 static __always_inline void trace_clear_recursion(int bit)
 {
-	preempt_enable_notrace();
 	barrier();
 	trace_recursion_clear(bit);
+	preempt_enable_notrace();
 }
 
 /**
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 6654da9d1bbf..958dd7c9bc8c 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -26,6 +26,7 @@
 #include <linux/uaccess.h>
 #include <linux/bsearch.h>
 #include <linux/module.h>
+#include <linux/module_symbol.h>
 #include <linux/ftrace.h>
 #include <linux/sysctl.h>
 #include <linux/slab.h>
@@ -8035,8 +8036,129 @@ void ftrace_release_mod(struct module *mod)
 	}
 }
 
+#ifdef FTRACE_MCOUNT_MAX_OFFSET
+/*
+ * ftrace_module_enable() validates every record with test_for_valid_rec(),
+ * which walks the whole symbol table of a module for each address in it, so a
+ * large module loads in quadratic time.  Search a sorted copy of the symbol
+ * addresses instead, the way get_symbol_pos() searches the kallsyms table.
+ * The array is an accelerator only; records it cannot resolve are tested the
+ * old way, so the verdict does not change.
+ */
+struct ftrace_mod_syms {
+	unsigned int	nr;
+	unsigned long	addr[];	/* sorted, @nr entries */
+};
+
+static int ftrace_mod_syms_cmp(const void *a, const void *b)
+{
+	unsigned long va = *(const unsigned long *)a;
+	unsigned long vb = *(const unsigned long *)b;
+
+	return (va > vb) - (va < vb);
+}
+
+static struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
+{
+	struct mod_kallsyms *kallsyms;
+	struct ftrace_mod_syms *syms;
+	unsigned int i, nr = 0;
+
+	/*
+	 * mod->kallsyms stays valid until do_init_module() replaces it later
+	 * in this thread, so no RCU read-side section is needed.
+	 */
+	kallsyms = rcu_dereference_raw(mod->kallsyms);
+
+	if (!kallsyms || kallsyms->num_symtab < 2)
+		return NULL;
+
+	syms = kvmalloc(struct_size(syms, addr, kallsyms->num_symtab),
+			GFP_KERNEL);
+	if (!syms)
+		return NULL;
+
+	/* The symbols find_kallsyms_symbol() would consider. */
+	for (i = 1; i < kallsyms->num_symtab; i++) {
+		const Elf_Sym *sym = &kallsyms->symtab[i];
+		const char *name = kallsyms->strtab + sym->st_name;
+
+		if (sym->st_shndx == SHN_UNDEF || !*name ||
+		    is_ignored_kernel_symbol(name))
+			continue;
+
+		syms->addr[nr++] = kallsyms_symbol_value(sym);
+	}
+	syms->nr = nr;
+
+	if (nr > 1)
+		sort(syms->addr, nr, sizeof(syms->addr[0]), ftrace_mod_syms_cmp,
+		     NULL);
+
+	return syms;
+}
+
+/* The verdict test_for_valid_rec() would give, without walking the table. */
+static bool ftrace_mod_rec_is_valid(struct module *mod,
+				    const struct ftrace_mod_syms *syms,
+				    struct dyn_ftrace *rec)
+{
+	unsigned long base, best;
+	unsigned int lo, hi;
+
+	if (!syms)
+		return test_for_valid_rec(rec) != 0;
+
+	/* A record is in executable memory; anything else kallsyms answers. */
+	if (within_module_mem_type(rec->ip, mod, MOD_TEXT))
+		base = (unsigned long)mod->mem[MOD_TEXT].base;
+	else if (within_module_mem_type(rec->ip, mod, MOD_INIT_TEXT))
+		base = (unsigned long)mod->mem[MOD_INIT_TEXT].base;
+	else
+		return test_for_valid_rec(rec) != 0;
+
+	/* The closest address at or below @rec->ip, if there is one. */
+	best = 0;
+	for (lo = 0, hi = syms->nr; lo < hi; ) {
+		unsigned int mid = lo + (hi - lo) / 2;
+
+		if (syms->addr[mid] <= rec->ip)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+	if (lo)
+		best = syms->addr[lo - 1];
+
+	/*
+	 * No symbol, or only ones below @base: let kallsyms_lookup() answer,
+	 * as it also looks in the BPF and ftrace trampoline tables.
+	 */
+	if (best < base)
+		return test_for_valid_rec(rec) != 0;
+
+	return rec->ip - best <= FTRACE_MCOUNT_MAX_OFFSET;
+}
+#else
+struct ftrace_mod_syms;
+
+static inline struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
+{
+	return NULL;
+}
+
+static inline bool ftrace_mod_rec_is_valid(struct module *mod,
+					   const struct ftrace_mod_syms *syms,
+					   struct dyn_ftrace *rec)
+{
+	return test_for_valid_rec(rec) != 0;
+}
+#endif /* FTRACE_MCOUNT_MAX_OFFSET */
+
 void ftrace_module_enable(struct module *mod)
 {
+	struct ftrace_mod_syms *syms __free(kvfree) =
+		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
 	struct dyn_ftrace *rec;
 	struct ftrace_page *pg;
 
@@ -8075,7 +8197,7 @@ void ftrace_module_enable(struct module *mod)
 		cond_resched();
 
 		/* Weak functions should still be ignored */
-		if (!test_for_valid_rec(rec)) {
+		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
 			/* Clear all other flags. Should not be enabled anyway */
 			rec->flags = FTRACE_FL_DISABLED;
 			continue;
diff --git a/kernel/trace/trace_btf.c b/kernel/trace/trace_btf.c
index f0e0c04d58d9..301024d3f2e9 100644
--- a/kernel/trace/trace_btf.c
+++ b/kernel/trace/trace_btf.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/btf.h>
+#include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/slab.h>
 #include <linux/kallsyms.h>
@@ -214,6 +215,12 @@ void btf_trim_retval(unsigned long func, unsigned long *retval, bool *print_retv
 		if (signed_type && !hex)
 			*retval = sign_extend64(*retval, msb);
 		break;
+	case BTF_KIND_PTR:
+		if (!hex && IS_ERR_VALUE(*retval))
+			*fmt = RETVAL_FMT_DEC;
+		else
+			*fmt = RETVAL_FMT_HEX;
+		break;
 	default:
 		*fmt = RETVAL_FMT_HEX;
 		break;
