Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290029;
	b=ztUfGIEaJv6auvL6rea6t6euErQZ1anTNm4JB4qEqkP2N/IX7v1Bxx7xsoY9XZnnMhNX
	 T3PlcuxBzNBUdom8cDBovjRq40ibSeYyavP3adQaIxuzedx0sXd2mITFEKoiif0lTqBgk
	 WikjridErHge+6TlBf6j9NATwOETZC5Lz55VJX6+p0kPrgZahmU1LTgyrEkHVlNB1+bxs
	 NbPJOQV6NoVSRSNkqdQDEkqq68HVzWUGikCEqG3kYHYlb0gLuWMIjmKxBVN3R20HLgGpa
	 GV+C0bkdyN6kQaP4HwApx3rsHHjm9mOcAQYctclGd1dIIgFsMgCEVrYPN6vY0mLBouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
	b=Ime4VH+qrJX9ZIQ/RC+HoeCX7RX0UE20W2v86TdCkUS6d4MS+8TYaPUAlOB071Uki+e8
	 5O8+xCsIfgFpFac5KVwnVEFjuCLeLKmtOBp0o6bNaWWLYKqBzY/KNyTcXZ9rMipDc77dz
	 yLSBPm2yVJ4lmFxe2aJg6BIkc1WJiB18PJCIUvZGnRy/0U59MORwmQVPljc83oazfQH8F
	 pRYUL65o5ywviIuTDfTxzdlQxeWhWXjeJfAIzIeO+2SuHerrK+B86GsAcbOZc6nPpY4ZD
	 7xdjKn/qYkFLi9Rgpma4OcwHvyxIlnw1cliJqYh9zmbFAW5dRkctd7r51IhN3LhnsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW0xwH0T;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346A3606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tW0xwH0T
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2661194eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290028; x=1798894828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
        b=tW0xwH0T9vbAtNk55QGM3MsIaE3Huad6eB06qZrinkF+Awz/2QPE4O01DKB6NrhhIu
         z5ukqEXgbrbYP4uvfzsb05YS70AK4I/VTQG4HdSbbMt/9sfSJ7LB7sLDK1r+6tNVtMW2
         h/sF+6LtTd7YADvjDyViLSVysBeyptRxJeRTTViEV3UI0JKN1WWo4HA96NPUCFnflSTe
         kPPquvDKe3FvkLtbjUPZJ+6lNtKcenC1HvXTVo4EJncMYuA6hEPbhf1nw5h+ZXuk0laG
         0Q2G2ZvutkhSAHXsXuI0Loq39wPuhfrOgEYJBw1VHMRd4y7+gg95mwDLuyEaNCVkGxNs
         0uJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290028; x=1798894828;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HH4VNdzFIyPib9zzSJy8R+i10FRrw7PaE2xCZpu9X1c=;
        b=gUGGopn1ux727vDN5BcQ6zwZfSQ0KZ9Zb7Bjuhc8TPPJr6qXCv0qubAoe1cHcJ1mNT
         zO/6k6HrPDNos729araQoGfIX1GEw4QnchALGOa3PYYDBalxL8wSEMNsAic5l3kOwnKG
         qa0+iJU/t0h9Z8AOYX4eItM3d0AGd2TxLUn8xYYMJUiH81N/gStos6CAhtc/+sN3vBDp
         D0l7HNBpA5eb/LIQ9e0earqQJmK+0GJXpv237qDngME3dZdeEcGhqQ6OU5Nx2LyVZPB7
         Sa7BYS1YMPrJXlfwUF7Tp2DzX7STB4WqRQWd0HUswy3Su3ez0cwPwKVzhd7xS5hSIw8I
         Juuw==
X-Forwarded-Encrypted: i=1; AL+hErEeUMls1TAzIm8USIf/u1A9IQRqfrWyUmic08a5KFCaNqTHIJU76Lzc7h9xjofgjYyBGTEzzKRKh383WMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpVjprKr3EkuiLV4WM+2730npVWYxCXknmB+7hizVPCMI8UKHI
	AV0KVbKcdxPyEOg0i0DqoQGBChZMv8sCRYIuiRESMVMtWi9SmAn1DqAX
