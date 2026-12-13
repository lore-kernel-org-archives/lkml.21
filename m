Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170947;
	b=f4H44uPHqVr9XNkovqLYD7ke4OFL56Mqzi/O72yfzwbNNmIc6WL5inppaPAWh37iHvw4
	 aRQt9uuQI28l56XDmoAvCD/HD6p8xZowsNH6GBrrJVAMMCqEXwTxaMAsQB34Z50698GQe
	 rSxVRPmT6+8Aqk/Swu9qDDSfNJqDJp+7kGu4yo4YKBll6SOY6zfoRJaX4BQL39BLMA5ji
	 Cy9GVWcXmVvkdpo+NvTe6WsNDAMxgdl6WtGXg3TJel3zO0EWxqEVjOho6cZ6376ykmcTi
	 Je37csr91+AGDzehyYmXtHQtOMgQ5oawesWiFWL0cwDVULgJYm4sT578cODbPVv+RTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a2r+/4I9mE5buxsOuCnbMQFXreLOT0LBoympN/sm+aY=;
	b=L/CR0gJIiAm9/YufGe/G/1qqkLEXgeB08FosBbRKBBH8XdTJv4Slkj6Yh5/8CZcs7/iA
	 tOpoKtHiYCZc5I/3vuq5LFcjXglPONAo163BFlCrtXy80DRyfXLpoYXXGqtCTa3lQoCzC
	 IuR2S9Pz6shMbx1+yQIfC45cy2cTF3z7dml1KI7tcutdegPhAIWhcxMH9Sk2y2Nrl/9uo
	 jX4RzYoxecxCdLjk3CSi57DRLrXM1j4G+Kj8SPU3PbEFeNNUV0TtvLeUBasnHrm4OFFE3
	 vamK+bU3vG1Cd3TCmDKHYke1UZa35DF6HhhuLvzJ4Fp0wbCkmx2E1CyFPWG2bbgkT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENJb9ie2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F3D606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENJb9ie2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59631F00936;
	Sun, 13 Dec 2026 14:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170947;
	bh=a2r+/4I9mE5buxsOuCnbMQFXreLOT0LBoympN/sm+aY=;
	h=From:To:Cc:Subject:Date;
	b=ENJb9ie2twwd5rrS+IDWqUEb7fx3C7V++5JC+tkL5zTfc5FtzBqpKcihy75oWQ6UF
	 drEEFp9Hh1yAQd58ZzgDdGlzA87I83BmQ/QTXvxafNen+9tlkiGIAeUefsUN3RpoD8
	 eyO3WGjtZ1/iSeIlN6TMMtXdnggrZza/6vcHb41bcoaEZIiEETQ/xvB9xNtA5UbL0g
	 WL20uW0NGJr/7cPlX9ILueAeUKFpVxb+Rb2UdICa89fD9Wt7zgrWS7rsXLwdJpwPoQ
	 utcSYOInpzSW4yMxI8/gPC/g8SGroSDXAtNIJZnj+mi3sSspOr+evkDg5TAayw/0zj
	 1lFB/1DkvbWFg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Yifan Feng <evanfengff@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] probes: Fixes for v7.4-rc7
Date: Sun, 13 Dec 2026 23:09:03 +0900
Message-ID: <undine-1797170943635345650-1379814b59ccf14b@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,


Probes fixes for v7.4-rc7:

- kprobes: Fix optprobe UAF and disarmed-state handling
  * Cool optprobes dequeued from optimizing_list via cooling_list so they
    wait for a Tasks RCU grace period, preventing UAF on preempted tasks.
  * Pass the new kprobe to reuse_unused_kprobe() to respect disarmed and
    post_handler states and avoid double-disarming in __disarm_kprobe().
  * Clear KPROBE_FLAG_DISABLED in enable_kprobe() even when disarmed,
    with optimizer flush and kprobes_enabled_mutex serialization.

- fprobe: Use unique IDs on the shadow stack instead of pointers
  * Identify fprobes by a unique per-registration ID on the fgraph shadow
    stack to avoid calling a wrong or NULL exit_handler on memory reuse.
  * Remove the now-unused arch and asm-generic asm/fprobe.h headers.

