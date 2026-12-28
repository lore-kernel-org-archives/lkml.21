Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798429264;
	b=aWt0qd9oanFifUFfWEFsnPPRgLFUYOvdNti7xPmPllDujKwXPg7cBWb1F4XFt111lRB0
	 0qmNScLC/3eePKZtSvvzIowFhBeXNKfsM5qaO+EgLaDFjrU5WFTB0a9SwGDe99WEdo1bD
	 LjWfVQLy8tpgJxHPU8UcHyngf3pb6sN6wnJmXkh7/CIsXwkgdCNroBqgrBFvPLR6SFXfs
	 Z5vTHvVOXg1jVStsxz6Qt4lqKxSZPuf4FWViwF7N2Obf8yxd04q30b/WS30TNvQVjRbyg
	 UP9hnzWtq1ScCfoHUjRvRiq6fNiCZlcwbGl3V4rt3UiZ/IK+CRXWv0Ht7FIHJyLc6kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j3sJ7+0Gey9mpFb7fXXW/APZw+uLhQHowHy0Smr1c0g=;
	b=3vnFAko+t8jPrQFmsmjsb+PdKaDrYe353V7k5Szq8XS/dbED6zii9v5I3eCHwH9IB64S
	 3wRKEPp2L8wj+N8WBYvpApF3x+GsS2Zb+68Z2wK/MPfyQ62flowRWxdiIGLYkYEECPG7v
	 vQSj6iM33pIImPyCAQHV458Mwz0sqwZTP8JKJlxlRqnkX+EWV8tzIl9RBZpO/6Vbx2+z8
	 O7z49s38T73COWxJUBokuoScBqSdhVuJ1LslW3BLA2+ecWqKFYP4Jmb5J0kS+tf9FBee2
	 v5pAmnhorGTQlyo/zKZyTJzU+OV0D9DDmdqYkHUNaJQPpJbTWFnLu1aOeMQXJ65CUMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGwfTRb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBE9606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGwfTRb0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798429264;
	b=v/gY2AtZK0mitS4XyPs2VSGRHa9bqArLhGlV+q+E898TzI60BGG9FOOZruAs4Hwf8zxW
	 sPBXqWzkJQoApWzXTJ6OL/77eATJVXeAnb8YauZ9H5XEoZ1QeJpd3l4EkDRn+DDLrd+4P
	 OkwprqZ7+Ko3KKoHoQNfuU3Pg9ETx+rjt2gskJ0OAbq4/Ed6PHS9MeIU8JBe+fSVf6ntz
	 XTXQCnVHzYTXgJbPXKE5fBxSsWlLd7ADHTyNt4FPMi1xvzfSwssgu3aRSL0S+ohoH6Wqi
	 c5nOuPTyc/NYW9gTT3euvZUTERZhNnbC91bBKLowl+izFrB5WP4JrPErdlox075LXhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798429264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j3sJ7+0Gey9mpFb7fXXW/APZw+uLhQHowHy0Smr1c0g=;
	b=S5IugZJ79M3BpjtLGIr+b+o4yQci/UM3uB7LXdqgJ/8VF+ZT+ocIPmzuIM7BXEpg5qsg
	 7w2hwkH5t9mZizw+5LiOJt03rR20iOE2xaQEED17F0s62NuoKfVit4Oelzgjfb+gXbXwK
	 CQkbyw2SyDeBta4+hnvl/d7tJas6sckJ4dAoWSW3l+5X/36I4wYvbmtI3Rydx3mHBgFVv
	 yX7CNEXkzmvPj+azOaqUk0NuGgfm5e4F1sr9xJuPMIm8m2cC4aGwdHGR2naShen86Pa0h
	 e/UggOoPLtuIzoxMAj2dYn90QDKL7oKqHQlZ6tCxxnHzOcZDF559d2uWA1UG0NqpSYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 439041F000DA;
	Mon, 28 Dec 2026 03:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798429264;
	bh=j3sJ7+0Gey9mpFb7fXXW/APZw+uLhQHowHy0Smr1c0g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EGwfTRb0HqwkhLB34spElbKx/IsxUbBlY3Gkct3jtu3wrMtw62OxKj/5WkdFS2fcW
	 zl+ZmMyDPeQxwsgMVFmH0IIGbB/ZZz4I9HbLDkP1EKYsiJZv1VJjHStL36Lje3gUNO
	 xK64+31eVX0cp90Hlndntvog47kvplzggryhnrw/oJV35aRDyWZfrgziGdwvLZtOZE
	 uXV/jnsaeNzpDPF15f7VLWf151XkSOFWA4NObzT0UpsCpG0i5+oIIBI/BeAbnJI+Hm
	 TEAkb5dJqweiW5Pcu6ZrkSQoZbbubxTTQDCtCJkhNxjqpV3kkHh56kPtZMmQqggTO2
	 NWQ9oxc62EEdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F36F58267;
	Mon, 28 Dec 2026 03:41:02 +0000 (UTC)
