Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318385;
	b=uChcBZXAXCt71t+q/rCabDPojsw6S+twkwUk9GWUFJSVS67HerZVF2NLCxo+Y7oKgE1z
	 MCCe5H1Fs7lK2SxEnjIMGho1AWJH+ckDFW5HiQi1zUXKK0OlxHDSE1q8FGVfY+VygtUxg
	 J5Pc2QAsDGycEx/G+v6YlS04fID6WQBLx1Gj4TRd3WDNGQoMrpkRxqAC/3gbCqat6yVYn
	 +Lb8M/5zXRg36pVJaXoJXq/1griOOLLZu9IvxpcSFmqVVzcK5brej9J9oIZv67C+jvS0V
	 8icquuGsU6C+9HdKr+7bQlGH4fxulET74a92oLqak/kRm9QYcAJvfKOsb4KuYIWIlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318385;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=InW28QVIVvPu6GaNipjVB6hGJGwmPUfVQLLCa0kuNY4=;
	b=3cPIKPq3tvcv8FQEoZXAMyKtTXQX9WBp7oxgwZobA0D/DFi2Njv7AnYMfU19FHOdOu6M
	 ESwF83m5h5nQgOeSgGmxDO7RfRM/dhBZu/yLmRi6kHKeYKb5oiJ3DIXRspddhACILf517
	 t5BC8msNAF2t8jJY1+YTTKI+e7RoDaeViPHje9fXVrxaoEmPtO1b3d26FHzKe6pwcODCS
	 ejQoUT7AbTBq8BX8QLzrdMg9bWoCPIwnwb/uzahu7l8yoNjhF2+aDwTQPt9GJzTyOWpYq
	 J4awOu9HbyCqhvd/ppX+rfJY8ZcDSoUOTxEz8LH/EzEtjG7zitv0jyEeJ/PQzVFFxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5672B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5672B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTtPk5iBr36QoAA--.6917S3;
	Tue, 15 Dec 2026 15:06:12 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8zg5iBr0yA9AA--.26215S2;
	Tue, 15 Dec 2026 15:06:08 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] LoongArch: Fix ptrace single-step and hw breakpoint signal handling
Date: Tue, 15 Dec 2026 15:06:05 +0800
Message-ID: <20261215070607.28522-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJDxg8zg5iBr0yA9AA--.26215S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxuFWDuF17GF4UJry5ZrW7Jrc_yoWxXw1xpF
	WUurZ5Kr4rAFWUCrsFyw47Arn0kwn7uFyxKryxJ3yaya1jqrWrJryvkrySkF4rG3ykW34Y
	vF4DCa1S9F43ZFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU90b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07jepB-UUUUU=

Based on 7.4-rc7, but can also apply cleanly to the latest
loongarch-next tree.

Add a new patch #1 to fix the corner case where a debugger
single-steps first and then sets a hardware breakpoint in
slot 0 via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK).

Keep the v3 change in do_watch() as patch #2 to only send
SIGTRAP for ptrace single-step, fixing the BPF "perf_skip"
selftest failure.

Both patches have been tested on Loongson-3A6000/3C6000:

(1) perf event
$ sudo ./test_progs -t perf_skip | tail -1
Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED

(2) ptrace hwbp
$ cat test.c
  #include <stdio.h>

  int a = 0;

  int main()
  {
  	printf("start test\n");
  	a = 1;
  	printf("a = %d\n", a);
  	printf("end test\n");
  	return 0;
  }
$ gcc -g test.c -o test
$ ./test
start test
a = 1
end test
$ gdb test
...
(gdb) start
Temporary breakpoint 1 at 0x1200006d8: file test.c, line 7.
...
Temporary breakpoint 1, main () at test.c:7
7		printf("start test\n");
(gdb) watch a
Hardware watchpoint 2: a
(gdb) hbreak 10
Hardware assisted breakpoint 3 at 0x120000700: file test.c, line 10.
(gdb) c
Continuing.
start test

