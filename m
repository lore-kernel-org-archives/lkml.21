Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689110;
	b=PRfrsoKOXJ+nKG4kMcNFp4+yoyxPMPMeoybNoFRCpkaH9LuSG7a0t7i4madiJpmunpEx
	 nzzcNZtqCyk/XWOJFFxn4Iqa17QIOPZ+4XDZUmSFQToXTIvlCT/QEzIo57WV7m9gr2coc
	 b+fMO/KL/D27XBA0PY5o2IE/c5Z5YZT37BE45Ppeooy1DFF5i2A/QFBq72k+sbaWSTqwQ
	 1/QrJBCkGUncpgi9Hx7jx8JE4vLyw0Vg3AzxpvtM4foXcFSHTP5q7x09cipJ06MkiE0Pn
	 9YyLIFEvHS8rV3ZttRVEl23E5I6rhSzEqoD9icF5ot4nH9M4JA4AbxujkZj2pxMuBRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689110;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yocC6+oQkAZ0bihbwbXWqqx4Qfnp5AO6+iP45a3sKyg=;
	b=xJe4aqbJ1q0JtH4YALmdinbnr7bsaaPF4hmKP2zWnsPtqD1Ptmrwzp8DwzkahCfF900K
	 /7Y8rsNxscvc6YvTSrn1KyDb6DEKnhv9ImD8fXSffrCtHeJgFHbxNZ8VFBSu6eUzpYqRV
	 CzFVelDCa/1VrqW7jdsnZHPb6cY+5sejsxqk5IaJ5EoR2dVn+mHjeSdtjc95Enzc7QbhU
	 wtYlb3SDpcPaXNepG1KQNrFfTUFv7qUlXa3cou0MQmQ4dvSdQ68oai6KTQ8zKUzzIwckK
	 VhWKHPfhhVmtY24Uw4FaEMTUK7aW2opOBY6IH5jDOAINTQoKsjmN/hSjCOqZMIIV6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AnQZWs6u;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093C6606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=AnQZWs6u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797689107;
	bh=b35REFe7/4CkfvlrsGiAoqWmN5O/1pcT2jko9YKoBd8=;
	h=From:Date:Subject:To:Cc:From;
	b=AnQZWs6ukUzOAVWVFxruJ6oH24NcB7rNkpX8cxJooUmmQ/FOHYSEjx5GrGmvryS+q
	 S0JZHHo30YsxdSqYHHgtpf7ueUGJDGhBvdnIYyyjCTkFDEm52Nx2NBXuWBNCcwNL3S
	 v9LSe8+6Fzh4GKmJKZUqRXo69zuKxjXnbgCflGso=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 15:05:05 +0100
Subject: [PATCH] tools/nolibc: fix the multiplication overflow check in
 strol()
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
Message-Id: <20261219-nolibc-strtox-overflow-v1-1-14f1460799bd@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPduETRT1VYwH2IrWkNW0E0gI7
 +7U43f4/xWMlMngUq2gNLGxpAK3qyA8unQn5FgMvvZH590Zk4zcB7SsWRaUiXQYZcbW7w/hFNu
 mjh2U+KU08PIbX29/27t/UsjfG2zbB7TW3Ht6AAAA
X-Change-ID: 20261219-nolibc-strtox-overflow-7235c8d740da
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797689107; l=3646;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=b35REFe7/4CkfvlrsGiAoqWmN5O/1pcT2jko9YKoBd8=;
 b=t6PNWeEUx9HdLjTllEjEAGptR8NR+QnSFVvky3upj0SsSoRcABrKYDIC9JccRA0A22HX734qT
 Fgt1478+aOaDBETH6S0V7QBn3Uw7mEGZU4imlORuv3FvEimoNIhG56/
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The 'val < old_val' overflow check does not properly handle
multiplication overflows. Depending on the multiplied value, the
overflowed value can still be larger then the previous one.

Switch to explicit overflow checking functions.

clang for sparc64 emits a libcall for __builtin_mul_overflow().
Add a helper performing an explicit multiplication overflow check.

Also update the testcase to use such a pathological value.

Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/stdlib.h                | 28 +++++++++++++++++++++-------
 tools/testing/selftests/nolibc/nolibc-test.c |  2 +-
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index cccb8922bde7..08556ce75151 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -438,12 +438,26 @@ char *u64toa(uint64_t in)
 	return itoa_buffer;
 }
 
+static __inline__ bool __nolibc_strtox_mul_overflow(uintmax_t val, int base, uintmax_t *res)
+{
+/* Clang emits a __multi3() libcall for __builtin_mul_overflow() here. */
+#if defined(__sparc__) && defined(__arch64__) && defined(__clang__)
+	if ((val >> 32) * base >= 1ULL << 32)
+		return true;
+
+	*res = val * base;
+	return false;
+#else
+	return __builtin_mul_overflow(val, base, res);
+#endif
+}
+
 static __attribute__((unused))
 uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
 {
 	const char signed_ = lower_limit != 0;
 	unsigned char neg = 0, overflow = 0;
-	uintmax_t val = 0, limit, old_val;
+	uintmax_t val = 0, limit;
 	char c;
 
 	if (base < 0 || base > 36) {
@@ -493,12 +507,12 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 			goto out;
 
 		nptr++;
-		old_val = val;
-		val *= base;
-		val += c;
-
-		if (val > limit || val < old_val)
-			overflow = 1;
+		if (!overflow)
+			overflow = __nolibc_strtox_mul_overflow(val, base, &val);
+		if (!overflow)
+			overflow = __builtin_add_overflow(val, c, &val);
+		if (!overflow)
+			overflow = val > limit;
 	}
 
 out:
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..eba074b2cd47 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2118,7 +2118,7 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
-		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x10000000000000000", 16, ULONG_MAX, -1, ERANGE); break;
+		CASE_TEST(strtoul_overflow);        EXPECT_STRTOX(1, strtoul, "0x33333333333333333", 16, ULONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strerror_success);        EXPECT_STREQ(is_nolibc, strerror(0), "errno=0"); break;
 		CASE_TEST(strerror_EINVAL);         EXPECT_STREQ(is_nolibc, strerror(EINVAL), "errno=22"); break;
 		CASE_TEST(strerror_int_max);        EXPECT_STREQ(is_nolibc, strerror(INT_MAX), "errno=2147483647"); break;

---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261219-nolibc-strtox-overflow-7235c8d740da

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

