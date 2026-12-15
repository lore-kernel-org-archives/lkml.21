Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336593;
	b=vuD07QczD39xKcJdJwlmVmR8graG8a6nczEJeQR9U3w1gg24jtBWiQt99BRxKxonqUDJ
	 zQnUG251fHiVyyJjL6JMZC8b6QJL7aiuQQLdPPk8baClH3ujztsgliokLdm6ODooNEFoj
	 y+D45OBY6okaqx9WmbDIjkCZtXqr77jYJaRgnEsqCOkHlFYksWrpfBuM9ykuBWKJKwTUO
	 5nAtdygIhPR0xmjzhkiOlReuIThV/eaGScZ1dFd13+TxRoMYcvP9KbsZKC1vYAA2rxE9K
	 d/elHXYHg1TazhQIVTHH/ENs5+L8nRankJeZ7H0I2CTEw05Ruue6Um+rvQoa2NwSYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336593;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=wx/xwLeGjNfZy9pStQBhOOGNofopUDT4cNJHZ1dJUbQ=;
	b=tePwcta19GVRe2xpGUh/zTtTn9Ukl2BjbRkrlxWy6E+8nkjcmFUJ2Nthm+IOMMM9PhBI
	 ytIpeAtO1XtcDJ7UCdNJCAS1rIOgrUTZZ3n/iy5tCpsY++PB2lbWq1F5u23iyvQGFouOA
	 xASJnp3m48cC+IIgyG40ZJ3qNTFIiJVYD+g3OuLSkxDq3mgIhv7C/J2NgLvA1npebQOkn
	 GeZPEFODyLhQC8zxgTJzVp4LBEPkYc7nDJ85M7EitIIXZAcnZ8nA8LuMVjKOqKhHj7gZi
	 98vsBbBZvBfl8EJb9iijfFBPvY67hsPV+Eh7hWzMBKI3oTFRaVQb8jGnXCGOGHbTP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPa4Ho+w;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD037606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD037606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YPa4Ho+w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wx
	/xwLeGjNfZy9pStQBhOOGNofopUDT4cNJHZ1dJUbQ=; b=YPa4Ho+wJK9O86X4TM
	WNJOSc09uzF240P5d72+QAi54HtXPravOgMfG7E97WWAC6aRtphfc1CKLkDMot7W
	L46ZFEK+I0Dzd6lQfephmMLi86BQM6E9tpC//IM7C95lkIyhQAcDzsLXoEAHfn7e
	YLS2kZZ+FIWGgMmQl0Zp7DEGM=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD331bALSFri0eJPA--.8413S4;
	Tue, 15 Dec 2026 20:08:46 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [RFC PATCH 2/2] riscv: kgdb: Coordinate I-cache flushes with parked CPUs
Date: Tue, 15 Dec 2026 20:08:29 +0800
Message-ID: <20261215120829.744277-3-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215120829.744277-1-evers_chen@163.com>
References: <20261215120829.744277-1-evers_chen@163.com>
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
X-CM-TRANSID:_____wD331bALSFri0eJPA--.8413S4
X-Coremail-Antispam: 1Uf129KBjvAXoW3uFW7Gw4ftrWrGFW8try7ZFb_yoW8Wr13to
	WfJw4Yqw4rGry5WFyqkrn7GFy5u3Wv9FZxXwnY9anxuF9FvrnxXryjkws8Za4rAryrK3s8
	ZFWfJws8tr48JF1fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RTqcUUUUUU
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6w6hq2shLc5e5AAA38

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

On RISC-V, flush_icache_all() can issue a synchronous function-call
IPI. A CPU waiting in kgdb_cpu_enter() has disabled local interrupts
and may be unable to service that IPI until the debugger releases it.
The writer can then wait for a CPU that is itself waiting for the
writer. The same ordering problem motivated commit c97bf629963e
("riscv: Fix text patching when IPI are used").

