Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174412;
	b=hiaX/LYojc1jwxASxxlf1G5fTwZGZCcg4je4YvCuys4At9iqdTk6ILy9WLIwXf0Yus2O
	 TCKArpokT8PeEw2hMrF7iNbE3Mci/ast81GBvJB+54m6IO+2KfnxBrlOVNIy3AzmGTgNG
	 rCYgLllCSpaw5sXs8ooOUr8DCqS5mIj+jfRhzQvl0xhZ23lE80XuYYJ2XYdUcyKrdmsGY
	 uS4OteLO96wCK+epVir+e73uJjgQ4rzqmbySd40VL6zIxDeu48m+sqi8bCm65/RDfKz9W
	 DmicPG65YWYCaiH5z4p/ZbpBEiCCMnZpDUo7N+SfekCNgQravjmXfQZmbojbr1r2msQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pg0P+pG1Mgne0jbLPrff4Horek+mIFwWP5P34utVIvg=;
	b=N9YWYgit23VuIUBpZu6ZIvjgc+/jUGymnAgD0VOQnpAVSKF4pG64smzH6WULr7SWXxXv
	 nNuD/t6YXNm7qH3HJN5WyAPd1WLSkD9YRC5U/V0F0+7Uf1IFkenuwn1Da+nUcDez7S758
	 gz/Sys4YifGq4yzZd/DYNUVq7/VrTxOOdmYToJwYdV2YyJhREtPCsPKIFTX07sG5hsNNL
	 n0fPlu1McOsomKhuonQ9G4dKiEH2bTtzVOMLaLvHLchF4ivDl3PQqF1Yo0ru2ndTVNc6V
	 3EThiYM7OH2QBznMN2lTgUt60YtJL6kyFMCQCNXiubWDcYQYcGsjguOxZ69aD1n7e6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bWGICyDH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2244606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2244606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bWGICyDH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so3977589eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174411; x=1798779211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg0P+pG1Mgne0jbLPrff4Horek+mIFwWP5P34utVIvg=;
        b=bWGICyDHiknBH/4ttvTXuFegv587urJmrQUEzu6qGrItekwGGI5/pN8QNJ0Agw9lda
         XYEB83i+K/PoY9i1Tl8ezUzviMhkPgc7YKgGWr/8u2u49XEs+EXE6VoqYlHlKxiAD8FP
         VUowkLY2T63y9QtHa2KdrrCE8D2xB9jwOl4PxvfdTvfKlVWWp46acQ8jBgPGaPZXCU8X
         myRICQ7asSzFHPtyyNhqwnppnk1bUdS5UF+9QdPyTdR/8V9F/8V1fOlQF1LnAwEyQWoB
         b1/DLjpDnNKvXBYBz8gUYmqZi/VGWmNIDX5Go6iRc1WFMhUQiS2RIeK+k2pmdwstUUhn
         DOXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174411; x=1798779211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pg0P+pG1Mgne0jbLPrff4Horek+mIFwWP5P34utVIvg=;
        b=S9pMVfIjYjyGeZIBVmQLdrIW2jW8s3DYD9eGld1yqd6Py3XiUQzjQrh8HJKbNqnsdQ
         d+ozm25IJqZFNJhiQyGc2H2ovF5MO4toLzt/sKr6P0o5WmWZHb+UVsIgXU0ttK7H4WfA
         Cox6XC0UWAnlwribdoHiARDC5DRqse9AZm44QW6P79lU4YIs9YWjNpso7sKK5adHqc3/
         Zde3bhO7EZfuJhYcnNLTxj1yq0yZKDlOUFIK5T+lzk6D4jBsdR0MlFa7jEv/XmW/ffQJ
         SeEKD30DoHc4sEiO3ed6K4JuJb9q1bdSNzH+mq6x6qtkNDI52SP7jAWY73czciX94h2c
         B5Mw==
