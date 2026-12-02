Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207068;
	b=zZTsm0dtGWTnjya4MSCzsgQ7DCJhRTNP5eW+NIsMMUx6bIe/lA5z7cSkzlSZlCLfDOIf
	 Sq0awEXZ7NmpXDWxEe6tB+qbPV8DmkFtNAUzrHB3hrIlg+BK6Q67Y4HfhuBzF5SfwzcCl
	 VlOgKvODFROGNEqP+gjHrJKBfddbMSvzT2v5wbCpRHlf/LVCPvVCYOA65pIxQ036gl27N
	 0wMEzku3WP4rwCG5xvKxiFbGlgBay6TVvExTMM1eJUxdZ78we1dAjqtA+WbN/8LcCi61O
	 G6RCjkyybAdXQp4E+jmQVVpuyA0CKoyyELK0y9IGkxRj2mYiXajgCyxdvPqq7usNBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2EYZkK7Jd8UxxqE0y+Ia1/77zKfsArDSYKweE0ZSIvM=;
	b=DpksQL8rV8PBJia+MCEwkLYbKge9P4nW8orjNHnTLIVRDLNs5wlQtBCc3gEF2RxqqLvW
	 o5sMlINR4ot6D540hYqpewY3+5DREvR8Q9TU9qOdqBu+dEXzgQ9yZvI0p7QUDbUqXFioe
	 AvmlBX1WFSXLwF7h6Ac/LHyiq/at6TWBXIJNj2AZnLpyD4dBkj68n3Xq2abkGY+bkeAP/
	 si+7tQBsJ7r9kFwn0Zn659gL9EYiZYpZIGPcWwigPJpc/7TkXYZIBRXqLlrYhX77APXA0
	 lkWio90sQW16SpznrXTh2GwUiek3dhaE/nku1YXomxKyYIlBXKUjYHtifl3lORd0LCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NmcXbhT;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E90F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E90F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NmcXbhT
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b51284667cso748364a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207068; x=1796811868; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2EYZkK7Jd8UxxqE0y+Ia1/77zKfsArDSYKweE0ZSIvM=;
        b=0NmcXbhTs0yHafJOujsxL+EL8FMyLyPoHdxLaz0eXctp3Z12HIFUoazMP81DdPv1m+
         N3aunNdjaq3VQPuHWxSkIVazf583Y1pJxx0lcNJBWxE1NAPEn49XDcxa+rbTwQzyOU9W
         EWZ5YurC5YssLaclrThhAfE4VpBh1OA6GgiHu34euShk2RocUozxtkEJhxefFlPle+vi
         IsiE4tTM80zRGt1yEbagY8My0EYUwptzMDhQJX2wCNxGeiZWZJ57pqY/RS7ZvknIR/W+
         gbtQUG6cetUCaB6osi99VvcTjrCsrJ8tFu26SIACTvTBW98x1UKhQ4uIooaEfTQPMiFP
         80PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207068; x=1796811868;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2EYZkK7Jd8UxxqE0y+Ia1/77zKfsArDSYKweE0ZSIvM=;
        b=iK80XBeKSn8Oj6o4NH42TEnI904dwLfcsO4Fhdfwck/O//Izaee+u+8y2PhLm6bFaF
         Tt4WeYrBMQqTa4wOm2l3UjLZT/KBLdJu5UyTVVOm1dar0IKTJXutnTAoKUweREivgIO4
         WaJFtW4nbK7ExD5KGeYP1mty8lorjocjTVpCntD+Nq8s5zV7juFElvRmVlw2OK/6Idaf
         xijZhdhIe8Md4YIeXv15B6yTjZ7rmFdwx4b05J1KMo76OKuvmj6ZT7Dm17HYCvJiow7A
         +n97F6vNLmirKFLPxIinv9cQqxnj8BMUpa8Ide5wzsUi8zNGTM6X9zZJDyIgh35q7Nwp
         aSjw==
X-Gm-Message-State: APuU4Z+3Gyk1oYlgAYXGb3zvrLHdyjKhBgf17ldnkTeKQRj4xLcKCoHM
	hpVr81zgTqVAJUFRzOMZ6YUGpdQ3VA0JEMloib/RPiCr8i9yfQ/UGOmy
