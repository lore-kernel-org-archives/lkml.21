Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960648;
	b=xNGdeJEhp8MUyAATK9QzfD6RlXd5lH5FuDZHyY9xlT9GvIOcaoqqZv87t43VjeItSBz1
	 KZB5nAri7nvX47wEgKMMrq7o8FSI2tlTatHMPECq1qZjgytZ0es4PR6PKVw7IiqPXsGI2
	 y/BDNuucLJIfrjZ/BSIN+yKvT1K9SlEx7wgfmQU2RW22ph4e9EDVIjFnda99p5Aak2CMx
	 r6jmoGw+B0W86TaDgrutC6BgvvlVbnB0sNkWkI4pWUpRgr7g7kmbBQLe5GEyh6+pGLOu5
	 Z8PRqwyouhcMPRVsw1jgNyvmkav042uo5ukzqsoAXOlYoZ37bn5/4IwOy9t5D07vsSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
	b=3B1ncG8YDpLIL8uetFc3DcsDfR8DV2M3ABYXhpsLGqkIAdH1fG+3xhwqbjrbivVwx8e3
	 F0mw79u6GvKUvdmvZVEJ2XylAYOBvyE52hlgOqzf80fIqWEZO9JhPYWcFGmRrBqcFfVEf
	 wpvTprJDh1RkClznEtl5juxs8PqTeivvhNc+ny90wKKHJ7rWPBrJB6RyN+xIE0ZXOZVDp
	 URQVzEdwqj3WXbZphhOgzKMBuHqRhL51Q8gaXHG5oftkMFxOA3sPqdWTbYSFjXF+fO/6R
	 AI48mxox3MId/Qu7pF7AiAGeS89kyh2Z4kCsGQyvJV7PvJr3GCjir0iLibsiDsG+1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B84606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B84606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso673702f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960647; x=1798565447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=C0qLhLNCRqFivUjCSFp8MQ0R5v3UOskE0Jmelk7rKFZr3ahKD+DsODDdZO/vEoMm9N
         UwAukZzx1ROPUrArNfqqX0jmBEqto05JMYUxFInbMw2TVaR7+/qQRr+uftxgI64FkZ8K
         k7wMX6d2uA+nlFWXjex1ltJbQeQ6xNVFJ3q8P48Ir3L671GvqVHNctC2CPlDxU/cn0U6
         NqJgcHnqo9J4PRn/auoAvgr1WQ5QRUclRvpD1Ak2oO87hTBayGb9FYzXeNoLf5/mmH1d
         2zjbmw7v/3Aid7J9MO4tiaBsZHaRpig8HKVmAy8Gtso78z0zg7zPb7un87SASj5Au6kr
         a32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960647; x=1798565447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=TNF5QTWcvtMQVWaXhmbWgPrwvLZ0ACfvBuCTmWWRe5iKNhE1B7vSeDzBjlD73m1KHg
         Xq7j0m/pyDcVWzg1t46MpcIPPNAaeGUF3OZCnLgScaFUn0m3ZDg+N5cY3AjHDVlVLzRB
         YmEszcLEPIXw7ABKOzlkiBzqVUmR5HuHTchnOYakqNWg6lIWzIlIK79O/1/KNJl2TGCX
         zWghjM4IoXUWCjmdNXOgCq35f1OVy5T7wKyRek1ZQyZEV9QA+hF4GL2Ecjwq1+kPR96Y
         JDrMdAMAs0dO7zEytwAiiT9oPsAtIGvr6h6h/HczNni9RJYMBXBdepHUFC3EGc7lSZgv
         +dNg==
X-Forwarded-Encrypted: i=1; AL+hErEwYZDE7DI6AL1ZDTFws0z6dmZOwNmvmAq3h10Pgj44GOqt+p2ux9ZPvOjDIbycM4UX2YYQYo9sjt8xbS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO/RvCx5StCLylruzJl9npwcoofgu0VaJax7kqjg76nlM2d2gP
	SlotnKVdxlhnD2oB8rDs5Nsn9+iEgmUvoR53AAWqvvRuwK9TB17KRjtw
