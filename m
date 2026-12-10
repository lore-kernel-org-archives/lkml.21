Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935407;
	b=SjJNIzB2iV4lcsz5iAA1CwL1JiaHZfAkUibh1n89P8ncERxzTrvXoqVqqPw2Ew3/CEiL
	 pbFd1bV/VTkONgqSjjD8QbadyFFKPKD+rHCVHD4DZVotnjgLzVygJqBkmu0Su85XXytkX
	 pOqIDOjpzXaWbCbkEUnDn/jwWFdrMmDL5PbS2aaKXC3Tvh1WBzo730mlLWxIGDd1/gw1T
	 qDmwEeUQfb+PHexz/P2ZmhZcb12tkBlhQqNTCP3Sj4FFce+Ga6rKQ+52z8K6d/C18KJ/8
	 /JP2ZOHlenwk1kBa4JLkXcSRWSDb9QTeSFqyV9y+hdxMz1SxyjAgxT5kzO4FwzOC50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=;
	b=tfKf9ICnoIb6ccLKluHp+gORL61xgli8gcBriVP6tUbu8gorKZpL4YrkEKh6IzfeigMh
	 gI8zuzi3uIkF/PNwKp/FM8xpgCKOzQce7rlYRrSLqgDmm76Xjf2QZMAoUf9UYcMZdjnp3
	 uGv8A8NaG3DxWlobSOz4INkApNCpBszvmxuC4Vyr31bOHSrNZFAhUIxS27Dl8SO6DATNJ
	 IjJKnwkPY48pPwljaXw6+R71hZwjrSTw2aqYfyB8uBxNYg1kftmsNmEEBTjqU/Mvf6TrM
	 IlLOC/e+FJj8B5rQB+qf30hCeA6bQU/Heoe0PPV+QEG03L7UjzrzbbjP05l3BuMNy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gfjd4iI5;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31187606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31187606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gfjd4iI5
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0339ec561so76406e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935406; x=1797540206; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=;
        b=Gfjd4iI5+wVjrQYsJvga20Cyq6ZgPuNOgH0dx5QMMqukJmYWAQYBqxzFLb6US34ZQE
         Peh3EPkHzkL7DJ2uh1XS1V5JjucbibErpjZFan23aQpC97h6wj/Zo6/1Jxkq2TIdqeTt
         DAuYD84Ic2wTmPIkaL1HtQ+GDO2E6GfbvWWfCcM3l0KC3tAvF82DvfY2AgkAWbrvDYHx
         zDW3tRqveIDiBGJ6/DAAZ5Skj/1z7vOBeBbzt5OYFYiFFHONkH9TSaj46gtA2EhW3sUF
         hzWWhmyzFtgX4mGjc63Sp169wQzAvRK0s+aM7mnMdDxT3wQmoMOBBei4jS2XhzxwbpKp
         jSBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935406; x=1797540206;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYfekXg7KcvefbU/NG6R3gARK50V3Jab/ox8G7rKm2w=;
        b=RP2h5QBjc9+O2cH05NDu3ZHzHFDP3znTC95otZxnJLhxTfRkb+AmlPDtQ1MjIUHiU6
         Kdk05MwfZu96KjqewXjLNmQIJzcywJL394B7t/Xtf6PLXKVder/CGxhgGCFrADzF8+7b
         dWZJuh+xeZai4M+uztrHys574hPyNJW8WhE7BOylmLj1fJQBfKILmUSfOJ3HuTRj22aC
         +bxs0XuMIcOmSc6vo0codpLedRH8Bqik8jutOZqhBj1x5UUWNH7hDvbHYPQmgoNEnwbW
         q6jVWU0TdpGTVW45GmLnxITnEAPY+TZjfXE637PgZiaKRT+XPEqPEBvWIAB5MBtHJUgA
         w22Q==
X-Forwarded-Encrypted: i=1; AL+hErFTS/yQFgw5EA02pXhnXQJrf6GTuRrshw5mkJw1NtMLbsnUI6uqrMl7Ktg3wHmMT6lmkMgwdycxunjvvIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsxQ59Og0GULgpwW9bjeWKuWO+Sk48GDQuYnEDlsFGR96MnicD
	J7bKENndwlcXOUe+/KKVB51SdTI/nxsa1T7/Obo18K5OP1umL+ZIwf+N
X-Gm-Gg: AZFdTZfsZWyKd8yn5nIEUzYNZm9BhgbHJcZ87Hbvwh+2Nq4BmKGebrp7KCjWQ0D0f31
	POe0GR6wm8zEA4ZzbUULYPCP4dh/j9Rq0cff0JRbn/6bkUSp5UkTXLiT/dN6niVDKSTiK4kMyFM
	mTmmrwVjLpHWPkL9UqiVdOVz8LkAiY4uiqFZWftDhxKm76QuwAXiwPVPPds5+F3VDRhNySXRXSV
	Q2kBlgwNEjjngYnMK9HIvd1wXAFNkczzqvDWG9cHQzxE/m6A37vRYJdYDtRhRvNTfdy6u6sPox2
	8XODttPRhKzwp6PHzxiBrocGObKbtmUtpQoS13xoWoKam8izvLbxyCqWmEpuztTnIQlCradSrwm
	vLImyKtwG2Peq+EHeL0KXmVMjo0IR4KlVAxfJ87dwVOM2/bkLOMX/3Hupux2s8VMATdDwPstLFc
	mRfQJkUEodzGY7kF4wL8lBN7ONluALkWI4zFAfesdXaUuJxAvCYM2xDIWLcpLb4visAv/Rv2kh7
	KK3zN8WnSNWA49l+iMAULyZxvNqvhd3UTAYtfLfCpkpb/YWkA/4N4K6pDSk+87osVgN6+v2xS3a
	/joKkUa7mVwf0I9oHqq7ydRXLY2S85WtZwXoeEi3rrNEVtsGp+WpQSFQBIrsw6X+V9wuGRVx8VC
	YXUcGnQrayfuFTrA+hGFax8si3ED9deMrCQ==
