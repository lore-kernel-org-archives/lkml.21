Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174418;
	b=ZxfCWUdhRmRSGwmp74Kp0/FSuRWJD1Iaj++xsqGnUG8AdrmtWcIqGzAmjDNotpKwu0Ry
	 TmdHG3uC/hX4KPWA5jnOsqprQkNwOlhjrCuVCiRjqOYpL1DZPn03Kjq7rN6w6m5wjMKBq
	 ml+Lnxgy8bWrQRzXp92KJr7zMVm5Id2LUIaLSRHnU4YwSYJtAziWa2540pDTbwTUL6U3O
	 FTNlOjEy3YAWqwTM2XLk3Yhsz4cRjJlgfqxutm44NaOtRvhwC9SW2Ub26cNvTMi9cAHEb
	 zJIWIyIz3GJz+QLWYidZoRprNy6JgGGD0yXv52PjexWSNb97xodvnUsa7P4fCDPQ7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WH5E0xbBjC1g95jpN0TYZC2rVAHrGd2SdZ011LyL8F8=;
	b=MEEz3sxGZFlic9cegeafUeLk394ot3QJPXt8Nzj4HD5Nm56NZCHW5ZK52x0g0C/+/YuE
	 Q8SHjnilksVi58Y9Z4RZPIwztp0RWa6HAGmt3Xi6xd8o1In4cUVRzrERXvFHvc1W3Njow
	 6O7Pum9Cm6FcLJJ3jkouyLpv7t3zL8HINl4EUt8YyHfuree8uKzI0ETlPhBmgIi69Mxi/
	 ImfwWeyjZGRVeIizHOLOdKE8uflF/l9hGv78T1Op1/Q/s2wLvkTY1aEVefP2HR4uRohAx
	 SngCKO0i/znIJ38SUou3BBOCxoMmzZUaC1+Ntb98raRpzRBZ18qduPxy66mnx6P1Y4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gfOSeDLi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E678606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E678606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gfOSeDLi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5593231eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174417; x=1798779217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WH5E0xbBjC1g95jpN0TYZC2rVAHrGd2SdZ011LyL8F8=;
        b=gfOSeDLij2jBHvlRcjuW+DaZ4tfMWOwrrs1x0zSSMA+mnEiCHH0Z/n+Eh8mkWathXl
         h6G2P19x2KeMZdiFIQZg33fu5XOxzAD5gqk2Ss/co2xLYEZDmrvbVq1gydjYbssk7XkQ
         7bgYwcU1qUDseUTUW75kQ91bnMwNJUhtHZcgj7iPD5245RN8jQLUcUjkx8EbjFwx8eDO
         vOS61UjShRuGeJgHVZNMyyB7XOc89aRrKQxXqqi5AsPreCc/xDJKijCsI1QPcNZjlofi
         kFok4FdlTXVmdl4CV51VYLyt8fB0jV4A1B46f+eRegmvPBafH51pIV/c9aQh9PFlMrAD
         Nn8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174417; x=1798779217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WH5E0xbBjC1g95jpN0TYZC2rVAHrGd2SdZ011LyL8F8=;
        b=hAm4SrIBA3yoPLboE+65MiXUGfLvuEaiK7hJ7JKHQ+goUM7g0x3jZIy0YTzzkd3KD1
         97xZdsE0z11haH7C66Boi8zEnNY0WTRtK5L/AIez6MtpaclKrQq9+n7h6sjjibGOv/yj
         Sq3TgI6/VXS4uo52W2SErgBsqA2W27RiYLhTIz+msyKeksElb6yIYpKj/nx2v/gslvOl
         JrKQAMsfWaN1fYv4gzLmOyEzLajq5CfZSnqgVkmbI4h/X+fVJnb8SUPI+tSqfkg2lwr2
         PX1mtB94FUcHLBD4HiCtA6OXDH3qdItz6pZ6WpRm5Z9BsUSs+CBgFd0pnbmAc7aM3qpQ
         CoNA==
X-Forwarded-Encrypted: i=1; AL+hErH1p6YLvncLeMB/hwvWKuYBl3tlC25HtZ15Mn2UTE3jF/dIk9dCG5Uaq9e/W3wvnOVNypborT3mTSBq8ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ95GZa+kNNHLDJrI8Xv7Vz/UMXQoeWdG5antdZouaW7pg/EuT
	HA6WfxPapVDAxvkO18X6mCeVSlUEaYSna/UWSCEkhsgXEq6v50wOMF0f2Lfgm9w3QTc=
