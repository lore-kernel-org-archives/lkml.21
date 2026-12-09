Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828195;
	b=skGpIVevNdmKqlXREeoxF/OWob1F99dytTS3bbdGH0C0QOMToQZs8hk/U+LcX/zMUJwb
	 X8dyZrUu08Bz9GMd3cZ83DrHVkS1szqRK7TDHplIA0PSqTs9nrpJ9mUWaY+6SA/0WkiRI
	 DG4Jp5LUboHLZGAuv4hlkbq+NuHT8FxDGZkxcrrU7J/Ni/COj9l0En0nVO3DQG6Lry8me
	 ylpZgd/Kvpcqra+O6tYsTsZTC+N4f9STVnKkOC4LwcKqNq5PcFglOp5lB9NYIdL8b4yMw
	 fz1w837BNfRhV5ywAR6afFKsS/+AwS3Bdz91N6M4r0sjP4VosVj8WOVsPPF3Vh1TmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828195;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:
	 Content-Transfer-Encoding:Content-Type:X-Lms-Return-Path:To:Cc:
	 Message-Id:Mime-Version:X-Mailer:X-Original-From;
	bh=mfB2Q+gAMJJ6KjVVBz1F/Zl869WlgwIu0AtHBTClHS4=;
	b=FCeC+mvr6/ymKgF3quMJXsVUyzhLGuYUj0DhSVWsbvXo4dGmR32rIEOgQ08nbBMK6zeB
	 SSnYqjPXXnJUZ0v/tTHOcXf6sB6BiYzV8iFRGHq4C8IYBVxy6smb4QV/Td1orIhFTQtpO
	 wIt3+QVIyyddSKoKJdUgVyONji1hcnLainVTiRz1rOOj9/Lfr9NiYXjNRKWl81N/tFjB/
	 dVmJ+V8b5+V4l76+w6Wh5awJ0nnmf2Tqac8wEsN9N5qXLxM/9AJyPHcp8ug7rEgQ5yCNo
	 P3EUteikZaKcJSvcBdvxbd45JA/7UHp/L7QSEAPFN8brQcE3JBIoaC9Qe7lGc41RZbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="MD0rq8C/";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E526606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MD0rq8C/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796828188; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=mfB2Q+gAMJJ6KjVVBz1F/Zl869WlgwIu0AtHBTClHS4=;
 b=MD0rq8C/hvp3CeJ668iHgUE2g8hK2ZsZwnAM7e917OXFnHVna/zIprOL1P+qzSRGVBM6aC
 EdZYaFSoUXq4DdNYl21w3zzaoReWvyRb1C+bES2MIP0GiH4HxkDpxb654O6rBs55MD4+pe
 KKkudsWFq48J25cLn5cnywZzE6gHc6BTKKXWIPgK5MZTRNDXepdeDTHsrcVj26Mo9M+Mzh
 ZzqkXmyjfTHogbPE9y5sV+BRtwOwLcRu4sJsGxKBnv6ILhuVdVAYn20tf/4eCBvDRPdcGS
 f0c69jAq9W6cK5K0Edb37r8/mviWtd4+UwIEqv+SajhdXuBSk2DxlSRyai9eBQ==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
Date: Wed,  9 Dec 2026 22:56:03 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b196c1a+2c7c35+vger.kernel.org+zhaogongyi@bytedance.com>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	"Petr Pavlu" <petr.pavlu@suse.com>, <linux-kernel@vger.kernel.org>
Message-Id: <20261209145603.61178-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>

ORC holds an RCU read lock while looking up and using a frame's unwind
data. With lockdep enabled, that lock can emit a lock:lock_acquire
event. Perf can re-enter ORC while collecting a callchain for the
event.

In a lockdep-enabled QEMU run on 7.4-rc5, an NMI dump taken during an
RCU stall showed two ORC walks on the stalled CPU's IRQ stack:

  <IRQ>
  perf_trace_lock_acquire
  lock_acquire
  unwind_next_frame
  perf_callchain_kernel
  ...
  perf_trace_lock_acquire
  lock_acquire
  unwind_next_frame
  arch_stack_walk

Use the underlying RCU read-side primitives to keep the module's ORC
data alive without emitting lock_acquire or lock_release events for
this read lock. Keep the rcu_is_watching() checks at both ends of the
critical section. The module latch tree uses rcu_dereference_raw().
The BPF fallback uses its own lockdep-instrumented reader.

Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Lockdep-enabled QEMU on the base below:

- Target RCU stalls: 11/50 baseline runs, 0/50 patched runs.
- For preemptirq:irq_disable samples attributed to irqentry_enter by
  caller_offs, short callchains (at most 5 entries) were 0/600, 0/620
  and 0/580 on the baseline, and 0/627, 0/596 and 0/608 with the patch.

 arch/x86/kernel/unwind_orc.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..602423add415155e20b4d7f5ef2b3dac898750c0 100644
--- a/arch/x86/kernel/unwind_orc.c
+++ b/arch/x86/kernel/unwind_orc.c
@@ -491,8 +491,16 @@ bool unwind_next_frame(struct unwind_state *state)
 	if (unwind_done(state))
 		return false;
 
-	/* Don't let modules unload while we're reading their ORC data. */
-	guard(rcu)();
+	/*
+	 * Don't let modules unload while we're reading their ORC data.
+	 * Use __rcu_read_lock() instead of rcu_read_lock(): the lockdep
+	 * lock:lock_acquire/lock_release tracepoint can collect a perf
+	 * callchain and re-enter the unwinder in the same context. Keep
+	 * rcu_read_lock()'s rcu_is_watching() diagnostic.
+	 */
+	__rcu_read_lock();
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_lock() used illegally while idle");
 
 	/* End-of-stack check for user tasks: */
 	if (state->regs && user_mode(state->regs))
@@ -698,6 +706,10 @@ bool unwind_next_frame(struct unwind_state *state)
 		goto err;
 	}
 
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_unlock() used illegally while idle");
+	__rcu_read_unlock();
+
 	return true;
 
 err:
@@ -705,6 +717,9 @@ err:
 
 the_end:
 	state->stack_info.type = STACK_TYPE_UNKNOWN;
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_unlock() used illegally while idle");
+	__rcu_read_unlock();
 	return false;
 }
 EXPORT_SYMBOL_GPL(unwind_next_frame);

base-commit: 41d1119e2f8577b4bd01d31321c6761af9140ce7
-- 
2.39.5 (Apple Git-154)
