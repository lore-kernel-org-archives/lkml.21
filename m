Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821934;
	b=0Rw8zjFji5FWM/heU4XfXMFh3a0Qds1zVyELB26Bzw4MQC8iVUUWtIHyf5B3BTMLc/yo
	 DcCEQXrwswjRjFEbCozMgKZnF8ILALFnyOpP8A+uE2mu8Pn69AK3QM7cf0KbNwAto3wKz
	 phA+5R8D2ZdpRaohSM6nquAD/16Ew3gIYoEtpv7HDmaKGLr3aCM/3Onud9C2UV0hWzbLw
	 6iMt57mOEw5z3Z2EpJPdHZM7ZwSMKW7nHOB0U664szuj3k9RB9dNSvFpLfyeZtWtryFIz
	 Qob78S/Vhpwm7hJTZQUh2pzHdTnwKS6dQT1MDYSjrspWFJDH8s/8LiXStAKMkayY66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
	b=ivZrpKrgGvyB4Kh72WC13QDs540Ogb6euvLnifs0l8HExGYp70z+YHQLY2zfJ89a5kh0
	 XhTcHGYHN6utiTONjvOBYVMUlCLQtxsZST1+MGudPBjobgNrubGw9s6nT6b7OwnMz5kla
	 hoaVt1WuE+qrGCOzQa5cigUbB1xOqhZjeJhWsOSYnKZsPUCX+jXuHjKHBj5Z/4Pbz61AI
	 48ipj3RKRwAZtr8eQIXpc19UJ7/wiKJ8q4d4d2SaSZisBdC9VEeswlPTnyRsMaTVk/GaD
	 6YJKarN0fnznT0rr7QggIKhvhzAH0GBbNf2dt1dTTN/Si/1y9Vmk9Jv6CIblBx1JvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eceE3d5T;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527F2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eceE3d5T
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso2980124eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821933; x=1798426733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
        b=eceE3d5TcdDaTUZydYQTszWv91t8JbvwiybfBl8qBhrogmeOjTyWLHFR2NdN9QY3Lk
         gOhFtW+qjUhe8jmvcTUqgIMrR3pvoLgbgAQGpGLK+aWXFoU/6U3rRdj81zEjqNmiOEfe
         WixhEMpYgZDnEu5OZGH6NJ2/emAcj0xkTuFj/zNVE3RFFZeJeghGnsiI2JlFUqXaTIsA
         gkq7g1JFa7pPR9CaQ2WOI+vi26v4V5ppj60kJEI/vLKtVhZYYNSoO/O5frH0dM+ruZB2
         kPu9jv+ycpC9/3C1dCf1By8nlFb37Ofm1qSN0SUWEeAa+obOhmOpzs9TYVBKYd3sU3pK
         4GvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821933; x=1798426733;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHUeffyTJXHaBsXgIB8Bh+sT0/LFnRMUq5pI0lBy+5Y=;
        b=brgGJE6S2Ea0W5Tedi1kbRiqSN49jfJqVPQfHr7bJB3qWWbSrGeEL6AbA7uultqHNQ
         SCNND6I3IsIjRTJ6II+yw75KsyqjozifrQexxHgZOzF7/7vMK7wqIP2ozkyRS+YHhaBF
         abj+U59VFMWstA9gb4o1MyrHQ0S+WqsJvYAhI5wCQH1eOjULbi6BARMhQwQsK9QNMJU0
         dpb/9OnSK/Z/xkQsindzhPsvYksgM/pddtSdFhKQre10fLeu2PRLnNw6wam9xTi8+ydh
         Wd7zod/rNM+HP3NPHOyUBmmwvLzNR+mnKFtNBfZCNbk10y5n+c1tfbjwB4N2mPT6eizU
         av5A==
X-Forwarded-Encrypted: i=1; AL+hErFHRw+1ChBV8M3e5ejaBSQ0sUtEAlp0rY6JdExJP7ITJz4AuXTlZ8NiMSjFN/yqkAeTOO+COpA0gsRhSTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIPAMHO/nzzXukGGRNewx6tWiGVozLjP0eaVwj7wWuLzJ9LkOL
	KG816nJVECrbAMMvud8J5zGKjb6K+ue9VH3jn6hVm0+eV7ti+0YhSZoL
