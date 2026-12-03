Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270145;
	b=QH1WAvsnD36ZuhMz6jkS+tTxxPSg2ZcuKjdZ0K3fbhAyi9kRWUI7Nrwa6OZDgqRlJvmp
	 gBlTMttu6d/ySMkUNK9ww9JugLc3Ief5ALpOva6WYuZvjfM3NHxJj+xh1PtEJn51k1f+W
	 TIecWZcteEK4dvmLkJl1UpYwWjInUSAiazfwFI2m409x4JOtmuJeiQikOAmuACoFT2ip2
	 rKJGoFGjw3fb5Xa47GZtdmz6B5OkpSiAd6ee1Y0uLhIpMuPZdpz66IgeNpOHUppiL17gU
	 0KTGqs+6kaCzRTxKqrQpOuSNFXmRfC7tEh06k+u2W/ljQQf64UsZY9bauUQ8nkwzFCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270145;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Original-From:
	 X-Lms-Return-Path:From:Cc:Subject:Date:Message-Id:
	 Content-Transfer-Encoding:Content-Type:To:Mime-Version;
	bh=4iHTBekpZl+HQ9fA0YdJpJytNF0MG7KfNrA2MTIr+zQ=;
	b=IlGyULE7mSSN3sywnqJ9+FEsJEYYIEyvFFSEWZbeiIbIH620sXSNJdBsy455q7xW9yXF
	 n+6jzVuB0cDhaa9v0Rq86+RabVOeli3N3agg5hdgfE7BEEUvfKt+KRL3KPH1ZWtoZqERL
	 cl5yN4FTrHZazEj6O6XKramrlK5V/82RIkGSCf9SxzrKLVhojofPf4fgfe8qEdWv1u00J
	 oVo1ETMtZy8W0ULD5X19XrRZMeRBfXTAOSSFvST+cHXGlLNfXk1tIyrekD/g0ak6CNlgN
	 H3Qq8cYjCyltG6RDWLDysCwUb6ftBkE4mPpcwIkRJc6xFeh9eT+ZutoIcLFPiv+FHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dj+lA1EN;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CF0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CF0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dj+lA1EN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796270135; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=4iHTBekpZl+HQ9fA0YdJpJytNF0MG7KfNrA2MTIr+zQ=;
 b=dj+lA1ENPyd2sTju57pWeETSy5xlR1jqo8Jb+IrgU6w3WWSeOqeAo4O2beVcDtar+l4CWF
 oCsK+yK4ddkgBTyFtfKAmaywTtWLcL/g4mdaOA9CvGMworlsA3MUoAsY8zlmx6BYHeu/r6
 VO4QmhC6g1JTJw0hnrGnv5q5M66NMAahPLVJJlPLosXftGrnSsVLbB1T2/Dq0H06iY+Y7C
 fI2SkAtTrfR/QUBw58DEtuPD18p1eqLZAZ5m/hYUKLjCGJ89xc2SFuxY04KNN4873qpC29
 jpuNsvULTzNB1HyX6Rv7xSob/xl9ynbG0JRs6OBWXzwoAUBvi5Yp9p4M/mF0dQ==
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b10e835+f70cd6+vger.kernel.org+zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>, 
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2] x86/unwind/orc: Read the CS slot without KASAN checking
Date: Thu,  3 Dec 2026 11:54:54 +0800
Message-Id: <20261203035454.7191-1-zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: <jpoimboe@kernel.org>, <peterz@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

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
Changes since v1:
- Restore the original end-of-stack comment as requested by Josh.
  The code change is unchanged.

v1: https://lore.kernel.org/r/20261130125820.37165-1-zhaogongyi@bytedance.com
Review: https://lore.kernel.org/r/axChL0Zz1JvUSIGf@jpoimboe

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

 arch/x86/kernel/unwind_orc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
index 6407bc9..7c755e7 100644
--- a/arch/x86/kernel/unwind_orc.c
+++ b/arch/x86/kernel/unwind_orc.c
@@ -495,7 +495,7 @@ bool unwind_next_frame(struct unwind_state *state)
 	guard(rcu)();
 
 	/* End-of-stack check for user tasks: */
-	if (state->regs && user_mode(state->regs))
+	if (state->regs && (READ_ONCE_NOCHECK(state->regs->csx) & 3))
 		goto the_end;
 
 	/*

base-commit: d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9
-- 
2.39.5 (Apple Git-154)
