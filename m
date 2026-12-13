Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144685;
	b=OX1ZNjHRLHoCv6vAKrEiJwb7+BLBJ1r9d6jQYWC0K1PbTwZIaYBzDr/vgPOfCdmcSJIN
	 YSXeOqkkOuLNn2ypgrUZM+jyYZety1EablAdUmmra7dis5Kd3uZiwCoOk1yqS8xOjBrov
	 6r23xRixIiBv+25Ep+QWyZNimcz5gwwGNuCaEbzy806wcUjyT7itmAB8pEzw5nbzaqSg5
	 /xSg0LzQnYsUD5WrydWTZZHeiwW3GK8lGGMJ05lNlF8nioPT8PJOO4brNq0klHSea6MAl
	 PDXsbbHSXDOSHL129CmiknbHJSP9nxczf6TzC+AKrt2p6lU90iTuotzP5rfOtIc+u/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
	b=tJuX0XHPxTpxj8gzPyQqqyUujUBIU7mbQyGSKFZol+sbKGcAvUFJuACjOyyNHayC9iz5
	 mVzOoObXGJrsnjVEZAZGthlc/rd81OhblH2R+g2ByWfGbFjP5YOdnWcZ5N9F09bhIGUNt
	 HdLJ+edsdQ+z5fPwkwHdv1vWGTv6o9GyVUJ/nD06kK/d6wIbjstfDogX5Px1bkHdZluTY
	 +0Lz0BH5Q88uLDmTJ7pqRKvL6Y6EdlG+UeztWyLuFNrO1zROBoVIdOZFK1yoc4cAJ8XhN
	 0QSBmf3DYTM+juScTVsk7IZAYJuRtv95HJ0LbL2UxuQFp8Plh6xxxAUS8R1MDO52ZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKnBXoHv;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38DF606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKnBXoHv
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso19177485e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797144683; x=1797749483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
        b=PKnBXoHvyL6CJzW9Ce7BWQdfR4zTwoPRX4QZGvdCfhi46Mm24kcD/nRzm76K4tWBIs
         pmJC8Ccc6cUlLnDIyD2XE7OK3jv3LkHO3ZPXpK53IPUtIy5qXTFElhGCAPkZdUDzW1TD
         BEonqv+HawKz4WYsjJwf7HBEuYDGyc2tTyJ9PUOI2RM/xB7ESXm73gVCk9Rj1UCz+8x/
         ndBQMcOXm47pWRoFHPbri5/i6HkoxyI8jmCfWLqVK8VbtYibh1GBy79dOoIztXEOR01T
         T6K1vrEKCpq1KSaJKHYQHeuJPNpyDVt59Ya1tNBNgJpVekGf6Ax6BJQFvUjxay2Ru3cH
         x1uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144683; x=1797749483;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
        b=WzB+SFyAaSBrgmHpeZ9ptcKYIpLO+3sRrL1iWPAB1i7eI+1dVIyblqIU+rUdbZZY3R
         zUQphCEuWSG/zVjvt4WlXz1pWwL4NfzgsckH/nxBljAERe7CuBsskM3QuxC+SfI+xpEr
         xcJ5KOfFbXrYkRwZK4743eN/9V/9CQMuY+3u0W2XWIASpmJII5fqmi2dj9YsJZ/WS5kJ
         RnJ+U+mzplvMLo71OoeUHAlGMH27qN19xhBLH7em29jZX+MSE33P4wJbHMhSvp2qPY1O
         29QbCB9BGjMjj+4gqmmuvDF5rMTFOnUpN5r7PDP/xse3CdrkUaBxGru8+47HvrsdWBAt
         0IPA==
X-Forwarded-Encrypted: i=1; AL+hErGCXGizlyFypbtvLl3Nwx3M2d8CqmyEGlRfojwaoiSsJhAYVdOVQoWPIzu85HAEkQyEPhSFcjbplBqlQn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZprtIrFOCHmo9g+9oPtAjf7dKpkHAHIPstrl2Qy1g4UXZA80G
	ObVitlwERQVI25Db+wJSi/kTxTQV/VdQ5z9PlVWr7sXnV3e26SKij3Li
X-Gm-Gg: AZFdTZf8rJy4PCLL6enGNqbHyM1OxQWs5lhOyrJaFi50up5r2JRxDLnCZOwNfcv2XXK
	T+0DLrOOE6R/AqvYAy4kEIDE/5vor7SiUlx13YBMiCZ5hLkKhdjRG6Ltm3ZbRfcVcgJT/9bkguR
	zULZ1D23DtOJly+5JBhkK9PddPJdQvYUe4sQjrQkAowLS8BC4H6AmCImaHrY5igvXfF4rHTggJ6
	hqbs3PXmGiiLuN677x+WJ2tNSTZ62uA3ZCVwhYwniVYJ0m0owj+xyIaJ4czrVO9ueQJ9Ade5aM0
	2TVrLHx3FxHZGUoTeNryVIBv29nfW34RjnlfYhzYarkz/qQUWRxIyZ1z9Jh1xrHxuGb7AJwPskA
	qOn+XTWqacX07dKvN2O1V4kQryOqbLjlkliDmt1lwuiebF13lk2HXuEzjO3x2SoFKxhUxIHClut
	wYi6kJ3L0t6/34y8Emr3KHihUB3l361bVBuCk7HhgJM2Zagd0bvrclgoMoakoHlByClAqM9h8b+
	PXN4fNioJyFdMBIi+r3Pq6ufx/A0SlSTYvBGNRJfO7Ho9CWeIgTRZT7AIGBokKSR/GmNwktMrSq
	x5pEjDim5nzA1R4fCrBbZoZBTm2wTBEUd29Lha4XS+5GL2KI7dLaaMQCmWjlG8CWfO2DIP/0Cib
	avpenqdd/vg8=
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr19656565e9.17.1797144682830;
        Sat, 12 Dec 2026 22:51:22 -0800 (PST)
