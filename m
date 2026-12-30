Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636989;
	b=FraHiT9Y+y+gSKoOst4GkHGGFLJ6DJprmtRkjedh+le3iBa/UbBb0qToznJhWO+vUz9Q
	 4flvNah9Hg1dH2vDDPjNFYSPRZ4zx9wXFtKigctLDhUxNUEMIDN0FH+ivkkgyUj1qORmt
	 udUNU5TnvikjbXJ+Vcr4V/eYD8DMW7xcuFwOUALIW3TCbuNHFPyL2kd/zH/crbt5rbWH9
	 Y5CpkF/eYZL36o4IUU8UZ9PG/tlHwceHF15ojMt2gYf82wUKycsp3Kw0uBu3elKhndCVO
	 PF3h/toUtemj/NRpL/UVNTj2NnZvsc+Haj5YqfZXPiactPlX87Q+AIK7W1GKXIjdAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
	b=2eqvu2s8hDkmx2vj3AvQkSr8PeAKv9Uulob4M7qL8i7JEA7iUbNf9jl9rVeaHr9T5E5z
	 VGuTPPh/UqihEUv1edLi9uuYll1fnTx/oaCDjKi3PeO1mUOkL8/mcbA1RXGgPzEHCdUAy
	 8jJwUkt6Il51YjFCm3J9SvHVBeihQ4rgT+WDDYGACYNUERDgbjqZQX2r5pMsuvkWUk07A
	 EHqUWj5lgEH57ccO4YknhWAdtRHRa8uvwKZ7/FYjxK43Wsr4mGQs07r2XcsTC7blyURqA
	 KtUMpoWlB8fh/PaNUy0sbfyOsOHB6bCuPe87/vkeyX7fLrdGqu5EauI+tuatMHtnRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGZ4y8SH;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FDF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGZ4y8SH
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so6345767a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636988; x=1799241788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
        b=QGZ4y8SHadvRDLYiDRgSrTjomTtW+MZl8bAqyGzlJHifnuhXypLy76rmLAG3kgHOnl
         wnOrJaDRChGR1u3BWxi04sabj60D8goMh5ap55igQhPVNA77Gsx3J5te0Y5yjCrdF7jH
         JE7FqjjkcUgTa1YU7bEc2ghppy2/n2+MyAGIsXzulCt9FdJ1WMxdN+9FD2FoR056x4P6
         y420lNWq7z/hQ2bwXGIzq6dFwIiDbRz86GZzbgyfvzCZjaKynf1cchSk3umGhLvzuIt6
         ZPm72QfY+qVwNBDlytSn3mc7ScTxoimaLyUVY8KNWSz3U3RaBPcu8TLekc1PuhojmSdn
         1aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636988; x=1799241788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+t4c0MOm/0aHrDU1IlEsbIxo83tKi8vhKGr3DYo9n0=;
        b=1BGT5Y/0DdHQhuG49o5n17QTbl8ZbgzwkL50EB2kXvTuc7myVXQylbE7dLe92rftlV
         Ltnri77CFqP+Rl8l1W0vbX3rzgoKN/tV0UM/ALOIAZ9Vn4YEOXW1JdfQKhF1PmardJT6
         3wAoanrqtCSGkKVpF+/MIYn7oIj/zrbvjbDMLYJp9IrW6+HVJkeOQWAXuXSBUfPDwAD5
         NrRkEMxCPRCKUAhTuRd96h1zMJryrRvZzd/eCU4bIRiq7mEieSZqWl5ULpayvPdRAFrj
         6omqHdxFGF2dZkMeNiynTTwt7nCPpfBImCKK5Yjnp9/PKL6lk0btMj6B0lnrV2tYHK1P
         VaZQ==
X-Forwarded-Encrypted: i=1; AL+hErEYyV4hfOBmr3nHSZ9nciLpx/C5w4Y0wYjakZdUU+/5++FNfiJdnGyg5sbgGSEQ3pXPb7e2Xu0dfpQN9Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8TDoOAUnIZnSqdFfPAJ8jvL25aV7qsmBQ3rUMA2Pm36RyaYdQ
	lDqPhQQCQNFOCvG9RCtk9ACvPIFS2wYWz1eJ7TW64TX0c/WzFq3gR+hd
