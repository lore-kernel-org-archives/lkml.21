Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043531;
	b=MYsWpD9WB6C7ry8U82WCATMwSXAs9HHAUjEQ6jr46HCFRaW2q3O/0fX7BpyIydJD5Afk
	 AFBMLzlWu/KBtMLllIOJ4kr7nQuDF005wuClSRJAaF8TfZXePsXy+gemzFRg8HpMi5gG7
	 UCHSOJ2U7VtZcXr39Pucpa/QoUyrgeSPFm7amNf21omIsxbtOnATgsCi34FO7SmY7V/kO
	 c6sI+Ij6sMkefhODFCa5Tdcn0LN2ZDKhzkGHA4A8Koru/6EzAO0G8atZEjd+9okbzre6h
	 Gh3xJYl//4TTICd3Aa5gmFqEjTxsTv7KpscTB/iRqbFxWTRrlQFhqMfCJZ/F6Y6qSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043531;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Original-From:Content-Type:To:
	 Subject:Message-Id:Date:Mime-Version:Content-Transfer-Encoding:Cc:
	 From:X-Lms-Return-Path;
	bh=woAc7BO4mpL9BAku4xkdL4TmtPn2s29hXbP5yCEKFeM=;
	b=oA0xtiwI+AMGcYoLGrZjrdYFl9QSuXxL2SzzxjfSq829vq4ejIs47hr7NPyQLTdPQSJ6
	 0uoCXF8joM7lF0oDtEb3B1Lm7WLOvBql7KKKsv9NhkgsGvNuFDu+/I49+2r3re+F2GQho
	 aZQHIkjIIAX0BUic06vMRcqGxqsK75nXUaucA0ratHzvMKgUdVpPpiVqhMzdBECXR0Sw3
	 EScnK875omcwwvngBpLVSLST2cPaRiuyuyxXsolcs1CKnRHrq2N1uocObWFUCdjo1N/Sf
	 0bb1lbPjOK1RvvJxJ6RU7Wz5hv5jHLL9vfV7re1p7dVOaTP/gpm9Bu9sddHS2MOBQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=N5lDmfAu;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A088F60A2608
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A088F60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=N5lDmfAu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796043523; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=woAc7BO4mpL9BAku4xkdL4TmtPn2s29hXbP5yCEKFeM=;
 b=N5lDmfAuFpuZC3nJMSc+KwYvOX//d/UpCaWVnir/A0sRC2D2a0L1UvlVxAmV992MFUCHHT
 Z+9oObAE+TMLqnBUd06dagyJfFEwkK6+eQUzOsaddZzd9JHWq4GOJup8BoV8OEbW8LXFg4
 eUQoXK1DVg5PyO2TWCC6hpUSIFOnVU8u9pN4un1unO8U7YKUDYOFCwbzNz2AdrRWMmqhZl
 yEHsUOIF0DcAiaU6vamqFbrOe1yyABFmRxZQXraaEkmglB9NSRQOBZCJFTbv6qdubptO7c
 zhno+RQKeohJS1KMYUpc6ldSc9Wuf/Py7wG5p8dxlDjdorR/MkdxardTnd3ghQ==
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <jpoimboe@kernel.org>, <peterz@infradead.org>
Subject: [PATCH] x86/unwind/orc: Read the CS slot without KASAN checking
Message-Id: <20261130125820.37165-1-zhaogongyi@bytedance.com>
Date: Mon, 30 Nov 2026 20:58:20 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Cc: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>, 
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>, 
	<linux-kernel@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b0d7302+1763a9+vger.kernel.org+zhaogongyi@bytedance.com>

The end-of-stack check in unwind_next_frame() calls user_mode(), leaving
the recovered CS read instrumented by KASAN. Commit e504e74cc3a2
("x86/unwind/orc: Disable KASAN checking in the ORC unwinder, part 2")
converted other recovered register reads to READ_ONCE_NOCHECK(), but
left this read unchanged. Best-effort unwinding can visit poisoned slots
within a valid stack range.

Reading /proc/<pid>/stack has reported a two-byte stack-out-of-bounds
read at this check:

  BUG: KASAN: stack-out-of-bounds in user_mode [inline]
  unwind_next_frame
  arch_stack_walk
  stack_trace_save_tsk
  proc_pid_stack

Read the CS slot with READ_ONCE_NOCHECK() as well. Use the word-sized csx
member to satisfy the macro's size requirement, and test its low two bits
to preserve the x86-64 user_mode() predicate. The existing stack range
checks remain in place.

Fixes: ee9f8fce9964 ("x86/unwind: Add the ORC unwinder")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Link: https://syzkaller.appspot.com/bug?extid=d081d4f4ee906c359975
---
Testing:
- Built baseline and patched unwind_orc.o on d430c96a291a with GCC 12.2,
  KASAN_GENERIC, KASAN_STACK and UNWINDER_ORC; no compiler diagnostics.
  Disassembly confirmed the nocheck CS read, NULL check and low-bit test.
- Built and booted baseline and patched kernels on 8bf5d77a8edacc under
  x86-64 QEMU/KVM with identical embedded configs and KASAN stack
  instrumentation. Five sampled proc-stack dump symbol sequences matched
  between the two kernels.
- In a 300-second QEMU/KVM run per kernel with the same workload (48
  churn threads, 12 readers), the baseline logged a two-byte KASAN
  stack-out-of-bounds read in unwind_next_frame() via proc_pid_stack();
  the patched kernel logged no KASAN report during that run.
- The target task and the ORC entry that produced the recovered regs
  pointer were not captured, so why the read hit a redzone is not
  diagnosed here.

 arch/x86/kernel/unwind_orc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
index 6407bc9..8469a25 100644
--- a/arch/x86/kernel/unwind_orc.c
+++ b/arch/x86/kernel/unwind_orc.c
@@ -494,8 +494,8 @@ bool unwind_next_frame(struct unwind_state *state)
 	/* Don't let modules unload while we're reading their ORC data. */
 	guard(rcu)();
 
-	/* End-of-stack check for user tasks: */
-	if (state->regs && user_mode(state->regs))
+	/* End-of-stack check, following the other ORC stack access rules. */
+	if (state->regs && (READ_ONCE_NOCHECK(state->regs->csx) & 3))
 		goto the_end;
 
 	/*

base-commit: d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9
-- 
2.39.5 (Apple Git-154)