Hardware watchpoint 2: a

Old value = 0
New value = 1
main () at test.c:9
9		printf("a = %d\n", a);
(gdb) c
Continuing.
a = 1

Breakpoint 3, main () at test.c:10
10		printf("end test\n");
(gdb) c
Continuing.
end test
[Inferior 1 (process 58353) exited normally]

(3) ptrace step
$ cat test_step.c
  #include <stdio.h>
  #include <stdlib.h>
  #include <unistd.h>
  #include <sys/ptrace.h>
  #include <sys/wait.h>
  #include <sys/user.h>

  int main(void)
  {
  	pid_t child = fork();

  	if (child == 0) {
  		ptrace(PTRACE_TRACEME, 0, NULL, NULL);
  		kill(getpid(), SIGSTOP);

  		asm volatile("nop\n\t"
  			     "nop\n\t"
  			     "nop\n\t");
  		return 0;
  	}

  	int status;
  	waitpid(child, &status, 0);
  	if (!WIFSTOPPED(status)) {
  		printf("Child did not stop initially.\n");
  		return 1;
  	}

  	printf("Triggering PTRACE_SINGLESTEP...\n");
  	if (ptrace(PTRACE_SINGLESTEP, child, NULL, NULL) < 0) {
  		perror("ptrace PTRACE_SINGLESTEP failed");
  		return 1;
  	}

  	waitpid(child, &status, 0);
  	if (WIFSTOPPED(status) && WSTOPSIG(status) == SIGTRAP) {
  		printf("SUCCESS: Child stopped on SIGTRAP after single-step!\n");
  	} else if (WIFEXITED(status)) {
  		printf("FAIL: Child ran to completion without stopping on SIGTRAP!\n");
  	} else {
  		printf("UNEXPECTED: status = 0x%x\n", status);
  	}

  	ptrace(PTRACE_CONT, child, NULL, NULL);
  	waitpid(child, &status, 0);
  	return 0;
  }
$ gcc test_step.c -o test_step
$ ./test_step
Triggering PTRACE_SINGLESTEP...
SUCCESS: Child stopped on SIGTRAP after single-step!

