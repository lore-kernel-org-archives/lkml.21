Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639084;
	b=qwcZ/1X2RcuuBvtzAsZn/m1H9X41O8HPOR6ouKHbFT1UL2VrWWeI0CR61pN+xm3lb2Hg
	 fUZW8pD4HUmRNLJL3Cn9qTySeZWfMTjl0BDICeIhjS6ZLV8TFSZe91XnhRG2CSkFBxVU1
	 EXqkHX6ep51F52a6kCvCsfT5pjzQ4xkMNyftSbzYYPNcKMWDyUth/OfAbw0TBVNicIPQF
	 Iz+Y0be22ZN+L15caTeMlZ1N58tGoG2lzAScnbX2Hx7qOqUK24z2I9T++BoiKMCM7KTjs
	 v8Jci5t838wi8nWqLBBfN808x2UiFD4m7rR9mDdnAQFDm4dwiS8EfVgAN2FGqp6ufCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
	b=RjoGpUNFqp1TKgo9mulZWsjxCx6xIpTe7G50zFlINkRB3vfm/HBaYz2HwjF5p3zTFBHO
	 bIqGTxr6cUDrVnRzMTWoaeVihLCkVVQkF53mPcpOQ5cd5uyh40Os1n2pvBNK7i3973Q1i
	 IcpcIwiCXd7X9JRcl06zHk4rkjx2PwVA/t9u0vUQTKodmy/0sX9LQZr2CQ7BPGwmYxeYb
	 yYhqncSoUtwRKjcBZTqSgk6xqUJ6NRcl+a8JUUS4nqS7uGl2E5aOJwBL4/QZUAO2X0e4f
	 E7walSdpqiigcrxcr5KnXUkD1NZIkm+QzQzD1IHmVS0W69FTVfLPZEKkD0l9VWBHdQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/5ZiS6E";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C52606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C52606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/5ZiS6E
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-865d82bfaecso4438671a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639083; x=1799243883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
        b=D/5ZiS6ELL9PolSCVdN/uBG0lvOVXi3At9zqWV7RDjudPcpSefb5ZnnbYY+EePYPY8
         4Sz5uQXxeZod9qD/j7zCUhThOwMPORv/tZwcCoZzMM9vXzW5BiWFTwZ6mBo3Jsr+w3Ij
         rJMfTpThiRfsjo0GdPFgjM6O6qsJ2FV5m8AqX2J2iLcSGiluyrcvme3KifwLAkvXHM3r
         Lns8XmVXGFhGe8jwLtA4vVIjL1cZZg7bSnRfXnJHsE8rxHMDAflA9LcrK8+9nsz0bHCN
         EU9ZnzuSMZFtt923bWsQp5xYxQNbo/+pGRNeyIf+rCOTdhlxj/hK3DBRqceENoGiXYW1
         qhoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639083; x=1799243883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c41tLGeyWZgOci8fvSvNVwQ7YVcVc56Xp4ianRZo1dU=;
        b=PQVQ381rMQ4BarDNWOCthU0nffgSPlnriNUWusR6vyMjkzSJNrnre5YnrWz+8yGOv3
         wh/Smt6dL7E5uR5hjsf1MoAnR7AjvgIbF58+kQUdyKRdwop1BwEfOlHlYkqpy1zc3SHt
         sYu8ajA/foFbdIvR4gQ1D1b9o+KPANTxhXeGkRmZN0Abm879+eKjhRK5tiA1ZtsESa6P
         mqgBMUTz6BH6IUgNGgtMIcr3dhSoc/yETD3axyEhAY2OL1Wf1A00sjTTk6E+eyPdO3Z9
         LdnVHZ2+rr5VgZ2ueWImEomxDodg1eohA8Wcvqr+ywNw+Z0IXEbktymAZVK0nql+uOja
         peeA==
X-Forwarded-Encrypted: i=1; AL+hErGwIYzHLmPifMUoYjWSPmZbcmyDOhXkqUXAdHGOkKmmCzTOseZLzR79Dn8x9lBdSDVxOO66Cmx7XasAzCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnyCjyVFtkVCwT+RGeDM9FxNzJvgZA33PKMZ+wFwXlJtyriyWP
	7noRDAj8LEmcfPK78b0Mvo8TG/baR+x0K5aC5eapEWk91TEtvz8XNV2C