Let parked CPUs poll for synchronization requests while the entry CPU
holds dbg_slave_lock. Track the generation of debugger text changes.
The writer executes its own fence.i immediately. Publish a request
with release ordering, then wait for an acknowledgment from each
target. A target that has already seen the generation can acknowledge
without another fence.i. Use separate request and acknowledgment
sequences so an old reply cannot satisfy a new request.

Synchronize the incoming KDB CPU before transferring control. Leave
kgdb_active on the original CPU. Other CPUs remain parked across
single steps and synchronize before the final release.

Require a complete rendezvous before changing text. On an incomplete
roundup, skip implicit breakpoint cleanup, restrict the GDB stub and
recheck parked CPUs when a command needs write access. Permit a plain
continue or detach from a clean compiled breakpoint.

This RFC assumes a stable online CPU set. A CPU that stops responding
after parking can still stall the acknowledgment wait.

Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
 arch/riscv/include/asm/kgdb.h |    6 +
 arch/riscv/kernel/kgdb.c      |    8 +
 kernel/debug/debug_core.c     |  221 +++++++++++++++++++++++++++++++++++++++--
 kernel/debug/debug_core.h     |    9 ++
 kernel/debug/gdbstub.c        |   42 ++++++++
 kernel/debug/kdb/kdb_main.c   |   11 ++
 6 files changed, 287 insertions(+), 10 deletions(-)

