Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620990;
	b=WGYIf6J+TIPQKzLdqFEm4wQQ6bg5UGGo8ap7IpOlchAVqSz6+KAakSIKKEbn6xTFr0Eh
	 46MuMybHycfSnBQERv/yUjgz/hS6hBv5JilJOad0epIUJsq+y9stTBgkg+DoNPPlJLgtw
	 An5tfigj9YTDPvXX4dh7k7TEtiscTJtbqEyykUrBUr4M/iJDeRdagaywYV7ZUuDMYIDUi
	 RgaDQIflErABNonuRfl+uvEk2RBgDkk27gZ7WxzvUB2ABu6mHtBwh55jKKIuWxQnqWSjg
	 phr+h/PdLemW6nCFz0mYNPL3ZmAAdg/HKt16iqtMaNHAS44BcyQDVfWS8H8pisYhvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9Z86GH2A0j/kER9bZOgvh4a8vgGb0OK1tONKbA54KAw=;
	b=HQEEy2bOHD+9kVtYpZKwaTbjjx86IeSodBkc+P3S8YqiJZstpu0WUvY3qaNIxFekqmxd
	 T7IttTB25JxbXX6aUcTPUxpS6VpqU9bsoH/0Tgv+/sX//kCMqWnb+ElpoZn4CQEJ10akI
	 K8rneiwpMyDhtRh11QFCR0ORRumK+v4+eZVXdj+w9jkdnic2EAjP+fsdHKX+HNohd1m9g
	 5tHKbHBTDNnYlqPCvkicNxP0YjFjO4eqjfs4EBbckvDjy+Rw5eiAZAnxQgEnGns7I+Fjm
	 m3tMAis87VsReDoX8JmLK/ndTsqft6VAhUJL2iTgd8JBYmm1YXBlHOuWwzgmgczYjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ML/qvpYq";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7CC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ML/qvpYq
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so405053a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620989; x=1797225789; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Z86GH2A0j/kER9bZOgvh4a8vgGb0OK1tONKbA54KAw=;
        b=ML/qvpYqv7AMVp+qSx5+7J9JY+a3hJ+nwwEW1PVxhCd951+DJyYgmjPUv1O+5cEHxp
         xR3Z0hHKbMKdALl/nN4hIYKFpr5oyT7J7NEAHD6d/TZw1ZWuY7pIqZaoNjCO08p3nNgM
         W4dUwQaLVL1B3AxC9RWRayiMRbs3sdedOXB3b6DgbIFhlHW3epyckckzYONafjrpZWnr
         MuY98OXRt24lC8XU5OQwWhOTIUSboLW4MoXIA20nUCQTzXYtNRkYPj4iobxyVXbGKd08
         LJttXBoKx4p934ydAWQmtKSJybfGfbQGCErQVh0QIqN9w//DDuimdOm+mSvH+BQkMgpv
         qEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620989; x=1797225789;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9Z86GH2A0j/kER9bZOgvh4a8vgGb0OK1tONKbA54KAw=;
        b=Jyl4EZ6RdhjXZ1Rg10Idr2L4GnwuHhIlUEexWywiQHBVCmN8U39AXa7Rqyi5BrUe1z
         bsiJ+qLMeKzqIMNYFyS1z30gKFPHYwWAOvEWuHch1GHVNbVyFTXfroVJrBXDhhQ+p9V/
         F1KIxaBphD8GaHeDpcTIZ6H3Q8Wd+mDiJ8MpkMTaaM7Je+BkiEsTkrACTvjuiM7NjeDs
         qOTVmtWYAVvtkswnrVPESHnzTkwPPcEUi0HqG83i4uY8Xo8KsJtB+ABqa4EO6BA67vrY
         TrFQx9VKm2IR8uHYZtj/W/06srX1CtQYvb2Kksiw4jxjYf9MSHIxIr6f36FBlMwECkuy
         KfEA==
X-Forwarded-Encrypted: i=1; AL+hErHzxbf2zoS50qWWhVFGJRtgInDG9OariuervZMitfrhzMsfHB0BUdoWoAdygD1qUch8OhlAtONMkgEM/8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZFvXe3cv3u93NCLplTp1mWZoXXuEwDD6xED36vHaIGFLb+fsK
	iX0ukkMBjvCd6rTi6ddemfyD2n8atGUXwvZhoZeuz+0pif67BV5YGx6YcLmhpg==
X-Gm-Gg: AZFdTZfAJE/ViLBlIRzzL+Nxpo1IUXiIIbmkhdcOvHe4lUSrGGjYLuWttUH5wdfztzv
	1SGAtGNor43u8y0LTNXrTL8yYokf1n+3gAw4snPxze+7MIZytmjqM6uDAPqarfUgyfnBAUm1wXD
	WDzgJC6EirMeSywbLBBnzN4W10OKk3AYkllatvzIX/2ZzS6KHE9puboM8hc8vCJJCLs7b9TkCgO
	BSBNPAPrpxzR23TvGsvXzpNsxxmYum00lYXrzXmwWDgqYlbmOf4FytRRCtrgzGBppuiI0R2rfiN
	eYiunlUw7MmswJpfGFNZhuTpp9FkUBgrB/PTMXekq/40e4MRU8d9k4707AnzUWe5h0lOU624qQc
	aYLS3bkb09cI28auQUSrOel3iTcTsHYeC744MtQ/murZxz42jtnJ767xCN476boYt8qb+uX8VF+
	ZYkW2NWNlR6rtbIWJ9jB6njPjYbprWMS2wg1Z3fjv6kaK5LOO6VLjLIeOXCSNiYqTgibjQZWDv6
	DVGrtvZtU27OKVgywdB3qCLjaUEzJE0+2NdkzovOusVFVbpUMmNQ2bcDg8O6oXsrWqh97m/QBPc
	FPYyB6DlTbKb7xoL+EEe50L6taZVUuUJBkUK
