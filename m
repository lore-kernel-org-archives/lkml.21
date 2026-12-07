Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620566;
	b=rlbWKPkGFKs0N8o2aojDR0F7mvM/+dF3/ZnK8BMp1Ntb1vpb8IuHKzBffETrYTBnqSze
	 kuZGs/ii2ZHDqMXDDb4eR34oI98V1FuyaFlBKLJmQHDMP5XcF5sgOPV7mRUnqVk28HWx4
	 BVlVGaE3mk93fBvM6+NA3IDMQhgK0U53KnQT2XwUmN+PDhUKXYixAgm1h11rZsRhMliY9
	 dF3fuWN9OO3q4kCI7Yc6Os/eMmtM15qQoStUpBjC3i3Eaj6bXH7Cuua5AxhEMCB8yZqm4
	 +S03LxvB3+CK2eurwyooovNFMGFcnpC3nufC7DaSQRz4Fco/V5fVh6DVd38g1Jnw6Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
	b=Jn/dxSH9KzPPSj8F8fgnAaMyY11Xzhi7/e1UXZFXCirUfDTDfrt+2BAQ/JuP+e1LMs/E
	 3N6swyfRgqvfbKq/GUi+8KrrXXO6UL9kzDelqGYOVzYnkp6puTEq0oiuXuYIiI/6DDKdo
	 4U8aCcOuf86CYEdWTk25HaQiM1FefINlsusRG6/yztGrb5EPgUX5coQpU0y2d/DFpB3YV
	 BloeFdOd0Gm8pt5OVfGhXk2FyB+KCTHon9te6AAMFVl8YvzYu8rkKcetpy+YhnkFyJD2+
	 ytnC5WJdulGfF7nbeKoK6yuKImY4b+UnOP3buoZ9AIWqS52TMTtXS8ltZsvhbFlJZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmd13NRt;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2A1606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmd13NRt
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cddc597d062so1630859a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620566; x=1797225366; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
        b=zmd13NRtfW0XQPEUYbwGC78QsvM9+y1cz/bA1GJdSr3R7iCaXnwX9HAoyQvXwxeQ7/
         kFidt6sEZKaUAMFP+sSkjZday7TcZ/ZHawiE6RwlCAQ8hWszeKiyWNwH2k5+Mya016C1
         AS8BMLxUOG6LEZEK0q4EyYSwR6saoY/ROzPRKsWcr0GPj7DrkMc1KAljyA6eImNgftMZ
         cpdv0LdNSjYP2T/6A/asujAFlHI/dYTtZ7vg/Fv4/VCcy+1Fm+IsllC7RLvuOLspyqwe
         bZWpD0juwtcIyNR81DOBu85zg2IBTxz9ZYKb6BL4y4vo0xQfklklyRH5KvAF6IByRZ3H
         0/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620566; x=1797225366;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4WX5jstsCR7RWNe9/HDObwir5G27Aos+uAZh+XeM3Q=;
        b=eYAdB5RDAF+ZEYg2US+TAmVavvTdpY8+o2BGLP1kvPxtUq+Ala37KsDqP7EIma+m0T
         PI+0D7htQcWLuWhOFRqHbfRVC0iQkedSc8GQ/12wp5/dQDQNayTViTNPUV1hYIMTQVKI
         cKO2AUi9uuF0afEV4NEneFipkI5yMhoKy69XCliVICMpLNoz1w8zC+4rrTWYaCexJDOv
         roI/aG58KnU41en1wZuGu1YocUJkDr/A1k3tMflk7ZNi6Y0DxXBocKFn4VCw7hPKMiy5
         OedI9/8nhOME1XmQjIUL2Jie7FwptM6wwzjcGzdfwclp+CJtsmLWgjI6tqYEEiXm0GXk
         PkDw==
X-Forwarded-Encrypted: i=1; AL+hErFQsPOHfg2bdU+BHD90ZD4GOGcXDlkZ5qMvWZIMsLRqsv0tFkyu18X5izicA+BdBC5w9t7ZLfFdqhPmGC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JgSdOcASApCf45rXwJf2ibaQiiwymCDg7QmAYOrkDIwBUSvPi
	K7qoZUXXyP9r5p8ixz+3oQU4krq1gdfTsVs3BjTaaJysugjfxac3MfIG