From: Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 11:40:01 +0800
Subject: [PATCH] lib/tests: convert test_memcat_p to KUnit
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
Message-Id: <20261228-memcat-p-kunit-v1-1-1826184aaa8d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AnBqVXKV0IWaqg5hKYkUQ7
 17oO8C7UDSbFgS6kPWwYp+EQHVFGOchTcoWEQjipK1Fel51HYedN16+yXaOXePFP/rGuRYVYcv
 6tvMfPl/3/QMkNORWYAAAAA==
X-Change-ID: 20261228-memcat-p-kunit-d74525384006
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, kunit-dev@googlegroups.com, 
 Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798429261; l=8935;
 i=rjbalala.thefrontier@gmail.com; s=20261226; h=from:subject:message-id;
 bh=0U6Wa9aYdUwjYzsNitj92SEr7a3N3XyKbNjyc+3gsbQ=;
 b=mTR4m0HPegowhMyleC24UYV8FTc5RXBM7gaEOx5SKcih61Xho/3s2DWozY5yv+YRIdq4BZoR0
 OuZLmSu/6t0DGbYplk8A/v7a9klqQCBekMWRPj/CN3stVSEIpNN2att
X-Developer-Key: i=rjbalala.thefrontier@gmail.com; a=ed25519;
 pk=s3HXxlLBzG3qmaiRTitDiqOwxXR3yGnMA9nGlBePHxY=
X-Endpoint-Received: by B4 Relay for
 rjbalala.thefrontier@gmail.com/20261226 with auth_id=1996
X-Original-From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Reply-To: rjbalala.thefrontier@gmail.com
Content-Transfer-Encoding: 7bit

From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>

Convert the legacy runtime test module lib/test_memcat_p.c into a KUnit
test suite at lib/tests/memcat_p_kunit.c.

Replace manual error-path kfree() cleanup with KUnit managed
allocations (kunit_kcalloc/kunit_kmalloc), replace pr_err() checks with
KUNIT_EXPECT_* assertions, and add edge-case coverage for concatenating
empty pointer arrays.

Signed-off-by: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
---
 lib/Kconfig.debug          |  12 +++--
 lib/Makefile               |   1 -
 lib/test_memcat_p.c        | 116 ---------------------------------------------
 lib/tests/Makefile         |   1 +
 lib/tests/memcat_p_kunit.c | 116 +++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 125 insertions(+), 121 deletions(-)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a..ff6d6f2e777f 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -3424,11 +3424,15 @@ config TEST_DEBUG_VIRTUAL
 
 	  If unsure, say N.
 
-config TEST_MEMCAT_P
-	tristate "Test memcat_p() helper function"
+config MEMCAT_P_KUNIT_TEST
+	tristate "KUnit test for memcat_p() helper function" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
 	help
-	  Test the memcat_p() helper for correctly merging two
-	  pointer arrays together.
+	  Enable this option to run KUnit tests for the memcat_p() helper
+	  function, verifying that two NULL-terminated pointer arrays are
+	  merged in order into a newly allocated NULL-terminated array,
+	  including edge cases with empty input arrays.
 
 	  If unsure, say N.
 
diff --git a/lib/Makefile b/lib/Makefile
index 3cccf03b443b..d40a7aa2dc36 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -96,7 +96,6 @@ obj-$(CONFIG_TEST_MAPLE_TREE) += test_maple_tree.o
 obj-$(CONFIG_TEST_PARMAN) += test_parman.o
 obj-$(CONFIG_TEST_KMOD) += test_kmod.o
 obj-$(CONFIG_TEST_DEBUG_VIRTUAL) += test_debug_virtual.o
-obj-$(CONFIG_TEST_MEMCAT_P) += test_memcat_p.o
 obj-$(CONFIG_TEST_OBJAGG) += test_objagg.o
 obj-$(CONFIG_TEST_MEMINIT) += test_meminit.o
 obj-$(CONFIG_TEST_CSD_LOCK) += test_csd_lock.o
