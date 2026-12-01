Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118682;
	b=IrDU4DMtEYVxVWQGn7A97H2BNrOMErxmzzYat5yUi866UPCRXfNnZlcVNztOWu8j72az
	 bFgi1EbtP+YTUvVsoB+Zu/mVHrQ8z1WEYWHw3Ck7TK0RbSKLfJ7gZSs3KH3di7B8sJbHl
	 7irr1sdI2NBdCzb7Jp8i+z84AIzfdIzUaxwbTtDHNmGkfCCj0vacMIHpFZRUhswuY+HlN
	 J+6+m8oYpqU0z+YHUmrAdSeIA6I8O6m3exHfiQ6Ljw7ZzCHIPu4p3gcAjQ5OaCxczMQ5R
	 ohHbs45o3J20mh5yymn2CRl9RspI/LhSFmz0ivem713gyh7iGdUbEYvYOlUZ5K2AKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118682;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vU9CTCvhqlGJ7GMZlQvEpEUoB6YJMF+mQHYBusW5DgI=;
	b=239kjb+a5tiMHWzkeGiaXaNg3n2i4Vpi/H319PYOL/naP0ZvFLvfq4dqM1l1+UWDgmIt
	 9B1L8dsyvC5uDj234refP7bQY0iKph6hNjnyqT/QZqVLMnBrVnbHL4Yi4Qok7ptfSt+WK
	 bQwXDXAz5ivcMMeWaM7wJawFsFNgD04gXlo/33zKlvxuFwhqMBR0bhNimLRCxoB0wX0Jn
	 0ZYpZ4/jmg9jCamk+01GwkD9i8ik9yiKFttrezh0p6S57Yf0YJuSk1l4QMzTuxLBoDk7p
	 YdlgZfCEKTZam3eP18uxNErQ0WtQU/Hn2oUAMSxO/rwmQrO5Pv9qQ4viOqtln7BkwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="V/87kurY";
	arc=none smtp.remote-ip=91.218.175.81
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFED606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFED606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V/87kurY
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TeG/ragKnEJvXhxl+BMqy8hy77tOW6AmaxiFKHpUWLU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796118678; v=1; x=1796723478;
 b=V/87kurYCVmpE6Ql0dEm6UC+dSsrNnu78aoVc0xoT6BHTObCsRPj94qeWkMZCI+Ju8kJ5VR2
 V8PQf02S35AxiG8n5PpfAxp0hCvNWGI95rRgl/11vNTLpA6xJZxkC1LVZsBoT5wKm8sbSP5BozL
 49nhR3iB1DoxiAYTpZPQAT7s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e47258469b381997;
	Tue, 01 Dec 2026 09:51:18 +0000
X-Mizu-Trace-ID: e47258469b381997
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/6] LoongArch: BPF: Add private stack, exceptions, large stack and arena support
Date: Tue,  1 Dec 2026 01:51:00 -0800
Message-ID: <20261201095106.468000-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

This series adds the following features to the LoongArch BPF JIT:

  - private stack
  - 2 KiB of stack for programs, the same as on x86-64 and arm64
  - exceptions (bpf_throw)
  - sign-extending loads from arena (BPF_PROBE_MEM32SX)
  - atomics on arena pointers (BPF_PROBE_ATOMIC)

The series is based on 7.4-rc5 with the following patches applied:

  1. My 1 fix patch:
     LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
     https://lore.kernel.org/loongarch/20261118071444.10258-1-dongtai.guo@linux.dev/

  2. Tiezhu's 1 optimization patch:
     LoongArch: BPF: Optimize doubleword loads with ld.d and ldptr.d
     https://lore.kernel.org/loongarch/20261118081201.10498-1-yangtiezhu@loongson.cn/

  3. Tiezhu's 4 feature patches:
     LoongArch: BPF: Support instructions array, indirect jumps and calls
     https://lore.kernel.org/loongarch/20261123043907.20225-1-yangtiezhu@loongson.cn/

"LoongArch: BPF: Allow programs 2 KiB of stack" needs the stptr fix:
stack stores beyond the signed 12-bit offset range use stptr.{w/d}.

With this series, the following tests passed on a Loongson-3C6000:

  $ sudo ./test_progs -t exceptions
  Summary: 1/119 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -a verifier_large_stack
  Summary: 1/17 PASSED, 1 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t tailcalls
  Summary: 1/43 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t struct_ops_private_stack
  Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t verifier_ldsx | tail -1
  Summary: 1/24 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t arena_atomics | tail -1
  Summary: 1/11 PASSED, 0 SKIPPED, 0/0 FAILED

  $ sudo ./test_progs -t libarena | tail -1
  Summary: 2/43 PASSED, 0 SKIPPED, 0/0 FAILED

The skipped verifier_large_stack test only runs without large stack
support.

libarena also needs commit 27f2cf406a35 ("selftests/bpf: libarena: Raise
arena spinlock CPU limits") from bpf-next, since CONFIG_NR_CPUS is 2048
by default on LoongArch.

The struct_ops_private_stack, arena_atomics load-acquire/store-release
and libarena parallel tests, the arena tests in verifier_ldsx and the
"private stack: two frames of 2048 bytes" test in verifier_large_stack
are not enabled for LoongArch in mainline yet. They were enabled locally
for these runs, and the selftests patches will go to bpf-next once this
series is merged.

Changes since v3:
  - Move "Allow programs 2 KiB of stack" before "Add support for
    exceptions", so that the exception frame changes are added only
    once in jit_save_area_size() (Tiezhu).
  - Patch 3: save and restore $s7 and $s8 for the exception boundary
    and callback programs, since bpf_throw() skips the epilogues of the
    C functions it unwinds (Sashiko).
  - New patch 5: consolidate the five zero-extensions of src in
    emit_atomic_rmw() into one, as a no-op preparation for patch 6
    (Tiezhu).
  - Patch 6: keep only the arena atomics changes.
  - Test the arena atomics with LAMCAS and SCQ reported by the CPU under
    KVM, instead of forcing them on in cpu_probe_common().
  - Rebase onto 7.4-rc5.

v3: https://lore.kernel.org/loongarch/20261126034048.7370-1-dongtai.guo@linux.dev/
v2: https://lore.kernel.org/loongarch/20260702022322.51033-1-dongtai.guo@linux.dev/

George Guo (6):
  LoongArch: BPF: Add support for private stack
  LoongArch: BPF: Allow programs 2 KiB of stack
  LoongArch: BPF: Add support for exceptions
  LoongArch: BPF: Add support for signed arena loads
  LoongArch: BPF: Consolidate zero-extension in emit_atomic_rmw()
  LoongArch: BPF: Add support for arena atomics

 Documentation/bpf/bpf_design_QA.rst |  13 +-
 arch/loongarch/include/asm/inst.h   |   4 +
 arch/loongarch/net/bpf_jit.c        | 421 ++++++++++++++++++++++++----
 arch/loongarch/net/bpf_jit.h        |   1 +
 4 files changed, 386 insertions(+), 53 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: ee451ad20d651112f42e66d7ba6fa4242b124fb4
prerequisite-patch-id: 403cb992a7f660379bedce79e3068f1bc6facf05
prerequisite-patch-id: 221fa3fc56a55b9a7462ae7b21330a660240c8d2
prerequisite-patch-id: 08e033b51cefbf1d41f2e5325d591ff900ab81ef
prerequisite-patch-id: ffd6050832069f626c1f55492f0a1898137f6aa4
prerequisite-patch-id: 25f0b3ea5219dfd0676bdf22466453f2bf5dd5ea
-- 
2.53.0