X-Forwarded-Encrypted: i=1; AL+hErGlhJqxNzjfZhzGaSk778z9FAkKgzfekBI5UWTmghTDapgl8hvHsnPXiIe5Bd8l/DF/mnw21gpZv99D4d4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0hoPhsBj2nvGTt2zrUY/KqMoWfvQUJeGiKpZEbFfX0kunA5eO
	QLHdNzTAb5b9fLFzycjN8ZqO6oan1yPhBvvGx8ueMXKlzxcpvCfhxL9BqLRBcvc3J+w=
X-Gm-Gg: AZFdTZe1Rmv2eZ4Rn/om5bX7lW9c97nzrMJPfpJJIcR6Fn3TX0kNAXyy8maqWOt/tml
	TJKO5JtqEitUJroJcR7QmOnFeiMDzrN6umHv2qLt7XmgA1TR0ATpQEWiOzhM9TEdiGsRa3zI8pD
	BRVUdL1eF73krPWDbHQGwZ72u5+sEYueWgb15wuJJIvCKBvBc6rJbNsrBrNEBOHVxlLAMipfRXW
	sqksGtOvwzRHPEnbnKXOpRKAAg/HuvRS4693PMzLho2xilRJ6MQgiVlN6V3WFVipGHZYPw0lB2n
	kXzHhIluFdWY1A/vT3+ny8yblP/7Gk+jZXjoa8eostmszvpRKn31VQ//DZuJeaAVAfBvocVLW3e
	DQYHPpJj01MJtpitHRrSlMutdBxLM5Fd9yp1EZhIvycMT6snnF0OuK12YEAvX1tXSAhEr0p5ucc
	PuOwy4D7eW+6WBdXgkKoGkWNYJj7NSwtOXA/5gLBihpUYTuh3wyMjmFNEbTQPl93Kqd2zPLZJQL
	xt7Zez2aIaVn7iQ/CTaRT3DAas7Ra0Uxx9TfrOx0hzwP6wxZe5Wnv/alSmfnZqbb/N0p6teTnzq
	S8EZOsYCRA6pSI67u8eGghx+lYcCpxXD8l1Tk8yddfUdmLwcgMZl254DBVwAOfOCkP6Q6jWZWZJ
	TciXjFw0HhVcDoEIK8f1/5IrF9xehiacRMYI=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr16228885eec.27.1798174410899;
        Thu, 24 Dec 2026 20:53:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:30 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 2/4] riscv: lib: Implement memcmp() in RV64 assembly
Date: Fri, 25 Dec 2026 12:53:07 +0800
Message-Id: <20261225045309.91635-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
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

Add an RV64 memcmp() that compares two words at a time and uses
Zbb to speed up mismatch handling when available. In a
BPF_MAP_LOOKUP_ELEM benchmark, lookup time for 1 KiB keys fell by
about 28% with this patch.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/string.h |   5 ++
 arch/riscv/lib/Makefile         |   1 +
 arch/riscv/lib/memcmp.S         | 101 ++++++++++++++++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 arch/riscv/lib/memcmp.S

diff --git a/arch/riscv/include/asm/string.h b/arch/riscv/include/asm/string.h
index 6d50bec9d5684..e119cbf281bbf 100644
--- a/arch/riscv/include/asm/string.h
+++ b/arch/riscv/include/asm/string.h
@@ -26,6 +26,11 @@ extern asmlinkage void *__memmove(void *, const void *, size_t);
 extern asmlinkage void *memchr(const void *, int, size_t);
 #endif
 
+#if defined(CONFIG_64BIT) && !defined(__DISABLE_EXPORTS)
+#define __HAVE_ARCH_MEMCMP
+extern asmlinkage int memcmp(const void *, const void *, size_t);
+#endif
+
 #define __HAVE_ARCH_STRCMP
 extern asmlinkage int strcmp(const char *cs, const char *ct);
 