- rethook: Link the node before replacing the return address
  * Add __llist_add_local() using WRITE_ONCE() and barrier() to order
    list updates against same-CPU interrupt/NMI readers.
  * Split arch_rethook_set_return() from arch_rethook_prepare() and link
    the node before patching the return address to fix NMI unwinding.

Please pull the latest probes-fixes-v7.4-rc7 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
probes-fixes-v7.4-rc7

Tag SHA1: f2b834b03075730519ae04c628e2f59e527ccd03
Head SHA1: 96b9b8d5d17cab4db68db8118d6ed0d4ce1a0c97


Chris Mason (2):
      fprobe: Use unique IDs to tell fprobes apart
      fprobe: Remove asm/fprobe.h

Masami Hiramatsu (Google) (3):
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

Yifan Feng (2):
      llist: add __llist_add_local()
      rethook: link the node before replacing the return address

----
 arch/arm64/include/asm/Kbuild       |   1 -
 arch/loongarch/include/asm/fprobe.h |  12 ---
 arch/loongarch/kernel/rethook.c     |   8 +-
 arch/powerpc/include/asm/fprobe.h   |  12 ---
 arch/powerpc/kernel/rethook.c       |   8 +-
 arch/riscv/include/asm/Kbuild       |   1 -
 arch/riscv/kernel/probes/rethook.c  |   9 +-
 arch/s390/include/asm/fprobe.h      |  10 --
 arch/s390/kernel/rethook.c          |   8 +-
 arch/x86/include/asm/Kbuild         |   1 -
 arch/x86/kernel/rethook.c           |  10 +-
 include/asm-generic/fprobe.h        |  46 ---------
 include/linux/fprobe.h              |   4 +
 include/linux/llist.h               |  22 ++++
 include/linux/rethook.h             |   1 +
 kernel/kprobes.c                    | 196 ++++++++++++++++++++++++++++++------
 kernel/trace/fprobe.c               | 116 +++++++++------------
 kernel/trace/rethook.c              |   9 +-
 18 files changed, 279 insertions(+), 195 deletions(-)
 delete mode 100644 arch/loongarch/include/asm/fprobe.h
 delete mode 100644 arch/powerpc/include/asm/fprobe.h
 delete mode 100644 arch/s390/include/asm/fprobe.h
 delete mode 100644 include/asm-generic/fprobe.h
---------------------------
diff --git a/arch/arm64/include/asm/Kbuild b/arch/arm64/include/asm/Kbuild
index 31441790b808..5af30d772a8d 100644
--- a/arch/arm64/include/asm/Kbuild
+++ b/arch/arm64/include/asm/Kbuild
@@ -8,7 +8,6 @@ syscall-y += unistd_32.h
 syscall-y += unistd_compat_32.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += qrwlock.h
diff --git a/arch/loongarch/include/asm/fprobe.h b/arch/loongarch/include/asm/fprobe.h
deleted file mode 100644
index 7af3b3126caf..000000000000
--- a/arch/loongarch/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_LOONGARCH_FPROBE_H
-#define _ASM_LOONGARCH_FPROBE_H
-
-/*
- * Explicitly undef ARCH_DEFINE_ENCODE_FPROBE_HEADER, because loongarch does not
- * have enough number of fixed MSBs of the address of kernel objects for
- * encoding the size of data in fprobe_header. Use 2-entries encoding instead.
- */
-#undef ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#endif /* _ASM_LOONGARCH_FPROBE_H */
diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/include/asm/fprobe.h b/arch/powerpc/include/asm/fprobe.h
deleted file mode 100644
index d64bc28fb3d3..000000000000
--- a/arch/powerpc/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_PPC_FPROBE_H
-#define _ASM_PPC_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#ifdef CONFIG_64BIT
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN	(PAGE_OFFSET & ~FPROBE_HEADER_MSB_MASK)
-#endif
-
-#endif /* _ASM_PPC_FPROBE_H */
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/include/asm/Kbuild b/arch/riscv/include/asm/Kbuild
index 7721b63642f4..38d204ad0e1a 100644
--- a/arch/riscv/include/asm/Kbuild
+++ b/arch/riscv/include/asm/Kbuild
@@ -4,7 +4,6 @@ syscall-y += syscall_table_64.h
 
 generic-y += early_ioremap.h
 generic-y += flat.h
