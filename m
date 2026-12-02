Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181360;
	b=5qljimejo32c36SbzES6/9FbwAbcdlR/XvR3kFrUc5iSrIRjEaedtW++ifD1a/HOAA4W
	 Ga2eMhiP4QULak0Cdk3KSRM5zfUyzmjFdNcEl7TWxQkk68ZcuWQDDMeUwPCyAIneSaz07
	 xDKTW6tZhPJPRiJND7hIj89O6QPdGuAeIRAWI61GJVUdhVFbwY2iPF8lpy/YuB0g2Frc6
	 qHn6HtomiFUSyH2EHicPphBlgWthAXv7fJGFVsebouugUZTQdK+28RwHnxe7jWGAxyXv8
	 /ETF1qqaPfPfrzjJ0hPNFRKIKg5F5O/UdkOoVf83jNkT0Cy0JEH3xr09IPXBd36KVMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181360;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vV53qTfVaOM4If5aCdtu9BT0dAwzQiNdWEGQs1Nx+5Y=;
	b=No8Nv/FcUZI8Ra24vbKoWt3VJRb7RsmMg7baQ4B690GUicsK4KDDjt8ksO6TKxW3WCem
	 k7Vw6xp/XBQlo43+zHVZNltwVz88mI5pDwOiE7cnE5kL2HZwBuV4ojNcS8SOiMA4enoJN
	 uSp9gmX4lBwtZF/t3rdPjmfN4W+Zr9CeYlzeIJ34f77Sn2COTt2kgwi88ItlarcZpj+lk
	 iXsdEB6whAhl74mz30A3t3fllG32vz9Cu9kYbyG92Va2eqZH+S4v3zkgZt/dsy3I4cqvT
	 cCttRoKSRt+2IugxXbraHuT97GEFl3DtjeIOThCJgEIFeedAiahZR12/HTXz3qGQVQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMb61Evi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010F0606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMb61Evi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181359;
	b=kW4KUdZylKd9pUrzOlWZjO1H2PPFbCm1MM6mzABAK6Ac3cj0AJXSD5q3PjkIqTtzzJZ4
	 NxDK/FjBlPSX7rPR3d+PiGwpJ2y45HmijDZ76ziqqjoDL9pIg6OJE02uMc29jQI34k/Eq
	 NlelbOzZfTIbzfGBzMbnHCmuCenW0R4Yw+a5NdtiiUz8a0bzOwpms0UqFMPRIsaPKBVcL
	 2mnORwg/JEew4ECCZ9YOvAkdVxKUQG0Ld4kvZNp3BVaJmvEc0CniOrzCu30ObXs69LgsX
	 7yf1tdwDUJLqeswvkDuCtkBrS86BcxacP2Ld14s7Du1V6DhUqI+oE4J+KrVUvTxIWHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181359;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=vV53qTfVaOM4If5aCdtu9BT0dAwzQiNdWEGQs1Nx+5Y=;
	b=J99AMH/C80UQmY76s8jB9WuJ1krj5KbPapzUn5McLfdSSLhOGC09lMbm3zApiyx25t62
	 UbHUM3UdaAQDqxn1Aa9iHi1WCBhhzeOBwQVDYoVB0wKTHT1UvccS9TvzVlPC7RHP91+z1
	 4nui7hAXXPvy7clxXxT22XlAhLr42xR/jlwJKzFynSaxAMFeJNjR8/vjU42B7Eels47pS
	 xX4kuO4eN+d2Y3O2AYkL7BQxXaSbMWLSAZ46aTkmmlDiT5LsbjdVQUkeVSZvj2InKWoGK
	 rmERTvyi2JGmUp+qgk7J5mCQAzFr/eDZzRiclUKSzcIbEx8YTXsUJz7FmbMJwn4NN4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD6941F0089C;
	Wed,  2 Dec 2026 03:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181359;
	bh=vV53qTfVaOM4If5aCdtu9BT0dAwzQiNdWEGQs1Nx+5Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=NMb61EvifjFkH2XtovQgC4ipGVmL4p70Jsj1US/KU0obsTSj9r+jXEyKnZDheojkr
	 Hz0nVA08kcswSTwXAsUUFN5mROfYXVBr74XFqz8l/jFGwivxLR1OfKZ6xljSXY8Ono
	 itY+59HeHcidYmSZIXucFUQJuKhDcXUhLQsiUv1tdBBmasMk77S/xUE9GbWs+xX0wH
	 NJXUlGvk3bnTBDZo1s8Y1j87RA41u5PeZTCLkJc3OCpyQpRofFoD+wiOecUJ9yPMEs
	 mAiGulfVBM1grefRQ3AOaAg33EeoqmB8+7eBvJWiaGEykzvdliyKPz9XTMtdB7Ig+l
	 0q00pSQODGRkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58BA74F1FF;
	Wed,  2 Dec 2026 03:15:55 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 22:17:22 -0500
