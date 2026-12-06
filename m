Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796529519;
	b=PjRERk7nTqQfBxLC6UuUpwAjbTOjKd0ZCikWzDPe2HC+O7AUA65DguvugaqxzYFGviok
	 +/QrBWey0l8BJs29QHwS+sGyPMERuV3bJ1AS+9R0V5PdWL4NogwBTptbIxA6Z7wSGlkaS
	 cI5KNA5DCOp+I/Qs8EKCz6yCxAs0+9L9F9Cq6vmEsVANcaYqaRB2YhV9I5NTqWmJ0uHUo
	 1faG31XDmn4GSRetyjEHTNotKG1FmqzOsMWGaN61ThK4lmkxpjOpf2dSU5avS3jYz/nFI
	 rmDn2Zm0G+W3qDIu912rv0Ep6+/JVQibRwKYeJU+tA0j0pu1DO8RFu08MNI6d24xMSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XBl8hwqZtGnp74GNZPFo0GICXSs/xSqyjqBzFSbYqiI=;
	b=e0xrmtzVooj1s+roFceNmaP05kw1/m/ZKW4NWzjYah77fIYTBGn2sI5NEX44FOs9hgph
	 fffopv9H6dev7BHmbe9ig79pO7cuK5UhZcNQwsSSNOpKvSGyZBu9JyQyfAABVroNpKG7x
	 wJTyKTLFdYWwpWnDe7LXLpomHgmgzuP4keVJ6hcnEEVMcpUZArAqW/fTsU2GMswI4nnWU
	 JLLPTSrajPkmV41h3Bxn96vFODZemYKQ0mhibkZMKcenOUsgvhpxx0T00KKVpJUnm08lK
	 Pa6cr/PWMHf/J/6eLk/u6i4xSBZ49eFIh+EYOmbWoH1sHMmDwVceKgBVW8Z+8IWI1UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D9/K7qi+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36B3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9/K7qi+
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so143687866b.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796529517; cv=none;
        d=google.com; s=arc-20260327;
        b=ToiSufnV+x6O9EbGosLVXMpW+aNC5ryVijhNP3M1jRo7n0Vm0+E2QRvMC3kD45SXu2
         3irB4Ubciv5GnNkZCF9ZH+6DtgGed87yvogLWudJH7ssm9XA7GjYX0MHFic1Qwg/smoJ
         i/B6uJdx5zac6Mk/IwwkZ98OE2n8ffwqXTmtFRCUhWkD6KWHCzmHXadTQUGFJ9EIfHAC
         Zz2xAwe9EXNFSq5mwCngKtXJdnYXedQtHBGbDqfurLqhIsNumXRpmKJc/O4OjLWKs16w
         7bV1lvHhXPymHd0FxdO/vyk1elJATNLPDeQSjbxFGALow+CKGLnqNY9MND1BOyRjtCUv
         LFog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XBl8hwqZtGnp74GNZPFo0GICXSs/xSqyjqBzFSbYqiI=;
        fh=iQwy56c9hmptvsFVhLNYWxd7CDxgOwbUs1oGwnko8TQ=;
        b=U3+9IQ/JO0fuzBPZ+bc3Ooo8i7xxzXDskeDAgxZh+ei5QpLxoCuDE7I1Wn8k+LYFZu
         QpM/hVDbE3LCSa8OYosAPc97fS6i+7kJjSpY7rQSSlSzSp3nf30H4QjcRaXK3HG4XZRL
         p2tvXnTpVJkclr598TP45uzL5GUXpeogI9NEdEXzyO/IcVO6moKy8Ktv/h8SREjheJ6A
         Km59SJR6wTDL8orizSINLysTNF+mklA0s67cWUiYNRgaTqqngZxFFPbcL1AM5YD7HdkZ
         02n530P4mROmozxyY+eJ8ZGk7p59Vi9hkHsxasxmB0zLOl218fmW8NG5hPooL3KqoGp8
         wIGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796529517; x=1797134317; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XBl8hwqZtGnp74GNZPFo0GICXSs/xSqyjqBzFSbYqiI=;
        b=D9/K7qi+bLgGL0rVA5QVaBRU0on2QVL4u1jbtQXHHyaC9ro1wx17A9WibYP0BYESoF
         JE2YWH3+Wq2IGCuJY1zcklPi06tP8m3iwM08lQrVK6GEZKL0Imsw+B5JUqdaOF0xpGVK
         X6ijBTAcBRhQnzCA7cIw+1njKRsP+KGefhfYXctEWEKufI5RIlv4hyarUaGf+oWU78ma
         BipmEG1o0kdcYtg6oiBxaZVQCGYOTo4BgkKOqrmSOdS7NwEVZmVKfbKlozMRYxX/AVKP
         KgyFXlROXibSORCurfG8NcKjpCsG4WdCBYdj0u8XBxQ5Dp73xaBeJlNG4miKobhn8OIC
         xuMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796529517; x=1797134317;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XBl8hwqZtGnp74GNZPFo0GICXSs/xSqyjqBzFSbYqiI=;
        b=aDrltIEDPPc2YqLV9J+k1OE/n12qAweyOB4ZjE71CA1dH7UFdegNEaMsbVbMEq8WZd
         toVekHB4SY/8kZiiW0fP/GPVNfnjZV7RG76MDkElfa2IuwNOCCRhN4Ffs6wltUoFXqCv
         yI7wattT7Oq8jyUHai4RXY7N1MVME/LgEbItuU30CgEapVfClBjfQqOCsuZ+Z5I7jpoF
         8n60S4lVJQG4oa2XIdYAA0GAarhzM4RMCKA1yHqh7lktI8CDDvZqxS1PbBnaY7hCxu+H
         2fIlQzL+kRnbdEdZ5Yv5a1BZmfN7eLxc4YQ0uuqHe2mlfG1FkkJ/w5qQy9nijI5I/ghr
         Q+Sw==