diff --git a/arch/riscv/lib/Makefile b/arch/riscv/lib/Makefile
index 288a70a14bad0..a94357d5d2ae7 100644
--- a/arch/riscv/lib/Makefile
+++ b/arch/riscv/lib/Makefile
@@ -7,6 +7,7 @@ ifeq ($(CONFIG_KASAN_GENERIC)$(CONFIG_KASAN_SW_TAGS),)
 ifeq ($(CONFIG_RISCV_ISA_ZBB)$(CONFIG_TOOLCHAIN_HAS_ZBB),yy)
 lib-y			+= memchr.o
 endif
+lib-$(CONFIG_64BIT)	+= memcmp.o
 lib-y			+= strcmp.o
 lib-y			+= strlen.o
 lib-y			+= strncmp.o
diff --git a/arch/riscv/lib/memcmp.S b/arch/riscv/lib/memcmp.S
new file mode 100644
index 0000000000000..d77e189f61922
--- /dev/null
+++ b/arch/riscv/lib/memcmp.S
@@ -0,0 +1,101 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <linux/linkage.h>
+#include <asm/alternative-macros.h>
+#include <asm/hwcap.h>
+
+/* int memcmp(const void *s1, const void *s2, size_t n) */
+SYM_FUNC_START(memcmp)
+	li	t0, 8
+	bltu	a2, t0, .Lbytes
+
+#ifndef CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS
+	/* Align both pointers when their offsets within a word match. */
+	andi	t0, a0, 7
+	andi	t1, a1, 7
+	bne	t0, t1, .Lbytes
+	beqz	t0, .Lwords
+	li	t1, 8
+	sub	t0, t1, t0
+	sub	a2, a2, t0
+.Lprefix:
+	lbu	t1, 0(a0)
+	lbu	t2, 0(a1)
+	bne	t1, t2, .Lbyte_diff
+	addi	a0, a0, 1
+	addi	a1, a1, 1
+	addi	t0, t0, -1
+	bnez	t0, .Lprefix
+#endif
+
+.Lwords:
+	srli	a3, a2, 4
+	andi	a2, a2, 15
+	beqz	a3, .Ltail
+.Lword_loop:
+	ld	a4, 0(a0)
+	ld	a5, 0(a1)
+	bne	a4, a5, .Lword_diff
+	ld	a4, 8(a0)
+	ld	a5, 8(a1)
+	bne	a4, a5, .Lsecond_word_diff
+	addi	a0, a0, 16
+	addi	a1, a1, 16
+	addi	a3, a3, -1
+	bnez	a3, .Lword_loop
+
+.Ltail:
+	li	t4, 8
+	bltu	a2, t4, .Lbytes
+	ld	a4, 0(a0)
+	ld	a5, 0(a1)
+	bne	a4, a5, .Lword_diff
+	addi	a0, a0, 8
+	addi	a1, a1, 8
+	addi	a2, a2, -8
+
+.Lbytes:
+	beqz	a2, .Lequal
+.Lbyte_loop:
+	lbu	t1, 0(a0)
+	lbu	t2, 0(a1)
+	bne	t1, t2, .Lbyte_diff
+	addi	a0, a0, 1
+	addi	a1, a1, 1
+	addi	a2, a2, -1
+	bnez	a2, .Lbyte_loop
+.Lequal:
+	li	a0, 0
+	ret
+.Lbyte_diff:
+	sub	a0, t1, t2
+	ret
+
+.Lsecond_word_diff:
+	addi	a0, a0, 8
+	addi	a1, a1, 8
+.Lword_diff:
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	ALTERNATIVE("nop", "j .Lword_diff_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+#endif
+	li	a2, 8
+	j	.Lbyte_loop
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lword_diff_zbb:
+	/* Put the earliest byte at the most significant end for SLTU. */
+#ifndef CONFIG_CPU_BIG_ENDIAN
+	rev8	a4, a4
+	rev8	a5, a5
+#endif
+	sltu	a0, a4, a5
+	neg	a0, a0
+	ori	a0, a0, 1
+	ret
+	.option pop
+#endif
+SYM_FUNC_END(memcmp)
+EXPORT_SYMBOL(memcmp)
-- 
2.39.2 (Apple Git-143)