X-Gm-Gg: AZFdTZdtWqg7vNKqGc09axgZShIaKcW/ruYu28SbcNT8HF9NII+mkJXphok2XBfoh1t
	Q9nRm2rtgrZ/TN8T9v8UZygeUi+F3TrA2CdE6paIiWAWQKa6Uxw3IvA2vDdmWvhuzTgrHSeMSRk
	h64zFmIP3+t1NteFnCBOp6Zj5z2JnLrLpHKP9RXAA/cNYe/HO+uWcID1S4bIQ6sweI5Bn8J9taN
	Ytt1zbnXu0aT7xlZK+LYc0b4MARdkYi4KxlhmaBIkyholKJh41sTEvHhpj0IhdqlBD/Z893iQU3
	Eob/DWSpShKSM5DqL2U2j8IXxiNglNltHkV4/VE5d1YwBhoyfO9xHlz2AEuxsMZquuwLBkmhZ0K
	DwJaredSKypWsvLbRNmXcOb1cqmnsb+j3w9GpmUZyYGtzgQFK1RWg+cgJxs+5cnxbyFC7T/5N4B
	1Lt6mxrVZqh4ihsFt4y5UvWbXA9J7hS/6VaxDtGxD3mk0CfHDzbQwwW11loBMv7AMxer5nMaE5c
	BTsmPhfmcLmrUwC2rNnT/7FWEUFzscGufN2rcDZR5yAlOWUqf3MgMtcLSifYVih2Eniv6I6CWOQ
	I44JrT3xOYqYsuSe4UdT9mEPqmjCfzZy0H0yO5u1xvCvgYjHdhWpWXnHdG0=
X-Received: by 2002:a17:90b:2f8f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b41c94b39dmr64484571a91.5.1796207067378;
        Wed, 02 Dec 2026 02:24:27 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm62190052a91.4.2026.12.02.02.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:26 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Wed, 02 Dec 2026 19:24:19 +0900
Subject: [PATCH] lib/tests: extend KUnit test for bitops with hweight APIs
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
Message-Id: <20261202-bitops-hweight-v1-1-d0232905d1c0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf62gQ7TwKtEia8zZVGhUIN096
 B3gNVQpKhWBGopcWnXfEMgbwpynbRWrCwKBHfeeHduo535Um2/RNZ82um6K7BN7ZhjCUSTp84f
 D+L4fI7lH+GAAAAA=
X-Change-ID: 20261202-bitops-hweight-b04ab21f2122
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: linux-kernel@vger.kernel.org, Yury Norov <ynorov@nvidia.com>, 
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796207065; l=8204;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=LZNm9cgtlaUbIPRfAkMHgH5tZOZ+omI3fRkqJ+mHxmo=;
 b=Qe+w98eLAN0XyQFU2ETQl5sshcaP4RpY4b2KNlgBCdGlrMlgnm62JWjxTaBLtJdTGgU7VahqV
 v+Nxf3GxBkGB8YJAhk0Fhana080o4gOyr4zSc4wg8Fn18YLTqIFGNoB
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Extend the bitops KUnit test suite to cover the Hamming weight APIs:

 - hweight8() (exhaustive over all 256 u8 values)
 - hweight16(), hweight32(), hweight64(), and hweight_long()
   (boundary patterns, single-bit and inverted single-bit sweeps)
 - compile-time constant evaluation via hweightN() and HWEIGHT*()

Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
architecture/software implementation is exercised rather than folded
into the compile-time constant path.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'

Sample KUnit output:

    [PASSED] test_hweight8
    [PASSED] test_hweight16
    [PASSED] test_hweight32
    [PASSED] test_hweight64
    [PASSED] test_hweight_long
    [PASSED] test_hweight_const
    ===================== [PASSED] bitops ======================
    Testing complete. Ran 40 tests: passed: 40

Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
commit message; all changes were reviewed, verified, and signed off by
the submitter.
---
 lib/tests/bitops_kunit.c | 219 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 219 insertions(+)

diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
index 7fd9d697f131..d2d906c4d240 100644
--- a/lib/tests/bitops_kunit.c
+++ b/lib/tests/bitops_kunit.c
@@ -179,6 +179,219 @@ static void test_get_count_order_long(struct kunit *test)
 }
 #endif
 
