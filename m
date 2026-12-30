Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648535;
	b=4zMkRWXejMW4KuZYynDBtlkWWeX0hF+CkItlbvOqA7AyqjLldxzc0/m1IpzPHgyHiqJF
	 QxwZQTGTCZdWnQ5jeRo/9Iuyl1Y0VhjxZn0Xk1u0ifrjOE5amyXcx0XC1boy8LXnMcZRI
	 6/M7Jel97VLrtlcuezz3NLd9yvK/taLBoq92dIa04k+qlEGXnRK111ba01/r+OPqgUDw5
	 JpaagGHfS8jCkfrK00I3zePs9eAg2BSQx2vIb4lHynEI7oDG4whXFWYbQqLjzJ99Jhk01
	 DJe8QDMrhmGQCzf10MKs0v5S+m3CwKT+zEv55gzMx5LKRXDUP6qVtMBi/n1JQ+T2vBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648535;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kTI6iVazgixUPPSonp6u4j0FF0UnI7F1LTSwUC+CDCY=;
	b=o7JvYygYoWKztap9s6guFgqDOTglE9YHtsuVU6lq67nydB8umdHxX7T659MsKGW31WeO
	 BqE/5BTNmfJaPAmSeaNfF7DeazWnnLudIjmN9yPhT2U084WBXMGHu4YIivv98IqJoaTvb
	 6IT1JGXnlBdXjFHGxSbDdA9TR7r/VTn/S6f4N+3NakEsuWrCv0KCNAXiqry8dfQwmfuNL
	 y48gOXG3P5Zeju75uLJlCVO+wVRFnMsva7ckwNgtc98BpsRmUcXX3ACxzfmS7ahIWYXnK
	 8ZaN+qn13ePh2lsWOaEot+kWTGxU0s1xSoztWAWzZiNUzEAL5FM2QZID8EOPPNcUFKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=RTZopsYB;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F576606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F576606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=RTZopsYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648531;
	bh=tJd2xFxdSguxJGLS8Fea+rDlJw6IobfnGvxJMwL7TLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RTZopsYBEwu8fdos3t4WC/+XUQJz8QJDeEKOWOlOWqGVxwasVcZPSjexufUxJddZJ
	 b7Glb+Nl3qnH4MNz/6jtFmXOFo/EwNJtwspl1eboQT4GvAKuWhnG4oDaNxpHmcjU+/
	 4pVS0AGAxXjkF76Ze3cOyqUI14EoytL2gGw3YMjM=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 30 Dec 2026 17:35:29 +0100
Subject: [PATCH v2 4/5] selftests/nolibc/strtox: test around the overflow
 boundaries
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
Message-Id: <20261230-nolibc-strtox-overflow-v2-4-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=2230;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=tJd2xFxdSguxJGLS8Fea+rDlJw6IobfnGvxJMwL7TLU=;
 b=REbZFdVGWcNbcP6G6I4C6kCMNksH0zcdjyShsKCN4Zsk+KWJxpcPOvTekJymY6fQuX1JHMQat
 nBWu14csrn0CCRbPKy9wJoJgN46zVkNjXus9VIQCJVgbC9rF9U2De8m
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Add some more testcases which make sure the handling around the 64-bit
type limits is correct.

Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/lkml/20261220075925.47b4482f@pumpkin/
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 642990a30178..158790e01130 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2208,6 +2208,13 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
 		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x10000000000000000", 16, ULONG_MAX, -1, ERANGE); break;
+		CASE_TEST(strtoul_overflow_base16); EXPECT_STRTOX(1, strtoul, "0x33333333333333333", 16, ULONG_MAX, -1, ERANGE); break;
+		CASE_TEST(strtoll_ullong_max-1);    EXPECT_STRTOX(1, strtoull, "18446744073709551614", 10, ULLONG_MAX - 1, -1, 0); break;
+		CASE_TEST(strtoll_ullong_max);      EXPECT_STRTOX(1, strtoull, "18446744073709551615", 10, ULLONG_MAX, -1, 0); break;
+		CASE_TEST(strtoll_ullong_max+1);    EXPECT_STRTOX(1, strtoull, "18446744073709551616", 10, ULLONG_MAX, -1, ERANGE); break;
+		CASE_TEST(strtoull_llong_max-1);    EXPECT_STRTOX(1, strtoll, "9223372036854775806", 10, LLONG_MAX - 1, -1, 0); break;
+		CASE_TEST(strtoull_llong_max);      EXPECT_STRTOX(1, strtoll, "9223372036854775807", 10, LLONG_MAX, -1, 0); break;
+		CASE_TEST(strtoull_llong_max+1);    EXPECT_STRTOX(1, strtoll, "9223372036854775808", 10, LLONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strerror_success);        EXPECT_STREQ(is_nolibc, strerror(0), "errno=0"); break;
 		CASE_TEST(strerror_EINVAL);         EXPECT_STREQ(is_nolibc, strerror(EINVAL), "errno=22"); break;
 		CASE_TEST(strerror_int_max);        EXPECT_STREQ(is_nolibc, strerror(INT_MAX), "errno=2147483647"); break;

-- 
2.98.0