-generic-y += fprobe.h
 generic-y += kvm_para.h
 generic-y += mmzone.h
 generic-y += mcs_spinlock.h
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/include/asm/fprobe.h b/arch/s390/include/asm/fprobe.h
deleted file mode 100644
index 5ef600b372f4..000000000000
--- a/arch/s390/include/asm/fprobe.h
+++ /dev/null
@@ -1,10 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_S390_FPROBE_H
-#define _ASM_S390_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN 0
-
-#endif /* _ASM_S390_FPROBE_H */
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
index 47ef8cb482e3..8414d0124381 100644
--- a/arch/x86/include/asm/Kbuild
+++ b/arch/x86/include/asm/Kbuild
@@ -11,7 +11,6 @@ generated-y += xen-hypercalls.h
 generated-y += cpufeaturemasks.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += ring_buffer.h
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/asm-generic/fprobe.h b/include/asm-generic/fprobe.h
deleted file mode 100644
index 8659a4dc6eb6..000000000000
--- a/include/asm-generic/fprobe.h
+++ /dev/null
@@ -1,46 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * Generic arch dependent fprobe macros.
- */
-#ifndef __ASM_GENERIC_FPROBE_H__
-#define __ASM_GENERIC_FPROBE_H__
-
-#include <linux/bits.h>
-
-#ifdef CONFIG_64BIT
-/*
- * Encoding the size and the address of fprobe into one 64bit entry.
- * The 32bit architectures should use 2 entries to store those info.
- */
-
-#define ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#define FPROBE_HEADER_MSB_SIZE_SHIFT (BITS_PER_LONG - FPROBE_DATA_SIZE_BITS)
-#define FPROBE_HEADER_MSB_MASK					\
-	GENMASK(FPROBE_HEADER_MSB_SIZE_SHIFT - 1, 0)
-
-/*
- * By default, this expects the MSBs in the address of kprobe is 0xf.
- * If any arch needs another fixed pattern (e.g. s390 is zero filled),
- * override this.
- */
-#define FPROBE_HEADER_MSB_PATTERN				\
-	GENMASK(BITS_PER_LONG - 1, FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_fprobe_header_encodable(fp)			\
-	(((unsigned long)(fp) & ~FPROBE_HEADER_MSB_MASK) ==	\
-	 FPROBE_HEADER_MSB_PATTERN)
-
-#define arch_encode_fprobe_header(fp, size)			\
-	(((unsigned long)(fp) & FPROBE_HEADER_MSB_MASK) |	\
-	 ((unsigned long)(size) << FPROBE_HEADER_MSB_SIZE_SHIFT))
-
-#define arch_decode_fprobe_header_size(val)			\
-	((unsigned long)(val) >> FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_decode_fprobe_header_fp(val)					\
-	((struct fprobe *)(((unsigned long)(val) & FPROBE_HEADER_MSB_MASK) |	\
-			   FPROBE_HEADER_MSB_PATTERN))
-#endif /* CONFIG_64BIT */
-
-#endif /* __ASM_GENERIC_FPROBE_H__ */
diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
index be1b38c981d4..25105a04f40e 100644
--- a/include/linux/fprobe.h
+++ b/include/linux/fprobe.h
@@ -38,6 +38,7 @@ struct fprobe_hlist_node {
  * @hlist: The hlist node for existence checking hash table.
  * @rcu: rcu_head for RCU deferred release.
  * @fp: The fprobe which owns this fprobe_hlist.
+ * @id: The ID of @fp.
  * @size: The size of @array.
  * @array: The fprobe_hlist_node for each address to probe.
  */
@@ -45,6 +46,7 @@ struct fprobe_hlist {
 	struct hlist_node		hlist;
 	struct rcu_head			rcu;
 	struct fprobe			*fp;
+	u64				id;
 	int				size;
 	struct fprobe_hlist_node	array[] __counted_by(size);
 };
@@ -57,6 +59,7 @@ struct fprobe_hlist {
  * @entry_data_size: The private data storage size.
  * @entry_handler: The callback function for function entry.
  * @exit_handler: The callback function for function exit.
+ * @id: The unique ID of this registration.
  * @hlist_array: The fprobe_hlist for fprobe search from IP hash table.
  */
 struct fprobe {
@@ -67,6 +70,7 @@ struct fprobe {
 	fprobe_entry_cb entry_handler;
 	fprobe_exit_cb  exit_handler;
 
+	u64			id;
 	struct fprobe_hlist	*hlist_array;
 };
 
diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f14f7ff45961..e5867faeac6f 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,11 +633,13 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 		/*
-		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * Disarm probes if marked disabled (or globally disarmed,
+		 * excluding trampoline kprobes) and not gone. Unhashed probes
 		 * were disarmed before they were unhashed.
 		 */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
-		    !hlist_unhashed(&op->kp.hlist))
+		if ((kprobe_disabled(&op->kp) ||
+		     (kprobes_all_disarmed && !arch_trampoline_kprobe(&op->kp))) &&
+		    !kprobe_gone(&op->kp) && !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
@@ -750,6 +752,7 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 static bool optprobe_dispatch_generation(void)
 {
 	struct optprobe_generation *gen;
+	struct optimized_kprobe *op, *tmp;
 
 	lockdep_assert_held(&kprobe_mutex);
 
@@ -769,6 +772,19 @@ static bool optprobe_dispatch_generation(void)
 				      &gen->cooling_list);
 	}
 
+	/*
+	 * Any probe on cooling_list that is already unused (e.g. unregistered
+	 * right after moving off optimizing_list) is already disarmed. Unhash
+	 * and move it to freeing_list now so it is reclaimed in one Tasks RCU
+	 * grace period instead of two.
+	 */
+	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
+		if (kprobe_unused(&op->kp)) {
+			hlist_del_init_rcu(&op->kp.hlist);
+			list_move(&op->list, &gen->freeing_list);
+		}
+	}
+
 	/* Advance cur_gen to the next generation slot */
 	optprobe_cur_gen = (optprobe_cur_gen + 1) % OPTPROBE_GEN_MAX;
 
@@ -857,6 +873,24 @@ static void kick_kprobe_optimizer(void)
 		wake_up(&kprobe_optimizer_wait);
 }
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	struct optprobe_generation *cur = &optprobe_gens[optprobe_cur_gen];
+
+	lockdep_assert_held(&kprobe_mutex);
+
+	if (list_empty(&cur->unoptimizing_list))
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&text_mutex);
+		do_unoptimize_kprobes(&cur->unoptimizing_list,
+				      &cur->freeing_list,
+				      &cur->cooling_list);
+	}
+	kick_kprobe_optimizer();
+}
+
 static void wait_for_kprobe_optimizer_locked(void)
 {
 	lockdep_assert_held(&kprobe_mutex);
@@ -992,14 +1026,18 @@ static void force_unoptimize_kprobe(struct optimized_kprobe *op)
 	op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 }
 