X-Forwarded-Encrypted: i=1; AL+hErEx1wifrwY7RM2vyeNKszQ2WRZHCx8mQjtMiiZlxSG50u16YZkMBmhKPFB3xexsYOq0zhz+NhJk1osJTxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OAZbSEASTPgUZJqaX9iDCyf7gH2PKKAwnfF/cII/eI9ih1kRu
	3JxV16vi4CFKGRwJxVMKPMQ6FeWoVhs6Z5DfpfNJHb519h9VUoSPLlc6x+vuatPcm2lT7kxvCsM
	lCTyf0byIKdf3Weow0xvJ8PzZdNcv9KU=
X-Gm-Gg: AZFdTZe1Mx4MFm87Q4o7DO5Dj/w1MqYSWt0wc4eXb30XcfomnQb2TDGIOgOw/uvhVYr
	FJ/6lPAGmKqibICGqR34yb1onlKQWKJmzWIF6QHb+ewchHo5veRrxF0vvZnbuCk0DCOZEX9JBiT
	nha1xkNVAIWV+1H9wOTD696GrkPF++EVBz5+GIkvuzc7MZUqXFa7IJh6JdJoSLi8W0bc/YNqhU2
	sf/KrcxKSXmkZrPt1UoCQUdLnce5LtGTLAryL+9ILd+igLYOtqT4+KezThLeXULkbED5GjxIAAg
	Wv+rtRedrmiQG4s/slChFFUvyV7hLoTpsgduVu4QnBuQ8CMgMG0NuzEWRoVkANY2y+yUIbNvKQV
	2sOZ/rsQ+FNyCW9M1n3T9RkeDjXg7tHch5i1FPw==
X-Received: by 2002:a17:907:9618:b0:c51:257b:6c3e with SMTP id
 a640c23a62f3a-c52621bfec2mr402561966b.10.1796529517032; Sat, 05 Dec 2026
 19:58:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 11:58:01 +0800
X-Gm-Features: Aa3M54pREu5v8_K22WWcL8lBuOFpdwTlLDrNFncihvgm0LHuKt8jKavCiAFWjlA
Message-ID: <CANypQFbh+s+dORvfGnJ=Wp-2VDQPCJ7_wFWiVkVacdJA_U=6Ww@mail.gmail.com>
Subject: [Linux Kernel Bug] WARNING in get_xsave_addr
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Andrei Vagin <avagin@google.com>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Eric Biggers <ebiggers@kernel.org>, Kan Liang <kan.liang@linux.intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a warning issue in the x86 FPU and shadow stack
subsystem, reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

On a CPU or VM guest supporting SHSTK and XSAVES without enumerating
the user CET XSAVE state bit, an unprivileged 64-bit process triggers
the warning by enabling user shadow stacks via arch_prctl() and dumping
core.  Below is the kernel report:

!xfeature_enabled(xfeature_nr)
WARNING: arch/x86/kernel/fpu/xstate.c:1060 at
get_xsave_addr+0x132/0x1b0 arch/x86/kernel/fpu/xstate.c:1060, CPU#0:
repro.out/9436
Modules linked in:
CPU: 0 UID: 0 PID: 9436 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:get_xsave_addr+0x132/0x1b0 arch/x86/kernel/fpu/xstate.c:1060
Call Trace:
 <TASK>
 ssp_get+0x110/0x1c0 arch/x86/kernel/fpu/regset.c:198
 __regset_get kernel/regset.c:23 [inline]
 regset_get_alloc+0x106/0x1c0 kernel/regset.c:48
 fill_thread_core_info fs/binfmt_elf.c:1757 [inline]
 fill_note_info fs/binfmt_elf.c:1892 [inline]
 elf_core_dump+0x10b8/0x3ac0 fs/binfmt_elf.c:2020
 coredump_write fs/coredump.c:1150 [inline]
 do_coredump+0x54cb/0x6020 fs/coredump.c:1237
 vfs_coredump+0x9a5/0xfb0 fs/coredump.c:1312
 get_signal+0x1145/0x1460 kernel/signal.c:3098
 arch_do_signal_or_restart+0x9a/0x7a0 arch/x86/kernel/signal.c:337
 __exit_to_user_mode_loop kernel/entry/common.c:66 [inline]
 exit_to_user_mode_loop kernel/entry/common.c:101 [inline]
 __exit_to_user_mode_prepare include/linux/irq-entry-common.h:207 [inline]
 irqentry_exit_to_user_mode_prepare
