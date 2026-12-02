Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179173;
	b=bXQMOm0Cqw1n34mpWb1vLdRQBBuZnUolqeb1u6zpg503YsjbWfKtWhoFBPxh6/NUNiQk
	 OEw5Au6tckQvVgEU00JphJl4u4sMDu/x46w4vGzvh9MT4KyYLPiT1MZC+Ykqw3+AtiKuR
	 rYf/g6+KsSvM5AaOoxYwBVM/no935+IHuRJcqBMZCOZa0iQ4DKCtEadsZ0ypl1y8NPT1d
	 0o1N7GfuWEvxCUW5/1lmgqXoIbdHkYDQybRQQSFDhNfjoWmegqG5Ttl9FON72f6NgjrvK
	 iBtD2DGSG/oteS0nXMpckRM5+V+0N3KdSbEsEREbNeL6T492DCEDLz/43+2knMrq/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
	b=xXe5aHSNAJ4aHElHFUEf4uJcdK4cI7Z3RHwo6b8eXpko0h0loVPLTcMIBAn+CZNCD5nQ
	 L//g5O7KN20JKtWBSYxxAVryqofoBUyXB6NEIYaJQTJUXWKpcuLyecZpD4JC6r1sh0p3F
	 5kwhcpShmHT6EhTWZv9tX0vbaamhQHNwjGsbBRapwYhBngCPtqAG25tRbcGXhHOIeKsd3
	 I2JcR4e+1t+aPoHuoWJDcfLtHQXEKy2MdLznHSF+4C7zUMDRCihl+mQgQ2/Mzun/s8bEG
	 32R1s5EUWB7Du0cUVG6E7qiwM0uIEG/faKaRz614mPli47RYdvl4Ogtui7IPTpJhLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F2mqJLFT;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C8160A383A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C8160A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F2mqJLFT
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so7473870a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 18:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179172; x=1796783972; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=F2mqJLFTlBi+RiHdOoy22Na4C6dw8beg6+nk7+kLd5lhsl0rxIj2yOODTEQIRFsEzQ
         EzbiE/xSrV0qQ8R84LdJtgjPK4q6OQjXwaVxLuZw7buYbTF8lZwcjh40EVyLPRSFEprr
         GSlEEuxERIM0zga69+hS65t4KphGHFAbv34dYhn27p4BN8nPIaYwTlYclhJabW8BZqk+
         zxHjgiu/BqCz68Fje7gOASfuZ3fJ2D0vJsfQNcECEljyBwgqtCQDhJtcmI3OEkv708pi
         a5nIzQGBsv+oJh/sLSJ00jf9DAFPkEDNSZIkWyKKsLH8yawW95ZO1jcn77XmR0ZHzhmU
         oM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179172; x=1796783972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07DNobY33VZaSbTxdp80jhubPI2w45YNR/JgVYA6NIs=;
        b=gIe75m76+/bYJTTVrSJtcildPdJ2VMwRt+umesfEcjc9kqaI7DOiogH/ZNJkDD39A8
         lIIfXJcu+rIZpyij0EAW70ZW5dC75fAd+t7y4TTN1+hOd6OYuvP2AlxwpVqBqeYtg+Bn
         oNTBk6bqmoseBX4+zcN/eMSma0uf7BeKIj10ECE9IjNbkrcHLsEH9RmQz6wYDy/CXCo4
         iUiAozNxqq/S0r7nMrQlUVIzctPEwHhlqtsSTFcGG1f9UeviLOvIwjpO1YjNRAajJS/f
         /zuZn+mlQkKK6VxApps67uOSOrEjECa8I74xODTnU3cRiPZnJrqpT+QW9G5gACD/2lY5
         w2FQ==
X-Forwarded-Encrypted: i=1; AL+hErFGRts4rjn3uom9ZQh0keMa/PhvWkduWA0D/zg1k9H6YYcsDGkqR4lWOWp/6xAc9zLQfLNhljpeMR976TQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ega7s6sh3Gxd5P/DLa9HPVj1TcrjR1xSTxd1tDG2qS6ILmXN4
	a2Er/N/cd8hZ31D4tOCvf+lm0dNUmTabUHaZwgG1nipgusMlpBjZZAarDroG2lkMRg+j5y5/sdx
	378npHjrPrOJ0UCHIR4Wo5w==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c942:b0:2ed:4456:fb2a with SMTP id d9443c01a7336-2f03f1bfa64mr384086535ad.36.1796179171595;
 Tue, 01 Dec 2026 18:39:31 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:11 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-5-jthoughton@google.com>
Subject: [PATCH v2 04/12] stacktrace: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

stack_trace_save_user() only refuses to unwind the user stack of tasks
with PF_KTHREAD set. It used to check for !current->mm, but commit
7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
switched to PF_KTHREAD, as kernel threads can temporarily use a user mm.
However, that doesn't cover all tasks without an mm:

 - A user task that has already gone through exit_mm(), e.g. when an
   event fires from exit_files(), exit_task_work() or the final context
   switch in do_exit().
 - PID 1 before it execs init, and usermode helper children before they
   exec, which are created with user_mode_thread() and don't have
   PF_KTHREAD set. E.g. booting with trace_options=userstacktrace and
   an event enabled with trace_event= unwinds PID 1's "user stack"
   during initcalls.

With the ftrace userstacktrace option enabled, the architecture
unwinders then read the user stack without an mm. That access does not
reliably fail: the user half of the address space belongs to whatever
mm happens to be lazily loaded, if any, so the unwinder may read
another task's memory.

Use is_user_task() instead, which also checks current->mm, as perf
already does for the same reason since commit 76ed27608f7d ("perf:
sched: Fix perf crash with new is_user_task() helper"). This also stops
unwinding the user stack of PF_USER_WORKER threads, which never run in
user space, matching perf.

Fixes: 7e8e6816c649 ("stacktrace: Use PF_KTHREAD to check for kernel threads")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/stacktrace.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/stacktrace.c b/kernel/stacktrace.c
index afb3c116da91..f96a5ec12f6c 100644
--- a/kernel/stacktrace.c
+++ b/kernel/stacktrace.c
@@ -228,8 +228,12 @@ unsigned int stack_trace_save_user(unsigned long *store, unsigned int size)
 		.size	= size,
 	};
 
-	/* Trace user stack if not a kernel thread */
-	if (current->flags & PF_KTHREAD)
+	/*
+	 * Trace user stack only if this is a user task that still has an mm,
+	 * i.e. not a kernel thread or user worker, and not a task that has
+	 * already gone through exit_mm().
+	 */
+	if (!is_user_task(current))
 		return 0;
 
 	arch_stack_walk_user(consume_entry, &c, task_pt_regs(current));
-- 
2.56.1.911.g883d8bcb20-goog