-/* Unoptimize a kprobe if p is optimized */
-static void unoptimize_kprobe(struct kprobe *p, bool force)
+/*
+ * Unoptimize a kprobe if p is optimized.
+ * Returns true if this function already disarmed the breakpoint.
+ */
+static bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	struct optprobe_generation *cur;
 	struct optimized_kprobe *op;
+	bool disarmed = false;
 
 	if (!kprobe_aggrprobe(p) || kprobe_disarmed(p))
-		return; /* This is not an optprobe nor optimized */
+		return false; /* This is not an optprobe nor optimized */
 
 	op = container_of(p, struct optimized_kprobe, kp);
 	cur = &optprobe_gens[optprobe_cur_gen];
@@ -1013,9 +1051,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
-				/* Disarm probes if marked disabled and not gone */
-				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+				/*
+				 * Disarm probes if marked disabled (or globally
+				 * disarmed, excluding trampoline kprobes) and
+				 * not gone.
+				 */
+				if ((kprobe_disabled(&op->kp) ||
+				     (kprobes_all_disarmed &&
+				      !arch_trampoline_kprobe(&op->kp))) &&
+				    !kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
@@ -1030,22 +1077,32 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * Already unoptimized, move to freeing list for
 				 * release afterwards.
 				 */
-				if (!kprobe_gone(&op->kp))
+				if (!kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				hlist_del_init_rcu(&op->kp.hlist);
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
 			}
-		} else {
-			/* Dequeue from the optimizing queue */
-			list_del_init(&op->list);
+		} else if (!optprobe_queued_freeing(op)) {
+			/*
+			 * Dequeue from the optimizing queue. Because
+			 * KPROBE_FLAG_OPTIMIZED was already set, tasks may
+			 * have been redirected to the detour buffer via
+			 * setup_detour_execution(). Move to cooling_list so
+			 * the detour buffer is not freed before a Tasks RCU
+			 * grace period completes.
+			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
+			list_move(&op->list, &cur->cooling_list);
+			kick_kprobe_optimizer();
 		}
-		return;
+		return disarmed;
 	}
 
 	if (!kprobe_optimized(p))
-		return;
+		return false;
 
 	/* Optimized kprobe case */
 	if (force) {
@@ -1056,16 +1113,17 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 		list_add(&op->list, &cur->unoptimizing_list);
 	}
 	kick_kprobe_optimizer();
+	return false;
 }
 
 /* Cancel unoptimizing for reusing */