X-Gm-Gg: AZFdTZfTVaZQxOO/bAfeSvNGRGAtn+x+oBQO9EFuoUNWDklHiC70/nlisWI4aL4JlPx
	kE9lVKdyU9Jz/77NYYRLn1GeW1uQyVg3gPSyY1dT0mxsL+ARvYWqlj4XapIL00WpF5+2MjX9i/L
	f3Co36GF+aBWSYsagat6Y0q5ecreSMdBVmyFl3jFiZro0NqFDevSqj6WcVHhH3IT1oAzwdNoZ2l
	HYGXtxa6sz8gd+E4Y38oonegk45ewYpzn4my5f5W6NkSxia5EH2iCcVX6toLIA1i8BSk2h+YAex
	IERyhxbqofGljUc6diGX7iK+2SkR/5qw2EOw2I1i1+T2h7CHmMM/UQ977l72dCdhAVlRY/tv0Wd
	sIqj09oyO/G+4TEECe96RMQDLrbqoA4pG3HBgWIOs8ApOqlQqtsvsiGvDtiRC0/CcJdtcivVQGd
	ubLFjNaur+87POm3ROSG8f6qOI3fPlx0LIxZpLJyCQZraX6dsm2ykC/ilJuY/Y61LBoDTuMsKLG
	EL6nDlvaej7VEObF1rhSrMVYht83ks991TTNi//OwEsoB244Su9WjlMZpPpK5Tm9jm7vSkCnP70
	DBz1miNs5za5Qj1SHhTrfCnGsfrPoWpF06/e90mFk59ySqqSheiFOxj5ZMs=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr23118985eec.1.1798290027969;
        Sat, 26 Dec 2026 05:00:27 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm30126074eec.12.2026.12.26.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:00:27 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Stefani Seibold <stefani@seibold.net>, Andrew Morton <akpm@linux-foundation.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] lib/tests: kfifo: Cover short peeks and reads of records
Date: Sat, 26 Dec 2026 21:00:05 +0800
Message-ID: <179829000591.35100.11475160912494031184@gmail.com>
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

The existing peek test uses an element FIFO. A record FIFO also has to
skip the record header and decide how much to consume when the output
buffer is smaller than the record.

Queue two records of different lengths. Check that a short peek leaves
the first record intact and that a short read drops its uncopied suffix.
Read back the second record to check both its length and its payload.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex helped draft the test and run validation.

 lib/tests/kfifo_kunit.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
index a85eedc31..1e866f968 100644
--- a/lib/tests/kfifo_kunit.c
+++ b/lib/tests/kfifo_kunit.c
@@ -7,6 +7,7 @@
 #include <kunit/test.h>
 
 #include <linux/kfifo.h>
+#include <linux/string.h>
 
 #define KFIFO_SIZE 32
 #define N_ELEMENTS 5
@@ -198,6 +199,32 @@ static void kfifo_test_peek_should_not_remove_elements(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 3);
 }
 
+static void kfifo_test_short_record_read(struct kunit *test)
+{
+	STRUCT_KFIFO_REC_1(KFIFO_SIZE) fifo;
+	const u8 first[] = { 11, 22, 33, 44 };
+	const u8 next[] = { 55, 66 };
+	u8 buf[sizeof(first)] = {};
+
+	INIT_KFIFO(fifo);
+	KUNIT_ASSERT_EQ(test, kfifo_in(&fifo, first, sizeof(first)), sizeof(first));
+	KUNIT_ASSERT_EQ(test, kfifo_in(&fifo, next, sizeof(next)), sizeof(next));
+
+	/* A short peek leaves the entire first record available. */
+	KUNIT_ASSERT_EQ(test, kfifo_out_peek(&fifo, buf, 2), 2);
+	KUNIT_EXPECT_MEMEQ(test, buf, first, 2);
+	KUNIT_ASSERT_EQ(test, kfifo_peek_len(&fifo), sizeof(first));
+
+	/* A short read consumes the record, including the uncopied suffix. */
+	memset(buf, 0, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, kfifo_out(&fifo, buf, 2), 2);
+	KUNIT_EXPECT_MEMEQ(test, buf, first, 2);
+	KUNIT_ASSERT_EQ(test, kfifo_peek_len(&fifo), sizeof(next));
+	KUNIT_ASSERT_EQ(test, kfifo_out(&fifo, buf, sizeof(buf)), sizeof(next));
+	KUNIT_EXPECT_MEMEQ(test, buf, next, sizeof(next));
+	KUNIT_EXPECT_TRUE(test, kfifo_is_empty(&fifo));
+}
+
 static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_reset_should_clear_the_fifo),
 	KUNIT_CASE(kfifo_test_define_should_define_an_empty_fifo),
@@ -209,6 +236,7 @@ static struct kunit_case kfifo_test_cases[] = {
 	KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
 	KUNIT_CASE(kfifo_test_alloc_should_initiliaze_a_ptr_fifo),
 	KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
+	KUNIT_CASE(kfifo_test_short_record_read),
 	{},
 };
 