X-Gm-Gg: AZFdTZdJPITeqoeNnktORKuj/orqAUZlpU44LPBKfSOjH3JBAIJNIrNZcJxwitgkcLE
	h4KWkHtHSKreTNv/zcm7u1d9pG5ln2tltxUNIFm/JzxFvwjY8tLRFEFALYQQi3wVfaxtyfbDhJm
	oc0/52J6JLPJaESr/Cs70/gaPs+N2IwTaMz6IaRwsy6S55BASBT44G3OojuWIbcqZ2zfOTiwkUw
	undKzePX1hWzbLJ61FJwH1cbiSRZefeQesFoq4XF9rkGDPdHhXy81vWogdoNIh1x2TOArE9quJk
	aU2C/hxwn8k8UtjS+lY1QYNFqEJsBo+OnJx0MkNV7y06pvIRL5C7aPqKxodVioD6mdHBSAeYbnK
	OY3glsSkZEmpqelI50ExmKwbyAWfIYqkpxH6T3za+4xkD1Vq4RKhngobRVO6zJWHgrRWt1kn6C4
	FZSBdZlsQauva3XaPXWG/52DGVIkeyd9bziKLGLMOi2Tfo0dGC7Y8r8bUlaydqxGxsWLbfQax48
	KMHannOpcgpdjD1MM5tiWBzKQc+I30HkgUPGLlhJFFUdlx2gBSdPBQJCtqacKIXy24CCSFTR5Ln
	OE4Mtf7O5CVi4N2x6DWaPWjjvUHH5jRBcBQJ/f00qKKzY7LaNteUjR/SScPuBCY+Ih+myoacJJO
	KhgnlRQRosGvAmTdjVvldtBsUlanrQZqI7taBjNlpHUsp6IkRf2y9vc45
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr5619483f8f.24.1797960646545;
        Tue, 22 Dec 2026 09:30:46 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:30:44 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 0/2] bpf, x86: Fix IBT #CP with fexit on an IPMODIFY function
Date: Tue, 22 Dec 2026 19:30:16 +0200
Message-ID: <20261222173018.679096-1-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On x86 with IBT enforced, a fexit or fmod_ret program on a function that
also has an IPMODIFY ftrace_ops (livepatch, a kprobe with a
post_handler, fail_function) can crash the kernel with #CP: the
BPF_TRAMP_F_ORIG_STACK trampoline reaches the function with an indirect
"call *%rbx" to wherever the ftrace_ops left regs->ip, which often has
no ENDBR. Patch 1 returns to that address instead, as ftrace does. Patch
2 adds a selftest. The sequence is emitted inline like the rest of the
JIT; I am happy to move it into a .S helper if that is preferred.

Reproduce on an IBT kernel with CONFIG_FAIL_FUNCTION=y:

  ./test_progs -t fexit_fail_function   # the selftest in patch 2
  => Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
     kernel BUG at arch/x86/kernel/cet.c:133!

or by hand: attach any fexit program to __x64_sys_nanosleep, write that
name to /sys/kernel/debug/fail_function/inject, and make a nanosleep
system call.

In-tree triggers: with FineIBT, the existing livepatch_trampoline
selftest hits this in steady state, since the livepatch function's ENDBR
is poisoned: unpatched, with IBT fatal, it panics on
livepatch_cmdline_proc_show when run without the new selftest (with it,
the new selftest panics first). Also: a kprobe with a post_handler plus
fexit on the same function (every call resumes at func+9); fexit on a
livepatched function during a transition (tasks in the unpatched state
resume at func+9); an atomic-replace patch's nop functions (from reading
the livepatch code; not tested).