-static int reuse_unused_kprobe(struct kprobe *ap)
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	struct optimized_kprobe *op;
 
 	/*
 	 * Unused kprobe MUST be on the way of delayed unoptimizing (means
-	 * there is still a relative jump) and disabled.
+	 * there is still a relative jump) or cooling down, and disabled.
 	 */
 	op = container_of(ap, struct optimized_kprobe, kp);
 	WARN_ON_ONCE(list_empty(&op->list));
@@ -1073,13 +1131,52 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	if (optprobe_queued_cooling(op))
 		return 0;
 
-	/* Enable the probe again */
-	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	/*
+	 * If all kprobes are disarmed, or the new disabled probe has a
+	 * post_handler (which cannot reuse the jump on enable_kprobe()),
+	 * forcibly unoptimize and disarm it now so it does not stay on
+	 * unoptimizing_list with a live jump or leave a dangling breakpoint.
+	 */
+	if (kprobes_all_disarmed || (kprobe_disabled(p) && p->post_handler)) {
+		force_unoptimize_kprobe(op);
+		if (!kprobe_gone(ap))
+			arch_disarm_kprobe(ap);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+		return 0;
+	}
+
+	/*
+	 * If only the new probe is disabled (and has no post_handler), leave
+	 * ap disabled on unoptimizing_list so a subsequent enable_kprobe() can
+	 * reuse the jump without synchronous IPIs, while
+	 * do_unoptimize_kprobes() will disarm it if it remains disabled.
+	 */
+	if (kprobe_disabled(p))
+		return 0;
+
 	/* Optimize it again. (remove from 'op->list') */
 	if (!kprobe_optready(ap))
 		return -EINVAL;
 
-	optimize_kprobe(ap);
+	/* Enable the probe again */
+	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	if (!p->post_handler)
+		optimize_kprobe(ap);
+
+	/*
+	 * If optimization could not be resumed (e.g. post_handler is set,
+	 * kprobes_allow_optimization is false, or arch_check_optimized_kprobe()
+	 * rejected it), forcibly fall back to an armed normal breakpoint and
+	 * cool down the detour buffer.
+	 */
+	if (!list_empty(&op->list) && optprobe_queued_unopt(op)) {
+		force_unoptimize_kprobe(op);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+	}
 	return 0;
 }
 
@@ -1311,7 +1408,8 @@ static void __disarm_kprobe(struct kprobe *p, bool reopt)
 	lockdep_assert_held(&text_mutex);
 
 	/* Try to unoptimize */
-	unoptimize_kprobe(p, kprobes_all_disarmed);
+	if (unoptimize_kprobe(p, kprobes_all_disarmed))
+		return;
 
 	if (!kprobe_queued_unopt(p)) {
 		arch_disarm_kprobe(p);
@@ -1350,7 +1448,6 @@ static void __init init_optprobe(void)
 
 #define init_optprobe()				do {} while (0)
 #define optimize_kprobe(p)			do {} while (0)
-#define unoptimize_kprobe(p, f)			do {} while (0)
 #define kill_optimized_kprobe(p)		do {} while (0)
 #define prepare_optimized_kprobe(p)		do {} while (0)
 #define try_to_optimize_kprobe(p)		do {} while (0)
@@ -1360,7 +1457,17 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
-static int reuse_unused_kprobe(struct kprobe *ap)
+static inline void flush_unoptimizing_kprobes(void)
+{
+	lockdep_assert_held(&kprobe_mutex);
+}
+
+static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
+{
+	return false;
+}
+
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	/*
 	 * If the optimized kprobe is NOT supported, the aggr kprobe is
@@ -1646,7 +1753,7 @@ static int register_aggr_kprobe(struct kprobe *orig_p, struct kprobe *p)
 			init_aggr_kprobe(ap, orig_p);
 		} else if (kprobe_unused(ap)) {
 			/* This probe is going to die. Rescue it */
-			ret = reuse_unused_kprobe(ap);
+			ret = reuse_unused_kprobe(ap, p);
 			if (ret)
 				return ret;
 		}
