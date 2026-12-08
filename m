Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701486;
	b=mHyw69L5ZhWXQQi3DdyzwQxuX+gMZ6VCScEI/tyjyEtTzMmmKORvtO2Pqb6N+Zn0tyX1
	 LiNudXIMYGxVpUeLykd5hYsHsJwzhQ3YLcf3zdU0Rg9yRj10D1sNxrVHsxfAv2ih95gZ2
	 wcakv3PzgKdMn7YdB2nhQFC8HzHW9eagaYXyVQishDIIL35uoW93Zhk0+OaIssx8Xv3kJ
	 n5zfyZUoa1ja1VD09Z9QUhwJ2nZfdkPiYuQKdUhkTRVWDWCRdwCxEcQ0EmGcNKP2VKpxN
	 +KRn2qjxRRwRgDSG+/odRbCBqzdqCoU6Gm+xrLldPLDVV9k+LJdQlCkw5sa26V9gC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ywTA1zbzZfrudVP//Yp3GDFKXAsN7tmveQxu1PowSHg=;
	b=zS1WGuPRS1gYprE2BoudqX8HoiAQIY8E3UwLK6J27m3nuTW9XccfIo7ZNiwc/mLtFC8E
	 xNka99zRcoVyHM4H8NKilBmcEZi4Q9YeZc8vE7XdL7NDTzRKDV4fTY/bCf7ZsNyDdcEA+
	 hXg4N6cYl3td/ZevQSB9hoF+6Q9RcteCxk/6v3rj1A0fvk+qOn0YJks6/4xksjyaJLcbb
	 m/WgvHUXEPAqMjnTZYsL07NIZcFu6ZT3/6OCnVf3bzwcIydZJe/+17Y6dFnHR37TvUpT7
	 fy/YbO+PjoB7IbVdhbOSYbZJpLxpm181PTtJaZ7fT50IonyJwiukqiARgz2o/6LPqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWX6po7v;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AD5606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWX6po7v
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f083477981so2916685ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701485; x=1797306285; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ywTA1zbzZfrudVP//Yp3GDFKXAsN7tmveQxu1PowSHg=;
        b=eWX6po7vE9ZTLLS9E8+IZVJOK+7TjdmuWTrrd/ZH1t+YX7zWqKVRDKhWa4iFENk4wu
         +L4LChk3KQ39FjeboxiroyH6rX7k1/984+m4bie1/bpzqyM0zUvU72qoLjFV4EdIYe+4
         leM9YqCQkLqqIC/jRqpg5dVsJodqTymR8YUDTHUGXtGNqeXKoTL6Tvkj7F9juwK7xjqB
         CEJJsmpzfSK6uIvT8XKfKuOunny4a+lg36RAGcJlE9jM8IsBny7hudTGMCARmNKDIQUU
         qrj701XmL0VGOByPrJAymgZc9x1A7+ewbVnJm3x2S/hKOeo7JA1e9Vo2kHL5u4GKw6fR
         oOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701485; x=1797306285;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ywTA1zbzZfrudVP//Yp3GDFKXAsN7tmveQxu1PowSHg=;
        b=rVWy3Ie4KCj7TyAirGrH76nSXZBbTO5DP0xLVGEzzpxui03Acd/887EVfg0E/jxwha
         TFSNtb/w9/Js0LjbM3GRgM+jFoWtiuJIAI7/VOJ8xxK7SlwYSLiuRFxvrxZyLo54ahz8
         9Pc8ei0eWhZr37b2o4yLu4Ulh8PH4OyXP1Bl/YXYviGlU8Ozg/dXBvnlFJv7MzIq8FjU
         9hS4eqAF4++Cz1m9xJfV6Ts8dAti+Wo2TMEi28Ihy+qWalp+wMR68XKh1Zwxlrgimd7K
         eDb4rrBND8MxaEU1Hj5+b64OUxNSlyUCF144u6sOfavqyX18HP83MTAb5J95FxFk++qg
         Y/8g==
X-Forwarded-Encrypted: i=1; AL+hErFhNPtvfZkE3IeyO/tb9jrEyjBNTcmrrTXl06Q5TVU/OI0AFdMha7z/+US2CHW0lxowB8HLvctxShKo8mA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKaMpUILxcUKntF+6Jl3I05xIguwWn7sIBXwBVOcmWOIDjweHe
	ZFIh18Tr7VGRONKWbwObZpYwvYKHqnabGmjAZ3Rd7qVb0Y34H5iTL9l/JHinmg==
