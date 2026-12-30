Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639077;
	b=Ch5MHkP10Kg6ReE4Ivy/Idc77tPVCR7RTdkIc+LC+Iloh8QxWpd24JS7kYC5raip7eWn
	 G7F2jsC2Ch0nAd+aQRJVPSvV6pIo+YTfM5cA1v2Pfkz1oEuF9f0U9yx1qpO0OYw/KZK7o
	 leKrwKNbROC152/Y8Z1rlxqxdodlbio5MHUXTg38sqWyiZEG93OlMfmEgevqaZ4e2RS8z
	 O4WVkU/Cqjk9uv85fJ7b8R/ofEQDSBeoYDdmGJuJEGkSCjUAeGVS5rtBscD7WtAm/rMfU
	 5ESvZI5e5QBVttt9cHifH0gpYjgq6yOsFfWS0XcWfvJqEvn04PY+8EVtBAfviNtNSfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
	b=hYby6bg8QMgtQCk8j5JJ8RSqFcDGsz2YcUKEoqEdmezbfYYsAS2Wp8KNgjbQ9H15PX8v
	 STycb3zzrVazqZ0V7pz0HWrcD+OfDWBaiA+vnAchykX/Dc+PvbSBrX0GosGnoWHnGNFnW
	 +GN7crLzX0p++f/mOgwAXG+KsUYUsYq+ZwWYcRPA1j35K29GSjepltKB8/LajZ8ratx+f
	 Ijo3olYtwVahprh0Sxcg59z/rjdy3dplrbcmBjN8jdRMSv0xmsT1hy9OfqvWcxL8dtJ2s
	 cVt5nTEaCUKybaa+o5SOPINS7lOdMvFsDJf6yFtyLZmZU3kBzo4brDHt3iabS3grBtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijP1siEN;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DBE606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DBE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijP1siEN
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-7309ee564feso4913647eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639076; x=1799243876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
        b=ijP1siENCZi1jy/93Rs1N/mPWcMfNFIQ0Yu2HoyLxlfeU+qa5K2B6+yXatW6AMmbRj
         scOxIQuRxTz9DwBnnXRdiMNAidCAU8xGBXwnodJAsjVG07JqV8mH4pqvq/Ngns9lH3qh
         Ag4pbh8Ai7HAmEMFe6todfIssVj7pHE6UzCOhkG+GRJSOrKb1FyiIw2GNb49fPepArIL
         c/OaGNXOotJqRCWkVYlCGmhjRad5jDbzfhzBR5BvA2jMpy7StoDqofW22kyHpjOovIZm
         Dpct9hDT72Nb9HsqeevZGI59vTGLd1zeeiEK/hKtUhIdBsVC1Ze35s8Y6mAaAQwCIQ03
         bolw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639076; x=1799243876;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTvc/DXPdLw/iPAaAc+gPIcseBOHKUNHgF26ac2rs8I=;
        b=bNi2kXwlU4DtigEbDhUUC6QTRvxxJtrG7Hiu2v+GBExhoHGVPCDvMyTjRSje2LLhgv
         +mmMTl/sHNDw4idLKfC6TQkGVmHuOCgkKLI8J68P59ncHqpW+e095vELsBNI2QpzYmS+
         vDKvat970VpO1Gz7QVufDQeWuN37vHqH7uWl1TaC2DW31/cWUaM29e0/qPTav/ls6gIY
         pMCeADU0ItbP9cDHp+pfBcr/YZL4EO3nXjauuCzbBgqh9A+17c6bGcyjE2gVEo4vdpEL
         kfIhHpDc7EENQQFb0NKR6PqJr4idPABjhgObU5gtNNhlEFtuUMJURScMs1P6XCUgQ5Zr
         oMUw==
X-Forwarded-Encrypted: i=1; AL+hErH5cEbuu0+zBfucPE7t80E0bn+edTLi/4OT7BTi2NIS3CAEvM7hQ3XwrTbU/OMbp4GXzsxhTqlJ5s2sUSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtOvFua1T9fq1KCY1yBIJ/z5DP2v9WDkjj0aWupzNFjRvtqGb6
	8wNDIiIh/9PBiuxPRQIMCIz1DBef2UEQWaXWLJQyxeeq2pbhUaaRbEc4aqbvPg==
