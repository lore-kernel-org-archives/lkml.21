Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542886;
	b=MjzcL94fSCOWFCijz2d3QQ1VxRuAFMfV9B8D/hLF54b8Rzx/S6qD6PPXDYpl7mS3Fazc
	 163May8ixGD2C+KlfD4gfnovoS++zyp9EMO1J8cXvXg4ZDo6agqTi9mZBAomft0ledwZR
	 swiPdJ2K2mlK3ThN1bnJBUFPXWfjQ54ONhg6PbCFRtFdedOZaqnNySknZoBaQqxOB/L5q
	 6qEirWYqekbIBuuJSoMkHNkTV44MGOwFWiP5NHBMQcDymppFE5v9ypYg1LHwdy4FIfOH7
	 ripFY4cz6jnWzgYhNmOxsiSTPr3fgxFDRMNAGf5CW21I+WB+RZ4rsVfHPhQNCp1wwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
	b=hz7sLLaAQA+m+0T5W78OXUmiBkmwVMIsEFK8lEpyZ5XnclBN3JowkIvWu/zcV3uosD7G
	 gWvZPMVQCwE5NNz/LJar8rI/cuWSIRrEw5L0esNG/0MeGWGZJkYF3b9xhL0FnACFYsRng
	 8HQ+7rb6QS8fNEqCKuiL5thTmpyMY1jLJO916dBPYZQR7fCph5KNBjmmdudUgF5ZQl1re
	 BuDPnmfW3D8QoCuSOrEYM9UwUO1gCmLISYmTW7aPw3wHwlxlWVsU3liLa8Vht0bJCZmtx
	 JXstQImVFlnneT6XGImyiA8uSAc8G1cyptEnJ//trYp+L5MUD8GHHnQJjdbEXkFv3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01FE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f76bb5e893so51417575ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542885; x=1799147685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=fuwQM+wXyM7eg/onakPJD6O98uGUaP7PC7GTqSU/6F+58B5fm2u0474v4Cufrtfilv
         lW0AI33Z4t5yn+Hc3GypgHsYRx+Cg58SBV2aRzW6Gq2ylgoQ/Lq0/l5jbrrotAnVlCXY
         g4D72QtUbACFNj+x3wCEHa7eto2GqAl+K7KVvsZLFQq/DIvyErOLOQGI703FztN6H+UF
         OvMuKqulgPSY/Leoee8YXGPxmhwaPHmbD3Vs4S9t1ifNrwuC/bGGRM5NJJFMBZrWh0j7
         fcIaT0Qz+lQYycxbAcvQint3hXpAqcTJXvB7ghGw2KZ5fAcIM1qB91dn0Kqh7a5ZzeWP
         X9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542885; x=1799147685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=a7PYvvBJxVSJWiH/2EScAT9OU4SSsMpWchH0p6aWJMMgZllWWi9PAayWWHrLIlg39R
         JeT3bCNiImukjMBEwSWW/2P8gDIEEsMu9lkKVMIzj/2K+1590fz/oeRkSkipIvFpQfOU
         qVTT4pcDCFYx36hKE5LSunHdPqIsqwhdAFdohzcepVGXKoIRUdVJvU13vRu5uJQ+5Ibp
         FrF5RBCcqzbxNr7ly0eWRZ/WGSOdc2ciWFbtgQYfG6M63kXzYkrscDai6EbQJdr8xoOz
         lD0SPHYV1KzblM5YI1buu9kKOa1xKwLkILVyWGW28zMvH8/HJTEpGJhFR99p51wRHEK0
         s8Dw==
X-Forwarded-Encrypted: i=1; AL+hErF3nE03zyrcBxSRwai7Pu8e2PNOd65vxvRV86Y9Dc7kJ9T+1LMn5xwBSXneNN2cLm5cDw0BjYbCJHfWgdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZw/F3rbJ3EeundJc9ZJdz68a09v0dR4H7cyPvyn5Rg8tHV4rf
	0EFIRJoqWFXqrZmlSRqG96+j71vR5oggNowE5RcOw2gXFWsY+iyQIdBp