diff --git a/lib/test_memcat_p.c b/lib/test_memcat_p.c
deleted file mode 100644
index 62f1633b30f8..000000000000
--- a/lib/test_memcat_p.c
+++ /dev/null
@@ -1,116 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Test cases for memcat_p() in lib/memcat_p.c
- */
-#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
-
-#include <linux/string.h>
-#include <linux/slab.h>
-#include <linux/module.h>
-
-struct test_struct {
-	int		num;
-	unsigned int	magic;
-};
-
-#define MAGIC		0xf00ff00f
-/* Size of each of the NULL-terminated input arrays */
-#define INPUT_MAX	128
-/* Expected number of non-NULL elements in the output array */
-#define EXPECT		(INPUT_MAX * 2 - 2)
-
-static int __init test_memcat_p_init(void)
-{
-	struct test_struct **in0, **in1, **out, **p;
-	int err = -ENOMEM, i, r, total = 0;
-
-	in0 = kzalloc_objs(*in0, INPUT_MAX);
-	if (!in0)
-		return err;
-
-	in1 = kzalloc_objs(*in1, INPUT_MAX);
-	if (!in1)
-		goto err_free_in0;
-
-	for (i = 0, r = 1; i < INPUT_MAX - 1; i++) {
-		in0[i] = kmalloc_obj(**in0);
-		if (!in0[i])
-			goto err_free_elements;
-
-		in1[i] = kmalloc_obj(**in1);
-		if (!in1[i]) {
-			kfree(in0[i]);
-			goto err_free_elements;
-		}
-
-		/* lifted from test_sort.c */
-		r = (r * 725861) % 6599;
-		in0[i]->num = r;
-		in1[i]->num = -r;
-		in0[i]->magic = MAGIC;
-		in1[i]->magic = MAGIC;
-	}
-
-	in0[i] = in1[i] = NULL;
-
-	out = memcat_p(in0, in1);
-	if (!out)
-		goto err_free_all_elements;
-
-	err = -EINVAL;
-	for (i = 0, p = out; *p && (i < INPUT_MAX * 2 - 1); p++, i++) {
-		total += (*p)->num;
-
-		if ((*p)->magic != MAGIC) {
-			pr_err("test failed: wrong magic at %d: %u\n", i,
-			       (*p)->magic);
-			goto err_free_out;
-		}
-	}
-
-	if (total) {
-		pr_err("test failed: expected zero total, got %d\n", total);
-		goto err_free_out;
-	}
-
-	if (i != EXPECT) {
-		pr_err("test failed: expected output size %d, got %d\n",
-		       EXPECT, i);
-		goto err_free_out;
-	}
-
-	for (i = 0; i < INPUT_MAX - 1; i++)
-		if (out[i] != in0[i] || out[i + INPUT_MAX - 1] != in1[i]) {
-			pr_err("test failed: wrong element order at %d\n", i);
-			goto err_free_out;
-		}
-
-	err = 0;
-	pr_info("test passed\n");
-
-err_free_out:
-	kfree(out);
-err_free_all_elements:
-	i = INPUT_MAX;
-err_free_elements:
-	for (i--; i >= 0; i--) {
-		kfree(in1[i]);
-		kfree(in0[i]);
-	}
-
-	kfree(in1);
-err_free_in0:
-	kfree(in0);
-
-	return err;
-}
-
-static void __exit test_memcat_p_exit(void)
-{
-}
-
-module_init(test_memcat_p_init);
-module_exit(test_memcat_p_exit);
-
-MODULE_DESCRIPTION("Test cases for memcat_p() in lib/memcat_p.c");
-MODULE_LICENSE("GPL");
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index 65bab6f6542e..159030bf287b 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -47,6 +47,7 @@ CFLAGS_lineinfo_kunit.o += $(call cc-option,-fno-inline-functions-called-once)
 obj-$(CONFIG_LINEINFO_KUNIT_TEST) += lineinfo_kunit_test.o
 lineinfo_kunit_test-y := lineinfo_kunit.o lineinfo_kunit_second.o
 
+obj-$(CONFIG_MEMCAT_P_KUNIT_TEST) += memcat_p_kunit.o
 obj-$(CONFIG_MEMCPY_KUNIT_TEST) += memcpy_kunit.o
 obj-$(CONFIG_MIN_HEAP_KUNIT_TEST) += min_heap_kunit.o
 CFLAGS_overflow_kunit.o = $(call cc-disable-warning, tautological-constant-out-of-range-compare)
