Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447843;
	b=V9nlfFKbsYZPKuyOGwdsiFwhanOlPjfucJAtUJ/bum9pIdT6ngwDCZvU7otZmX/Ds+Ng
	 JpWCtG10nOHAAxD+olVHZhGHxssd8g/Ze9Vl7UkXVweSbHLu9XX2r6S6HcwnbTrDIRzVM
	 69HLNh8a2rW+fhrk+gVWrjNlbTfihaJwkmKoI/EPVSjfbQeYVAeVigIvunEZr2z8s8ve4
	 bkViyMFPPiZyKtAVrtvBtljh6trzn7+tuMv6C4Kk7Qyu3DT5bVfYhd0O0ltKk3HuRGMDb
	 dRgFQLBXp2LIUHDHr0+KGngw/FLgzNyoZJcsCIa/hkP/2i8UBdUPBQMPRUJrqppFBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1t6k82KVPL4gpK/u3x0KHQ9uBnumvUIf/mqZaLPZ8l0=;
	b=iCvsgKYBCK+RwsA38TSzLJNx180gOyrJ79OuauqEp9tBCjiQ5Qv0nOsEsxBir8y34A/M
	 j7T0ORrb5MU6oofSprAP94G4Azo2w768EooAKj/JhOSX0URD62T7Ren9YFhOvQ8e5SBnC
	 flUdDETrboCFDyKuRGgwkEKA4aQYXugz3e4CVmHZK7wVhuzBt/BJw84vw9mI3E44gDnVx
	 dCxc0mfh8uFeQzFZMGy/5uXnS8hEDq8BwI0VMc9oePwwfOv/G+ifvVsY9EinCIu9HvM9A
	 zQH9MszXfB19AN3mxVyO3iOOV6MF6zqdBfJhL0c6TolfWUVj0E1hV+t4OHDcaPCyvWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=i87G7cfr;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DB7606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DB7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=i87G7cfr
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2776988a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447842; x=1799052642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1t6k82KVPL4gpK/u3x0KHQ9uBnumvUIf/mqZaLPZ8l0=;
        b=i87G7cfrIu6Y+F+C0rNKlnpHjG7fqj0PyIufJG8pi0/NN4kaIdSkRqwpTHiaMxMbmJ
         CjphzounMjDc1iS2lNpaVOjdOkBa94V0KchYTR44yF795JAfEEzhnMVumOrYU27Hmw8b
         leeBQSzK6KeINtksjlFXx322LIoUe8RkHANiA8rUGBuWG10tuPZX2p6hSLJJjy//1wAL
         mYkV/uJ2ysc5aE20TjkIP0zPFK5iJGPdIUnjNbLAGFrTYBR2L/QnYlbb5mAf1VwmKpbK
         9K+IvNNVj1ZFK7Bn8IORU0mI2c1xLMWDXHUre16puuGTNYIt2H06S5lWC1/cVro+JN+u
         ScSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447842; x=1799052642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1t6k82KVPL4gpK/u3x0KHQ9uBnumvUIf/mqZaLPZ8l0=;
        b=c6Buu3d2ASBF2pLzLo47NIRLfOtQcg9TSPpmmtDsnIzhh5aCN+ZZVmoL+JwPIoKPGE
         apqVfo+2hYMAt6wO4Yl+OxVDGEM8lUcqXMIGM0nnA3pngqli4/OfrfDt4x3v/80Co7u+
         d68AZ4h47c/lIdXzDNBw3Azonvv9k1EMNOkD//RrEz4K5HrRTsHUaZuG9EEHjCJLGOY6
         4qeoxjhXBcnFciT5G12pWTNDi+DmIBuGLETOBwIH91UFCQkJ/E6OEw2tTtT9h44UZHX3
         hY+YqEqpVZUmkF24qzx8mv8R9wdMYPzsVd4Qybpfz6ZpDJVXYoEfz2FcgpqeQ16fgKpP
         FTWA==
X-Forwarded-Encrypted: i=1; AL+hErGwzO53hg1PsWZj5iavpuA81ne6U1+RLaHg2w1MF9mLLvpY3eh0U7xrOsSwtivWS5hb7/ZMdIiuIVKIh+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbQEfXRf8EmuXlaf9XEr4KiYRsgGPRwFUo0NTc6dsWHsKMSMaW
	HKB78wvBEdRBex0rNYI81UR9Gav9Q1NwDpjDozj4CKxFVsynzBaKHj7vSrEvdQ0utOM=