Testing: I did not test on IBT hardware; all runtime testing was done in
the Bochs x86 emulator with CET (cpu model tigerlake), which enforces
kernel IBT. The guest ran a mainline 7.4-rc7+ (d74658b96e25) gcc-13
kernel with CONFIG_X86_KERNEL_IBT=y, booted with ibt=warn so that faults
are counted rather than fatal. Apart from fail_function and the
livepatch sample (steady state), the cases used small out-of-tree test
modules; the transition case used a livepatch sample variant that sleeps
in the new function. One boot per configuration; counts are "Missing
ENDBR" lines in dmesg:

                                          before   after
  kprobe post_handler + fexit (2 orders)    20       0
  redirect to an ENDBR'd function + fexit   10 (*)   0
  redirect to a non-ENDBR stub + fexit      10       0
  fail_function + fexit                      5       0
  livepatch disable transition + fexit       2       0
  rmmod of an IPMODIFY user during calls   252       0
  controls (fexit only, kprobe only,
    kprobe + fentry, livepatch steady)       0       0
  indirect call to a sealed function
    (instrument positive control)            1       1

  (*) all from the calls that were not redirected (func+9); the
      redirected calls did not fault.

The same matrix with retbleed=force,stuff spectre_v2=retpoline (call
depth tracking active) gave 292 before and 0 after, and on a clang
kernel with FineIBT ("Using paranoid FineIBT CFI") 704 before and 0
after; with FineIBT the redirect to an ENDBR'd function and the
livepatch steady state also fault, since their ENDBRs are poisoned. In
those two configurations the positive control does not fire (the call
goes through a retpoline, or the CFI check fires first). On 2 vCPUs
(gcc, ibt=warn; the other matrix runs used 1) the counts matched, except
the rmmod row, which depends on timing (57 before, 0 after); the
positive control was not read there.

Stack-passed arguments: fexit_many_args (7 and 11 arguments), loaded by
a small standalone program while kprobes with post_handlers sit on the
same two functions (gcc, ibt=warn): the results are correct before and
after, with 2 "Missing ENDBR" before and 0 after. On this lockdep
kernel the attach also hits the lockdep_assert_held_once() in
bpf_tramp_ftrace_ops_func() (kernel/bpf/trampoline.c:112), identically
without this series.

BPF selftests: the new selftest plus 14 existing trampoline-related ones
(fentry_fexit, fentry_test, fentry_kprobe_shared, fexit_test,
fexit_bpf2bpf, fexit_sleep, fexit_stress, get_func_ip_test,
livepatch_trampoline, module_attach, module_fentry_shadow, tailcalls,
tracing_failure, trampoline_count), not the full test_progs. All 15
pass after the patch in every row; "Missing ENDBR" before -> after:

  gcc, ibt=warn                          2 -> 0
  gcc, ibt=warn, no lockdep              2 -> 0   (e)
  gcc, ibt=warn, call depth              2 -> 0   (c)
  gcc, IBT fatal                     panic -> 0   (a) (c)
  gcc, ibt=off                           0 -> 0
  clang FineIBT, ibt=warn                4 -> 0   (b)
  clang FineIBT, IBT fatal           panic -> 0   (d)

  (a) new selftest run alone, each of its two subtests panics; the 14
      existing tests pass (14/84)
  (b) 2 in the new selftest, 2 in livepatch_trampoline
      (livepatch_cmdline_proc_show)
  (c) also on 2 vCPUs: before and after with call depth, after only
      with IBT fatal
  (d) panics in the new selftest; the 14 existing tests without it
      also panic, in livepatch_trampoline, and so does
      livepatch_trampoline alone
  (e) PREEMPT_LAZY kernel without PROVE_LOCKING, which the other rows
      have; one tracing_failure subtest is skipped, before and after

bpf_testmod was built with two i128 kfuncs unregistered, which the local
pahole could not handle.

The patched test kernels and the new selftest were built from earlier
revisions of the two files changed here; only comments differ.
arch/x86/net/bpf_jit_comp.o builds without warnings with gcc W=1 with
CONFIG_X86_KERNEL_IBT, call depth tracking, or all mitigations each
disabled, and with clang W=0 (FineIBT config).

This was written with the help of an AI coding assistant (Claude Opus).
during work on out of tree kernel module came across a issue which AI coding
agent insisted is a bug in the kernel, and after me being convinced this
was true it did for me a full root-cause analysis and created the
initial version of those patches, which were reviewed carefully and
eventually approved by me.

Yehoshua P Wallach (2):
  bpf, x86: Do not reach the traced function via call *%rbx
  selftests/bpf: Test fexit together with fail_function

 arch/x86/net/bpf_jit_comp.c                   | 26 +++++++-
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 2 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.53.0