X-Gm-Gg: AZFdTZftapZacvx/lR/J+796GaoPiXTbYcavzeeI6k/msC8e/N/yJZ4kWoq8xU3gvcV
	DTOHTmCcvx7R9Y4XO2NlGTkHKU8B9McPM4dFWPSmXlt1Nxs5Xxk9MSrMiZhQz5aQGx+GyR81ioo
	dlBIHyMOL++TvyV03NpGxuj0p9OmrtCGnYowaUuJsLSkNEwUI6mPB9uW5TlKS41Yp6Iag7FUwMn
	3lCPgSAIibNalvH7WuSEjyZ0YDI3sOQcnhmjqeGIbxr37IJ0iiDE7PQmT+6AdGz9Y1l4I17lywU
	H/inrarNgSpda7LWmQgj0jrUIPk5L6rtLp5SJJnVAdB6ysftSinsnXIerhG3UAEDmlB+LJVZGdJ
	WBCAPxVoKKKF6z8xTa+keEtTXXzkk6uezIYxN0aJbJ+wWk6xkSZGPUyjnHcbPYJlDV8RA0W6cyj
	2nF2Yr6MgsuhLlLlDf8XjUT6pSQhP9ErK1MJIW36ECRkmlaq7ENSgwOKp2pYtYl4Fq8ogdU6pfS
	opWFazoEF2V+ZdT48dClnsLbWoZNLWrR8pxAhKFTLQkX8y+Mk13Z8naS8HvGlgHcdtLxvKg9kd2
	h9caGgtB1lBG+hZaVxGltu8RTjpGjCurgKlQ
X-Received: by 2002:a17:903:4687:b0:2f0:7707:227c with SMTP id d9443c01a7336-2f1e8497582mr170755155ad.4.1796701485008;
        Mon, 07 Dec 2026 19:44:45 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm59052645ad.39.2026.12.07.19.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:44:44 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Tue, 08 Dec 2026 12:44:32 +0900
Subject: [PATCH v4] lib/tests: extend KUnit test for bitops with bitrev
 APIs
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-bitrev-kunit-v4-1-8b2a0b9f1498@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMQQ6CMBBA0as0s2YMHQoFVt7DuCh00IkKpmCjM
 dzdyIpg3P7k/TeMHIRHqNUbAkcZZeihViZR0J5df2IUD7UCSqnQlObYyBQ44uXRy4Spczk5y75
 sCBIF98CdPJfd4ZgoOMs4DeG13KP+1j+jqFFjVzZWU1FpTs3+dHNy3bXDDb6jSGtcbDChxsrnX
 ZG1OVn7g7M1thucoUZv2NjK+LZsqjWe5/kDh/VjLCIBAAA=
X-Change-ID: 20261205-bitrev-kunit-0aa52a7ed8b2
To: Andrew Morton <akpm@linux-foundation.org>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: Yury Norov <ynorov@nvidia.com>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796701483; l=8209;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=32D1EJYI5yj+LGSCvDJbcqfWt/Oy76OY9ZoAF0PB7fI=;
 b=z0ZBlhMUHSpBm7v9hjYRWgqFQZWzPlmtSQh24rx53KYoV1ETWJTuz6rc6oYlmJMqDI3MkAEAW
 IPOwqBOBe3AD/8DmBdS7gtf0q8Gf/NCDVS5M8N6Ngpc3SyqJMSabA7N
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Extend the bitops KUnit test suite (lib/tests/bitops_kunit.c) to cover
the bit reversal APIs in include/linux/bitrev.h, guarded by
CONFIG_BITREVERSE:

 - bitrev8() (exhaustive over all 256 u8 values plus involution check)
 - bitrev16(), bitrev32(), and bitrev8x4() (boundary patterns,
   involution checks, and single-bit / inverted single-bit sweeps)
 - compile-time constant evaluation via BUILD_BUG_ON()

Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
architecture/generic table implementation is exercised rather than
folded into the compile-time constant path.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_BITREVERSE=y \
    --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'