X-Gm-Gg: AZFdTZc19y4gFfqZKLuHnJEjzwNoemegH+juTyDCYQD163CeWLCxodlMiWaM9K19d/m
	eoIhT8OMUSzrGRpJqxOLkB3kUD2xyD+YsnGWb6Mka5F9sMdZkMLR4byL4cTgHusAVtBweNW8qC5
	DNrc+9IyaPlOtIXNYwCRKzZlmGhVEKkaZ1G8rFIbML444LKL5Ofb4ju5yBhPZRNcWXDAhM6tjIG
	6AwxrVJ0x71C6j+bnxeZ7h4NF6/e2fKYO7RT27a71CwOsBnvQ5dBNuWWMNg/YDLF18aJqz/l7sw
	aIqtmtkW9CDS93ZrAwD6/RFpxijNOeFp0T0Q7vR4op+XxHKbqSbdCHcy6MNbDrAX8XOaEAEfUJi
	I+nEKeHFXVtBfjkeXbCchIlbsQXh91g1kXMmkXp7X5z3En0Ue2qBoeA1NEOM7bW/y/qyu1+6Nfr
	7hynOZcgneFKFHPF8pJVkJCwl5zSw3xJQhwNVYS2aDGNCH/OBWdgzTtFPrYGE5cb5+/DD8lTk9y
	mIvHKOnStr6+0Ih5MmtG1zz34zjKdYhfyK53imw4NYOgpL4S7Y2nxlKQlHvdaw6PdE8qsp2oFwV
	7FZAsLSiJGnlgakcOMvLgihbgDT/gVmINkTIscpflpzgY9d6vJDxcsJVMayLXTmTTE8Z6KTDzgc
	yU7e/E+5OL8yACbSGkGziwdLM
X-Received: by 2002:a05:6a20:3d07:b0:423:fc03:6a41 with SMTP id adf61e73a8af0-430dd12ba22mr18782190637.13.1798447841931;
        Mon, 28 Dec 2026 00:50:41 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:41 -0800 (PST)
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
Subject: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for single-block ChaCha20
Date: Mon, 28 Dec 2026 16:50:19 +0800
Message-ID: <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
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

The kernel RNG calls chacha20_block() directly.  It bypasses the
stream cipher implementation and needs the block function built in
even when CRYPTO_LIB_CHACHA is disabled or built as a module.

Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.

Compile the existing block code a second time with Zbb and a fixed
count of 20 rounds so the compiler can use roriw.  Exclude this
object from LTO and keep the dispatcher in the generic object.
Use the generic path until alternatives enable both Zbb and Zkt.

Add a KUnit test that compares the output and final state with
chacha_block_generic(), including counter wrap.  Offset the output
by one byte from a four-byte boundary to exercise unaligned stores.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 include/crypto/chacha.h           |  5 +++
 lib/crypto/Kconfig                |  4 +++
 lib/crypto/Makefile               |  5 +++
 lib/crypto/chacha-block-generic.c | 51 +++++++++++++++++++++++--------
 lib/crypto/riscv/zbb.h            | 13 ++++++++
 lib/crypto/tests/chacha_kunit.c   | 19 ++++++++++++
 6 files changed, 85 insertions(+), 12 deletions(-)
 create mode 100644 lib/crypto/riscv/zbb.h

diff --git a/include/crypto/chacha.h b/include/crypto/chacha.h
index 80b0c337b99e..e4e25539e876 100644
--- a/include/crypto/chacha.h
+++ b/include/crypto/chacha.h
@@ -40,11 +40,16 @@ struct chacha_state {
 
 void chacha_block_generic(struct chacha_state *state,
 			  u8 out[at_least CHACHA_BLOCK_SIZE], int nrounds);
+
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+void chacha20_block(struct chacha_state *state, u8 out[at_least CHACHA_BLOCK_SIZE]);
+#else
 static inline void chacha20_block(struct chacha_state *state,
 				  u8 out[at_least CHACHA_BLOCK_SIZE])
 {
 	chacha_block_generic(state, out, 20);
 }
+#endif
 
 void hchacha_block_generic(const struct chacha_state *state,
 			   u32 out[at_least HCHACHA_OUT_WORDS], int nrounds);
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 1a5ca6409756..99bddf3b2806 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -6,6 +6,10 @@ config CRYPTO_HASH_INFO
 config CRYPTO_LIB_UTILS
 	tristate
 
+# chacha20_block() is built in even when the stream cipher is a module.
+config CRYPTO_LIB_RISCV_ZBB
+	def_bool RISCV && 64BIT && RISCV_ISA_ZBB && TOOLCHAIN_HAS_ZBB && !KMSAN
+
 config CRYPTO_LIB_AES
 	tristate
 	# Select dependencies of modes that are part of libaes.
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index ccd702f58f3d..1ef622fa85ee 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -141,6 +141,11 @@ endif
 
 # chacha20_block() is used by the /dev/random driver which is always builtin
 obj-y += chacha-block-generic.o
+obj-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/chacha20-zbb.o
+CFLAGS_riscv/chacha20-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/chacha20-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/chacha20-zbb.o: $(src)/chacha-block-generic.c FORCE
+	$(call if_changed_rule,cc_o_c)
 
 obj-$(CONFIG_CRYPTO_LIB_CHACHA) += libchacha.o
 libchacha-y := chacha.o
diff --git a/lib/crypto/chacha-block-generic.c b/lib/crypto/chacha-block-generic.c
index 4a6d627580cb..d5304bcb5ab4 100644
--- a/lib/crypto/chacha-block-generic.c
+++ b/lib/crypto/chacha-block-generic.c
@@ -12,6 +12,9 @@
 #include <linux/kernel.h>
 #include <linux/string.h>
 #include <linux/unaligned.h>
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+#include "riscv/zbb.h"
+#endif
 
 static void chacha_permute(struct chacha_state *state, int nrounds)
 {
@@ -64,18 +67,8 @@ static void chacha_permute(struct chacha_state *state, int nrounds)
 	}
 }
 
