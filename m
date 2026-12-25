Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238064;
	b=J1Z8HXkOlR7VtlLjL8q7FlAPwRql2WTgmlkRBUdKm5ImkNftNkL+a1eWbLG6wfuIWRuk
	 t58kqDriM+MOZCPYMVmC/8zK68n/d3Oz52U4oLmMhGf5BMH3aac6fVW1KfJUO8Pm2H5i1
	 aIf5bHppOc2tlr8BkEWkJe1z0SGR13qQmHvPdz/j/JRxBQlM2pd8K5FYti0wQq92a3ZsV
	 UhkwpNe1gAnCmZX0deECJRLCjSSJLRLhIeMFfuMS9E5wZWbcP2HLw2qsCLkGj2zHphBPb
	 YLFF8xKDHV293ffw+GRaYKDaRaSxl1uB/8fqDrrThwpctnZPmYNHWN6jJthmazIAw/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=saulwmVV1c2FY0lJ10hjeU365hRj7Sybl9a4eMFl2SU=;
	b=L3DMF0BGTTkLq+FTcTgJE85OpytxLyl1I2MypEai2at7Dc3VmRDBSFjkrNl06QHVKWL4
	 MxntdswqKnfR0N+tDWO11tpYvlM5qv1LD6eTpyHieIOyVZJzy9PyW9Qh+JujW0yfahmZt
	 Kr/BMxlNiB6POHOHMLGFI47hBcNY+SVCMxywe4RTGuWAu9aA45r/ayOXkfpQROWuMz8ra
	 BHDcv0V7YLt4I8n431faVZDXLl2E2V0HJA96tkBC6TCjDSN4grYJ9ns9/1jFP7QWi9CDm
	 874NNOHEyzjV9T/0SRvhv1d4T7wOCyKsBUu2fqYgcUbWaPPktRiVEoLfm2fQXkEIpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2I0MKlz;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD8F606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2I0MKlz
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92485961ff3so39438236d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238063; x=1798842863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=saulwmVV1c2FY0lJ10hjeU365hRj7Sybl9a4eMFl2SU=;
        b=X2I0MKlz5zMjwAeV1O0czV9+Mhq52xHCO2tHA6D+yIlhSDHC449KvVopv2qCdibuc1
         ltT+xNFvyUXOA/LjQRf9XEySSLCqFjMAaaeSD5VYExpwGexdtKxBJ79Dd412jBHKGeNK
         d2vmigZDp7xpGlFOZVV+phaFtNfENbZoPxSa/zgXQnpyzBDAG9Txy1uW915RwdPW2a+y
         GMWQaKDUnGu6WH6scRwq44krDBtsoqaiCIduGm3Q5lG1Q2nXNzQeODAffePOUzIEInZ4
         0HHYd7NfrY+L+xLNFdC30SJXWJy1Tif1+giyakkRo+lux63z9It8wqps06DjG4Wfkx5s
         bMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238063; x=1798842863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=saulwmVV1c2FY0lJ10hjeU365hRj7Sybl9a4eMFl2SU=;
        b=quoFCk6RLNoTtAUQYHeArmWwMvMBhFjyHhoXenZQeQr+Q9cclAv0kaFiDltVUtclhu
         DsIu0Hkc/ULmacLWD32dEOspdKogXSdABCdrKCVc6jUO1fZSWL13tQcwDoJcxUtCg54Z
         CoaDlrY+twr9NdJEm7qm1RLVC/v4bAP7j6T6HS425jwNaYpxuiyq2uPqRnvPgSp+Noz8
         nJK3dz15hNa26z6ZSzklbWmFC3glfzrd+S4gjrXnXT79YFVxFHkrrOcrOKy8pxVBNfvn
         TqQhbog/4bGPg8tAH1HxAOlTZByboqvl2IXtgB+TfImQN0oJH++xxhkR75Cq4pGRCyBw
         J1NQ==
X-Forwarded-Encrypted: i=1; AL+hErEltJZaCcamkyudHoyw7Iw2vNLEFFGh/Desgo12I/NKDipvppemAcMeITXUvr79jLQcrpPUjHZaWakVkEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtqU1iRyg0+O43WiNJvv3tjQkMxweHI9PLoJKjCuVSnZLuyFZB
	tGtxWFLprO9E8aSQv23kJjhakELdh0oQ5mug/xQmC5hacMvAMumbRbmv
