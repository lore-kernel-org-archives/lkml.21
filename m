Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238059;
	b=gjtiu6BPsAhbLsAuSQo9jkdNz0RrflrKyfQOThnY4lDj0Cu17BTNUZ52To8x0y6GslJY
	 ioVdVJNqpL+Vq2QypWX0kI9Ly/iLe4KTP4rZfh50fXut4WTVdQmZiKd2a/tgglJSHJitD
	 cuT/ObUc75RqJHCmgHs/yptHq0u6TqZreeHvpQ+hOJeJgIrj5JOolq1yrVvLe7OGwwvT8
	 B48YZtRmT8v1VMJXv5lJ/XYqFip6POl99f8D9h8SEOpsZfR3Mt9WpXSvrbxWBN830Ql7e
	 pp9U/AZ92GTcJE2GppfQo0STdDkhSWzKUREmhVJpfOLMmxvknI3CofGGZL/c1IhpvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S6vMv7RY82629AwyrK14VjlsBJuNolvp+IN9uGUyJxE=;
	b=KDrkDaiV9U9gMtpS3VbJfrtKRIPoYyxVMo4SW8pd6z69H28sjt+kCQxf4qzn8oExJ3LF
	 qwKaBQIiCYz+ePaS/6jBoP8I00UV1M+PTQh3GIJl+H+ZbiBWkpq3VzA0hnx4a44Y14WUV
	 vSV2VI6333LK0J/EqtGmUwGt/Wh8yA4lnA3Rw59gMeIwSylHUEny5moi45+DuuQBrgGGL
	 TbVzzylr9BKeDYOMDcuWYdeXUtC63ylDvGILkAAqX4j2+G+FErr1K5crCJQu9zxPbT23p
	 HEmvBbZc6fdDo4j1+BLV3ssfi5k+4CP/puKRTHAkM1Wxr4xTdcxhP13UpfxaqtKfVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYGUy53r;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E45606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYGUy53r
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5604f82e240so49020611cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238058; x=1798842858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6vMv7RY82629AwyrK14VjlsBJuNolvp+IN9uGUyJxE=;
        b=DYGUy53rzlSkLenbAYiGgVhpqqcaxL4lQQ/AbOGBJHpxTKKcQI5fNGP0haQd5urMFA
         eU3tj8IRx+daeuULGxQPYgxlplXP104IggOikiDqkd+GPzPxF8Ibid1Y8e9tKqdv6nPf
         EVZ7uM0D7iEGlpkgz7eOEQp4iUPqXsmVSqU0jyBZiMe+9bF1jKZRMblOiSTYHn0bw+U9
         s1R05vk7RVl90EaMN5p4d0PooBpXS211L4GzP5Hqjo0kApV2GWchIQy2ezvCIWSx+oYx
         u4Wa+EoX8PkrNyJWgpjM8ZHOnuxrLw+W40YGFz1IhgyV0jC/QRScc9kwfPoHeyMod2b7
         Y/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238058; x=1798842858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6vMv7RY82629AwyrK14VjlsBJuNolvp+IN9uGUyJxE=;
        b=gD+BZLO1S3JqONKfbXqglvAZtR9bIngUxbAAac5w/Xqaiam8zoys6uY2lf/eMIrtb6
         smG+EI2fN54jI57bDKD9LJG6NP55ujq0jzGBZicnZ0wM/33/d5+lBHMVDN0Ecgp5UCbi
         Kf3tgPiRNUhojaFFaPTAT12leYVVZoK5CerzxUsPaLpLFENVCjwDch3lng4NeDG3fQ2T
         IMzO/9ppIwwwKDh+CW9+c8AAvYIR3cQj6tuwXAGjGAxQtsr9WPRgyjY9hAd9luGkHU6o
         L24u8PQMcsh4qsAngbfnhg0V9Pz7VbpQBwPvxZiYJqROLRdC6kfypkQDw8nrFHivZunb
         v8Ow==