Received: from box (078132001202.public.t-mobile.at. [78.132.1.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm184146745e9.4.2026.12.12.22.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:51:22 -0800 (PST)
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
To: x86@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com
Cc: hpa@zytor.com,
	peterz@infradead.org,
	ak@linux.intel.com,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	joe@dama.to,
	youling.tang@linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Martin Leitner-Ankerl <martin.ankerl@gmail.com>,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Date: Sun, 13 Dec 2026 07:50:42 +0100
Message-ID: <20261213065042.1586041-1-martin.ankerl@gmail.com>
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

x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
<linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
-mno-sse, and clang before 24 then drops __builtin_prefetch() without a
warning, while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
prefetcht0 with clang 23.1.6, all from inline assembly, and 62 with gcc
16.2.1. LLVM 24 fixes this with "[X86] Use prefetcht0/1/2/nta in 64-bit
mode without SSE" [1]. Also prefetch_range() is empty on x86-64 with any
compiler, it needs ARCH_HAS_PREFETCH.

For clang before 24, give x86-64 its own prefetch(), a prefetcht0 in
inline assembly, which every x86-64 CPU has. gcc and newer clang keep
__builtin_prefetch(). Define ARCH_HAS_PREFETCH for 64-bit too. Not the
32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
non-temporal prefetch, which would change what gcc builds emit today.

Afterwards clang's vmlinux has 55 prefetcht0, the new ones in 32
functions, e.g. __blk_mq_alloc_requests(), prepend_path(), __alloc_skb(),
tcp_ack() and the receive paths of e1000, tg3, sky2, r8169 and forcedeth.
gcc's code is the same as before, object by object. With gcc,
prefetch_range() adds 16 prefetcht0 to hfi1's receive functions and 8 to
scsi_debug, which a defconfig does not build. Youling Tang proposed to
define ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [2].

Joe Damato measured an mlx5 receive path with this patch on 6.16 and
clang 21.1.7 [3]: Xeon Gold 6548N, ConnectX-7 at 200G, 24 queues, XDP_TX
at 18 Mpps of 678 B packets. The two prefetcht0 per packet are the
existing net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear():

                           before  after
  cycles/packet              2423   2046  -16%
  L3 misses/packet           2.12   0.57
  softirq, % of 24 cores     47.3   38.4

In a KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz,
clang 22.1.8, 6 boots per kernel, io_uring IOPOLL reads from null_blk
take 2.3% less time per call and getcwd() 40 directories deep 1.3%
less.

Fixes: ab483570a13b ("x86 & generic: change to __builtin_prefetch()")
Link: https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1 # [1]
Link: https://lore.kernel.org/20240529032059.899347-2-youling.tang@linux.dev/ # [2]
Link: https://lore.kernel.org/axnRUyNyQNMUXgh2@devvm20253.cco0.facebook.com/ # [3]
Cc: Youling Tang <tangyouling@kylinos.cn>
Cc: Nikolay Borisov <nik.borisov@suse.com>
Signed-off-by: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Tested-by: Joe Damato <joe@dama.to>
---

Notes:
    v2:
    - Inline assembly only for clang before 24, as Nathan suggested. gcc
      keeps __builtin_prefetch(), and its code is the same as without the
      patch, object by object, which answers Andi's question.
    - Joe's mlx5 numbers in the changelog, with his Tested-by.
    - Kept Nick's Acked-by: the inline assembly is the same, only the #if
      around it is new.
    - Rebased on tip/master f7cdaaac0596.
    v1: https://lore.kernel.org/20261103060658.696994-1-martin.ankerl@gmail.com/
    
    Code generation, testing, compiling, analysis, measurements, etc. were
    all driven by an AI agent (Claude Code). I have reviewed the results and
    supervised the process.

 arch/x86/include/asm/processor.h | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
index ba2e8b71a39a..8e915133a69b 100644
--- a/arch/x86/include/asm/processor.h
+++ b/arch/x86/include/asm/processor.h
@@ -620,15 +620,29 @@ extern int			bootloader_version;
 extern char			ignore_fpu_irq;
 
 #define HAVE_ARCH_PICK_MMAP_LAYOUT 1
+#define ARCH_HAS_PREFETCH
 #define ARCH_HAS_PREFETCHW
 
 #ifdef CONFIG_X86_32
 # define BASE_PREFETCH		""
-# define ARCH_HAS_PREFETCH
 #else
 # define BASE_PREFETCH		"prefetcht0 %1"
 #endif
 
+#ifdef CONFIG_X86_64
+#if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
+/*
+ * The kernel builds with -mno-sse, and clang before 24 then drops
+ * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
+ */
+static inline void prefetch(const void *x)
+{
+	asm("prefetcht0 %0" : : "m" (*(const char *)x));
+}
+#else
+#define prefetch(x) __builtin_prefetch(x)
+#endif
+#else
 /*
  * Prefetch instructions for Pentium III (+) and AMD Athlon (+)
  *
@@ -641,6 +655,7 @@ static inline void prefetch(const void *x)
 			  X86_FEATURE_XMM,
 			  "m" (*(const char *)x));
 }
+#endif /* CONFIG_X86_64 */
 
 /*
  * 3dnow prefetch to get an exclusive cache line.

base-commit: f7cdaaac05969a8ac81f83d6c54fb01b0ac69c62
-- 
2.56.1