X-Received: by 2002:a17:90b:2b8c:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b7e55c1ba0mr5958693a91.2.1796620989138;
        Sun, 06 Dec 2026 21:23:09 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm15140302a91.10.2026.12.06.21.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:23:08 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Mon, 07 Dec 2026 14:21:18 +0900
Subject: [PATCH v3] lib/tests: extend KUnit test for bitops with bitrev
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
Message-Id: <20261207-bitrev-kunit-v3-1-d4e4794dc8b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMTQ6CMBBA4as0s2ZMO9jys/IexkWBAhMFTIuNh
 nB3Ays1cfuS9y0QnGcXoBQLeBc58DRCKdJEQN3bsXPIDZQCSJJRJDVWPHsX8foYeUZprSabuSa
 vCBIBd+9afu7c+ZII6DnMk3/telRb/QNFhQrbvMoUmUI5eTx1g+XboZ4G2KBIn7P5mQkVFo1uT
 VpryrKveV3XNysbFpvlAAAA
X-Change-ID: 20261205-bitrev-kunit-0aa52a7ed8b2
To: Andrew Morton <akpm@linux-foundation.org>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>
Cc: Yury Norov <ynorov@nvidia.com>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796620987; l=8161;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=gG2rdiPZiRkXE8A8xnkTDQURheHesbWREc+zGvnvccE=;
 b=nHjBnDK98GJvk6o7icthuc5DMdvqF+62sbjLZTURc2w2PFP96VXsK6V3xTyMEI0VThJAKf2v6
 c6adrgVL+JSA4UF1vrEYHlz0hZev/tXnxkIz9F8EicDhsR0lwodyc+O
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

Extend the bitops KUnit test suite (lib/tests/bitops_kunit.c) to cover
the bit reversal APIs in include/linux/bitrev.h, and have BITOPS_KUNIT
select BITREVERSE:

 - bitrev8() (exhaustive over all 256 u8 values plus involution check)
 - bitrev16(), bitrev32(), and bitrev8x4() (boundary patterns,
   involution checks, and single-bit / inverted single-bit sweeps)
 - compile-time constant evaluation via BUILD_BUG_ON()

Runtime tests use OPTIMIZER_HIDE_VAR() to ensure the runtime
architecture/generic table implementation is exercised rather than
folded into the compile-time constant path.

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_BITOPS_KUNIT=y 'bitops'

Sample KUnit output:

    [PASSED] test_bitrev8
    [PASSED] test_bitrev16
    [PASSED] test_bitrev32
    [PASSED] test_bitrev8x4
    [PASSED] test_bitrev_const
    ===================== [PASSED] bitops ======================
    Testing complete. Ran 39 tests: passed: 39

Also verified W=1 compilation of lib/tests/bitops_kunit.o with no
warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
commit message; all changes were reviewed, verified, and signed off by 
the submitter.
---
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
 lib/Kconfig.debug        |   1 +
 lib/tests/bitops_kunit.c | 187 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 188 insertions(+)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..d9888fb8852c 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2726,6 +2726,7 @@ config TEST_SYSCTL
 config BITOPS_KUNIT
 	tristate "KUnit test for bitops" if !KUNIT_ALL_TESTS
 	depends on KUNIT
+	select BITREVERSE
 	default KUNIT_ALL_TESTS
 	help
 	  This option enables the KUnit test for the bitops library
diff --git a/lib/tests/bitops_kunit.c b/lib/tests/bitops_kunit.c
index 7fd9d697f131..0f118218c9f5 100644
--- a/lib/tests/bitops_kunit.c
+++ b/lib/tests/bitops_kunit.c
@@ -5,6 +5,9 @@
  */
 
 #include <linux/bitops.h>
+#include <linux/bitrev.h>
+#include <linux/build_bug.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <kunit/test.h>
 
@@ -179,6 +182,185 @@ static void test_get_count_order_long(struct kunit *test)
 }
 #endif
 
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
+
 static struct kunit_case bitops_test_cases[] = {
 	KUNIT_CASE_PARAM(test_set_bit_clear_bit, bitops_gen_params),
 	KUNIT_CASE_PARAM(test_change_bit, bitops_gen_params),
@@ -188,6 +370,11 @@ static struct kunit_case bitops_test_cases[] = {
 #ifdef CONFIG_64BIT
 	KUNIT_CASE_PARAM(test_get_count_order_long, order_long_gen_params),
 #endif
+	KUNIT_CASE(test_bitrev8),
+	KUNIT_CASE(test_bitrev16),
+	KUNIT_CASE(test_bitrev32),
+	KUNIT_CASE(test_bitrev8x4),
+	KUNIT_CASE(test_bitrev_const),
 	{},
 };
 

---
base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
change-id: 20261205-bitrev-kunit-0aa52a7ed8b2

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