X-Received: by 2002:a05:6122:328a:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f067628e79mr584071e0c.11.1796935405781;
        Thu, 10 Dec 2026 12:43:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2a46a7sm252520241.3.2026.12.10.12.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:43:25 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:43:23 -0800
Message-Id: <DNHCFS3DPRQU.3DI5EUGH2CH87@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Barry Song" <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 2/3] bpf, arm64: Batch instruction sync IPI
 for prog and trampoline images
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
In-Reply-To: <06d6c777e54e085abbe328749c39e7914c0c2522.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com> <06d6c777e54e085abbe328749c39e7914c0c2522.1796919881.git.xukuohai@huaweicloud.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> -static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
> +static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len,
> +			 bool sync)

'bool sync' is still here. Pls drop it.
After patch 3 only aarch64_insn_copy() passes true.
It can call kick_all_cpus_sync() itself.

> +void bpf_arch_text_synchronize(void)
> +{
> +	/*
> +	 * The task may have migrated since the last text copy. Issue an ISB
> +	 * here and stay on this CPU so the IPI skips the CPU that ran the ISB.
> +	 */
> +	migrate_disable();
> +	isb();
> +	sync_remote_cpus();
> +	migrate_enable();
> +}

Keep isb(), since the task can sleep after the copy.
I think this is enough:

  isb();
  kick_all_cpus_sync();

The new CPU syncs without migrate_disable():

  the task migrates          what syncs the new CPU
  -------------------------  ---------------------------------
  before isb()               isb()
  between isb() and the IPI  eret of the irq that preempted it
  after it sends the IPI     the IPI

sync_remote_cpus() only adds the kgdb check. kgdb never gets here.
Then no need for patch 1 and the rest of the changes in cacheflush.h.

Pls respin patches 2 and 3 with the diff below. It's the one from the
v1 thread plus your isb(). It builds for arm64, but I didn't boot it:

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb9..33d4ebe 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,8 +8,9 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c..ab49656 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -126,7 +126,7 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);
 
-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
 
 	return addr;
 }
@@ -144,14 +144,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
 }
 
 /**
- * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
+ * aarch64_insn_copy_nosync - Copy instructions into (an unused part of) RX memory
  * @dst: address to modify
  * @src: source of the copy
  * @len: length to copy
  *
  * Useful for JITs to dump new code blocks into unused regions of RX memory.
+ * The caller has to sync all CPUs before the new instructions can run.
  */
-noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
 {
 	/* A64 instructions must be word aligned */
 	if ((uintptr_t)dst & 0x3)
@@ -160,15 +161,24 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 	return __text_poke(text_poke_memcpy, dst, src, len);
 }
 
+noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+{
+	dst = aarch64_insn_copy_nosync(dst, src, len);
+	if (dst)
+		kick_all_cpus_sync();
+	return dst;
+}
+
 /**
- * aarch64_insn_set - memset for RX memory regions.
+ * aarch64_insn_set_nosync - memset for RX memory regions.
  * @dst: address to modify
  * @insn: value to set
  * @len: length of memory region.
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
+ * Other CPUs are not forced to refetch. Nothing is supposed to run there.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0b4c2d5..ad3db00 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -355,7 +355,7 @@ static void jit_fill_hole(void *area, unsigned int size)
 
 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;
 
 	return 0;
@@ -3440,11 +3440,18 @@ bool bpf_jit_supports_arena_args(void)
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }
 
+void bpf_arch_text_synchronize(void)
+{
+	/* The task may have migrated since the last text copy */
+	isb();
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -4114,6 +4121,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)
 
 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	/* All trampolines of the image are copied and none of them runs yet */
+	bpf_arch_text_synchronize();
 	return 0;
 }
 
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4f..20af961 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4525,7 +4525,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
+/*
+ * Other CPUs may still hold old insns after bpf_arch_text_copy().
+ * Call bpf_arch_text_synchronize() once before the new text can run.
+ */
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc2..3304c5d 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
 
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Once for the images of all subprogs */
+	if (prog->jited)
+		bpf_arch_text_synchronize();
 }
 
 /* The jit engine is responsible to provide an array
@@ -4099,6 +4103,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return ERR_PTR(-ENOTSUPP);
 }
 
+void __weak bpf_arch_text_synchronize(void)
+{
+}
+
 int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 {
 	return -ENOTSUPP;
diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c22..a49c3d3 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 			return;
 		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
 			return;
+		bpf_arch_text_synchronize();
 	}
 
 	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);

pw-bot: cr
