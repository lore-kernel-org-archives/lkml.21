Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721186;
	b=4n5Z+a83+cgt4HOhk9uBnnHZOupgXh859icwEneFhmEW0J7zg61mdJe+1yfb3JQIqf3d
	 5YsDlGlNS9HxeSn4mhZO6viUu0N2GTfD9AGsiW31Myj8GNHI2Smj3ExJ45mxBQOvu3ihb
	 c2su3Ro667SsQ9Fmqj7lzYjM3GWKkAdKhRcjGhdVIxwmzeHFXmZTaIoQ7gKkJrxRdaarj
	 BgAjp2l5TLTxSDxvPGO4HxzZc7pYe4xNdN6TGJvD7ixtaBV2nIZUbQkb2ImLqXlTyD2D6
	 zoXiHlmip+Z5PCGDpPSOib2nUEzT8fXst1Rau02R0RCnpd5jPlDHaWt2LB/CRj4HNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
	b=ApB9JCOpLVaW9I6uActR8ezRNfUtpU3hMTU/G9hpXucHQtbZU0T0+jTAg1BOtddqwRIO
	 5XeRKZBN4rOBn8NgwUZGVJMgURRFAohARUrdlxmwUZDOWMNXNqe2SanzsmjDYrUjQL5kX
	 fQ8YUtyC3BMC4Wsrhtpdt1AycYyMO5GvfQrQEV/sviTo7o3nAe3GQ35vMy8pWprfZk0Gx
	 wdDuWcl7rlGQDWnaAmBhrJh+DtoK8N5Sshpa/F8GJNS+yJ3o6YwuDcYpxREd5aL2i05+5
	 bhLsVQqLfHLAMzmZVM2JyfbnZ8c7eooibWQprz/+fu/B8MFg3Ok0qhiwOuHhI0+dk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112D1606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112D1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQCzlAd3
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59f8a10782so910322866b.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721184; x=1799325984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=nQCzlAd3io+EhEcHJFOwlsHT5xD/2TMkl8duiBItRkYDK3qoeROneyu+Dx+Cl6hgBw
         zxqbb+9ESfliUCyHihteiA+ZZdPpeCQrtDqUYsr8ZyTb4Or49gYZuopKP80uhm1BR0Ur
         gJbXBWp+yHuBtp3CtU1TyQ5EPC4xRopO5Twu4WdE4rRPmuFa2lC5R5gtO67yZgD3EtnA
         +GvdY3tlro9+ZM8WZtzFHubPztGQdq4+ZWxhJ61NyO9UNq/KN82tR/h9NNCZipMoagI6
         18jchLPum0s+BSWGuUnPFd1DYhQF9EDP9D4pS+lmog0n25K2AjGOD2dArNDXvs6q18CY
         7Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721184; x=1799325984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAMOaTqpBkMHWbtOiYPU14ll4BD3yxe1W0ZzgGhGXTA=;
        b=Y/HO7jfEtAKsCf5JNaTVaM/nYa+zGaR5x8moG/6KUdeX5axkaNvaRGIOgIddz9Nwqb
         oMbKVclpR/FykjKvkO3HDi+/1+nmmYY/+svpQ+2Kgv1rupruQkxgtaYMQCFjjKB2nCoF
         bjZGeKk+c0PD30XYkVNsM6naEL5bzuiXdeM0XXzX5ZgpV3zfzJ8aju9wAsR9TdCvXpvv
         63xDVAbfIZ7RC8nAOZJiGJQv2OV/HhmSo42o78GcWEJ8vldY041FA11v5Uv/9D/VxAHA
         bNFWC5N35wLiUoaVyIgLtnNPZ5ja343vZAhTxy7OSi1/60iWoI1jj+tUalUFoiHInsV3
         xfkQ==
X-Forwarded-Encrypted: i=1; AL+hErHidOQhq5vh137Z0bn9gsm15i3vi+JOnATkll8RAYnHTQTis9oJEn6gwDTAtgszuy3Wn9ObwFpvWcFQTwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsKsY/6uu3r9wNqpI+R/LObSP2OQdQlCvqOJWQWmEAELr6u/FT
	/mHMq4u4HLFSjiqIWTHmQmCNPVJiNALuvVMuQS3+BXCBHPlc2odiXIC0