X-Gm-Gg: AZFdTZfhZ4LXq2K2LUg37JJ8hGzoB3K/e1xwD8FFiJFKZnd7gGeJer57eqYHJsr3p7A
	kAtQ+xNFO4oWzwmsD/W/MO8OazDMiSgnOjd4lhIAhrw4RTJbAGyMGhA4HE16uPxd+9ZRu6M5ISK
	yXyjGVZs1MPvcy+aMeTGc5istBkKd87ZOaRkvbVk4KLpYXJtvAeBuNMCdR4x52gA846tebebMMc
	VRlDPdiqjwfHnieyHL62/fE+fJAW7CfnNFaH3nT3FY8S4YRvcSqYP/LAs1wyXomPr6Jmwtj4M4G
	Cwm+nndt5XqCm4oVDqkZ8mtSiJJDGhGxNoAbIfGJy+hMKqSb2H1u/qzDBQ6Ovo7Is41rR26MU29
	IuedvT1rC5Ijnax32MBNITcHRckyENwSXtnsw2V23Oeikf9dVH2vGayilab5JneDdkizTNDt5ca
	+W0aiy/466ynvp65dtkUFxOqY9UnCf4Gb68+gfiFg5YP9Ia1Z/SSr2cuDvOp8qnSFXXpPYZiQht
	DZyZQ1LCcUsGZFrFHEGR0TQC4NYp9VzMqPKFzdGDA8QuuLI1OSvvAZFy6gYi6D2D3sTQEbJ62W2
	lzX6gk9u2D6hVKSBZHIr+P8GGbiLEZTrn5Lq6Z+BHP20g+NX/WUZF7gOghjd0InydtEWeXg8Mp1
	WaRqUKdJOIOFVTDYFZw==
X-Received: by 2002:a05:6820:1c8d:b0:745:f54b:f310 with SMTP id 006d021491bc7-745f54c08c1mr13424618eaf.4.1798639083388;
        Wed, 30 Dec 2026 05:58:03 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:58:02 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 5/5] tools/nolibc: fix sscanf() when the input doesn't match
Date: Wed, 30 Dec 2026 07:57:47 -0600
Message-ID: <20261230135747.406694-6-danishkhateeb03@gmail.com>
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

sscanf("foo", "%d", &i) returns 1 and sets i to 0, because nothing
checks whether strtoll() found a number. It should return 0 and leave i
alone. sscanf("foo", "bar") returns EOF instead of 0, but EOF is only
for input that ends before the first conversion.

Stop at the first conversion that finds no number, and only return EOF
at the end of the input.

Fixes: 22edf1f8d4dc ("tools/nolibc: add support for [v]sscanf()")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I also compared 450 sscanf() calls with glibc. The only difference left is
    "0x" without a hex digit after it, for %x and %p: glibc finds no number
    there, but nolibc reads the 0.
    
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 18 +++++++++++++-----
 tools/testing/selftests/nolibc/nolibc-test.c | 14 ++++++++++++++
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 2614f9cfc3df..9c81d6c93999 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -853,6 +853,7 @@ int vsscanf(const char *str, const char *format, va_list args)
 {
 	uintmax_t uval;
 	intmax_t ival;
+	void *pval;
 	int base;
 	char *endptr;
 	int matches;
@@ -882,12 +883,14 @@ int vsscanf(const char *str, const char *format, va_list args)
 			if (*format == '%') {
 				/* literal % */
 				if ('%' != *str)
-					goto done;
+					break;
 				str++;
 				format++;
 				continue;
 			} else if (*format == 'd') {
 				ival = strtoll(str, &endptr, 10);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, int *) = ival;
 				else if (lpref == 1)
@@ -897,6 +900,8 @@ int vsscanf(const char *str, const char *format, va_list args)
 			} else if (*format == 'u' || *format == 'x' || *format == 'X') {
 				base = *format == 'u' ? 10 : 16;
 				uval = strtoull(str, &endptr, base);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, unsigned int *) = uval;
 				else if (lpref == 1)
@@ -904,7 +909,10 @@ int vsscanf(const char *str, const char *format, va_list args)
 				else if (lpref == 2)
 					*va_arg(args, unsigned long long *) = uval;
 			} else if (*format == 'p') {
-				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
+				pval = (void *)strtoul(str, &endptr, 16);
+				if (endptr == str)
+					break;
+				*va_arg(args, void **) = pval;
 			} else {
 				SET_ERRNO(EILSEQ);
 				goto done;
@@ -927,12 +935,12 @@ int vsscanf(const char *str, const char *format, va_list args)
 			format++;
 			str++;
 		} else {
-			if (!matches)
-				matches = EOF;
-			goto done;
+			break;
 		}
 	}
 
+	if (!matches && !*str)
+		matches = EOF;
 done:
 	return matches;
 }
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 0a7a717f13b4..c3b766484306 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2246,10 +2246,24 @@ static int test_scanf(void)
 	if (sscanf("", "foo") != EOF)
 		return __LINE__;
 
+	if (sscanf(" ", "%d", &i) != EOF)
+		return __LINE__;
+
 	/* test simple literal without placeholder */
 	if (sscanf("foo", "foo") != 0)
 		return __LINE__;
 
+	/* test mismatches */
+	if (sscanf("foo", "bar") != 0)
+		return __LINE__;
+
+	i = 1;
+	if (sscanf("foo", "%d", &i) != 0 || i != 1)
+		return __LINE__;
+
+	if (sscanf("123 foo", "%d %u", &i, &u) != 1)
+		return __LINE__;
+
 	/* test single placeholder */
 	if (sscanf("123", "%d", &i) != 1)
 		return __LINE__;
-- 
2.56.1