+static unsigned int reference_hweight64(u64 val)
+{
+	unsigned int count = 0;
+
+	while (val) {
+		count += val & 1;
+		val >>= 1;
+	}
+
+	return count;
+}
+
+static void test_hweight8(struct kunit *test)
+{
+	unsigned int i;
+
+	for (i = 0; i <= U8_MAX; i++) {
+		u8 val = i;
+
+		OPTIMIZER_HIDE_VAR(val);
+		KUNIT_EXPECT_EQ(test, hweight8(val), reference_hweight64(i));
+	}
+}
+
+static void test_hweight16(struct kunit *test)
+{
+	static const struct {
+		u16 val;
+		unsigned int expected;
+	} cases[] = {
+		{ 0x0000, 0 },
+		{ 0x0001, 1 },
+		{ 0x8000, 1 },
+		{ 0x00ff, 8 },
+		{ 0xff00, 8 },
+		{ 0x5555, 8 },
+		{ 0xaaaa, 8 },
+		{ 0x0f0f, 8 },
+		{ 0x1234, 5 },
+		{ U16_MAX, 16 },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u16 val = cases[i].val;
+
+		OPTIMIZER_HIDE_VAR(val);
+		KUNIT_EXPECT_EQ(test, hweight16(val), cases[i].expected);
+	}
+
+	for (i = 0; i < 16; i++) {
+		u16 single = BIT(i);
+		u16 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, hweight16(single), 1);
+		KUNIT_EXPECT_EQ(test, hweight16(inverted), 15);
+	}
+}
+
+static void test_hweight32(struct kunit *test)
+{
+	static const struct {
+		u32 val;
+		unsigned int expected;
+	} cases[] = {
+		{ 0x00000000U, 0 },
+		{ 0x00000001U, 1 },
+		{ 0x80000000U, 1 },
+		{ 0x0000ffffU, 16 },
+		{ 0xffff0000U, 16 },
+		{ 0x55555555U, 16 },
+		{ 0xaaaaaaaaU, 16 },
+		{ 0x12345678U, 13 },
+		{ U32_MAX, 32 },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u32 val = cases[i].val;
+
+		OPTIMIZER_HIDE_VAR(val);
+		KUNIT_EXPECT_EQ(test, hweight32(val), cases[i].expected);
+	}
+
+	for (i = 0; i < 32; i++) {
+		u32 single = BIT(i);
+		u32 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, hweight32(single), 1);
+		KUNIT_EXPECT_EQ(test, hweight32(inverted), 31);
+	}
+}
+
+static void test_hweight64(struct kunit *test)
+{
+	static const struct {
+		u64 val;
+		unsigned int expected;
+	} cases[] = {
+		{ 0x0000000000000000ULL, 0 },
+		{ 0x0000000000000001ULL, 1 },
+		{ 0x0000000080000000ULL, 1 },
+		{ 0x0000000100000000ULL, 1 },
+		{ 0x8000000000000000ULL, 1 },
+		{ 0x00000000ffffffffULL, 32 },
+		{ 0xffffffff00000000ULL, 32 },
+		{ 0x5555555555555555ULL, 32 },
+		{ 0xaaaaaaaaaaaaaaaaULL, 32 },
+		{ 0x0123456789abcdefULL, 32 },
+		{ U64_MAX, 64 },
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		u64 val = cases[i].val;
+
+		OPTIMIZER_HIDE_VAR(val);
+		KUNIT_EXPECT_EQ(test, hweight64(val), cases[i].expected);
+	}
+
+	for (i = 0; i < 64; i++) {
+		u64 single = BIT_ULL(i);
+		u64 inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, hweight64(single), 1);
+		KUNIT_EXPECT_EQ(test, hweight64(inverted), 63);
+	}
+}
+
+static void test_hweight_long(struct kunit *test)
+{
+	const unsigned long alt_low = ~0UL / 3;		/* 0x5555... */
+	const unsigned long alt_high = alt_low << 1;	/* 0xaaaa... */
+	const unsigned long half_mask = GENMASK(BITS_PER_LONG / 2 - 1, 0);
+	unsigned long val;
+	unsigned int i;
+
+	val = 0UL;
+	OPTIMIZER_HIDE_VAR(val);
+	KUNIT_EXPECT_EQ(test, hweight_long(val), 0UL);
+
+	val = ~0UL;
+	OPTIMIZER_HIDE_VAR(val);
+	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)BITS_PER_LONG);
+
+	val = alt_low;
+	OPTIMIZER_HIDE_VAR(val);
+	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
+
+	val = alt_high;
+	OPTIMIZER_HIDE_VAR(val);
+	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
+
+	val = half_mask;
+	OPTIMIZER_HIDE_VAR(val);
+	KUNIT_EXPECT_EQ(test, hweight_long(val), (unsigned long)(BITS_PER_LONG / 2));
+
+	for (i = 0; i < BITS_PER_LONG; i++) {
+		unsigned long single = BIT(i);
+		unsigned long inverted = ~single;
+
+		OPTIMIZER_HIDE_VAR(single);
+		OPTIMIZER_HIDE_VAR(inverted);
+		KUNIT_EXPECT_EQ(test, hweight_long(single), 1UL);
+		KUNIT_EXPECT_EQ(test, hweight_long(inverted),
+				(unsigned long)(BITS_PER_LONG - 1));
+	}
+}
+
+static void test_hweight_const(struct kunit *test)
+{
+	static_assert(HWEIGHT8(0x00) == 0);
+	static_assert(HWEIGHT8(0xa5) == 4);
+	static_assert(HWEIGHT8(0xff) == 8);
+	static_assert(HWEIGHT16(0x0000) == 0);
+	static_assert(HWEIGHT16(0x5a5a) == 8);
+	static_assert(HWEIGHT16(0xffff) == 16);
+	static_assert(HWEIGHT32(0x00000000U) == 0);
+	static_assert(HWEIGHT32(0x12345678U) == 13);
+	static_assert(HWEIGHT32(0xffffffffU) == 32);
+	static_assert(HWEIGHT64(0x0000000000000000ULL) == 0);
+	static_assert(HWEIGHT64(0x0123456789abcdefULL) == 32);
+	static_assert(HWEIGHT64(0xffffffffffffffffULL) == 64);
+	static_assert(HWEIGHT(0x0123456789abcdefULL) == 32);
+
+	KUNIT_EXPECT_EQ(test, hweight8(0x00), 0U);
+	KUNIT_EXPECT_EQ(test, hweight8(0xa5), 4U);
+	KUNIT_EXPECT_EQ(test, hweight8(0xff), 8U);
+	KUNIT_EXPECT_EQ(test, HWEIGHT8(0xa5), 4U);
+
+	KUNIT_EXPECT_EQ(test, hweight16(0x0000), 0U);
+	KUNIT_EXPECT_EQ(test, hweight16(0x5a5a), 8U);
+	KUNIT_EXPECT_EQ(test, hweight16(0xffff), 16U);
+	KUNIT_EXPECT_EQ(test, HWEIGHT16(0x5a5a), 8U);
+
+	KUNIT_EXPECT_EQ(test, hweight32(0x00000000U), 0U);
+	KUNIT_EXPECT_EQ(test, hweight32(0x12345678U), 13U);
+	KUNIT_EXPECT_EQ(test, hweight32(0xffffffffU), 32U);
+	KUNIT_EXPECT_EQ(test, HWEIGHT32(0x12345678U), 13U);
+
+	KUNIT_EXPECT_EQ(test, hweight64(0x0000000000000000ULL), 0UL);
+	KUNIT_EXPECT_EQ(test, hweight64(0x0123456789abcdefULL), 32UL);
+	KUNIT_EXPECT_EQ(test, hweight64(0xffffffffffffffffULL), 64UL);
+	KUNIT_EXPECT_EQ(test, HWEIGHT64(0x0123456789abcdefULL), 32U);
+	KUNIT_EXPECT_EQ(test, HWEIGHT(0x0123456789abcdefULL), 32U);
+}
+
 static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
 	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
@@ -188,6 +401,12 @@ static struct kunit_case bitops_test_cases[] = {
 #ifdef CONFIG_64BIT
 	KUNIT_CASE_PARAM(test_get_count_order_long, order_long_gen_params),
 #endif
+	KUNIT_CASE(test_hweight8),
+	KUNIT_CASE(test_hweight16),
+	KUNIT_CASE(test_hweight32),
+	KUNIT_CASE(test_hweight64),
+	KUNIT_CASE(test_hweight_long),
+	KUNIT_CASE(test_hweight_const),
 	{},
 };
 

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261202-bitops-hweight-b04ab21f2122

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