-/**
- * chacha_block_generic - generate one keystream block and increment block counter
- * @state: input state matrix
- * @out: output keystream block
- * @nrounds: number of rounds (20 or 12; 20 is recommended)
- *
- * This is the ChaCha core, a function from 64-byte strings to 64-byte strings.
- * The caller has already converted the endianness of the input.  This function
- * also handles incrementing the block counter in the input matrix.
- */
-void chacha_block_generic(struct chacha_state *state,
-			  u8 out[CHACHA_BLOCK_SIZE], int nrounds)
+static void chacha_block_core(struct chacha_state *state,
+			      u8 out[CHACHA_BLOCK_SIZE], int nrounds)
 {
 	struct chacha_state permuted_state = *state;
 	int i;
@@ -90,8 +83,41 @@ void chacha_block_generic(struct chacha_state *state,
 
 	chacha_zeroize_state(&permuted_state);
 }
+
+#ifdef RISCV_ZBB_VARIANT
+void chacha20_block_zbb(struct chacha_state *state, u8 *out)
+{
+	chacha_block_core(state, out, 20);
+}
+#else
+/**
+ * chacha_block_generic - generate one keystream block and increment block counter
+ * @state: input state matrix
+ * @out: output keystream block
+ * @nrounds: number of rounds (20 or 12; 20 is recommended)
+ *
+ * This is the ChaCha core, a function from 64-byte strings to 64-byte strings.
+ * The caller has already converted the endianness of the input.  This function
+ * also handles incrementing the block counter in the input matrix.
+ */
+void chacha_block_generic(struct chacha_state *state,
+			  u8 out[CHACHA_BLOCK_SIZE], int nrounds)
+{
+	chacha_block_core(state, out, nrounds);
+}
 EXPORT_SYMBOL(chacha_block_generic);
 
+#ifdef CONFIG_CRYPTO_LIB_RISCV_ZBB
+void chacha20_block(struct chacha_state *state, u8 out[CHACHA_BLOCK_SIZE])
+{
+	if (riscv_use_zbb())
+		chacha20_block_zbb(state, out);
+	else
+		chacha_block_generic(state, out, 20);
+}
+EXPORT_SYMBOL(chacha20_block);
+#endif
+
 /**
  * hchacha_block_generic - abbreviated ChaCha core, for XChaCha
  * @state: input state matrix
@@ -116,3 +142,4 @@ void hchacha_block_generic(const struct chacha_state *state,
 	chacha_zeroize_state(&permuted_state);
 }
 EXPORT_SYMBOL(hchacha_block_generic);
+#endif /* !RISCV_ZBB_VARIANT */
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
new file mode 100644
index 000000000000..aa4b56afcbad
--- /dev/null
+++ b/lib/crypto/riscv/zbb.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include <asm/cpufeature.h>
+
+/* Unpatched alternatives select the generic path during early boot. */
+static __always_inline bool riscv_use_zbb(void)
+{
+	return riscv_has_extension_likely(RISCV_ISA_EXT_ZBB) &&
+	       riscv_has_extension_likely(RISCV_ISA_EXT_ZKT);
+}
+
+struct chacha_state;
+
+void chacha20_block_zbb(struct chacha_state *state, u8 *out);
diff --git a/lib/crypto/tests/chacha_kunit.c b/lib/crypto/tests/chacha_kunit.c
index 2e002e46976e..00cfb782cead 100644
--- a/lib/crypto/tests/chacha_kunit.c
+++ b/lib/crypto/tests/chacha_kunit.c
@@ -252,7 +252,26 @@ static void benchmark_chacha(struct kunit *test)
 	}
 }
 
+static void test_chacha20_block(struct kunit *test)
+{
+	struct chacha_state state, ref;
+	u8 out[CHACHA_BLOCK_SIZE + 1] __aligned(4);
+	u8 expected[CHACHA_BLOCK_SIZE];
+
+	for (int i = 0; i < 64; i++) {
+		rand_state(&state);
+		if (i == 0)
+			state.x[12] = U32_MAX;
+		ref = state;
+		chacha_block_generic(&ref, expected, 20);
+		chacha20_block(&state, out + 1);
+		KUNIT_ASSERT_MEMEQ(test, expected, out + 1, sizeof(expected));
+		KUNIT_ASSERT_MEMEQ(test, &ref, &state, sizeof(ref));
+	}
+}
+
 static struct kunit_case chacha_test_cases[] = {
+	KUNIT_CASE(test_chacha20_block),
 	KUNIT_CASE(test_chacha_rfc7539),
 	KUNIT_CASE(test_chacha_all_lengths),
 	KUNIT_CASE(test_chacha_random),
