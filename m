Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212194;
	b=xHKrsAV2TbT85EaNzEz9GM1MzvpzlZT4e6/H8ALSeK4KHoFb4K0DIVXCMTCVQ06cNqHj
	 AnuEyliN3EYj/rPZVqAJl9kzIndu6ssQ+8NLdInxSkc5zPLCgktAkTMmUzq88rrdn7z+N
	 m2KvPmPOKkCUJ/ck42W6qxd5TkLpJLFQhQ0K0AJAux4GSPoVfDma+NnhaIoPIliQ4Abxd
	 XDIBwo/Mlfx/jTKAV+1jOaxdnM0q3DIuqmTJ533GlnrdgezuxpG/tpDDjQeBBG9HYRKWF
	 RivwNCzBPFTti+qEtNjX9Z96DcNlI263gYMnThKYQfriDyVqmXi7fuf+Esi3sr5PP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212194;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=GaIS8rDbSp1Dk3yjAYKlmErp4corP4Bt81/3Yt/pSmg=;
	b=jcF6ZY6pU5EFmv2QeNIOklIMp7pQ/O7j40lWqzlcAZzaxyLzK9Q8wHMPkHdz95gthide
	 JiLzCaCo1ty6ikEMxwaDXib1YwHtd6POgANONWzL8sN5W96hapqF0bHaTYNHkV4LpGLAb
	 3U0gVJxFVVQZqpXu7CaNFj2+GCD0xXlWXDtv3S6pHo7lXq4/97lFNIDHtK7kbsVYAxh8y
	 9jCx6Pn+IOnuDFWTWJ7TBnR0sHDwfNVEXHHxL+oS5fGmeKU+3ax0v8i3XGKGhp7SdwUyS
	 AG15Dg5l8eH2oNT3af7XOA/4E0ThG/KDO6Fk/2dfULnu+bYCPPMzCk7KbGV1T0PAlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15C0F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.68.129])
	by gateway (Coremail) with SMTP id _____8BxrtBZii5ragMsAA--.26169S3;
	Fri, 25 Dec 2026 23:23:05 +0800 (CST)
Received: from kernelserver (unknown [223.64.68.129])
	by front1 (Coremail) with SMTP id qMiowJAxX89Vii5rjYlBAA--.63956S2;
	Fri, 25 Dec 2026 23:23:03 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guo Ren <guoren@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [GIT PULL] LoongArch changes for v7.5
Date: Fri, 25 Dec 2026 23:22:51 +0800
Message-ID: <20261225152254.1256425-1-chenhuacai@loongson.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxX89Vii5rjYlBAA--.63956S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxZw1kXw4kZw4xXr1ktFy5GFX_yoWrJr4kpa
	43ur9xKF4xGr43ZFnrG3yUurn3trs3CryaqF4Ykr18Cw1UZryUXr1xKF1kJF98t3yrXr1F
	va4xKwn8Wa18J3cCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU90b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07jepB-UUUUU=

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/chenhuacai/linux-loongson.git tags/loongarch-7.5

for you to fetch changes up to f1ad6ce22dc10e772df981efb6c0658db737377e:

  selftests/bpf: Enable arena atomics tests for LoongArch (2026-12-23 22:10:27 +0800)

----------------------------------------------------------------
LoongArch changes for v7.5

1, Allow memblock arrays to resize;
2, Detect WriteCombine (WUC) instead of config;
3, Add KASAN_VMALLOC support;
4, New BPF JIT features: instructions array and indirect jumps/calls;
5, New BPF JIT features: large stack, private stack and arena atomics;
6, Some bug fixes and other small changes.

Note: There is a conflict in kernel/liveupdate/kho_block.c but can be
simply fixed by adjusting context.

----------------------------------------------------------------
George Guo (11):
      kho: Include linux/mm.h in kho_block.c
      LoongArch: Allow memblock arrays to resize
      LoongArch: BPF: Consolidate zero-extension in emit_atomic_rmw()
      LoongArch: BPF: Add support for private stack
      LoongArch: BPF: Add support for large stack
      LoongArch: BPF: Add support for signed arena loads
      LoongArch: BPF: Add support for arena atomics
      selftests/bpf: Enable 2 KiB private stack test for LoongArch
      selftests/bpf: Enable struct_ops private stack tests for LoongArch
      selftests/bpf: Enable arena LDSX tests for LoongArch
      selftests/bpf: Enable arena atomics tests for LoongArch

Haoran Jiang (1):
      LoongArch: Add KASAN_VMALLOC support

Huacai Chen (2):
      Merge tag 'bpf-next-7.5' into loongarch-next
      LoongArch: Detect WriteCombine (WUC) instead of config

Thomas Weißschuh (1):
      LoongArch: Remove ifdeffery from vdso/gettimeofday.h

Tiezhu Yang (7):
      LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
      LoongArch: BPF: Optimize BPF_CALL control flow
      LoongArch: BPF: Add support for instructions array
      LoongArch: BPF: Add support for indirect jumps
      LoongArch: BPF: Add support for indirect calls
      selftests/bpf: Enable instruction array test for LoongArch
      selftests/bpf: Enable callx related testcases for LoongArch

Yang Wang (1):
      LoongArch: Add "memory" clobber to local_flush_icache_{all,range}()

 Documentation/bpf/bpf_design_QA.rst                |  13 +-
 arch/loongarch/Kconfig                             |  18 +-
 arch/loongarch/include/asm/cacheflush.h            |   4 +-
 arch/loongarch/include/asm/inst.h                  |   4 +
 arch/loongarch/include/asm/loongarch.h             |   1 +
 arch/loongarch/include/asm/vdso/gettimeofday.h     |   8 -
 arch/loongarch/kernel/env.c                        |   5 +
 arch/loongarch/kernel/setup.c                      |   8 +-
 arch/loongarch/mm/kasan_init.c                     | 132 +++++--
 arch/loongarch/net/bpf_jit.c                       | 378 ++++++++++++++++++---
 arch/loongarch/net/bpf_jit.h                       |   1 +
 kernel/liveupdate/kho_block.c                      |   1 +
 .../libarena/selftests/test_parallel_bitmap.bpf.c  |   1 +
 .../libarena/selftests/test_parallel_spmc.bpf.c    |   1 +
 .../selftests/bpf/prog_tests/bpf_insn_array.c      |   3 +-
 .../selftests/bpf/prog_tests/callx_func_ptr_map.c  |   3 +-
 .../selftests/bpf/prog_tests/callx_rodata_lskel.c  |   3 +-
 .../bpf/prog_tests/struct_ops_private_stack.c      |   3 +-
 tools/testing/selftests/bpf/progs/arena_atomics.c  |   3 +
 tools/testing/selftests/bpf/progs/bpf_misc.h       |   3 +-
 .../selftests/bpf/progs/verifier_large_stack.c     |   1 +
 tools/testing/selftests/bpf/progs/verifier_ldsx.c  |  17 +
 22 files changed, 487 insertions(+), 124 deletions(-)