X-Gm-Gg: AZFdTZf4Y1VgHGlXuH8JEKcKOsab3FSbqYKa2i0KJhCk20wGTdPhwDPcma1fbNObm3e
	39jh5djZWad3mHhEx53jvav93nIPTjflwgpBMo9kQPEVtrJj0fJNaMULumYFY6FyETjiIkd8sok
	uQllvJ5EUcE7IORNYuPOzpxMlm5CSn3RtQn45VH+kwkZXAwCLEbKcDDHYYPPNm+J6KZEeYtq6lj
	+JhqBRf/yQ9xs5LDssDrwZGTYAl3xZlCraT47HNdDqNSzdEyjxiu+w7ItCteUasdTx8FIAdgUp/
	xXUVizCjb7d0ncksiNhnPbg65B+EVgthiN1CeX2x4lCy93eH0RUx8MqvpeqN0rkZIl5AXjFGtAC
	ZWZC2dFAY7BPWr3x1mgiRtQK5/rmVVXazJMqFr2OkwqVQcOs1WSra7PGm098uEh69uErQM3Korb
	4C0iAtoFsBMYgZ9gRXN+4QZt3frBJd62jRFyB6LaQMZqizHIKlvf9miKAxdAqlAODzKTHBeB8GL
	uMTch/0kd44/1QhMWfSKjD0f3pbwnaRk/UaytiH23a7E8aI1A5ukb4yzJTFZHi/qIcm6xPVPFpK
	PEig8zoyMs0vQc/W0W9rQYCE+OxCMFkNljC2QQVtBKVU+gGkwJ47fO8G
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr10052702eec.4.1797821933282;
        Sun, 20 Dec 2026 18:58:53 -0800 (PST)
Received: from [192.168.1.6] ([108.210.242.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm19470277eec.22.2026.12.20.18.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:58:52 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: David Gow <david@davidgow.net>
Cc: linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] list: test: cover hlist_splice_init() with empty and
 non-empty targets
Date: Mon, 21 Dec 2026 10:58:34 +0800
Message-ID: <179782191481.31936.14619234361399565526@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A forward walk after hlist_splice_init() can show the right order even
if the old first node of the destination still points back to the list
head. Deleting that node would then unlink the newly spliced entries.

Splice two nodes onto a non-empty list and check that the old first
node's pprev points to the last spliced node's next field. Also cover
a single node spliced into an empty list. Check that both operations
leave the source empty and the new first node linked to its new head.

Omitting the update of the old first node's pprev in a test build
left all 18 existing hlist cases passing. The new non-empty case
caught the stale link. All 20 cases pass on UML and x86_64 QEMU with
the original implementation.

Codex assisted with identifying the coverage gap, writing the tests
and commit message, and running the checks.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
 lib/tests/list-test.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index 6d9227a2b..c8ff9aaf4 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -1011,6 +1011,44 @@ static void hlist_test_move_list(struct kunit *test)
 
 }
 
+static void hlist_test_splice_init(struct kunit *test)
+{
+	struct hlist_node a, b, c;
+	HLIST_HEAD(from);
+	HLIST_HEAD(to);
+
+	hlist_add_head(&a, &from);
+	hlist_add_behind(&b, &a);
+	hlist_add_head(&c, &to);
+
+	hlist_splice_init(&from, &b, &to);
+
+	/* [to] -> a -> b -> c */
+	KUNIT_EXPECT_TRUE(test, hlist_empty(&from));
+	KUNIT_EXPECT_PTR_EQ(test, to.first, &a);
+	KUNIT_EXPECT_PTR_EQ(test, a.pprev, &to.first);
+	KUNIT_EXPECT_PTR_EQ(test, a.next, &b);
+	KUNIT_EXPECT_PTR_EQ(test, b.pprev, &a.next);
+	KUNIT_EXPECT_PTR_EQ(test, b.next, &c);
+	KUNIT_EXPECT_PTR_EQ(test, c.pprev, &b.next);
+	KUNIT_EXPECT_PTR_EQ(test, c.next, NULL);
+}
+
+static void hlist_test_splice_init_empty_target(struct kunit *test)
+{
+	struct hlist_node a;
+	HLIST_HEAD(from);
+	HLIST_HEAD(to);
+
+	hlist_add_head(&a, &from);
+	hlist_splice_init(&from, &a, &to);
+
+	KUNIT_EXPECT_TRUE(test, hlist_empty(&from));
+	KUNIT_EXPECT_PTR_EQ(test, to.first, &a);
+	KUNIT_EXPECT_PTR_EQ(test, a.pprev, &to.first);
+	KUNIT_EXPECT_PTR_EQ(test, a.next, NULL);
+}
+
 static void hlist_test_entry(struct kunit *test)
 {
 	struct hlist_test_struct test_struct;
@@ -1192,6 +1230,8 @@ static struct kunit_case hlist_test_cases[] = {
 	KUNIT_CASE(hlist_test_is_singular_node),
 	KUNIT_CASE(hlist_test_empty),
 	KUNIT_CASE(hlist_test_move_list),
+	KUNIT_CASE(hlist_test_splice_init),
+	KUNIT_CASE(hlist_test_splice_init_empty_target),
 	KUNIT_CASE(hlist_test_entry),
 	KUNIT_CASE(hlist_test_entry_safe),
 	KUNIT_CASE(hlist_test_for_each),