X-Gm-Gg: AZFdTZfSGefm5M1GC/E/wiGk3eZ0u1BkGxLBQkf+thbBQlR0aST1JJ4dQuMMEWLdy9W
	osE/e3RMO93H7uDdXCsyVN+8bt+JgzFWe50z7xfB59HhLD4U8aBh9d5rcQo9Ch2ind2pk6XH9PK
	NKkh3aoMOOhNNXurxwkIJgik8ZIFIZ2IAIwqJZBonqkRdN/EKa0p3P1MWh/U/wK8h/JTvc31cYg
	M+m1HMFx1xHRQ6cv7rl4N0NbkE8lUFXJP4v9IP6znq3DM0lp+/HioWKHc/482cCaZ566/33D6ag
	KHJ0S5ujXvUo/XnNpp8H3SPkisJ6knhYZjYD2us5F7+qhYSFKPfAUwIih0N3wawT0uXMIVTx2DJ
	eZmNB0QjwF8JGXi1LNJtH797TMOt06LUz38iUCxcFxeiIHKo1CGqauOFUavkRYdQFU7tTdbmp4O
	FLB4waVWBSaGNxQJzDYofH6X1ePCxvzrFuMdMA63sSc2jfkbb+sRigTEzYXXcWuyhuXS7Kykvn2
	yXTKgmgiVrpPRQODStrwMzv9MkLNsPqf2gfc5a1DifyAC7KJoIxjrERRnYbab3INdT6oaQqDT/5
	X8eS03WUesth1q40mgICeYmFtSudcpqTGRby+W82b+txzV8KkUksjpnwUAYi/seSzukeDyPgSEl
	LoqE=
X-Received: by 2002:a05:6214:19cb:b0:923:c917:9eb7 with SMTP id 6a1803df08f44-9249fc64360mr235512276d6.10.1798238063359;
        Fri, 25 Dec 2026 14:34:23 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm167648896d6.40.2026.12.25.14.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:34:22 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Fri, 25 Dec 2026 17:33:34 -0500
Subject: [PATCH v2 2/2] kfifo: add tests for kfifo_avail and full-FIFO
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-kfifo-kunit-tests-v2-2-19920b4aee61@gmail.com>
References: <20261225-kfifo-kunit-tests-v2-0-19920b4aee61@gmail.com>
In-Reply-To: <20261225-kfifo-kunit-tests-v2-0-19920b4aee61@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Stefani Seibold <stefani@seibold.net>
Cc: kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798238049; l=3109;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=i3iwrrjtD2YbWDarkpRhCc4cLPFXN0sIQg9h67YlQXM=;
 b=IAgu/YDLKV1rpU8TujoYhLBB5hLn1LwDeVIbKF54W0UKC1knYRo5BI7XUkz0RQTP7b39v9Cbd
 /WpmNWZrLLeDqYur/LVI53VPaVl6PgourudtXrdzLAJdNZIceRjRh66
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

Add KUnit tests covering kfifo_avail() and the behavior of a full
FIFO.

Verify that kfifo_avail() reports the remaining writable capacity as
elements are added and removed. Also verify that a full FIFO rejects
further kfifo_put() calls and that reading an element makes space
available again.

Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 lib/tests/kfifo_kunit.c | 55 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
index 233ceb896fb4..3bdd6d459a41 100644
--- a/lib/tests/kfifo_kunit.c
+++ b/lib/tests/kfifo_kunit.c
@@ -201,6 +201,59 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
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
+	int i;
+
+	DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
+
+	for (i = 0; i < KFIFO_SIZE; i++)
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
@@ -212,6 +265,8 @@ static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
 	KUNIT_CASE(kfifo_test_alloc_should_initialize_a_ptr_fifo),
 	KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
+	KUNIT_CASE(kfifo_test_avail_tracks_free_space),
+	KUNIT_CASE(kfifo_test_full_fifo_rejects_put),
 	{},
 };
 

-- 
2.98.0

