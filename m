Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639079;
	b=XDxegjpK3BC9ak3F6fjy1VXdXJ9ONfXn5wRrCaRHkqVERCBa/vKe3q/E17r3NwIVbZQT
	 w3/NiRVn/Bgoy/6XYDccT/h29DNd35w+CU4XSk15mr6pjdY2bbg3a31Sw06TWdpcUfF4N
	 nOcYTzkDSn77r998Z+bsTP4geh3uxAliBNJYHKmZPMM0SFdX6StKSVdkAZBMVkwysYtaO
	 yVUL06r+istGQnsYb72yE383NQznjRTZuF2t4c6UPDpXZSlZIcp9+2mg5aPsE98eSOwXv
	 1hV/FOIo4n/utEG2K4GDFzKq7l+6z1xj83OGeSvkRFwyuX9+AcF1F2EWd6MwXgzjYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
	b=DeHGl4k9qTUmFF4F+8JKzkV1iRwaK64ovowfPP6faO0xgCYdcmBRPJSTQdmz7y67OOuJ
	 fWdA3kFeTwzoRFAqaEO+PgcHg4CKEuH03pyhnv6ZZV2RSAhbdSYAP2qfuQEabcjKYnr3B
	 4WNHCG1U5CFELZK3mqMtPFCpWU3uIFPiEKVETJuJyG04lnBTal//o7pyKD3XSEJaZM8mp
	 IhuvuH9W8tFiEk/O5+FpipXZhy/TGQdvdLAnNE+pbfP1mVAjQOuB/rY0EXlxH7XtnjvnV
	 LS9r3EdV1IrCTMt4HO3p9OwoVRLNmI1pX5/WnsvzVAXPcQG1f9g12EwWnHBgriFG26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1dwuX9F;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408BA606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408BA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1dwuX9F
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-75badb9eb0fso627399eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639078; x=1799243878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
        b=J1dwuX9FdkGbOvlmCVz8jKpaY5Vv09RMthm3GYF9GiO8qN0sWkDmUYgUTTNYvFLp84
         aVy2WUNF2YxXDO66/2C0Ur2UUZlTjtIjMCFo2sSY0a/j4rFndp0ebcizwGzAc8cwa+Hv
         xlV00RlyZlQ4gobjd3enOSypYsSXLgWlrZIjWgSXjdnhcHvh8lRFKf4KqlYkkVjOacua
         PDn+lQJcj9+RIKTuXxJPDttWJ5UhI6mEkrm+9MhgB/NB4H4EGoqU3sIj1kSp2sk0q0UB
         lsmmLYwpPIJUQ5NK++UK72Ijcs5QAiHvJWSKkOvt8HnfkrUgj0RtDZYStKcw/vmA4Za8
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639078; x=1799243878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtrkf7Rg2WfC53rDSBrl1gNdVOF5ryQPFz5XCkmW2ps=;
        b=hODjSxfOs3C74+fczS/luYjMGJYtcnzgjlWKcsJbTqszjKKwsG/hsYoWKgowRYY03J
         UApMKJCQ5EuO60laXCGm9Mb5nqc1WaJWgdW2/bf4JQF44kOtXll9ULRNVwXLs0vb37fh
         Dvdpjx6isl1DmynK9qUqPn2SzfiM/WdWA66p6m2Z+BobSyhGuY9SvNnQ/RcduPA90VjU
         4Vpj8dABYVyH3QpijvAfrGSbBSkZx3tKFy4CiBKHQ/MrWe+aJuOCyS5NSa6Ki63gXY1D
         kbY/xYUpuzWO1HMS/rSKlEMfrgDEHwclVG3NCrHGjbTfXKGQbJjsiH15GXhIJkGec9bS
         /5VQ==
X-Forwarded-Encrypted: i=1; AL+hErHFIJBrxf63lv7g0y1QZmvdgob+o4gSe+Oi+rCb3scEXlsGzO9omiOsipvG1b1A21N4qYFLw3hD4Zw6CvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP7Li7NX9rLyS82pPOtXhluL0+2D8GzFM2mfbvwUHbc/nUzt43
	UsuG4p7Y22CR66GBK4fFm+m1cLAhrkeoVPysS1qPVRU+U5Cw1fm6zjeq