@@ -1989,6 +2096,13 @@ static int __register_kprobe(struct kprobe *p)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before looking up or enabling any probe.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	old_p = get_kprobe(p->addr);
 	if (old_p)
 		/* Since this may unoptimize 'old_p', locking 'text_mutex'. */
@@ -2780,6 +2894,13 @@ int enable_kprobe(struct kprobe *kp)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before clearing KPROBE_FLAG_DISABLED.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	/* Check whether specified probe is valid. */
 	p = __get_valid_kprobe(kp);
 	if (unlikely(p == NULL))
@@ -2792,13 +2913,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
@@ -3321,6 +3444,17 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then drain in-flight non-optprobe
+	 * handlers with synchronize_rcu(). Optprobe Tasks RCU grace periods
+	 * are drained asynchronously via wait_for_kprobe_optimizer_locked()
+	 * without holding kprobe_mutex, while enable_kprobe() and
+	 * __register_kprobe() wait for it before clearing KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
@@ -3332,8 +3466,12 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
+static DEFINE_MUTEX(kprobes_enabled_mutex);
+
 static int kprobes_enabled_set(void *data, u64 val)
 {
+	guard(mutex)(&kprobes_enabled_mutex);
+
 	if (val)
 		return arm_all_kprobes();
 
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c5..7b34a0fc8e6c 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -15,8 +15,6 @@
 #include <linux/slab.h>
 #include <linux/sort.h>
 
-#include <asm/fprobe.h>
-
 #include "trace.h"
 
 #define FPROBE_IP_HASH_BITS 8
@@ -29,7 +27,7 @@
 
 /*
  * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
- *   exists. The key is the address of fprobe instance.
+ *   exists. The key is the address or the ID of fprobe instance.
  * fprobe_ip_table: hold 'fprobe_hlist::array[*]' for searching the fprobe
  *   instance related to the function address. The key is the ftrace IP
  *   address.
@@ -124,18 +122,38 @@ static bool fprobe_registered(struct fprobe *fp)
 }
 NOKPROBE_SYMBOL(fprobe_registered);
 
+/* Find the registered fprobe with this ID, see add_fprobe_hash() */
+static struct fprobe *find_fprobe(u64 id)
+{
+	struct hlist_head *head;
+	struct fprobe_hlist *fph;
+
+	head = &fprobe_table[id & (FPROBE_TABLE_SIZE - 1)];
+	hlist_for_each_entry_rcu(fph, head, hlist) {
+		if (fph->id == id)
+			return READ_ONCE(fph->fp);
+	}
+	return NULL;
+}
+NOKPROBE_SYMBOL(find_fprobe);
+
 static int add_fprobe_hash(struct fprobe *fp)
 {
+	static u64 next_id;
 	struct fprobe_hlist *fph = fp->hlist_array;
-	struct hlist_head *head;
+	unsigned int bucket = hash_ptr(fp, FPROBE_HASH_BITS);
 
 	lockdep_assert_held(&fprobe_mutex);
 
 	if (WARN_ON_ONCE(!fph))
 		return -EINVAL;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
-	hlist_add_head_rcu(&fp->hlist_array->hlist, head);
+	/* The low bits of an ID are its bucket in fprobe_table */
+	fp->id = next_id | bucket;
+	fph->id = fp->id;
+	next_id += FPROBE_TABLE_SIZE;
+
+	hlist_add_head_rcu(&fph->hlist, &fprobe_table[bucket]);
 	return 0;
 }
 
@@ -151,85 +169,44 @@ static int del_fprobe_hash(struct fprobe *fp)
 	if (!fprobe_registered(fp))
 		return -ENOENT;
 
-	fph->fp = NULL;
+	WRITE_ONCE(fph->fp, NULL);
 	hlist_del_rcu(&fph->hlist);
 	return 0;
 }
 