X-Forwarded-Encrypted: i=1; AL+hErHI1bOlja9bGpWqDU4Efx/qY8bvPHHsaMHI9wqVHQx1xcMdzdw55k8s1v6hZBbv96Z2gkGlfx4j46kkGrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfVa6rw9sntP7peg2NIvspi2XKQnCqL2dFP0IPIvqQEDGduyf3
	RosvT32LJpxK4C5cpsJpm2lWU3d7Ur/iIMlzF0n0tIWqowsUhz9Wz1tb
X-Gm-Gg: AZFdTZdN07pU11K8m3IJQ8AG1RXW2Ppt0cA9FfqsZA2uDwZpRkTaBJJHV5/XzRPdT3v
	YYkKzeYoZTIQAFirTWywmw+TVAz3WdwxGQIRjaZdDaZnnqMj/OYNNohiCreCLS2tHuXH+Lw1jGk
	JqBb/MMaLYE5n201EXqyxoxGxn71OSYzNNbBsGhr1RNyXX6axShBEB/3Uw3pDinKr+BHdjDpEhe
	7K9MfHzPJJiS//uizcNWIgyyoulSJR68o9fGfr6YZY/xLHt2ekFv863w4KyFM1qNL4qQozliF8q
	4pH6VfiXcyNLzk8LUKSLXT9tMw1L2+JAUhT2/W4W6Odm5wM6j3KGCBLepgiBxC2wNunIiw4t7sL
	+MZ4cFjoLVE2nTMtahQLEEh13rFgjjr3Kyj3VjBhsXEx6CKETFaQGt/oy+JV1UO+ofU0xgzZedN
	dAOEDMUuaH18p312S60mz9j3Z62afG/KgY7BF0RgoiWUhSBXDKr2zU281TvQIWFOrUeRvbKFj4e
	N6HaRFXCAQ5n0kJd0csIE3Fzbd7kR0EDQsmk/0MlDibfffNmVyKNOlSxnrG0Qj65JG9FU5psvTl
	UslaHvTzeBU0c3rylGuAcjLJ4XouaeCzriR+Qu2I7H+Nd+7/dIW3aIwXBwUocGTRjXwEI3/nsnp
	HsGM=
X-Received: by 2002:a05:622a:40f:b0:560:83fa:fbb2 with SMTP id d75a77b69052e-5608f49164fmr229381071cf.57.1798238058397;
        Fri, 25 Dec 2026 14:34:18 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm155845031cf.22.2026.12.25.14.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:34:17 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Fri, 25 Dec 2026 17:33:33 -0500
Subject: [PATCH v2 1/2] kfifo: clean up KUnit test style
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
Message-Id: <20261225-kfifo-kunit-tests-v2-1-19920b4aee61@gmail.com>
References: <20261225-kfifo-kunit-tests-v2-0-19920b4aee61@gmail.com>
In-Reply-To: <20261225-kfifo-kunit-tests-v2-0-19920b4aee61@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Stefani Seibold <stefani@seibold.net>
Cc: kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798238049; l=7086;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=bwcNlsL8EXfFfbC8btpSQOQAW6lnm6/kNBaVCIQYdrs=;
 b=g5IihiAXfk/8mybjLDeRnivx8ws7rtjA6kZNyodErRZl5v2OxYzDM2eInPq+n6U6otroqcJXu
 xSIA/YTl8czCYuXYhi2mSfH9AKRevSdgKtH1rceCNLi++iiBlonINrc
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

Clean up the kfifo KUnit test to follow the kernel coding style.

Replace // comments with the preferred /* */ comment style and remove
comments that merely restate the following code. Move loop counter
declarations to the beginning of their functions and use ARRAY_SIZE()
instead of hardcoded element counts.

Also fix the misspelled test name "initiliaze" and update its
corresponding KUNIT_CASE() entry.