(4) ptrace step and hwbp
$ cat test_step_hwbp.c
  #define _GNU_SOURCE
  #include <elf.h>
  #include <signal.h>
  #include <stddef.h>
  #include <stdint.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/ptrace.h>
  #include <sys/uio.h>
  #include <sys/user.h>
  #include <sys/wait.h>
  #include <unistd.h>

  struct loongarch_hw_bp {
  	uint64_t dbg_info;
  	struct {
  		uint64_t addr;
  		uint64_t mask;
  		uint32_t ctrl;
  		uint32_t pad;
  	} dbg_regs[16];
  };

  extern char target_one[], target_two[];

  static pid_t __attribute__((noinline)) start_child(void)
  {
  	int st;
  	pid_t pid = fork();

  	if (pid == 0) {
  		ptrace(PTRACE_TRACEME, 0, NULL, NULL);
  		kill(getpid(), SIGSTOP);
  		asm volatile("nop\n\t"
  			     ".globl target_one\n\t"
  			     "target_one:\n\t"
  			     "nop\n\t"
  			     ".globl target_two\n\t"
  			     "target_two:\n\t"
  			     "nop\n\t");
  		_exit(0);
  	}
  	waitpid(pid, &st, 0);
  	return pid;
  }

  static uint64_t read_pc(pid_t pid)
  {
  	struct user_regs_struct regs;
  	struct iovec io = { .iov_base = &regs, .iov_len = sizeof(regs) };

  	ptrace(PTRACE_GETREGSET, pid, NT_PRSTATUS, &io);
  	return regs.csr_era;
  }

  static int install_bp0(pid_t pid, uint64_t addr)
  {
  	struct loongarch_hw_bp state = {
  		.dbg_regs[0] = { .addr = addr, .ctrl = 0x8 }
  	};
  	struct iovec io = {
  		.iov_base = &state,
  		.iov_len = offsetof(struct loongarch_hw_bp, dbg_regs[1])
  	};
  	return ptrace(PTRACE_SETREGSET, pid, NT_LOONGARCH_HW_BREAK, &io);
  }

  static int single_step(pid_t pid)
  {
  	int st;
  	siginfo_t info;
  	uint64_t old_pc = read_pc(pid);

  	if (ptrace(PTRACE_SINGLESTEP, pid, NULL, NULL) < 0)
  		return -1;
  	waitpid(pid, &st, 0);
  	if (!WIFSTOPPED(st) || WSTOPSIG(st) != SIGTRAP)
  		return -1;
  	if (read_pc(pid) == old_pc)
  		return -1;

  	ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);

  	if (info.si_code == SI_KERNEL)
  		return 0;
  	else
  		return -1;
  }

  static int verify_bp(pid_t pid, uint64_t want_pc)
  {
  	int st;
  	siginfo_t info;

  	ptrace(PTRACE_CONT, pid, NULL, NULL);
  	waitpid(pid, &st, 0);
  	if (!WIFSTOPPED(st) || WSTOPSIG(st) != SIGTRAP)
  		return -1;

  	ptrace(PTRACE_GETSIGINFO, pid, NULL, &info);

  	if (read_pc(pid) == want_pc && info.si_code == TRAP_HWBKPT)
  		return 0;
  	else
  		return -1;
  }

  static int test_seq(int mode)
  {
  	int st, ok = -1;
  	uint64_t pc1 = (uint64_t)(uintptr_t)target_one;
  	uint64_t pc2 = (uint64_t)(uintptr_t)target_two;
  	pid_t pid = start_child();
  	const char *names[] = {
  		"",
  		"hwbp -> step -> hwbp",
  		"step -> hwbp -> step -> hwbp",
  	};

  	if (mode == 1) {
  		/* 1. Start with hwbp at pc1 */
  		if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
  			goto out;
  		/* 2. Switch to single-step */
  		if (single_step(pid))
  			goto out;
  		/* 3. Switch back to hwbp at pc2 */
  		if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
  			goto out;
  	} else {
  		/* 1. Start with single-step */
  		if (single_step(pid))
  			goto out;
  		/* 2. Switch to hwbp at pc1 */
  		if (install_bp0(pid, pc1) || verify_bp(pid, pc1))
  			goto out;
  		/* 3. Switch back to single-step */
  		if (single_step(pid))
  			goto out;
  		/* 4. Switch back to hwbp at pc2 */
  		if (install_bp0(pid, pc2) || verify_bp(pid, pc2))
  			goto out;
  	}

  	ok = 0;
  out:
  	printf("[Case %d] %s (%s)\n",
  		mode, ok == 0 ? "PASS" : "FAIL", names[mode]);
  	ptrace(PTRACE_KILL, pid, NULL, NULL);
  	waitpid(pid, &st, 0);
  	return ok;
  }

  int main(void)
  {
  	int c1 = test_seq(1);
  	int c2 = test_seq(2);

  	return (c1 || c2) ? 1 : 0;
  }
$ gcc test_step_hwbp.c -o test_step_hwbp
$ ./test_step_hwbp
[Case 1] PASS (hwbp -> step -> hwbp)
[Case 2] PASS (step -> hwbp -> step -> hwbp)

Tiezhu Yang (2):
  LoongArch: ptrace: Fix breakpoint slot reusing between step and hbp
  LoongArch: Only send SIGTRAP signal for ptrace single-step in
    do_watch()

 arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
 arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
 arch/loongarch/kernel/ptrace.c             |  9 ++++++++-
 arch/loongarch/kernel/traps.c              | 12 +++++-------
 4 files changed, 17 insertions(+), 26 deletions(-)

-- 
2.42.0