-#ifdef ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-/* The arch should encode fprobe_header info into one unsigned long */
-#define FPROBE_HEADER_SIZE_IN_LONG	1
-
-static inline bool write_fprobe_header(unsigned long *stack,
-					struct fprobe *fp, unsigned int size_words)
-{
-	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD ||
-			 !arch_fprobe_header_encodable(fp)))
-		return false;
-
-	*stack = arch_encode_fprobe_header(fp, size_words);
-	return true;
-}
-
-static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
-{
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-	*fp = arch_decode_fprobe_header_fp(*stack);
-	*size_words = arch_decode_fprobe_header_size(*stack);
-}
-
-#else
-
-/* Generic fprobe_header */
-struct __fprobe_header {
-	struct fprobe *fp;
-	unsigned long size_words;
-};
-
-#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(struct __fprobe_header))
+/*
+ * An fprobe's header on the shadow stack has its ID and the size of its data.
+ * The top bit tells it from the times that other tracers leave there.
+ */
+#define FPROBE_HEADER_FLAG		BIT_ULL(63)
+#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
 
 static inline bool write_fprobe_header(unsigned long *stack,
 					struct fprobe *fp, unsigned int size_words)
 {
-	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
-
 	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	fph->fp = fp;
-	fph->size_words = size_words;
+	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
 	return true;
 }
 
-static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
+static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
+				      unsigned int *size_words)
 {
-	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
+	u64 header = *(u64 *)stack;
 
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-
-	*fp = fph->fp;
-	*size_words = fph->size_words;
+	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
+	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
+	return header & FPROBE_HEADER_FLAG;
 }
 
-#endif
-
 /*
  * fprobe shadow stack management:
  * Since fprobe shares a single fgraph_ops, it needs to share the stack entry
  * among the probes on the same function exit. Note that a new probe can be
- * registered before a target function is returning, we can not use the hash
- * table to find the corresponding probes. Thus the probe address is stored on
+ * registered before a target function is returning, we can not use the IP hash
+ * table to find the corresponding probes. Thus the probe ID is stored on
  * the shadow stack with its entry data size.
  *
  */
@@ -651,8 +628,8 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	}
 
 	/* Terminate the list, fgraph_reserve_data() does not clear it. */
-	if (used && used < reserved_words)
-		fgraph_data[used] = 0;
+	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
+		*(u64 *)&fgraph_data[used] = 0;
 
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
@@ -668,6 +645,7 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 	struct fprobe *fp;
 	int size, curr;
 	int size_words;
+	u64 id;
 
 	if (!rcu_is_watching())
 		return;
@@ -681,12 +659,12 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 	guard(rcu_sched_notrace)();
 
 	curr = 0;
-	while (size_words > curr) {
-		read_fprobe_header(&fgraph_data[curr], &fp, &size);
-		if (!fp)
+	while (curr + FPROBE_HEADER_SIZE_IN_LONG <= size_words) {
+		if (!read_fprobe_header(&fgraph_data[curr], &id, &size))
 			break;
 		curr += FPROBE_HEADER_SIZE_IN_LONG;
-		if (fprobe_registered(fp) && !fprobe_disabled(fp)) {
+		fp = find_fprobe(id);
+		if (fp && !fprobe_disabled(fp)) {
 			if (WARN_ON_ONCE(curr + size > size_words))
 				break;
 			fp->exit_handler(fp, trace->func, ret_ip, fregs,
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..b1cba17c2b40 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,7 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
+	__llist_add_local(&node->llist, &current->rethooks);
+	arch_rethook_set_return(regs, mcount);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
@@ -209,9 +210,9 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 	struct llist_node *node = *cur;
 
 	if (!node)
-		node = tsk->rethooks.first;
+		node = READ_ONCE(tsk->rethooks.first);
 	else
-		node = node->next;
+		node = READ_ONCE(node->next);
 
 	while (node) {
 		rh = container_of(node, struct rethook_node, llist);
@@ -219,7 +220,7 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 			*cur = node;
 			return rh->ret_addr;
 		}
-		node = node->next;
+		node = READ_ONCE(node->next);
 	}
 	return 0;
 }

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