X-Gm-Gg: AZFdTZctzsK9IGjq1JAqhd96Cvb3OjGu2ujavLq5nWTm+VCJnDPmaylxbdbeIOIvzo3
	DqqZxNEAjFA4MocroITedYpAjaoTZa7wLiHdwCgkogwGMHeOug80tjfpiaygjE8731Vte7KhWn1
	mVxuh0VOVLXmC7YR1S0wPTGhb4HoZFkFodU1co61vEaWgT0No4zOT/L9qfuUquyE5CqnqIUZkmq
	h5Xeleqs1Jo4HqyD/cDoJbjEWFbtqgm8ROzOq6vFQXSxOOihV3RICfjY8TY8KUO9vf9a/zBVgXK
	fpggYFiroeK4jfx0kUXoPGGox7Ev5XXV5DIEBvvKQwtgY2kmLz9sLmivg+8dPJy2gSgmbdE2YHU
	dcEqrH9yHzEgpPeEmsWdWQxZqJr7Xjff5h3hn+7zjr3wjt/njv72KVjlz9gIyOffyjnyz2V1g6p
	YRaizYu8lqoyfo2jLlE8kWjqzFIFPdL8SzFrQUSPH9UoOsz7D46sqBKq/nKtvkCH66nW2hmWW7v
	Vc8jl4AV0Ns0rYkerTpMSRjgb7rs6hF5kM5EtMZCb6efx/vo7BZtTUYaxsp9Nzkfb1xGiVsurMk
	viuXr3hpsoanASgQJw8gxnNBd1/E87KZ/QQJ5IKHM18tx8yCw5r8vwbYNlgMBmDz
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f7e33c77efmr89570005ad.32.1798542885018;
        Tue, 29 Dec 2026 03:14:45 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm86716675ad.22.2026.12.29.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:14:44 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Naveen N Rao <naveen@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	davem@davemloft.net,
	Mike Rapoport <rppt@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] riscv: kprobes: call set_memory_rox() for kprobe insn page
Date: Tue, 29 Dec 2026 19:14:41 +0800
Message-ID: <20261229111441.7479-1-lty2wxm@gmail.com>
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

On RISC-V, commit 4d7b321a9ce0 ("riscv: extend execmem_params for
generated code allocations") dropped the arch-specific alloc_insn_page()
and relies on the generic execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE).

When CONFIG_STRICT_MODULE_RWX is enabled, EXECMEM_KPROBES allocates a
vmalloc page with PAGE_KERNEL_READ_EXEC, but __vmalloc_node_range() only
sets permissions on the vmalloc mapping and does not update the linear
mapping alias of the underlying physical page. On riscv64 (7.4-rc6),
registering a kprobe using an XOL slot (e.g. vfs_read+0x10) adds a 4K
RX vmalloc PTE in /sys/kernel/debug/kernel_page_tables while leaving the
corresponding linear mapping entry untouched and writable (RW).

This leaves a writable direct-map alias to an executable kprobe
instruction page, breaking W^X enforcement. arm64 fixed the same issue
in commit 195a1b7d8388 ("arm64: kprobes: call set_memory_rox() for
kprobe page") and commit 0ec364c0c95f ("arm64: kprobes: check the return
value of set_memory_rox()").

Override alloc_insn_page() on CONFIG_MMU to call set_memory_rox() when
CONFIG_STRICT_MODULE_RWX is enabled, preserving the behavior of
commit bdc46e507b59 ("riscv: mm: make EXECMEM_KPROBES writable without
CONFIG_STRICT_MODULE_RWX") when CONFIG_STRICT_MODULE_RWX is disabled, so
that __set_memory() splits and updates the linear mapping alias
accordingly. Check the return value of set_memory_rox() and free the
page on failure.

Fixes: 4d7b321a9ce0 ("riscv: extend execmem_params for generated code allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Tianyu Li <lty2wxm@gmail.com>
---
 arch/riscv/kernel/probes/kprobes.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..27d448d46409 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -2,7 +2,9 @@
 
 #define pr_fmt(fmt) "kprobes: " fmt
 
+#include <linux/execmem.h>
 #include <linux/kprobes.h>
+#include <linux/set_memory.h>
 #include <linux/extable.h>
 #include <linux/slab.h>
 #include <linux/stop_machine.h>
@@ -19,6 +21,23 @@
 DEFINE_PER_CPU(struct kprobe *, current_kprobe) = NULL;
 DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 
+#ifdef CONFIG_MMU
+void *alloc_insn_page(void)
+{
+	void *addr;
+
+	addr = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
+	if (!addr)
+		return NULL;
+	if (IS_ENABLED(CONFIG_STRICT_MODULE_RWX) &&
+	    set_memory_rox((unsigned long)addr, 1)) {
+		execmem_free(addr);
+		return NULL;
+	}
+	return addr;
+}
+#endif
+
 static void __kprobes
 post_kprobe_handler(struct kprobe *, struct kprobe_ctlblk *, struct pt_regs *);
 
-- 
2.53.0