diff --git a/lib/tests/memcat_p_kunit.c b/lib/tests/memcat_p_kunit.c
new file mode 100644
index 000000000000..e3b5e55d9935
--- /dev/null
+++ b/lib/tests/memcat_p_kunit.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for memcat_p() in lib/memcat_p.c
+ */
+#include <kunit/test.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+struct test_struct {
+	int		num;
+	unsigned int	magic;
+};
+
+#define MAGIC		0xf00ff00f
+/* Size of each of the NULL-terminated input arrays */
+#define INPUT_MAX	128
+/* Expected number of non-NULL elements in the output array */
+#define EXPECT		(INPUT_MAX * 2 - 2)
+
+static void memcat_p_test_merge(struct kunit *test)
+{
+	struct test_struct **in0, **in1, **out, **p;
+	int i, r, total = 0;
+
+	in0 = kunit_kcalloc(test, INPUT_MAX, sizeof(*in0), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, in0);
+
+	in1 = kunit_kcalloc(test, INPUT_MAX, sizeof(*in1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, in1);
+
+	for (i = 0, r = 1; i < INPUT_MAX - 1; i++) {
+		in0[i] = kunit_kmalloc(test, sizeof(**in0), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, in0[i]);
+
+		in1[i] = kunit_kmalloc(test, sizeof(**in1), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, in1[i]);
+
+		/* lifted from test_sort.c */
+		r = (r * 725861) % 6599;
+		in0[i]->num = r;
+		in1[i]->num = -r;
+		in0[i]->magic = MAGIC;
+		in1[i]->magic = MAGIC;
+	}
+
+	in0[i] = NULL;
+	in1[i] = NULL;
+
+	out = memcat_p(in0, in1);
+	KUNIT_ASSERT_NOT_NULL(test, out);
+
+	for (i = 0, p = out; *p && (i < INPUT_MAX * 2 - 1); p++, i++) {
+		total += (*p)->num;
+		KUNIT_EXPECT_EQ_MSG(test, (*p)->magic, MAGIC,
+				    "wrong magic at %d", i);
+	}
+
+	KUNIT_EXPECT_EQ(test, total, 0);
+	KUNIT_EXPECT_EQ(test, i, EXPECT);
+
+	for (i = 0; i < INPUT_MAX - 1; i++) {
+		KUNIT_EXPECT_PTR_EQ_MSG(test, out[i], in0[i],
+					"wrong element order at %d", i);
+		KUNIT_EXPECT_PTR_EQ_MSG(test, out[i + INPUT_MAX - 1], in1[i],
+					"wrong element order at %d",
+					i + INPUT_MAX - 1);
+	}
+
+	kfree(out);
+}
+
+static void memcat_p_test_empty(struct kunit *test)
+{
+	int a = 1, b = 2;
+	int *non_empty[] = { &a, &b, NULL };
+	int *empty[] = { NULL };
+	int **out;
+
+	/* Empty first array */
+	out = memcat_p(empty, non_empty);
+	KUNIT_ASSERT_NOT_NULL(test, out);
+	KUNIT_EXPECT_PTR_EQ(test, out[0], &a);
+	KUNIT_EXPECT_PTR_EQ(test, out[1], &b);
+	KUNIT_EXPECT_NULL(test, out[2]);
+	kfree(out);
+
+	/* Empty second array */
+	out = memcat_p(non_empty, empty);
+	KUNIT_ASSERT_NOT_NULL(test, out);
+	KUNIT_EXPECT_PTR_EQ(test, out[0], &a);
+	KUNIT_EXPECT_PTR_EQ(test, out[1], &b);
+	KUNIT_EXPECT_NULL(test, out[2]);
+	kfree(out);
+
+	/* Both arrays empty */
+	out = memcat_p(empty, empty);
+	KUNIT_ASSERT_NOT_NULL(test, out);
+	KUNIT_EXPECT_NULL(test, out[0]);
+	kfree(out);
+}
+
+static struct kunit_case memcat_p_test_cases[] = {
+	KUNIT_CASE(memcat_p_test_merge),
+	KUNIT_CASE(memcat_p_test_empty),
+	{}
+};
+
+static struct kunit_suite memcat_p_test_suite = {
+	.name = "memcat_p",
+	.test_cases = memcat_p_test_cases,
+};
+
+kunit_test_suite(memcat_p_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for memcat_p() in lib/memcat_p.c");
+MODULE_LICENSE("GPL");

---
base-commit: f25f1bf7666d8caa94132a39f4d7508745176405
change-id: 20261228-memcat-p-kunit-d74525384006

Best regards,
-- 
Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>


