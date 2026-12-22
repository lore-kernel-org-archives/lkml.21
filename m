Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981131;
	b=4YGCPpOF3I5h1c5XQUkl8sOsupzKVlsdQGTi8lt3gCQnOvlYm0bVGNic8+sEA1YsXqQr
	 0m5qVviLepkQTWHtzbHP2hEgOxSUupGxx5oeWNlDM6aJC43isVVd5MK5eroFbJiiKW35A
	 6kAxCR92+IwDcQ2yEPccBI3LI/4YFvteNm9D4b7SYFSEYNH1fiQFOPAWEgwiVBVymx+bL
	 9alvsxa1zNcqO/BYs9H995BpWTCwam1mysAaWBx7Qdo2RmQo2cm9W88JoS3t370ntLkvI
	 bSwehuwxLIPnQyjW8zofWdkpgy9YGxLraAfkWVUXvqFJ8uG3yb+S4KO1TyjzZ+5WMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
	b=CMFdkX2qZ8Iuh6krHC45EOO4XgKn2cYY/XT52QsBUKnotWGrY9BQRrCo2qRYmdaA/veM
	 VAhDvAxooApa6FNy1xAIDpDVQ3Tx8uZHclj1QwAbR+zWgcTkrsR4O/sH79UNi5v/tDvE2
	 o+wcUhSdZ0xyFMrIYjPr57HCyuK1O0BZ+3bOYeWmUdaIKACVIfC7m0ncfwG42nuGDoThw
	 ug6nUwEiHGEEqU9wyh+NTT8JkmNXp8mwidIN0PWNofDeuZ3jSiC2khhM9tku+YEjcM9yC
	 96l9IenzW3LP1luoPdUhWRZ/0AfEKxl5w2e+yQRPblhw4w6W65OLYXTFHkceQNeVKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnbdK7oH;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46491606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46491606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnbdK7oH
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58b241fef40so48119b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797981130; x=1798585930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=fnbdK7oHDG7KuEcIcwh8+PpmdohPwMsCWrwOKlgdsZd4ZegSTfg0k/ryTzybRlsOeo
         Aj1mK/vlV6TKf+HE/E///C0UPRwOY+8amYly2HTEoSNpyPyjkwKIAE8HfbP428xPRyUy
         3OjLCjrMSKmYKhmdpoScdtF6OI+qeRyyhoREXdLJ2oh79Q2z9nb3ndfDYznlguJjkUoV
         EHRbUC+VSodRbOum/GiKtDBY5X50q2GvKpgmtJ+WpJdqHh8vWToq5BtCXKODkKqWieaz
         BQkJUbJ6lTYOOX7ZTYsFV/OwT7s+8vNPpqowQMDHCfHvvyXQdIJuwpj7308rpXrJFVnk
         MArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981130; x=1798585930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=fb/dVhJK9c6ammfOWx5g3bIWAkgk4Mk8maEZ5l1oI9BGua7KorAvSj6K0I5PyK5y/D
         zxy8hTLhlnalun3iHnp7KWq6nDNpmFFGkKg3gVe9lPaQ5fKLZ39Uf+FziG/q7FTwMXSF
         3vldnEn3HnQ9DhcO8tUJk0Jnyaxs8+pnwMAriWvuxkNV9tcEcmr+k/4y7ZrwfkfYByy9
         FluP1jrTIzxeg+TuTK7PTQtoB+lD8lG5VfkPfNkMTZNb/EG+dLno28FtetJYRNAGCj2g
         tWBcyWBOLAPpAOEphPjjnJAlTXyhyM5LFaOy6Ov+ZQ0X/OmpLzyLQTAkrFqfM6XTvbYB
         7LvQ==
X-Forwarded-Encrypted: i=1; AL+hErFGUaIGic5noRuSApcksFn4qb4bg1lBgyTRJlVcrEpnNlQUlzXDN5tUEUjAmOmO+Hh7oHHX2bDyb+CC5/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNhA8DmDSEJDtz7ytwqFWY0NFSYYW9PgiBbJvY6cJYqrBYwz9+
	1S4GNuJ7SzG4YmgaYxWheQl3GiT1O6i4fby2NXS/rY09f09B00CyqE9yAy2t9KuyFiNnJUekNHG
	hnJlqpg==
X-Received: from oacpl10.prod.google.com ([2002:a05:6871:d28a:b0:506:90b3:5c07])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c234:b0:586:73a8:c8df
 with SMTP id 5614622812f47-5899ebcbc9cmr3384243b6e.57.1797981130042; Tue, 22
 Dec 2026 15:12:10 -0800 (PST)
Date: Tue, 22 Dec 2026 23:12:06 +0000
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222001419.2966196-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222231206.482365-1-weihsu@google.com>
Subject: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
kfree_nolock().") introduced lockless slab allocation backed by 64-bit
freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
structures."), for task and cgroup local storage in commit f484f4a3e058
("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
storage"), and for socket and inode local storage in commit 5063e7758899
("bpf: Use kmalloc_nolock() universally in local storage").

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF local storage, bpf_timer,
bpf_wq, and BPF program streams) on 32-bit ARM.

ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
&& !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
arch/arm/include/asm/cmpxchg.h and already select
ARCH_HAVE_NMI_SAFE_CMPXCHG.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
!CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
(assabet_defconfig).

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Use !GENERIC_ATOMIC64 in arch/arm/Kconfig and #ifndef CONFIG_GENERIC_ATOMIC64
  in arch/arm/include/asm/cmpxchg.h instead of duplicating the CPU_32v6K &&
  !CPU_V6 && AEABI condition (per bpf-ci AI review), matching asm/atomic.h.
- Point Fixes: tag to commit af92793e52c3 ("slab: Introduce kmalloc_nolock()
  and kfree_nolock().") so stable kernels back to 6.18.y pick up the fix,
  and clarify the progression of BPF kmalloc_nolock() commits in the
  commit message (per Sashiko AI review).
- Link to v1: https://lore.kernel.org/all/20261222001419.2966196-1-weihsu@google.com/

 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..aaa00cb42 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if !GENERIC_ATOMIC64
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..d4b39d826 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#ifndef CONFIG_GENERIC_ATOMIC64
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog

