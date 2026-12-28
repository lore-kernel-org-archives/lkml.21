Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447860;
	b=X4Dll2/EugBBpxzcP0PqXBC+zJsbj1qAh2xAg81SjB/+KcF2zTJcONNMWUnOGNCf+kRM
	 OvpghZ4H7vJfvTB3Mya0bTWtuleA4pk56KSz6CDoMjOYNUNCXBZHmh+5oKV6s46R++aEL
	 MrGB1uEMM9pFTjuOtaj5Q9vYUgwyC0ukKkmBfmmCrnXsmCUX2bxfmvXJxcrcEsbrHD7fY
	 3CTIa/6F38bThJ2Vop2eljOECGpEXNrcUhKKvf/nTcQ1M9LtloVQr8zECBYiPQXf5Ty7t
	 GuYepQD2SvRU8S2O8AgKM+PP3J3P5CzAKbh3BPgruZRrrCVxDnwOiWvnskhdXaOHs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ki4N9RxA+wCxq/ddkiW7vQmxkkHo5Bru7bRDNyLl3UQ=;
	b=HVN5dxjTOt4QmGPMZUZCwGbznoLSTQu0nV0XWj5CiILxsxg+wjyJIzg7KySDKYzYBAhF
	 E0PxSbpNoqvfXVzN7B8cLpIk0ZABVLfxIkz4nnHc226v84LQXA/jG7LUOWebIMTdgrAo3
	 UCHeYw5DbNfc99IlxxkXiKYo4Vm6IkQ7A7dcW0XYtPQAl1Vw4hYW+/PzWI2THy756q3+A
	 9rtGkLU9wgDQq0pttndF7FUXivb3vVP9hEgirIsSmwuWyqqN3+zYz1gxXQo/Pr2Srk7Ps
	 gTa3Tn23MPW0OvIanc0X2BeHiMwWLzdqojB4Ce5C1kJqhe+goQaj9q3KWTu/YQjeD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PwOKx1YK;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F153606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F153606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PwOKx1YK
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2035102a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447860; x=1799052660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ki4N9RxA+wCxq/ddkiW7vQmxkkHo5Bru7bRDNyLl3UQ=;
        b=PwOKx1YKAeZ4O8dwQh2vKvVEZ5A8eO8OuxK4hEjDPUA3lxKvfJi1po+NBA4AY5/pBH
         H1fflFnGAPiYJiM3hPKgQQlDkZVCfyCbfXSlyBdRHSVRX96k83jyajXlQXxX0owjx4HG
         oDDqi5Xs+Omrw/3lZKIabFKs/Ng8ite2nKh9x5DvgvYa3O5Lw5vDGc9hJV82KEAeqp1u
         4/WWxjwLm3OwG9qSM3LghmzyzkBMHHMjDCNxtrjKuQfSmgNWwrtBn8zYZcIhBS92Ktga
         fj1259KeZJvgd1SM1+OOqwW1San0jFBa9zbSm+s9E026qJHIkykNxADjcQ/CueK6OhMY
         dozw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447860; x=1799052660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ki4N9RxA+wCxq/ddkiW7vQmxkkHo5Bru7bRDNyLl3UQ=;
        b=unocFCU8JocetzKv3gojBcTnY+xSg/ffLz8NYKRbNBXKwkVoSdY6j2lIr4NvcdeU5W
         gunPvIjq0LyQSVIt7WSyQ2/ZKoURHZbwH9W0uKGzxYkNtcLSwPj6msdnI+FAv/3cNkej
         LxtQtFJlq7D2nyz3ay0ZIyOgUYgZ/eYwXPIOG12iWLXfU8kQJMsybjAgitT5/jTZV/HH
         Bse5ojcDI3peOvnMXGR2Oep8RYGJrQtxdaZfJSHqzw1n+FQcx2fyLaRiXHIf3pq7Wi4j
         LL1PJxdLIqfIAIvYnAbmGrqZuubI3LX+xHrR9lP/fvpvHjMAVrgGOk9LoSB3bvUfiVcJ
         T+Tg==
X-Forwarded-Encrypted: i=1; AL+hErGGX8g+fDTEGRHGOBVzVlmsKE0M8suPurCwJ079J3EPa0kCC/kk8iO6DQmCqHtntIbeAnq1+y690xDkEVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs1n+hJlndgNBoaeCXrjcF+T86+7qPOZKnhtLpcVgNB5OdriUU
	wD2BA3gmRbr/cjOgsZpYVDBYRtYSMVzKbAHu5K3FhjrsFBHXYGIuhl1UFuBm4cpAkik=
X-Gm-Gg: AZFdTZcRUTDeg4V2uqGC8kQQXoaxYB4NAdZ1sxbyJZspGI8IaACIXAL3rUVETYY/7zF
	nhYY+Ej2J/YzWMiCGaY8nfsaDtIEcMi1iXZ6T9hP1k0AViv1iCYblpyDsRdz1kzfmwzD0uvdzry
	7evFttBqu2kj5QkROzLJ16My5C5TRiEF6y5+YR3i6fU4kK1FY29n7PqemA5Vlfne6IHxK2otWOQ
	JxwPMjORVPI8yKPhFNru6oPtLFkvimb2+MezRMhe+e7kg/WWhSUFOSQvCd2DdaEJ/foYqLid6f6
	OV40CyVIa+vMrPKDjTcj8WJRnBYTZNbjIOEugW9sXe7Y/Nqu9MiaoRoaIxo9uT56ECCdn4GrVdx
	1H36wEywJjGeMQ3aU4VJNWCwn1rdhW/gqz8YHFs2O9FnW8fW9BvQmC7GkIZbA1RG8XvoeM2Hekq
	fCfDPjnDr38/5gBjWYtJ87aWou7Q5Od/S7OeYRJUWIgZWtt9wGU+plS5hVEdywKx0p4+jRwcp+6
	F43XM0MxS3b6w3DwC8Fr8hIoj+d+DptXcQSi+pYnT9PwCI4hhUtqttLEYkxtT8K0z7GNfXF3aV5
	WaXcqRXThClkZPW/i8eBoPgd3vnv5ASXVY8z4e/WujDGmSWvoI+FjlBYu4yJXm/IYZvtw3c1DLl
	BknNY2FW2cnb2L1NK8dPFyJFn
X-Received: by 2002:a05:6a21:8b08:b0:40a:50b4:2a4e with SMTP id adf61e73a8af0-430df0da772mr16175648637.34.1798447859663;
        Mon, 28 Dec 2026 00:50:59 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:59 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 5/5] lib/crypto: riscv/sha256: Use Zbb when vector SHA-2 is unavailable
Date: Mon, 28 Dec 2026 16:50:22 +0800
Message-ID: <20261228085016.2822-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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

SHA-256 uses fixed word rotates in both the message schedule and the
compression rounds.  When the CPU lacks vector SHA-2 or the caller
cannot use vector state, Zbb can still implement these rotates with
roriw.

Allow either CRYPTO_LIB_RISCV_VECTOR or CRYPTO_LIB_RISCV_ZBB to
enable CRYPTO_LIB_SHA256_ARCH on RV64.  Build the vector assembly
and the Zbb block loop independently so a scalar build needs no
vector crypto toolchain.  Share the round constants and keep the
message schedule wipe in the common block code.

Prefer the existing vector implementation when usable, then the
Zbb variant on CPUs with Zbb and Zkt, and otherwise fall back to
the generic code.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/crypto/Kconfig        |  3 +--
 lib/crypto/Makefile       |  7 ++++++-
 lib/crypto/riscv/sha256.h | 20 ++++++++++++++++++--
 lib/crypto/riscv/zbb.h    |  5 +++++
 lib/crypto/sha256.c       | 29 ++++++++++++++++++++++++-----
 5 files changed, 54 insertions(+), 10 deletions(-)

diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 3321e5ac6c49..7c4948e5f148 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -258,8 +258,7 @@ config CRYPTO_LIB_SHA256_ARCH
 	default y if ARM64
 	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
 	default y if PPC && SPE
-	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
-		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
+	default y if CRYPTO_LIB_RISCV_VECTOR || CRYPTO_LIB_RISCV_ZBB
 	default y if S390
 	default y if SPARC64
 	default y if X86_64
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 47fd17c441c6..5e9c399b549f 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -323,6 +323,11 @@ endif # CONFIG_CRYPTO_LIB_SHA1_ARCH
 
 obj-$(CONFIG_CRYPTO_LIB_SHA256) += libsha256.o
 libsha256-y := sha256.o
+libsha256-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/sha256-zbb.o
+CFLAGS_riscv/sha256-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/sha256-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/sha256-zbb.o: $(src)/sha256.c FORCE
+	$(call if_changed_rule,cc_o_c)
 ifeq ($(CONFIG_CRYPTO_LIB_SHA256_ARCH),y)
 CFLAGS_sha256.o += -I$(src)/$(SRCARCH)
 
@@ -340,7 +345,7 @@ $(obj)/arm64/sha256-core.S: $(src)/arm64/sha2-armv8.pl
 endif
 
 libsha256-$(CONFIG_PPC) += powerpc/sha256-spe-asm.o
-libsha256-$(CONFIG_RISCV) += riscv/sha256-riscv64-zvknha_or_zvknhb-zvkb.o
+libsha256-$(CONFIG_CRYPTO_LIB_RISCV_VECTOR) += riscv/sha256-riscv64-zvknha_or_zvknhb-zvkb.o
 libsha256-$(CONFIG_SPARC) += sparc/sha256_asm.o
 libsha256-$(CONFIG_X86) += x86/sha256-ssse3-asm.o \
 			   x86/sha256-avx2-asm.o \
diff --git a/lib/crypto/riscv/sha256.h b/lib/crypto/riscv/sha256.h
index 1def18b0a4fb..9d3951b68c6d 100644
--- a/lib/crypto/riscv/sha256.h
+++ b/lib/crypto/riscv/sha256.h
@@ -9,6 +9,11 @@
  * Author: Jerry Shih <jerry.shih@sifive.com>
  */
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+#include "zbb.h"
+#endif
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #include <asm/simd.h>
 #include <asm/vector.h>
 
@@ -17,19 +22,29 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_extensions);
 asmlinkage void
 sha256_transform_zvknha_or_zvknhb_zvkb(struct sha256_block_state *state,
 				       const u8 *data, size_t nblocks);
+#endif
 
 static void sha256_blocks(struct sha256_block_state *state,
 			  const u8 *data, size_t nblocks)
 {
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 	if (static_branch_likely(&have_extensions) && likely(may_use_simd())) {
 		kernel_vector_begin();
 		sha256_transform_zvknha_or_zvknhb_zvkb(state, data, nblocks);
 		kernel_vector_end();
-	} else {
-		sha256_blocks_generic(state, data, nblocks);
+		return;
+	}
+#endif
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+	if (riscv_use_zbb()) {
+		sha256_blocks_zbb(state, data, nblocks, sha256_K);
+		return;
 	}
+#endif
+	sha256_blocks_generic(state, data, nblocks);
 }
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_VECTOR
 #define sha256_mod_init_arch sha256_mod_init_arch
 static void sha256_mod_init_arch(void)
 {
@@ -40,3 +55,4 @@ static void sha256_mod_init_arch(void)
 	    riscv_vector_vlen() >= 128)
 		static_branch_enable(&have_extensions);
 }
+#endif
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
index 143a72f9787d..64c8eb123539 100644
--- a/lib/crypto/riscv/zbb.h
+++ b/lib/crypto/riscv/zbb.h
@@ -15,3 +15,8 @@ void chacha20_block_zbb(struct chacha_state *state, u8 *out);
 struct sha3_state;
 
 void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc);
+
+struct sha256_block_state;
+
+void sha256_blocks_zbb(struct sha256_block_state *state, const u8 *data,
+		       size_t nblocks, const u32 *k);
diff --git a/lib/crypto/sha256.c b/lib/crypto/sha256.c
index e8c346f563c5..2fd326d4d4ed 100644
--- a/lib/crypto/sha256.c
+++ b/lib/crypto/sha256.c
@@ -19,6 +19,9 @@
 #include <linux/wordpart.h>
 #include "fips-sha.h"
 
+#ifdef RISCV_ZBB_VARIANT
+#include "riscv/zbb.h"
+#else
 static const struct sha256_block_state sha224_iv = {
 	.h = {
 		SHA224_H0, SHA224_H1, SHA224_H2, SHA224_H3,
@@ -53,6 +56,7 @@ static const u32 sha256_K[64] = {
 	0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
 	0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
 };
+#endif
 
 #define Ch(x, y, z) ((z) ^ ((x) & ((y) ^ (z))))
 #define Maj(x, y, z) (((x) & (y)) | ((z) & ((x) | (y))))
@@ -74,14 +78,14 @@ static inline void BLEND_OP(int I, u32 *W)
 #define SHA256_ROUND(i, a, b, c, d, e, f, g, h)                    \
 	do {                                                       \
 		u32 t1, t2;                                        \
-		t1 = h + e1(e) + Ch(e, f, g) + sha256_K[i] + W[i]; \
+		t1 = h + e1(e) + Ch(e, f, g) + k[i] + W[i];        \
 		t2 = e0(a) + Maj(a, b, c);                         \
 		d += t1;                                           \
 		h = t1 + t2;                                       \
 	} while (0)
 
 static void sha256_block_generic(struct sha256_block_state *state,
-				 const u8 *input, u32 W[64])
+				 const u8 *input, u32 W[64], const u32 *k)
 {
 	u32 a, b, c, d, e, f, g, h;
 	int i;
@@ -143,19 +147,33 @@ static void sha256_block_generic(struct sha256_block_state *state,
 }
 
 static void __maybe_unused
-sha256_blocks_generic(struct sha256_block_state *state,
-		      const u8 *data, size_t nblocks)
+sha256_blocks_core(struct sha256_block_state *state, const u8 *data,
+		   size_t nblocks, const u32 *k)
 {
 	u32 W[64];
 
 	do {
-		sha256_block_generic(state, data, W);
+		sha256_block_generic(state, data, W, k);
 		data += SHA256_BLOCK_SIZE;
 	} while (--nblocks);
 
 	memzero_explicit(W, sizeof(W));
 }
 
+#ifdef RISCV_ZBB_VARIANT
+void sha256_blocks_zbb(struct sha256_block_state *state, const u8 *data,
+		       size_t nblocks, const u32 *k)
+{
+	sha256_blocks_core(state, data, nblocks, k);
+}
+#else
+static void __maybe_unused
+sha256_blocks_generic(struct sha256_block_state *state,
+		      const u8 *data, size_t nblocks)
+{
+	sha256_blocks_core(state, data, nblocks, sha256_K);
+}
+
 #if defined(CONFIG_CRYPTO_LIB_SHA256_ARCH) && !defined(__DISABLE_EXPORTS)
 #include "sha256.h" /* $(SRCARCH)/sha256.h */
 #else
@@ -513,3 +531,4 @@ module_exit(sha256_mod_exit);
 
 MODULE_DESCRIPTION("SHA-224, SHA-256, HMAC-SHA224, and HMAC-SHA256 library functions");
 MODULE_LICENSE("GPL");
+#endif /* !RISCV_ZBB_VARIANT */