X-Gm-Gg: AZFdTZd+VoNrrVoJ+cf9JfOIgi0Wiw0CmFnO+wGhjDHiPkrOVy7wcOjm5283FkkHBu7
	4Hw9wOVhXL4plwsMlF2kd07FnE4qMvqdoum6OVbzLIQ6QwGScVcKbVs5CkwMNzi39i7NH6rq6aY
	iReYU39FKIxOhwBycdjYmNNMn7OVAtbdu7dSBGVq4UUkJL+Xq0MssWZaewjxOjn1j41X/wsXc+P
	YQ12F0M4cC8rF97eNNxAyhTEw3DfzLzvlzzQqyWu961cqOQjGgSR8PIP74A87ThQkq8zm1CIAf1
	TJuKOa3Dc+Vj10ZuyiMbyEJA/VuUyb7P+OcNj3uSiqeF/5apXAZVexhpBjqdGKQ0XSDFUw3qirZ
	l21gNnkwnIGOxP9ZSfOmLpJ4DExSrYpR0kPFRFItttImbgh99ck5n7BHE6GfQ4YvArwx5plHWBB
	7gqXMVIP+d36Z99aT65P7j16cmYe7QSzEHfIGZznRNPcTwr5P1p2lYR1oYE/g6cOpVN7YOlr3G1
	vzdATbDgjjqXptGgxHSuz9LFtb6C7NmAeEPEyB9/tz3OywVqnPTxeRosXHTkl3B1K9C6ddx4nPu
	K6MDRe2o02uMKrlb2j3DWJwkoxg1GgEnKyiG6alAqnBqW6Bkb0x3D46mdZHk203Ne216+khV680
	bdN2DEMnAG1lm/oc=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr14111466eec.2.1798174417348;
        Thu, 24 Dec 2026 20:53:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 4/4] riscv: lib: Optimize strchr() and strrchr() with Zbb
Date: Fri, 25 Dec 2026 12:53:09 +0800
Message-Id: <20261225045309.91635-5-cuiyunhui@bytedance.com>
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

Use a Zbb word scan in strchr() for aligned inputs and in strrchr()
after a bytewise alignment prefix. On RV64, misses on aligned
64-byte and 1 KiB strings took about 80% less time in strchr() and
about 85% less time in strrchr().

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/lib/strchr.S  | 57 +++++++++++++++++++++++++--
 arch/riscv/lib/strrchr.S | 83 ++++++++++++++++++++++++++++++++++++++--
 2 files changed, 133 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/lib/strchr.S b/arch/riscv/lib/strchr.S
index 48c3a9da53e3f..2c596a81b0038 100644
--- a/arch/riscv/lib/strchr.S
+++ b/arch/riscv/lib/strchr.S
@@ -5,7 +5,9 @@
  */
 
 #include <linux/linkage.h>
+#include <asm/alternative-macros.h>
 #include <asm/asm.h>
+#include <asm/hwcap.h>
 
 /* char *strchr(const char *s, int c) */
 SYM_FUNC_START(strchr)
@@ -16,11 +18,20 @@ SYM_FUNC_START(strchr)
 	 *
 	 * Returns
 	 *   a0 - Address of first occurrence of 'c' or 0