X-Gm-Gg: AZFdTZfSkYf5Y5RAPNK7cvO1UZmBECKF0sdkV6abfqDhJWtzLki+l72eqznBrJOE94c
	5X1AU61Ts98m2EhZeirJpNIPYz0GHrm0O5dOGqpdan27tfwREM4+MrbJl3+ymKtowaHqhHeqB+A
	n1U+kUMdiAq9uRKGYlPFbqtfp4YqP9maJWt7yum9yItpxl/Vo1JgmyerNSBwH8n+NHg/Ll6c6Oq
	l9slED/39bjruVangW7NVFZ9moT6mTYwbxCLGIZ6qOLVuoDeGKBHTfL6U2GqnPdOAWStVeqjKQ6
	rcWEwCiVQIX/GTxuGRpLB9OZMVAt08Pd29mXzA/SJRV7HhyHKSt3HO1u9Tf7qhmSW3DHVBhocWc
	zzomSgorhQ6csl0XFAYHi4n3hrRJaE9svgHqmLyjavXAP1sL7Yi+WGlvHjIkEAfWNvY4R/MH93n
	ChQyzk6HGPTVn+DTmZQpOdE55u0mkeh4RLXSgts9i3vfY367eU7p9RFHZac0p/H9A0GRnbtlig4
	VGmqG++d53yf8Uab4nPgQRMNl0NY1e3MBWj6Uf1uNSG8fjr1a4OWqb6oiLVPeSzqNS6kBI0ABAn
	zTlFsnicvb8vEY+Uh9Gnb4oyOIoju9oUCwyOPh1MbXSJ3vhmuf65ll1WTJc8gmmXdq5rHjt2iBX
	mhAVs2oIDycIspshv7kPz8SclDmZ6ppyrkbPZ1w==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr1726527166b.14.1798721184234;
        Thu, 31 Dec 2026 04:46:24 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 2/8] lib/string_kunit: check strncat() termination across word boundaries
Date: Thu, 31 Dec 2026 13:45:24 +0100
Message-ID: <20261231124614.1639465-3-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

A zero-filled destination can hide a missing NUL when strncat()
appends exactly count bytes. Seed the next two bytes with nonzero
values and check both the terminator and the following byte.

Vary the starting offset so that the last character and the NUL
land in different words in one iteration. On Alpha with
CONFIG_ALPHA_EV67, offset four fails without the strncat() fix.
The test also passes on UML, i386 and x86_64.

OpenAI Codex helped develop the test and ran it on Alpha under QEMU.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/string_kunit.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..9ecce617b843 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -595,6 +595,23 @@ static void string_test_strncat(struct kunit *test)
 	KUNIT_EXPECT_STREQ(test, dest, "fourAB");
 }
 
+static void string_test_strncat_alignment(struct kunit *test)
+{
+	const char src[] __aligned(8) = "d";
+	char buf[16] __aligned(8);
+	int i;
+
+	/* The appended byte and its terminator can span two words. */
+	for (i = 0; i < 8; i++) {
+		char *dest = buf + i;
+
+		memcpy(dest, "abc\0!!", 6);
+		KUNIT_EXPECT_PTR_EQ(test, strncat(dest, src, 1 + unconst), dest);
+		KUNIT_EXPECT_MEMEQ_MSG(test, dest, "abcd\0!", 6,
+				       "destination offset %d", i);
+	}
+}
+
 static void string_test_strlcat(struct kunit *test)
 {
 	char dest[8] = "";
@@ -902,6 +919,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_strscpy),
 	KUNIT_CASE(string_test_strcat),
 	KUNIT_CASE(string_test_strncat),
+	KUNIT_CASE(string_test_strncat_alignment),
 	KUNIT_CASE(string_test_strlcat),
 	KUNIT_CASE(string_test_strtomem),
 	KUNIT_CASE(string_test_memtostr),