No functional change is intended.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 lib/tests/kfifo_kunit.c | 59 ++++++++++++++++++++++++++-----------------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
index a85eedc3195a..233ceb896fb4 100644
--- a/lib/tests/kfifo_kunit.c
+++ b/lib/tests/kfifo_kunit.c
@@ -38,12 +38,13 @@ static void kfifo_test_define_should_define_an_empty_fifo(struct kunit *test)
 static void kfifo_test_len_should_ret_n_of_stored_elements(struct kunit *test)
 {
 	u8 buffer1[N_ELEMENTS];
-
-	for (int i = 0; i < N_ELEMENTS; i++)
-		buffer1[i] = i + 1;
+	int i;
 
 	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
 
+	for (i = 0; i < N_ELEMENTS; i++)
+		buffer1[i] = i + 1;
+
 	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 0);
 
 	kfifo_in(&my_fifo, buffer1, N_ELEMENTS);
@@ -60,19 +61,20 @@ static void kfifo_test_put_should_insert_and_get_should_pop(struct kunit *test)
 {
 	u8 out_data = 0;
 	int processed_elements;
+	int i;
 	u8 elements[] = { 3, 5, 11 };
 
 	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
 
-	// If the fifo is empty, get returns 0
+	/* An empty FIFO returns no element. */
 	processed_elements = kfifo_get(&my_fifo, &out_data);
 	KUNIT_EXPECT_EQ(test, processed_elements, 0);
 	KUNIT_EXPECT_EQ(test, out_data, 0);
 
-	for (int i = 0; i < 3; i++)
+	for (i = 0; i < ARRAY_SIZE(elements); i++)
 		kfifo_put(&my_fifo, elements[i]);
 
-	for (int i = 0; i < 3; i++) {
+	for (i = 0; i < ARRAY_SIZE(elements); i++) {
 		processed_elements = kfifo_get(&my_fifo, &out_data);
 		KUNIT_EXPECT_EQ(test, processed_elements, 1);
 		KUNIT_EXPECT_EQ(test, out_data, elements[i]);
@@ -84,12 +86,13 @@ static void kfifo_test_in_should_insert_multiple_elements(struct kunit *test)
 	u8 in_buffer[] = { 11, 25, 65 };
 	u8 out_data;
 	int processed_elements;
+	int i;
 
 	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
 
-	kfifo_in(&my_fifo, in_buffer, 3);
+	kfifo_in(&my_fifo, in_buffer, ARRAY_SIZE(in_buffer));
 
-	for (int i = 0; i < 3; i++) {
+	for (i = 0; i < ARRAY_SIZE(in_buffer); i++) {
 		processed_elements = kfifo_get(&my_fifo, &out_data);
 		KUNIT_EXPECT_EQ(test, processed_elements, 1);
 		KUNIT_EXPECT_EQ(test, out_data, in_buffer[i]);
@@ -99,18 +102,19 @@ static void kfifo_test_in_should_insert_multiple_elements(struct kunit *test)
 static void kfifo_test_out_should_pop_multiple_elements(struct kunit *test)
 {
 	u8 in_buffer[] = { 11, 25, 65 };
-	u8 out_buffer[3];
+	u8 out_buffer[ARRAY_SIZE(in_buffer)];
 	int copied_elements;
+	int i;
 
 	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
 
-	for (int i = 0; i < 3; i++)
+	for (i = 0; i < ARRAY_SIZE(in_buffer); i++)
 		kfifo_put(&my_fifo, in_buffer[i]);
 
-	copied_elements = kfifo_out(&my_fifo, out_buffer, 3);
-	KUNIT_EXPECT_EQ(test, copied_elements, 3);
+	copied_elements = kfifo_out(&my_fifo, out_buffer, ARRAY_SIZE(out_buffer));
+	KUNIT_EXPECT_EQ(test, copied_elements, ARRAY_SIZE(in_buffer));
 
-	for (int i = 0; i < 3; i++)
+	for (i = 0; i < ARRAY_SIZE(in_buffer); i++)
 		KUNIT_EXPECT_EQ(test, out_buffer[i], in_buffer[i]);
 	KUNIT_EXPECT_TRUE(test, kfifo_is_empty(&my_fifo));
 }
@@ -121,7 +125,7 @@ static void kfifo_test_dec_init_should_define_an_empty_fifo(struct kunit *test)
 
 	INIT_KFIFO(my_fifo);
 
-	// my_fifo is a struct with an inplace buffer
+	/* my_fifo is a struct with an inplace buffer */
 	KUNIT_EXPECT_FALSE(test, __is_kfifo_ptr(&my_fifo));
 
 	KUNIT_EXPECT_TRUE(test, kfifo_initialized(&my_fifo));
@@ -129,16 +133,15 @@ static void kfifo_test_dec_init_should_define_an_empty_fifo(struct kunit *test)
 
 static void kfifo_test_define_should_equal_declare_init(struct kunit *test)
 {
-	// declare a variable my_fifo of type struct kfifo of u8
 	DECLARE_KFIFO(my_fifo1, u8, KFIFO_SIZE);
-	// initialize the my_fifo variable
 	INIT_KFIFO(my_fifo1);
 
-	// DEFINE_KFIFO declares the variable with the initial value
-	// essentially the same as calling DECLARE_KFIFO and INIT_KFIFO
+	/*
+	 * DEFINE_KFIFO() both declares and initializes the FIFO, equivalent to
+	 * DECLARE_KFIFO() followed by INIT_KFIFO().
+	 */
 	DEFINE_KFIFO(my_fifo2, u8, KFIFO_SIZE);
 
-	// my_fifo1 and my_fifo2 have the same size
 	KUNIT_EXPECT_EQ(test, sizeof(my_fifo1), sizeof(my_fifo2));
 	KUNIT_EXPECT_EQ(test, kfifo_initialized(&my_fifo1),
 			kfifo_initialized(&my_fifo2));
@@ -146,22 +149,20 @@ static void kfifo_test_define_should_equal_declare_init(struct kunit *test)
 			kfifo_is_empty(&my_fifo2));
 }
 
-static void kfifo_test_alloc_should_initiliaze_a_ptr_fifo(struct kunit *test)
+static void kfifo_test_alloc_should_initialize_a_ptr_fifo(struct kunit *test)
 {
 	int ret;
 	DECLARE_KFIFO_PTR(my_fifo, u8);
 
 	INIT_KFIFO(my_fifo);
 
-	// kfifo_initialized returns false signaling the buffer pointer is NULL
+	/* kfifo_initialized returns false signaling the buffer pointer is NULL */
 	KUNIT_EXPECT_FALSE(test, kfifo_initialized(&my_fifo));
 
-	// kfifo_alloc allocates the buffer
 	ret = kfifo_alloc(&my_fifo, KFIFO_SIZE, GFP_KERNEL);
 	KUNIT_EXPECT_EQ_MSG(test, ret, 0, "Memory allocation should succeed");
 	KUNIT_EXPECT_TRUE(test, kfifo_initialized(&my_fifo));
 
-	// kfifo_free frees the buffer
 	kfifo_free(&my_fifo);
 }
 
@@ -172,7 +173,7 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
 
 	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
 
-	// If the fifo is empty, peek returns 0
+	/* If the fifo is empty, peek returns 0 */
 	processed_elements = kfifo_peek(&my_fifo, &out_data);
 	KUNIT_EXPECT_EQ(test, processed_elements, 0);
 
@@ -188,9 +189,11 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
 
 	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 3);
 
-	// Using peek doesn't remove the element
-	// so the read element and the fifo length
-	// remains the same
+	/*
+	 * Using peek doesn't remove the element
+	 * so the read element and the fifo length
+	 * remains the same
+	 */
 	processed_elements = kfifo_peek(&my_fifo, &out_data);
 	KUNIT_EXPECT_EQ(test, processed_elements, 1);
 	KUNIT_EXPECT_EQ(test, out_data, 3);
@@ -207,7 +210,7 @@ static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_out_should_pop_multiple_elements),
 	KUNIT_CASE(kfifo_test_dec_init_should_define_an_empty_fifo),
 	KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
-	KUNIT_CASE(kfifo_test_alloc_should_initiliaze_a_ptr_fifo),
+	KUNIT_CASE(kfifo_test_alloc_should_initialize_a_ptr_fifo),
 	KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
 	{},
 };

-- 
2.98.0