diff --git a/arch/riscv/include/asm/kgdb.h b/arch/riscv/include/asm/kgdb.h
index 78b18e2fd77171eb6bfd0b99a658298e6074445b..73df5b6cca19288c7ad6cb7d215aedb427df1cb0 100644
--- a/arch/riscv/include/asm/kgdb.h
+++ b/arch/riscv/include/asm/kgdb.h
@@ -23,6 +23,12 @@ static_assert(BUFMAX > NUMREGBYTES,
 
 #ifndef	__ASSEMBLER__
 
+#ifdef CONFIG_SMP
+#define KGDB_ARCH_RESUME_ICACHE
+struct pt_regs;
+bool kgdb_arch_clean_stop(struct pt_regs *regs);
+#endif
+
 void arch_kgdb_breakpoint(void);
 extern unsigned long kgdb_compiled_break;
 
diff --git a/arch/riscv/kernel/kgdb.c b/arch/riscv/kernel/kgdb.c
index 3f672b41db7b568a5a6d2123196b93145fe8061f..ad426cbba51affaac543e2dad9cfd24a57afe224 100644
--- a/arch/riscv/kernel/kgdb.c
+++ b/arch/riscv/kernel/kgdb.c
@@ -319,6 +319,14 @@ static int kgdb_riscv_kgdbbreak(unsigned long addr)
 	return kgdb_has_hit_break(addr);
 }
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+bool kgdb_arch_clean_stop(struct pt_regs *regs)
+{
+	return !stepped_address &&
+	       kgdb_riscv_kgdbbreak(regs->epc) == KGDB_COMPILED_BREAK;
+}
+#endif
+
 static int kgdb_riscv_notify(struct notifier_block *self, unsigned long cmd,
 			     void *ptr)
 {
diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
index 02e6940c30530c350bff1fd51942e59a492d3bb3..b780531097fbb0162fa6473e0d13ba3df5f1ab91 100644
--- a/kernel/debug/debug_core.c
+++ b/kernel/debug/debug_core.c
@@ -136,6 +136,153 @@ atomic_t			kgdb_cpu_doing_single_step = ATOMIC_INIT(-1);
  */
 static int kgdb_do_roundup = 1;
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+/*
+ * kgdb_active identifies the original CPU throughout a KDB session.
+ * The CPU executing debugger commands can change at each handover.
+ * Use static storage because KGDB may run before per-CPU setup.
+ */
+enum kgdb_icache_state {
+	KGDB_RUNNING,
+	KGDB_PARKED,
+	KGDB_TAKEOVER,
+};
+
+struct kgdb_icache_cpu {
+	atomic_t state;
+	unsigned long seen;
+	unsigned long request;
+	unsigned long ack;
+};
+
+static struct kgdb_icache_cpu icache_cpu[NR_CPUS];
+static unsigned long icache_generation;
+static int kgdb_flush_owner = -1;
+static bool restricted_stop;
+static cpumask_t kgdb_participants;
+
+void kgdb_flush_icache_range(unsigned long start, unsigned long end)
+{
+	int cpu = raw_smp_processor_id();
+	unsigned long gen;
+
+	if (READ_ONCE(kgdb_flush_owner) != cpu) {
+		flush_icache_range(start, end);
+		return;
+	}
+
+	local_flush_icache_all();
+	gen = READ_ONCE(icache_generation) + 1;
+	WRITE_ONCE(icache_cpu[cpu].seen, gen);
+	WRITE_ONCE(icache_generation, gen);
+}
+NOKPROBE_SYMBOL(kgdb_flush_icache_range);
+
+static void kgdb_service_icache(int cpu)
+{
+	struct kgdb_icache_cpu *ic = &icache_cpu[cpu];
+	unsigned long seq, gen;
+
+	/* Acquire the text stores and generation published by the writer. */
+	seq = smp_load_acquire(&ic->request);
+	if (seq == READ_ONCE(ic->ack))
+		return;
+
+	gen = READ_ONCE(icache_generation);
+	if (READ_ONCE(ic->seen) != gen) {
+		local_flush_icache_all();
+		WRITE_ONCE(ic->seen, gen);
+	}
+
+	/* Acknowledge only after this CPU has synchronized its I-cache. */
+	smp_store_release(&ic->ack, seq);
+}
+NOKPROBE_SYMBOL(kgdb_service_icache);
+
+/*
+ * There is one writer and at most one outstanding request per CPU.
+ * A new sequence distinguishes successive stops with no text changes.
+ * Keep dbg_slave_lock held while the target polls from kgdb_cpu_enter().
+ */
+static void kgdb_wait_icache(int master, int target)
+{
+	struct kgdb_icache_cpu *ic;
+	int cpu;
+
+	for_each_cpu(cpu, &kgdb_participants) {
+		if (cpu == master || (target >= 0 && target != cpu))
+			continue;
+		ic = &icache_cpu[cpu];
+		/* Pair with the target's acquire before it checks the generation. */
+		smp_store_release(&ic->request, READ_ONCE(ic->request) + 1);
+	}
+
+	for_each_cpu(cpu, &kgdb_participants) {
+		unsigned long seq;
+
+		if (cpu == master || (target >= 0 && target != cpu))
+			continue;
+		ic = &icache_cpu[cpu];
+		seq = READ_ONCE(ic->request);
+		/* Do not hand over or resume until this request is complete. */
+		smp_cond_load_acquire(&ic->ack, VAL == seq);
+	}
+}
+NOKPROBE_SYMBOL(kgdb_wait_icache);
+
+bool kgdb_can_handover(int target)
+{
+	return READ_ONCE(kgdb_flush_owner) == raw_smp_processor_id() &&
+	       target != raw_smp_processor_id() &&
+	       cpumask_test_cpu(target, &kgdb_participants) &&
+	       atomic_read_acquire(&icache_cpu[target].state) == KGDB_PARKED;
+}
+
+static bool kgdb_all_parked(int master)
+{
+	int cpu;
+
+	for_each_cpu(cpu, &kgdb_participants) {
+		if (cpu != master &&
+		    atomic_read_acquire(&icache_cpu[cpu].state) != KGDB_PARKED)
+			return false;
+	}
+	return true;
+}
+
+bool kgdb_roundup_incomplete(void)
+{
+	return READ_ONCE(restricted_stop);
+}
+
+bool kgdb_safe_resume(struct kgdb_state *ks)
+{
+	int i;
+
+	if (kgdb_single_step || atomic_read(&kgdb_cpu_doing_single_step) != -1 ||
+	    !kgdb_arch_clean_stop(ks->linux_regs))
+		return false;
+	for (i = 0; i < KGDB_MAX_BREAKPOINTS; i++)
+		if (kgdb_break[i].state == BP_ACTIVE || kgdb_break[i].state == BP_SET)
+			return false;
+	return true;
+}
+
+/* A late slave may have joined while the debugger was reading state. */
+bool kgdb_retry_roundup(struct kgdb_state *ks)
+{
+	if (!kgdb_do_roundup || atomic_read(&masters_in_kgdb) != 1 ||
+	    !kgdb_all_parked(ks->cpu))
+		return false;
+
+	WRITE_ONCE(kgdb_flush_owner, ks->cpu);
+	WRITE_ONCE(restricted_stop, false);
+	dbg_deactivate_sw_breakpoints();
+	kgdb_single_step = 0;
+	return true;
+}
+#endif
+
 static int __init opt_nokgdbroundup(char *str)
 {
 	kgdb_do_roundup = 0;
@@ -192,6 +339,11 @@ int __weak kgdb_validate_break_address(unsigned long addr)
 	if (err)
 		return err;
 	err = kgdb_arch_remove_breakpoint(&tmp);
+#ifdef KGDB_ARCH_RESUME_ICACHE
+	/* Validation temporarily changes text even if the breakpoint is cleared. */
+	if (READ_ONCE(kgdb_flush_owner) == raw_smp_processor_id())
+		kgdb_flush_icache_range(addr, addr + BREAK_INSTR_SIZE);
+#endif
 	if (err)
 		pr_err("Critical breakpoint error, kernel memory destroyed at: %lx\n",
 		       addr);
@@ -615,8 +767,20 @@ acquirelock:
 	 * CPU will loop if it is a slave or request to become a kgdb
 	 * master cpu and acquire the kgdb_active lock:
 	 */
+#ifdef KGDB_ARCH_RESUME_ICACHE
+	if (exception_state == DCPU_IS_SLAVE)
+		atomic_set_release(&icache_cpu[cpu].state, KGDB_PARKED);
+#endif
 	while (1) {
 cpu_loop:
+#ifdef KGDB_ARCH_RESUME_ICACHE
+		kgdb_service_icache(cpu);
+		if (atomic_read_acquire(&icache_cpu[cpu].state) == KGDB_TAKEOVER) {
+			atomic_set(&icache_cpu[cpu].state, KGDB_RUNNING);
+			WRITE_ONCE(kgdb_flush_owner, cpu);
+			goto cpu_master_loop;
+		}
+#endif
 		if (kgdb_info[cpu].exception_state & DCPU_NEXT_MASTER) {
 			kgdb_info[cpu].exception_state &= ~DCPU_NEXT_MASTER;
 			goto cpu_master_loop;
@@ -633,6 +797,9 @@ cpu_loop:
 				goto return_normal;
 		} else {
 return_normal:
+#ifdef KGDB_ARCH_RESUME_ICACHE
+			atomic_set(&icache_cpu[cpu].state, KGDB_RUNNING);
+#endif
 			/* Return to normal operation by executing any
 			 * hw breakpoint fixup.
 			 */
@@ -718,12 +885,25 @@ return_normal:
 	if (!time_left)
 		pr_crit("Timed out waiting for secondary CPUs.\n");
 
-	/*
-	 * At this point the primary processor is completely
-	 * in the debugger and all secondary CPUs are quiescent
-	 */
-	dbg_deactivate_sw_breakpoints();
-	kgdb_single_step = 0;
+	/* A timeout does not establish that all secondary CPUs are quiescent. */
+#ifdef KGDB_ARCH_RESUME_ICACHE
+	if (!kgdb_single_step)
+		cpumask_copy(&kgdb_participants, cpu_online_mask);
+	/* Entry counts alone do not guarantee a CPU has parked. */
+	if (kgdb_do_roundup && time_left && online_cpus > 1 &&
+	    atomic_read(&masters_in_kgdb) == 1) {
+		while (!kgdb_all_parked(cpu) && --time_left)
+			udelay(1000);
+		if (time_left)
+			WRITE_ONCE(kgdb_flush_owner, cpu);
+	}
+	if (online_cpus > 1 && READ_ONCE(kgdb_flush_owner) != cpu)
+		WRITE_ONCE(restricted_stop, true);
+#endif
+	if (!kgdb_roundup_incomplete()) {
+		dbg_deactivate_sw_breakpoints();
+		kgdb_single_step = 0;
+	}
 	kgdb_contthread = current;
 	exception_level = 0;
 	trace_on = tracing_is_on();
@@ -732,7 +912,7 @@ return_normal:
 
 	while (1) {
 cpu_master_loop:
-		if (dbg_kdb_mode) {
+		if (dbg_kdb_mode && !kgdb_roundup_incomplete()) {
 			kgdb_connected = 1;
 			error = kdb_stub(ks);
 			if (error == -1)
@@ -768,8 +948,20 @@ cpu_master_loop:
 		if (error == DBG_PASS_EVENT) {
 			dbg_kdb_mode = !dbg_kdb_mode;
 		} else if (error == DBG_SWITCH_CPU_EVENT) {
+#ifdef KGDB_ARCH_RESUME_ICACHE
+			int next = dbg_switch_cpu;
+
+			/* Publish the outgoing CPU before waking the next debugger. */
+			if (!kgdb_can_handover(next))
+				continue;
+			kgdb_wait_icache(cpu, next);
+			WRITE_ONCE(kgdb_flush_owner, -1);
+			atomic_set_release(&icache_cpu[cpu].state, KGDB_PARKED);
+			atomic_set_release(&icache_cpu[next].state, KGDB_TAKEOVER);
+#else
 			kgdb_info[dbg_switch_cpu].exception_state |=
 				DCPU_NEXT_MASTER;
+#endif
 			goto cpu_loop;
 		} else {
 			kgdb_info[cpu].ret_state = error;
@@ -777,7 +969,8 @@ cpu_master_loop:
 		}
 	}
 
-	dbg_activate_sw_breakpoints();
+	if (!kgdb_roundup_incomplete())
+		dbg_activate_sw_breakpoints();
 
 	/* Call the I/O driver's post_exception routine */
 	if (dbg_io_ops->post_exception)
@@ -785,7 +978,15 @@ cpu_master_loop:
 
 	atomic_dec(&ignore_console_lock_warning);
 
-	if (!kgdb_single_step) {
+#ifdef KGDB_ARCH_RESUME_ICACHE
+	WRITE_ONCE(kgdb_flush_owner, -1);
+#endif
+	if (!kgdb_single_step || kgdb_roundup_incomplete()) {
+#ifdef KGDB_ARCH_RESUME_ICACHE
+		if (!kgdb_roundup_incomplete())
+			kgdb_wait_icache(cpu, -1);
+		WRITE_ONCE(restricted_stop, false);
+#endif
 		raw_spin_unlock(&dbg_slave_lock);
 		/* Wait till all the CPUs have quit from the debugger. */
 		while (kgdb_do_roundup && atomic_read(&slaves_in_kgdb))
@@ -851,6 +1052,8 @@ kgdb_handle_exception(int evector, int signo, int ecode, struct pt_regs *regs)
 	ks->err_code		= ecode;
 	ks->linux_regs		= regs;
 
+	if (kgdb_roundup_incomplete() && in_dbg_master())
+		return 1;
 	if (kgdb_reenter_check(ks))
 		return 0; /* Ouch, double exception ! */
 	if (kgdb_info[ks->cpu].enter_kgdb != 0)
diff --git a/kernel/debug/debug_core.h b/kernel/debug/debug_core.h
index fa1226158b452b40679c258536a6c6809923c0bd..740cbf6bc29522f6090bea3bc1bd27f7675b9ca3 100644
--- a/kernel/debug/debug_core.h
+++ b/kernel/debug/debug_core.h
@@ -44,6 +44,15 @@ struct debuggerinfo_struct {
 
 extern struct debuggerinfo_struct kgdb_info[];
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+bool kgdb_roundup_incomplete(void);
+bool kgdb_retry_roundup(struct kgdb_state *ks);
+bool kgdb_safe_resume(struct kgdb_state *ks);
+bool kgdb_can_handover(int target);
+#else
+static inline bool kgdb_roundup_incomplete(void) { return false; }
+#endif
+
 /* kernel debug core break point routines */
 extern int dbg_remove_all_break(void);
 extern int dbg_set_sw_break(unsigned long addr);
diff --git a/kernel/debug/gdbstub.c b/kernel/debug/gdbstub.c
index 291953e3193ecba3214e9820b67ab488d09bb2a3..2ed691c6412800d7acbd5ccc7f933949b16b1cb6 100644
--- a/kernel/debug/gdbstub.c
+++ b/kernel/debug/gdbstub.c
@@ -515,7 +515,8 @@ static void gdb_cmd_status(struct kgdb_state *ks)
 	 * we clear out our breakpoints now in case
 	 * GDB is reconnecting.
 	 */
-	dbg_remove_all_break();
+	if (!kgdb_roundup_incomplete())
+		dbg_remove_all_break();
 
 	remcom_out_buffer[0] = 'S';
 	hex_byte_pack(&remcom_out_buffer[1], ks->signo);
@@ -1026,6 +1027,45 @@ int gdb_serial_stub(struct kgdb_state *ks)
 
 		remcom_in_len = get_packet(remcom_in_buffer);
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+		/* Do not dispatch writes or implicit breakpoint cleanup. */
+		if (kgdb_roundup_incomplete()) {
+			switch (remcom_in_buffer[0]) {
+			case '?':
+			case 'g':
+			case 'p':
+			case 'm':
+			case 'q':
+				if (!strncmp(remcom_in_buffer, "qRcmd,", 6)) {
+					error_packet(remcom_out_buffer, -EBUSY);
+					put_packet(remcom_out_buffer);
+					continue;
+				}
+				break;
+			case 'H':
+			case 'T':
+				break;
+			case 'D':
+			case 'c':
+				if (remcom_in_len == 1 && kgdb_safe_resume(ks)) {
+					if (remcom_in_buffer[0] == 'D') {
+						kgdb_connected = 0;
+						strscpy(remcom_out_buffer, "OK");
+						put_packet(remcom_out_buffer);
+					}
+					goto kgdb_exit;
+				}
+				fallthrough;
+			default:
+				if (!kgdb_retry_roundup(ks)) {
+					error_packet(remcom_out_buffer, -EBUSY);
+					put_packet(remcom_out_buffer);
+					continue;
+				}
+			}
+		}
+#endif
+
 		switch (remcom_in_buffer[0]) {
 		case '?': /* gdbserial status */
 			gdb_cmd_status(ks);
diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d82d95d4645a48e09035427252ea1..0d7247b6d5513bc607c76b4a43eaaec4e13abbc8 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -1381,6 +1381,13 @@ int kdb_main_loop(kdb_reason_t reason, kdb_reason_t reason2, int error,
 		result = kdb_local(reason2, error, regs, db_result);
 		KDB_DEBUG_STATE("kdb_main_loop 3", result);
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+		if (raw_smp_processor_id() != kdb_initial_cpu && result != KDB_CMD_CPU) {
+			KDB_STATE_CLEAR(DOING_SS);
+			kdb_printf("Return to cpu %d before leaving KDB.\n", kdb_initial_cpu);
+			continue;
+		}
+#endif
 		if (result == KDB_CMD_CPU)
 			break;
 
@@ -2148,6 +2155,10 @@ static int kdb_cpu(int argc, const char **argv)
 	if ((cpunum >= CONFIG_NR_CPUS) || !kgdb_info[cpunum].enter_kgdb)
 		return KDB_BADCPUNUM;
 
+#ifdef KGDB_ARCH_RESUME_ICACHE
+	if (!kgdb_can_handover(cpunum))
+		return KDB_BADCPUNUM;
+#endif
 	dbg_switch_cpu = cpunum;
 
 	/*