X-Gm-Gg: AZFdTZeUV+NwWsUnsgRknzo0pWxXZBJo8awmDt2HttQKay45BxEUjQq59+Rk6We50P0
	LJgKIK9jnXb9MkDPD+4IKTCX0FuxqOQtufZArSwY+urDFwXWRZ6TuPeyqBGCq4CxDyotB9BJWeN
	lZQHuoDi68yuS9/SHI62VHwMAu7Hc6Dj0/qEvqqAQSNCw9VE847KOuRLuIDW18rrU3P2hVxyAPz
	Muze6aNw7CF+2ppz+MqJGPMmtcbD04K5iFcRSHJaCxvdD+g1ETs8MHpSA/hM92lIaiG4kRXDRyW
	vFeUnLaoVhLyA3mg2vFdrYQzcN/xER0yQqnwzJqil/CyI4nNf3Sjr3b+5MTtbwA7cFnloLQcCrf
	9Hynz0Y4eB/oNwbA5YiEXz0iu8KFDLdGbqdN+qmZxiMseRg2OS9rEBqhuqiqR3kzBvBZVLi3C0Z
	uoV8XNAWrCTlI7Fc+1WViM+jbuHTh62MZy/Gf28EfUQq0mAI8nbNZ+WjLpi3oJVZiKJuf1ISQtP
	YnFIXJGBpvYnPaHJGlXzMCH6HNrfup+XqdoOL8EQ2smM1lgoOUgbX9jvbRq3aXUfDL7TxQMbym+
	oMInJDgca9KVE0KB51l9pZjFo2xzC3ci2aKPbuDMeVBv3e6+iEZPDuxNZGvKLenzg30lbldqYYL
	yP+AVG9RbgvM3Yu/7Cw==
X-Received: by 2002:a05:6820:3382:20b0:71a:fce6:c045 with SMTP id 006d021491bc7-73ac79bf5ebmr14429498eaf.68.1798639078188;
        Wed, 30 Dec 2026 05:57:58 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 3/5] tools/nolibc: fix strtol() endptr when there are no digits
Date: Wed, 30 Dec 2026 07:57:45 -0600
Message-ID: <20261230135747.406694-4-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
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

If there is nothing to convert, strtol() has to set endptr to the start
of the string, but nolibc leaves it after any whitespace and sign. A
caller that compares the two to detect this gets it wrong.

A "0x" without a hex digit after it is also skipped completely, although
only the "0" is part of the number.

Fixes: 0cf24d36bb27 ("tools/nolibc: implement strtol() and friends")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/include/nolibc/stdlib.h                | 8 ++++++--
 tools/testing/selftests/nolibc/nolibc-test.c | 2 ++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index 1d5f2b000266..fda908249c7a 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -441,6 +441,7 @@ char *u64toa(uint64_t in)
 static __attribute__((unused))
 uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_limit, uintmax_t upper_limit)
 {
+	const char *start = nptr, *digits;
 	const char signed_ = lower_limit != 0;
 	unsigned char neg = 0, overflow = 0;
 	uintmax_t val = 0, limit, old_val;
@@ -467,16 +468,17 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 		limit = upper_limit;
 
 	if ((base == 0 || base == 16) &&
-	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0)) {
+	    (strncmp(nptr, "0x", 2) == 0 || strncmp(nptr, "0X", 2) == 0) &&
+	    isxdigit(nptr[2])) {
 		base = 16;
 		nptr += 2;
 	} else if (base == 0 && strncmp(nptr, "0", 1) == 0) {
 		base = 8;
-		nptr += 1;
 	} else if (base == 0) {
 		base = 10;
 	}
 
+	digits = nptr;
 	while (*nptr) {
 		c = *nptr;
 
@@ -506,6 +508,8 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 		SET_ERRNO(ERANGE);
 		val = limit;
 	}
+	if (nptr == digits)
+		nptr = start;
 	if (endptr)
 		*endptr = (char *)nptr;
 	return neg ? -val : val;
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index fa605a84737c..6bbd042df432 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2119,6 +2119,8 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
 		CASE_TEST(strtol_base1);            EXPECT_STRTOX(1, strtol, "0", 1, 0, 0, EINVAL); break;
+		CASE_TEST(strtol_no_digits);        EXPECT_STRTOX(is_nolibc || is_glibc, strtol, " -foo", 10, 0, 0, 0); break;
+		CASE_TEST(strtol_hex_no_digits);    EXPECT_STRTOX(1, strtol, "0xg", 16, 0, 1, 0); break;
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
-- 
2.56.1

