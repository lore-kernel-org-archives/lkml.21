Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648535;
	b=mtIPwYaVlb97S8ERBXV4aWgd8/MNEwGMdXccI7MN+jJ1DtKpoNoELD2XvxQPsmuFZhVv
	 aJzxPEOWhLp/TrMHbiNGs/h99CNMigXx1xYatzwSpiyDtjkWjVxPltzLVjozwi7cIhCey
	 wa2X4LfPWir7JsLsK2CwX/VQ8fPTvVUw0QP15pQ4vs1WTBQTCns+0EjkTOY+84L+J4ZDM
	 BPC+HSgT0DbPR6nY9QtmD6oNn8t+1gSdcMl7QezzvIxyoFjRYrNaym+XzccleIwMTFt65
	 fVKWJ4ExAsPl7ZxyS+bjrfRwzFrqfZlYjIq1aqfzwjnXEStPAsWTGJKbjaNXt1rPrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648535;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XsQ3BS5ZgL4FxJjxOrU5lcdU53QBQErQCxP29vBvPz4=;
	b=mxm3lDLLINF0iqqtI/PSakCDRLLOaIJW+fVBe9ZhydrGg+KVrYkX8Yz8GltfzqSoHhlt
	 NQeBw+zXovIQRpJJ1kBugkP5XbjBVppNN+sQT737y1A0wyu6EJ+QD6err7f+j6Zwyl+8T
	 MpgAhgLXzHaeOhmPIa7iYrtOOCcPP9ddtoCkEprG5Y7MS4hxhbDBdyy7gmIAcQzvM+Mvu
	 gdvZgCG9mXjbGBtrpA2TX4FAV7MiGMbagfzSp4SvjpFAQT1bPuxP0dDjFzxw6f6HB+PN8
	 eR7bSuDqtD5PVeUY6mNd9cpsZgV7CxtVxHqhIcyrkEFTNBqAXSqAKBYDymVw3jpJVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=JcRL+nuJ;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3CA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=JcRL+nuJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648531;
	bh=NaC1gbgTH1DJkyNCBhBk1APB9xa601dO1Fg7hMamoXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JcRL+nuJ26rD85wT9JUjeEZnEUhaTut9xXLImXOHw1k0EPQI4Hp1Qm1r3oMeuOQ4c
	 /aR0noeww7I+qfLrQtLHhTHnjYso9oeX5PtZVz1b+ljc+QksJi0F8sp5C8Yy0OZooG
	 rLKc4jsuFZbYUUCI+HPOCDxIjM8J9uKcKzaB061c=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 30 Dec 2026 17:35:27 +0100
Subject: [PATCH v2 2/5] selftests/nolibc/strtox: print unsigned values
 correctly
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-nolibc-strtox-overflow-v2-2-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=1014;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=NaC1gbgTH1DJkyNCBhBk1APB9xa601dO1Fg7hMamoXA=;
 b=w4fIQ3eucAoZW8cUFp1Y37rcXfccs9Oo4u4ovbN54uMzDkZ0lIry73gcqEDWEQMLnsS0GpwaF
 ZUe+eYXveHJBorcoIGDKjTS4wNjcJ/JV7I0OROfvii1gBdB+HF6XU49
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Print return values from strtoul() as unsigned values.

Generally use the %j print formats to keep the code simpler.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index dda637892d0d..d16fee218279 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -675,7 +675,10 @@ int expect_strtox(int llen, enum strtox_func func, const char *input, int base,
 	actual_errno = errno;
 	actual_chars = endptr - input;
 
-	llen += printf(" %lld = %lld", (long long)expected, (long long)r);
+	if (func == strtox_func_strtoul)
+		llen += printf(" %ju = %ju", (uintmax_t)expected, (uintmax_t)r);
+	else
+		llen += printf(" %jd = %jd", expected, r);
 	if (r != expected) {
 		result(llen, FAIL);
 		return 1;

-- 
2.98.0