Subject: [PATCH 2/2] kfifo: add tests for kfifo_avail and full-FIFO
 behavior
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
Message-Id: <20261201-kfifo-kunit-tests-v1-2-8d2a4ff45ad4@gmail.com>
References: <20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com>
In-Reply-To: <20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com>
To: linux-kernel@vger.kernel.org, Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181444; l=3097;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=tf/3GZrY9J4VD2EbDOLQ26TnXkjoeQtMxKvdaguUW8I=;
 b=8U4p0v4+96d9t/ltCQ7yuzBI9oeff8NkwEt5xxHxHXf8kI5VxBlwdP+uEdeR6qNOvzKICsAyQ
 h5M8Ija/xVYDcuovKOTP+EisFQuI7DdV371ZgzfDGBWxjqpU9I5kV3e
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/20261128 with
 auth_id=1670
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com
Content-Transfer-Encoding: 7bit

From: Felix Huang <akafelixab@gmail.com>

Add KUnit tests covering kfifo_avail() and the behavior of a full
FIFO.

Verify that kfifo_avail() reports the remaining writable capacity as
elements are added and removed. Also verify that a full FIFO rejects
further kfifo_put() calls and that reading an element makes space
available again.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 lib/tests/kfifo_kunit.c | 54 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
index dbef9d2c6..eecc20a67 100644
--- a/lib/tests/kfifo_kunit.c
+++ b/lib/tests/kfifo_kunit.c
@@ -199,6 +199,58 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 3);
 }
 
+static void kfifo_test_avail_tracks_free_space(struct kunit *test)
+{
+	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 0);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE);
+	KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
+
+	KUNIT_ASSERT_EQ(test, kfifo_put(&my_fifo, 0), 1);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 1);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE - 1);
+	KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
+
+	kfifo_reset(&my_fifo);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 0);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE);
+	KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
+}
+
+static void kfifo_test_full_fifo_rejects_put(struct kunit *test)
+{
+	u8 value;
+
+	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
+
+	for (int i = 0; i < KFIFO_SIZE; i++)
+		kfifo_put(&my_fifo, i);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
+	KUNIT_EXPECT_TRUE(test, kfifo_is_full(&my_fifo));
+
+	KUNIT_EXPECT_EQ(test, kfifo_put(&my_fifo, U8_MAX), 0);
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
+
+	KUNIT_ASSERT_EQ(test, kfifo_get(&my_fifo, &value), 1);
+	KUNIT_EXPECT_EQ(test, value, 0);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE - 1);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 1);
+	KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
+
+	KUNIT_EXPECT_EQ(test, kfifo_put(&my_fifo, U8_MAX), 1);
+
+	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
+	KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
+	KUNIT_EXPECT_TRUE(test, kfifo_is_full(&my_fifo));
+}
+
 static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_reset_should_clear_the_fifo),
 	KUNIT_CASE(kfifo_test_define_should_define_an_empty_fifo),
@@ -210,6 +262,8 @@ static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
 	KUNIT_CASE(kfifo_test_alloc_should_initialize_a_ptr_fifo),
 	KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
+	KUNIT_CASE(kfifo_test_avail_tracks_free_space),
+	KUNIT_CASE(kfifo_test_full_fifo_rejects_put),
 	{},
 };
 

-- 
2.56.1


