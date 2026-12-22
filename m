Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954071;
	b=c2hqURXH7Rw1pEWQf1TGmnO7ZzUUyzlWvtGeu7JHmS6ymF3VPnWQPLPaovOgj3LH5udV
	 EpB9saaE4o68jp1HEVNwcjgMlA6Wc+U/Hh5AJLtVL5jQsRVKizvisvehw/eqBROC/hUlI
	 3xVbLcorjl5Uap4MeZkQU3IfAPMiT9kIWL760o4Xeev/CGh4JxBin2BGZjDbigmC4JwPy
	 SuJWK0pdb8g1DDQARDuPHWk/Vhc9rnel9RI44HDJbEBYTjtBgYE9Wo/NrKPt/upWPS/UV
	 5jG2ZiulNNZji6VmIwTJ+zDLNnCdL+Wl8IR+F2N0J8J8U14DXPpTnb8EZmWBv0fxlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
	b=v9RtRSSDy5wC6EIm121MGSwLKVBCV+BkDylznMPKGjwlflKpzeJkomVTlUn2T7QM9HKZ
	 E71Coi6oJuwgCmBTq13LisUYDEuBH+Juedl8SoUYQRI6JOIzXK7/QzT3eNhgjEcAjCANh
	 tiY51P1GpqwE9ipSIUObDryhrceq6dkvGq+Xt+2mPzDXZwVAegIcKpv2ryJPQVZezfd47
	 xUxr1dVHZHUM6805cXuo5+H0jYi+sYM53t90Zd6OqaFbEsxKQdbC5rwSh6z2YdqByXzZM
	 2HAXTjs/cHzz+7qrxA/DVGhE+TLtSc+OeM/SGat03JvUMu34US3kYAD4TOfnkXKng/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqvb648I;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA550606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA550606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqvb648I
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7104445e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954069; x=1798558869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
        b=rqvb648IiTlfo7VpfCzZGghQUsf2xsXsXoIJziaU/7ns1ayQsfBjplY4WWgJnEj+UE
         Zg/BpaHZYfJ93B+IhoOQPbehCP2DtmEXP9fHRtYKPnM9prDgVEv+rRYmXAFuHARf2Iyf
         +rp6Bz0CRrotY5HcLeSSMyVhYjklkjoqGZBzirmg9sRqZn1y6uZHHEAQJy33c6aU6UUd
         nLmpGQVO8CkWoGvKFcWKhdqpu/wIXspHKGiEk1tqFjovBGsx2ba6fQEzcNSvPyOGPCHz
         PerihnLgzBIbsKICqPjcNftFlYSnzARf2GNRxdSIo7T7frScT4VYEcor4p8uCJ6WX2mg
         M44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954069; x=1798558869;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
        b=ZLKw0ATlShoYOZ448uUkXtxEUtYrpe9Psau+LncdctJiKcU3nde9xcAD5pOB3SbICn
         +eCb4MLol45XW6UPZdM3TWYpzUWjCvo2vsVTrWEeNqkuLF7tNxy08SX/P1OjndZba9WN
         TWjpK/6RXQ8q76d54+6hXVl3QaoalnoHU/FNcfEYnAU+VxtzZ7idk6hpzfqp8CiWBb8g
         7RtArRa1GePkw67AekODPYPzYs4pjikWMUyxJFrf2cz2wJyKCoZFbNai9XISfH4NXLWn
         +0P1ODFqUKOMEGg4GZltXzXnizCD9hQUVS4EXPeT7DJ0Z8TSPsqJ4EsDCRB2xumKDcPT
         cdgg==
X-Forwarded-Encrypted: i=1; AL+hErFIeE65KAvp5zOJa5L9BByu7dWkuDjLfeYRqfo5WyF37eNW9+bznDCLKP1WE0XyQLwIDBmmy8svFwfdSb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcgdO4ql223nquUMjqrk9fM7gcOdIznYzhKOfWqfcD/yIkWfKm
	plk4Eox/FyEq77xvepfQYNJmTSj7kfPS6s65O9e7HV5+emzlor+XOvllXPfyXXodsQk=
X-Gm-Gg: AZFdTZeN71dKG9phwGfIubZAHCDzu1d7PbG1iL1Xuw9kfmjr+9honhxOfkyk/ynVWRv
	B359noRcvFD5NpfnYVIoTjnotDkVVGL6ksB8kMzPtEJxnelwr93W+ZY98kNJ0w8avCkygbSyqGh
	zubdb0gR96BOEjS7XlpWvKHNSUiVRrbfj/Vxud92z7qoi2RGykaZ/OPYIV7h70g45rkL/gxnyZD
	bkXifZeZcMfcqSLhNhz7e/JAKHfHM8ZZLJIhidnUlua7f5/gBogqIW3qEoNIaLyBiTZi4APE9Nf
	iDk4QLxFQV+hXgtP8DUPQQ8S7scs8tfOsXZHcci4Dt8K7p9cmOYyAc3z/Fm4Zo+JaOMzT61Nf6H
	bXZnrExKmfgpaIBbo/6YYWC561fIu0D7dhvwpq6CCQzYC0Q+PkxJGz1oixQSwUsc7A+Z174Az5X
	uksooTMtrlGD5XXcJJDNYCkI0Ky59jZgd/lt3i5dkjtOOMzgGaN+uGMYWRnO54UYezChaR7MDNk
	/2VVhQ6GLvbfFdqW8Q/rOID6owNbTxkt9LPsLmQJ5gehmoRmKwdDZdgYzSjmlaJUcIisotkn7z7
	ydN/Y+kZQSJb3/C/KNSs7gwWNK3saHauEionBefyG5+UcQ3mjiFti4ANaByBt7hBYHtkzHQI4XF
	1FIQNV2L9jW+8Z9L+81POPtMMpbr8Zwd4
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr52408515e9.18.1797954069223;
        Tue, 22 Dec 2026 07:41:09 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm193398005e9.1.2026.12.22.07.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:41:08 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/rseq: slice_test: use %lu format specifier for unsigned long
Date: Tue, 22 Dec 2026 16:41:00 +0100
Message-ID: <20261222154100.65360-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use %12lu instead of %12ld when printing unsigned long statistics

counters in slice_test.c to fix format specifier mismatches reported

by cppcheck.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/rseq/slice_test.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/rseq/slice_test.c b/tools/testing/selftests/rseq/slice_test.c
index e402d4440b..e442ffc635 100644
--- a/tools/testing/selftests/rseq/slice_test.c
+++ b/tools/testing/selftests/rseq/slice_test.c
@@ -210,12 +210,12 @@ TEST_F(slice_ext, slice_test)
 		clock_gettime(CLOCK_MONOTONIC, &ts_now);
 	} while (!elapsed(&ts_start, &ts_now, variant->total_nsecs));
 
-	printf("# Total     %12ld\n", total);
-	printf("# Success   %12ld\n", success);
-	printf("# Yielded   %12ld\n", yielded);
-	printf("# Aborted   %12ld\n", aborted);
-	printf("# Scheduled %12ld\n", scheduled);
-	printf("# Raced     %12ld\n", raced);
+	printf("# Total     %12lu\n", total);
+	printf("# Success   %12lu\n", success);
+	printf("# Yielded   %12lu\n", yielded);
+	printf("# Aborted   %12lu\n", aborted);
+	printf("# Scheduled %12lu\n", scheduled);
+	printf("# Raced     %12lu\n", raced);
 }
 
 TEST_HARNESS_MAIN
-- 
2.53.0