X-Gm-Gg: AZFdTZdivjtpJm5NgQB2w3sFgRM52bcXertGRZQ+QaT5h6N4tKPq+xSSN9IRbnezsQk
	hjCrWull00alY9uqQgPIcVG0afh9yU9K3XuzpmwzqTWNNocP7OcqZVwEds+8rTf+/4arUecF4El
	yKscO2w0Nxib6u6Yvji/6uccTXV0GveypWo3iK+HSjHmTUo6HqydnXcv2AU1O2D8bM88PbyXZ/E
	xeCCl708icw7hsVglVl5yaGHjVKgwB/lxnZxi4CdwdyEE5m6qHaIrNXty6CYHGCRZqkaxtNr+LC
	jYznfqlabIckySIv0cbano6h6Isg0rip8NnLL/Eiq6Cli5nSJeKQjdPhFvgh4Q0wHiPRxANW4dw
	YF0Y8RKNwHtImhLWuSFdpyDicg0Oyz4xqmBIh8XvPqwNRl62eUC9t5I1iRzR8O9Ve/IxwdQxu7x
	VEiBAv/OJ5roxfBv0ebqXAHGPV/QamXUpMhnw66O2/U4CanneTfBJN/zJbOmbElC5tAFAfIUc4j
	3KJafVtuLiCkqXDt5Uz7EAY7351gQEmH4VAnwpEXxZaBmxXGBOnWoZzpIh3pRGqqbUV6nQ3wdIL
	c21LLBsuGZSjuI8SV/esy2QTSv3ItsqaD2qo+3Br7FUMdidvaUvoS88TGhERoiY847D1AO89UHD
	Dr+mBzAM2HTBa8kwQeQ==
X-Received: by 2002:a05:6820:f034:b0:71f:b7e2:526e with SMTP id 006d021491bc7-73ac6583404mr16984191eaf.41.1798639076005;
        Wed, 30 Dec 2026 05:57:56 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:54 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Date: Wed, 30 Dec 2026 07:57:44 -0600
Message-ID: <20261230135747.406694-3-danishkhateeb03@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Base 1 is invalid, but strtol() accepts it.

Also return directly if the base is invalid. endptr is then no longer
set, which matches glibc and makes the next fix simpler.

Suggested-by: Thomas Weißschuh <linux@weissschuh.net>
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/include/nolibc/stdlib.h                | 4 ++--
 tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index cccb8922bde7..1d5f2b000266 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 	uintmax_t val = 0, limit, old_val;
 	char c;
 
-	if (base < 0 || base > 36) {
+	if (base < 0 || base == 1 || base > 36) {
 		SET_ERRNO(EINVAL);
-		goto out;
+		return 0;
 	}
 
 	while (isspace(*nptr))
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index f8f1c30bf5ff..fa605a84737c 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -658,7 +658,7 @@ enum strtox_func {
 static __attribute__((unused))
 int expect_strtox(int llen, enum strtox_func func, const char *input, int base, intmax_t expected, int expected_chars, int expected_errno)
 {
-	char *endptr;
+	char *endptr = (char *)input;
 	int actual_errno, actual_chars;
 	intmax_t r;
 
@@ -2118,6 +2118,7 @@ int run_stdlib(int min, int max)
 		CASE_TEST(strtol_hex_ff);           EXPECT_STRTOX(1, strtol, "ff", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_hex_prefix);       EXPECT_STRTOX(1, strtol, "0xFF", 16, 255, -1, 0); break;
 		CASE_TEST(strtol_trailer);          EXPECT_STRTOX(1, strtol, "35foo", 10, 35, 2, 0); break;
+		CASE_TEST(strtol_base1);            EXPECT_STRTOX(1, strtol, "0", 1, 0, 0, EINVAL); break;
 		CASE_TEST(strtol_overflow);         EXPECT_STRTOX(1, strtol, "0x8000000000000000", 16, LONG_MAX, -1, ERANGE); break;
 		CASE_TEST(strtol_underflow);        EXPECT_STRTOX(1, strtol, "-0x8000000000000001", 16, LONG_MIN, -1, ERANGE); break;
 		CASE_TEST(strtoul_negative);        EXPECT_STRTOX(1, strtoul, "-0x1", 16, ULONG_MAX, 4, 0); break;
-- 
2.56.1