Sample KUnit output:

    [PASSED] test_bitrev8
    [PASSED] test_bitrev16
    [PASSED] test_bitrev32
    [PASSED] test_bitrev8x4
    [PASSED] test_bitrev_const
    ===================== [PASSED] bitops ======================
    Testing complete. Ran 45 tests: passed: 45

Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
commit message; all changes were reviewed, verified, and signed off by 
the submitter.
---
Changes in v4:
- Drop 'select BITREVERSE' from BITOPS_KUNIT and guard the bitrev test
  block with #ifdef CONFIG_BITREVERSE instead (suggested by Yury Norov).
- Rebase onto bitmap-for-next (6de46ada1e65).
- Link to v3: https://lore.kernel.org/r/20261207-bitrev-kunit-v3-1-d4e4794dc8b9@gmail.com

Changes in v3:
- Add inverted single-bit sweep to test_bitrev8x4() to match the commit
  message (missed in v2; reported by Yury Norov).
- Drop redundant KUNIT_EXPECT_EQ() calls in test_bitrev_const() that
  repeated the preceding BUILD_BUG_ON() checks (suggested by Yury Norov).
- Link to v2: https://lore.kernel.org/r/20261206-bitrev-kunit-v2-1-9d5f63c52774@gmail.com

Changes in v2:
- Merge the bitrev tests into lib/tests/bitops_kunit.c and have
  BITOPS_KUNIT select BITREVERSE instead of adding a separate
  bitrev_kunit.c module (suggested by Yury Norov).
- Link to v1: https://lore.kernel.org/r/20261205-bitrev-kunit-v1-1-f8b712691e04@gmail.com
---
 lib/tests/bitops_kunit.c | 193 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 193 insertions(+)

diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
index d2d906c4d240..a414597e113f 100644
--- a/lib/tests/bitops_kunit.c
+++ b/lib/tests/bitops_kunit.c
@@ -5,6 +5,11 @@
  */
 
 #include <linux/bitops.h>
+#ifdef CONFIG_BITREVERSE
+#include <linux/bitrev.h>
+#include <linux/build_bug.h>
+#include <linux/limits.h>
+#endif
 #include <linux/module.h>
 #include <kunit/test.h>
 
@@ -392,6 +397,187 @@ static void test_hweight_const(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, HWEIGHT(0x0123456789abcdefULL), 32U);
 }
 