X-Gm-Gg: AZFdTZfYdLzTgZzbpsmwSasx5fXRvX1eUJAZOdCCIQOxKPSU8NxiAQX7zxdtSooOKrJ
	eizxvY37u9p+i66Ydp7P95AGkEkcXf2fqPpLbRlawGTlqtr3PWs8lJOCbCmNmHe3EstbbSasCaq
	XOOpT/Bf/ZIK+seKck/9TZH35dpjvtNtVQ+EX/HOCDQnowv3alqLeiS1FbAPuZPa0KqFF/mOusO
	sxk0BCr8hNYn6Ow/Im1bG8H3C4agkvYYLXshyCquVGjcoSzl1dDOmeBQiZq6w6bzgRT+wzfQY0R
	8cpvpWopPw8veGDVf5CxaBH2gpBeyyvXZAednY+MB5Sy8uj81d7s7VCZdEaefYIqCfsWCGmT8i3
	7xRx6wDb89iK6qQWI2nx0U+NMSz5sJG1STyllNGLLmH3mat4CTcmrhUMfWbvMK/mNM4sLGkaySm
	40Qfpxu9On7QVLxk32LnFh02E3HPfc6c3+osad8C9wuTcFzEmVVL2qvxtCRpxjbncchnJCs3wim
	7i6+nRJ5cgOZXXogumifRdB4VsDpzNQAFUg4xG1CZR5jNaBAj+Ghg4ZkLS6TBmJ7thVeFO+IuF4
	uSUH2E33gYVo+83K5fXOxHDdm+FeeTJdrpfMWRpHaggNqZEFkB3mD7CtIyvU3KgBvp+1Cf3SO2a
	rDbk+Wenz3EBWZw3y09uK9jlMWPA0aKf45A==
X-Received: by 2002:a05:6a21:4987:b0:408:5b33:81a2 with SMTP id adf61e73a8af0-41562922e02mr7597131637.56.1796620565605;
        Sun, 06 Dec 2026 21:16:05 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm4579727a12.4.2026.12.06.21.16.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:16:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 05:16:04 +0000
Message-Id: <DNE8U59ZT843.1UKB50FHOLDBK@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>
Subject: Re: [PATCH bpf-next 0/6] bpf, arm64: Reduce instruction sync IPIs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
In-Reply-To: <cover.1796545068.git.xukuohai@huawei.com>
References: <cover.1796545068.git.xukuohai@huawei.com>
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

On Sun, Dec 06, 2026 at 01:23 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
> program with multiple subprograms can trigger this synchronization
> once for every subprogram during loading.

There is not a single number in the series.
Pls add the load time of a prog with many subprogs.
For the free path pls run the test from the log of commit 3c61cdf2d32c.

> So defer instruction sync until all JIT images have been created and
> the program is ready to execute. Apply the same approach to trampoline
> creation so struct_ops can sync multiple trampolines with one IPI
> broadcast.

I like the idea, but two versions of every helper is kinda heavy.

can we drop bpf_arch_text_copy_nosync() and let bpf_arch_text_copy()
on arm64 skip the IPI ?
After the series only bpf_dispatcher_update() calls the sync version.
arm64 has no arch_prepare_bpf_dispatcher() and never gets to the copy.
Nothing calls aarch64_insn_set() after patch 6 either.
Only aarch64_insn_copy() has a user that needs the IPI:
module_write_place().

Patch 2 adds the sync right after arch_protect_bpf_trampoline() in all
three callers. On arm64 that hook is 'return 0'. The IPI can go there.

IPI broadcasts on arm64:

                                today   series  diff below
  ----------------------------  ------  ------  ----------------
  load a prog with N subprogs   N       1       1
  free it                       N       0       0
  update of a trampoline        1       1       1
  struct_ops map with M progs   M       1       1 per image page

A struct_ops map has 8 image pages at most.

Then no need for 'bool sync', __aarch64_insn_copy(),
__aarch64_insn_set(), the weak fallback, patch 2,
most of patches 4 and 5.

The generic part compiles on x86-64. The arm64 part is not compiled:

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
index 09f019c..0b58ffb 100644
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
+ * The caller has to kick_all_cpus_sync() before the new instructions can run.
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
index 3ac2875..e4f7744 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -353,7 +353,7 @@ static void jit_fill_hole(void *area, unsigned int size)

 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;

 	return 0;
@@ -3283,11 +3283,16 @@ bool bpf_jit_supports_arena_args(void)

 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }

+void bpf_arch_text_synchronize(void)
+{
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -3957,6 +3962,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)

 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	/* All trampolines of the image are copied and none of them runs yet */
+	bpf_arch_text_synchronize();
 	return 0;
 }

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f8d419..ccf1c0f 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4504,7 +4504,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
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
index 4249abb..ade7585 100644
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
@@ -4072,6 +4076,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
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

Also pls cc linux-arm-kernel on respin.

pw-bot: cr
