Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563850;
	b=Toq6lb+vlUaXIAbpP8waIzrsbd2uZbk5BFUVEDVfY7BYRvjSRM26UyAhq8lehTn7gJe7
	 JFsMWhtCm5c0rE1tdmRah88DvWQ6UGuCF5mdLZT7xGZ7awv1xHzymw0lU85b3Zo9slQwd
	 InFUchr+IMbohqlqZihw5IT9z7H/qnhV9k1kHs/Hg5RRK1eyepXcmnUoy0Dy8yUKqCPPW
	 fZs3STHI/YH65RZsdVdxrgTg141XTxAIzcggB3x/L14TrqCQvt4Kn6DJjtor6F7N9LfuL
	 Twno17cQ8UymxEyT2/b+ZyXvcGXi3bu7HuuFjgZoitz6CSCHgESP+S71h33WCZY6ylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563850;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TxnPYCEz+ITGWQkJNF4Bao/8PSFx6RDJWWwx7iFxUVw=;
	b=KxpwIqSYr0GrMwGVwVo5GBfHWvPiFpZ+4djTW3dEDreXyUVQXNO4i5GMqmSLATGsJhnP
	 65jgVjugrjYzKtucUCJT5FQafR+xUbpdo7hC/CNG9CkO/RroAXYJNcMebj3N4zBHE2b+x
	 h7O3KzozK13RUAopIhy842XoBx9hr9vnS2ZkFKd5kKnEpliUs6cXPsYosya/87BYOl4B+
	 Gu5eyRI5uuLlLsD7KCKRYpeCEuMXl9L8ABJLv/lOT3dL7XcBgU0V6YYlhotmaqU7zdsuD
	 6YxCPQkFadDRceq2fCoeXVSsfefGpIXYegb9zwXoC9a+w5+sdm+zFaTtytEGO+Lg2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A1DD606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8AxYdHGpSRrM9ApAA--.9017S3;
	Fri, 18 Dec 2026 11:17:26 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJCx9cy8pSRrrY8+AA--.29717S2;
	Fri, 18 Dec 2026 11:17:24 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guo Ren <guoren@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch fixes for v7.4-final
Date: Fri, 18 Dec 2026 11:17:09 +0800
Message-ID: <20261218031709.3712675-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJCx9cy8pSRrrY8+AA--.29717S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxXr4kWrWrAry8ArWfCF13Jrc_yoW5WFyfpr
	ya9F9xJr4rGrZxXFnxt345urn8trs7G347WF4ayw1rCr1UZr1UXryxJr97XFy5J3yrJr10
	qryrWw4YgF1UJwbCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUvEb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI4
	8JMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y
	6r17MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcV
	C2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73
	UjIFyTuYvjxU2MKZDUUUU

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-fixes-7.4-2

for you to fetch changes up to d80805f5e466fe4080aaa8e2889800aa519c3931:

  platform/loongarch: laptop: Fix backlight device lifetime on unload (2026-12-17 14:39:47 +0800)

----------------------------------------------------------------
LoongArch fixes for v7.4-final

Fix several bugs about exception, signal, breakpoint, modules, kgdb,
ftrace, BPF JIT and platform drivers.
----------------------------------------------------------------
George Guo (2):
      LoongArch: Fix PCALA64 relocations across a page in modules
      LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores

Hanlu Li (1):
      LoongArch: Handle faults when saving and restoring FTOP

Haoyu Sun (3):
      LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
      LoongArch: Avoid livelock when saving sctx_info in signal frame
      LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Luo Qiu (1):
      platform/loongarch: laptop: Fix backlight device lifetime on unload

Shirong Qu (1):
      LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()

Tao Cui (3):
      LoongArch: Use pmdp_get() in spurious_fault()
      LoongArch: Use larch_insn_read() for the step target instruction
      LoongArch: Fix return address offset in function graph tracing

Tiezhu Yang (4):
      LoongArch: Fix preemptible warnings from smp_processor_id()
      LoongArch: Call fixup_exception() for unaligned accesses
      LoongArch: Fix breakpoint slot reusing between single-step and hbp
      LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()

Xuanlin Chen (1):
      LoongArch: Fix off-by-one in bt_address() exception vector check

 arch/loongarch/include/asm/hw_breakpoint.h   |  4 +--
 arch/loongarch/kernel/cacheinfo.c            |  8 ++---
 arch/loongarch/kernel/ftrace.c               |  2 +-
 arch/loongarch/kernel/hw_breakpoint.c        | 18 ++--------
 arch/loongarch/kernel/kgdb.c                 |  7 +++-
 arch/loongarch/kernel/lbt.S                  |  4 +--
 arch/loongarch/kernel/module.c               | 31 ++++++++++++++---
 arch/loongarch/kernel/ptrace.c               |  7 ++++
 arch/loongarch/kernel/signal.c               | 52 +++++++++++++++++-----------
 arch/loongarch/kernel/traps.c                | 30 +++++++++-------
 arch/loongarch/kernel/unaligned.c            |  4 +++
 arch/loongarch/kernel/unwind_orc.c           |  2 +-
 arch/loongarch/mm/fault.c                    |  2 +-
 arch/loongarch/mm/tlb.c                      | 22 ++++++------
 arch/loongarch/net/bpf_jit.c                 | 16 ++++-----
 arch/loongarch/net/bpf_jit.h                 |  6 +++-
 drivers/platform/loongarch/loongson-laptop.c | 25 ++++++++-----
 17 files changed, 147 insertions(+), 93 deletions(-)