+#ifdef CONFIG_BITREVERSE
+static u32 reference_bitrev(u32 val, unsigned int bits)
+{
+	u32 res = 0;
+	unsigned int i;
+
+	for (i = 0; i < bits; i++) {
+		res = (res << 1) | (val & 1U);
+		val >>= 1;
+	}
+
+	return res;
+}
+
+static void test_bitrev8(struct kunit *test)
+{
+	unsigned int i;
+
+	for (i = 0; i <= U8_MAX; i++) {
+		u8 val = i;
+		u8 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev8(val);
+		KUNIT_EXPECT_EQ(test, rev, (u8)reference_bitrev(i, 8));
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev8(rev), (u8)i);
+	}
+}
+
+static void test_bitrev16(struct kunit *test)
+{
+	static const struct {
+		u16 val;
+		u16 expected;
+	} cases[] = {
+		{ 0x0000, 0x0000 },
+		{ 0x0001, 0x8000 },
+		{ 0x8000, 0x0001 },
+		{ 0x00ff, 0xff00 },
+		{ 0xff00, 0x00ff },
+		{ 0x5555, 0xaaaa },
+		{ 0xaaaa, 0x5555 },
+		{ 0x0f0f, 0xf0f0 },
+		{ 0x1234, 0x2c48 },
+		{ U16_MAX, U16_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u16 val = cases[i].val;
+		u16 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev16(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev16(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 16; i++) {
+		u16 single = BIT(i);
+		u16 expected = BIT(15 - i);
+		u16 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, bitrev16(single), expected);
+		KUNIT_EXPECT_EQ(test, bitrev16(inverted), (u16)~expected);
+	}
+}
+
+static void test_bitrev32(struct kunit *test)
+{
+	static const struct {
+		u32 val;
+		u32 expected;
+	} cases[] = {
+		{ 0x00000000U, 0x00000000U },
+		{ 0x00000001U, 0x80000000U },
+		{ 0x80000000U, 0x00000001U },
+		{ 0x0000ffffU, 0xffff0000U },
+		{ 0xffff0000U, 0x0000ffffU },
+		{ 0x55555555U, 0xaaaaaaaaU },
+		{ 0xaaaaaaaaU, 0x55555555U },
+		{ 0x12345678U, 0x1e6a2c48U },
+		{ U32_MAX, U32_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u32 val = cases[i].val;
+		u32 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev32(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev32(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 32; i++) {
+		u32 single = BIT(i);
+		u32 expected = BIT(31 - i);
+		u32 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, bitrev32(single), expected);
+		KUNIT_EXPECT_EQ(test, bitrev32(inverted), ~expected);
+	}
+}
+
+static void test_bitrev8x4(struct kunit *test)
+{
+	static const struct {
+		u32 val;
+		u32 expected;
+	} cases[] = {
+		{ 0x00000000U, 0x00000000U },
+		{ 0x01020408U, 0x80402010U },
+		{ 0x80402010U, 0x01020408U },
+		{ 0x55555555U, 0xaaaaaaaaU },
+		{ 0xaaaaaaaaU, 0x55555555U },
+		{ 0x0f0f0f0fU, 0xf0f0f0f0U },
+		{ 0x12345678U, 0x482c6a1eU },
+		{ U32_MAX, U32_MAX },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u32 val = cases[i].val;
+		u32 rev;
+
+		OPTIMIZER_HIDE_VAR(val);
+		rev = bitrev8x4(val);
+		KUNIT_EXPECT_EQ(test, rev, cases[i].expected);
+
+		OPTIMIZER_HIDE_VAR(rev);
+		KUNIT_EXPECT_EQ(test, bitrev8x4(rev), cases[i].val);
+	}
+
+	for (i = 0; i < 32; i++) {
+		unsigned int byte_shift = (i / 8) * 8;
+		unsigned int bit_in_byte = i % 8;
+		u32 single = BIT(i);
+		u32 expected = BIT(byte_shift + (7 - bit_in_byte));
+		u32 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, bitrev8x4(single), expected);
+		KUNIT_EXPECT_EQ(test, bitrev8x4(inverted), ~expected);
+	}
+}
+
+static void test_bitrev_const(struct kunit *test)
+{
+	BUILD_BUG_ON(bitrev8(0x00) != 0x00);
+	BUILD_BUG_ON(bitrev8(0x01) != 0x80);
+	BUILD_BUG_ON(bitrev8(0xa5) != 0xa5);
+	BUILD_BUG_ON(bitrev8(0x12) != 0x48);
+	BUILD_BUG_ON(bitrev8(0xff) != 0xff);
+
+	BUILD_BUG_ON(bitrev16(0x0000) != 0x0000);
+	BUILD_BUG_ON(bitrev16(0x1234) != 0x2c48);
+	BUILD_BUG_ON(bitrev16(0xffff) != 0xffff);
+
+	BUILD_BUG_ON(bitrev32(0x00000000U) != 0x00000000U);
+	BUILD_BUG_ON(bitrev32(0x12345678U) != 0x1e6a2c48U);
+	BUILD_BUG_ON(bitrev32(0xffffffffU) != 0xffffffffU);
+
+	BUILD_BUG_ON(bitrev8x4(0x00000000U) != 0x00000000U);
+	BUILD_BUG_ON(bitrev8x4(0x12345678U) != 0x482c6a1eU);
+	BUILD_BUG_ON(bitrev8x4(0xffffffffU) != 0xffffffffU);
+}
+#endif
+
 static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
 	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
@@ -407,6 +593,13 @@ static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE(test_hweight64),
 	KUNIT_CASE(test_hweight_long),
 	KUNIT_CASE(test_hweight_const),
+#ifdef CONFIG_BITREVERSE
+	KUNIT_CASE(test_bitrev8),
+	KUNIT_CASE(test_bitrev16),
+	KUNIT_CASE(test_bitrev32),
+	KUNIT_CASE(test_bitrev8x4),
+	KUNIT_CASE(test_bitrev_const),
+#endif
 	{},
 };
 

---
base-commit: 6de46ada1e657ef47098933a6a2c73dd6a9abcb3
change-id: 20261205-bitrev-kunit-0aa52a7ed8b2

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