include/linux/irq-entry-common.h:244 [inline]
 irqentry_exit_to_user_mode include/linux/irq-entry-common.h:315 [inline]
 irqentry_exit+0x34f/0xa20 kernel/entry/common.c:152
 asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The warning triggers in get_xsave_addr() because ssp_get() asks to read
the user shadow-stack state (XFEATURE_CET_USER) from a task's FPU save
buffer during an ELF core dump, even though the kernel never enabled
XFEATURE_CET_USER in its active XSAVE feature mask.

On x86-64, user shadow stacks keep their configuration and stack pointer
in supervisor registers that Linux saves and restores across context
switches via XSAVES under XFEATURE_CET_USER.  During boot, however, CPU
feature detection runs before XSAVE state initialization.

Since commit 0dc2a76092d9 ("x86/cpufeatures: Enable CET CR4 bit for
shadow stack"), setup_cet() enables X86_FEATURE_USER_SHSTK when
CONFIG_X86_USER_SHADOW_STACK is enabled and the CPU supports SHSTK and
XSAVES, before fpu__init_system_xstate() reads XSAVE features via CPUID.

When fpu__init_system_xstate() later inspects that mask, it disables AVX
and AVX-512 if their XSAVE bits are absent, yet leaves SHSTK enabled
when XFEATURE_CET_USER is missing.  Also, cpuid_deps lacks a dependency
from X86_FEATURE_USER_SHSTK to SHSTK when SHSTK or XSAVE is cleared.

As a result, arch_prctl() lets unprivileged 64-bit tasks enable live
shadow-stack registers that XSAVES never saves or restores across
context switches.  When such a task dumps core, clones a thread, or is
inspected via ptrace(), reading XFEATURE_CET_USER triggers the warning.

To fix this issue, we can record X86_FEATURE_USER_SHSTK's dependency on
X86_FEATURE_SHSTK in cpuid_deps and clear X86_FEATURE_SHSTK in
fpu__init_system_xstate() when XFEATURE_MASK_CET_USER is missing from
the CPU's XSAVE features, matching the existing AVX and AVX-512 checks:

diff --git a/arch/x86/kernel/cpu/cpuid-deps.c b/arch/x86/kernel/cpu/cpuid-deps.c
index acbcec394ef1..a1a7b2c1b2f0 100644
--- a/arch/x86/kernel/cpu/cpuid-deps.c
+++ b/arch/x86/kernel/cpu/cpuid-deps.c
@@ -89,6 +89,7 @@ static const struct cpuid_dep cpuid_deps[] = {
  { X86_FEATURE_AMX_BF16, X86_FEATURE_AMX_TILE  },
  { X86_FEATURE_AMX_INT8, X86_FEATURE_AMX_TILE  },
  { X86_FEATURE_SHSTK, X86_FEATURE_XSAVES    },
+ { X86_FEATURE_USER_SHSTK, X86_FEATURE_SHSTK     },
  { X86_FEATURE_FRED, X86_FEATURE_LKGS      },
  { X86_FEATURE_SPEC_CTRL_SSBD, X86_FEATURE_SPEC_CTRL },
  { X86_FEATURE_LASS, X86_FEATURE_SMAP      },
diff --git a/arch/x86/kernel/fpu/xstate.c b/arch/x86/kernel/fpu/xstate.c
index da303714379c..472b13e52098 100644
--- a/arch/x86/kernel/fpu/xstate.c
+++ b/arch/x86/kernel/fpu/xstate.c
@@ -861,6 +861,14 @@ void __init fpu__init_system_xstate(unsigned int
legacy_size)
  }
  }

+ if (boot_cpu_has(X86_FEATURE_SHSTK)) {
+ if (!(fpu_kernel_cfg.max_features & XFEATURE_MASK_CET_USER)) {
+ pr_err(FW_BUG
+       "x86/fpu: Disabling shadow stack support due to missing xstate
features\n");
+ setup_clear_cpu_cap(X86_FEATURE_SHSTK);
+ }
+ }
+
  if (fpu_kernel_cfg.max_features & XFEATURE_MASK_APX &&
     fpu_kernel_cfg.max_features & (XFEATURE_MASK_BNDREGS |
XFEATURE_MASK_BNDCSR)) {
  /*

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1dBdi4H5wl_2-DoykFJG2zGKzquv2rABk?usp=drive_link

Best regards,
Jiaming Zhang