-	 *
-	 * Clobbers
-	 *   t0
 	 */
 	andi	a1, a1, 0xff
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	/* A match in the first byte needs no word setup. */
+	lbu	t0, 0(a0)
+	beq	t0, a1, 2f
+	beqz	t0, .Lstrchr_miss
+	andi	t1, a0, SZREG-1
+	bnez	t1, .Lstrchr_byte_next
+	ALTERNATIVE("nop", "j .Lstrchr_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+.Lstrchr_byte_next:
+	addi	a0, a0, 1
+#endif
 1:
 	lbu	t0, 0(a0)
 	beq	t0, a1, 2f
@@ -29,6 +40,46 @@ SYM_FUNC_START(strchr)
 	li	a0, 0
 2:
 	ret
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lstrchr_zbb:
+#ifdef CONFIG_64BIT
+	li	t2, 0x0101010101010101
+#else
+	li	t2, 0x01010101
+#endif
+	mul	t2, a1, t2
+	li	t3, -1
+
+	/* Stop at the first matching byte or NUL. */
+	.p2align 3
+.Lstrchr_words:
+	REG_L	t0, 0(a0)
+	xor	t1, t0, t2
+	orc.b	t1, t1
+	orc.b	t0, t0
+	and	t1, t1, t0
+	bne	t1, t3, .Lstrchr_match
+	addi	a0, a0, SZREG
+	j	.Lstrchr_words
+.Lstrchr_match:
+	not	t1, t1
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t1, t1
+#else
+	ctz	t1, t1
+#endif
+	srli	t1, t1, 3
+	add	a0, a0, t1
+	lbu	t0, 0(a0)
+	beq	t0, a1, 2b
+.Lstrchr_miss:
+	li	a0, 0
+	ret
+	.option pop
+#endif
 SYM_FUNC_END(strchr)
 
 SYM_FUNC_ALIAS_WEAK(__pi_strchr, strchr)
diff --git a/arch/riscv/lib/strrchr.S b/arch/riscv/lib/strrchr.S
index ac58b20ca21d1..a9c8adff0538b 100644
--- a/arch/riscv/lib/strrchr.S
+++ b/arch/riscv/lib/strrchr.S
@@ -5,22 +5,25 @@
  */
 
 #include <linux/linkage.h>
+#include <asm/alternative-macros.h>
 #include <asm/asm.h>
+#include <asm/hwcap.h>
 
 /* char *strrchr(const char *s, int c) */
 SYM_FUNC_START(strrchr)
 	/*
 	 * Parameters
 	 *	a0 - The string to be searched
-	 *	a1 - The character to seaerch for
+	 *	a1 - The character to search for
 	 *
 	 * Returns
 	 *	a0 - Address of last occurrence of 'c' or 0
-	 *
-	 * Clobbers
-	 *	t0, t1
 	 */
 	andi	a1, a1, 0xff
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	ALTERNATIVE("nop", "j .Lstrrchr_zbb", 0, RISCV_ISA_EXT_ZBB,
+		    CONFIG_RISCV_ISA_ZBB)
+#endif
 	mv	t1, a0
 	li	a0, 0
 1:
@@ -31,6 +34,78 @@ SYM_FUNC_START(strrchr)
 	addi	t1, t1, 1
 	bnez	t0, 1b
 	ret
+
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+	.option push
+	.option arch,+zbb
+.Lstrrchr_zbb:
+	li	a2, 0
+	addi	t1, a0, SZREG-1
+	andi	t1, t1, -SZREG
+	beq	a0, t1, .Lstrrchr_setup
+.Lstrrchr_prefix:
+	lbu	t0, 0(a0)
+	bne	t0, a1, 3f
+	mv	a2, a0
+3:
+	beqz	t0, .Lstrrchr_return
+	addi	a0, a0, 1
+	bne	a0, t1, .Lstrrchr_prefix
+.Lstrrchr_setup:
+#ifdef CONFIG_64BIT
+	li	t2, 0x0101010101010101
+#else
+	li	t2, 0x01010101
+#endif
+	mul	t2, a1, t2
+	li	t6, SZREG-1
+
+	.p2align 3
+.Lstrrchr_words:
+	REG_L	t0, 0(a0)
+	xor	t1, t0, t2
+	orc.b	t1, t1
+	orc.b	t3, t0
+	not	t1, t1
+	not	t3, t3
+	bnez	t3, .Lstrrchr_end
+	beqz	t1, .Lstrrchr_next
+.Lstrrchr_record:
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	ctz	t1, t1
+#else
+	clz	t1, t1
+#endif
+	srli	t1, t1, 3
+	sub	t1, t6, t1
+	add	a2, a0, t1
+	bnez	t3, .Lstrrchr_return
+.Lstrrchr_next:
+	addi	a0, a0, SZREG
+	j	.Lstrrchr_words
+
+.Lstrrchr_end:
+	/* Ignore matches after the first NUL in the final word. */
+	li	t4, -1
+#ifdef CONFIG_CPU_BIG_ENDIAN
+	clz	t0, t3
+	srl	t4, t4, t0
+#else
+	ctz	t0, t3
+	sll	t4, t4, t0
+#endif
+	beqz	a1, .Lstrrchr_nul
+	andn	t1, t1, t4
+	bnez	t1, .Lstrrchr_record
+.Lstrrchr_return:
+	mv	a0, a2
+	ret
+.Lstrrchr_nul:
+	srli	t0, t0, 3
+	add	a0, a0, t0
+	ret
+	.option pop
+#endif
 SYM_FUNC_END(strrchr)
 
 SYM_FUNC_ALIAS_WEAK(__pi_strrchr, strrchr)
-- 
2.39.2 (Apple Git-143)