X-Gm-Gg: AZFdTZeidH2op79meQWvBa4oLSdcYgvpGVFJV9q37Bs0vaGgpr7Smghjtaq1Cb/Epaf
	YtDwqlo8CQUZKz1a0XTnYPkexU5BvK/ySRUqsY7fwlh+33LA8VbDYtDlAkwelJ/XpwAd1/6SER/
	K/ZNbrMWFV2E316yFuYf8VlPX7V/Pxdd7Qkx4oQXsSGNJ0CAU4AtvNDwEwsJRKomln+nNE1vKoz
	Vm4T9SurTLRAn7XKkepg8JsUgMUfd0dXzto8OWqz7Ph5IRRBVSO5QkSyCgn98wOun2/E6Mhy5cV
	gJsfnuhDqXmPd0fIOYpeXDITzU7ct6yZk/STsX9QjSh6o9/FwYDEVkALR15xNzCqHC/UM2UtQuE
	Bvjkax1dpI6GdFQ+ELyvf9nZmpqdkN5MvXy8FfXi0atHQy3K9u3K7rdLBNsLBJEyMrbGH5iEOkd
	wZJkadt33V5xfMN2Ygu8MECWZ7gFMJJDnuEQA76UTeElG3xKG8vJawok9vtUbasnlNyZz/+FJL3
	cP6bzKuTEeJyB82fNHKY2brTLt+cfuy1StCriJ/SWefbQWdBgTr8zOhhDorclg7uxvTnhhmUVVL
	icC4PFvN6QzCqvK/mdR1qpqehH3i8oVGONmSawRMOVO/q+fCexm5uhzJkwSWQWV5Z9Iie3WRTn9
	e1M5NW/Nvpxg=
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aaa2 with SMTP id 98e67ed59e1d1-3bc4920ac6amr11387275a91.40.1798636987969;
        Wed, 30 Dec 2026 05:23:07 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm23769259a12.29.2026.12.30.05.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:23:07 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: x86@kernel.org,
	Alexander Potapenko <glider@google.com>,
	kasan-dev@googlegroups.com
Cc: Marco Elver <elver@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kmsan: double kernel stack sizes under KMSAN
Date: Wed, 30 Dec 2026 21:23:02 +0800
Message-ID: <20261230132302.3225836-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On x86_64, arch/x86/include/asm/page_64_types.h doubles the thread,
exception, and IRQ stack sizes when CONFIG_KASAN is enabled, but leaves
them at their default sizes under CONFIG_KMSAN.

KMSAN instrumentation expands stack frames with shadow/origin metadata
and runtime helper calls, so some paths may overflow the default thread
stack and trigger a "corrupted stack end" panic.

Define KMSAN_STACK_ORDER to 1 when CONFIG_KMSAN is enabled and include
it in THREAD_SIZE_ORDER, EXCEPTION_STACK_ORDER, and IRQ_STACK_ORDER.
This doubles the x86_64 stacks to 32 KiB / 16 KiB / 32 KiB as done for
KASAN. CONFIG_KMSAN and CONFIG_KASAN are mutually exclusive, so the two
orders cannot stack.

Fixes: 4ca8cc8d1bbe ("x86: kmsan: enable KMSAN builds for x86")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "kernel panic: corrupted stack end in
exit_to_user_mode_loop", which was found by our modified
syzkaller. The reproducer, kernel console output, and
kernel config file are available at Google Drive:
https://drive.google.com/drive/folders/1e9C8CJPhAHog2yzrehStEPcyEvfgZpF-?usp=sharing

 arch/x86/include/asm/page_64_types.h | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/page_64_types.h b/arch/x86/include/asm/page_64_types.h
index 7400dab373fe..355c1b0a1d73 100644
--- a/arch/x86/include/asm/page_64_types.h
+++ b/arch/x86/include/asm/page_64_types.h
@@ -12,13 +12,19 @@
 #define KASAN_STACK_ORDER 0
 #endif
 
-#define THREAD_SIZE_ORDER	(2 + KASAN_STACK_ORDER)
+#ifdef CONFIG_KMSAN
+#define KMSAN_STACK_ORDER 1
+#else
+#define KMSAN_STACK_ORDER 0
+#endif
+
+#define THREAD_SIZE_ORDER	(2 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define THREAD_SIZE  (PAGE_SIZE << THREAD_SIZE_ORDER)
 
-#define EXCEPTION_STACK_ORDER (1 + KASAN_STACK_ORDER)
+#define EXCEPTION_STACK_ORDER (1 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define EXCEPTION_STKSZ (PAGE_SIZE << EXCEPTION_STACK_ORDER)
 
-#define IRQ_STACK_ORDER (2 + KASAN_STACK_ORDER)
+#define IRQ_STACK_ORDER (2 + KASAN_STACK_ORDER + KMSAN_STACK_ORDER)
 #define IRQ_STACK_SIZE (PAGE_SIZE << IRQ_STACK_ORDER)
 
 /*

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

