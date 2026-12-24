Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097317;
	b=dmPM7xUrGl1wIut8AIMGvitCwhidQwQaEdcNJQg+Fv2qkfhkum99sf5DiItAt1aDM0T8
	 LziNFGeIN6HrNn3SJx0rbToW4cufEm6lwHZUVS1Mt4LJjmKUbRMpgEXKhVrxbNz8tumq9
	 7BNFofV1JW9rwGQbbHMKbGcP9ARktndNrwDz4coXFPU3QT/siDiEh4dQOvMB4uEqSW88z
	 a0+tSaEMASfnltdD/gJNL7a3plkJaa1vimmWVm1ZH7VM3sjLT+2mNEQbXeR7Ssh8/aUtt
	 6m5rx2TgTLhMOr+eCz0c2Ta3ikwAJ9MZ2MBty3qxecMhzuzVPvK2y4TPu8imKNCc45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
	b=xiCjjCeqkzB1UuWja7gJH4Kp878D2m9BLZPzwFYftyzUA5Zcy0Rp5ZH3zCXOtWGp9/SD
	 HNtUVL1OyfY55LUuyXkUW6RL8NKtOMrcP/d6qVA8eOhXT+iSNrWtL0jw+YIIfcLG3c3v5
	 CQG63O8V281iqsMJ8lTPo+/9TOvvrdWgmr0Z2KufdHPJsY8QDrZLL1n/0CNk8iQnTYJkT
	 DIgq65YZnHs52rwiZRVv+rsBSBLkTtf2cDcxVmOSHrsO6oK8CuKsMBP3qw4N31N5FF6OI
	 VER/ViV4/WT+jz9eucHBtbeqmoyZdkjOQTmLZDxLXCy+VYY94eZUXhDM7sYUVvBVgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xCdhZeN/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A395606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A395606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCdhZeN/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1260346a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097316; x=1798702116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
        b=xCdhZeN/m6TsjL9Wwud4g3SyTpBkFeCXhwTLfBfp/LnmLOkcOcgsPRXJgp93GHMzxv
         BErul3laAukxK0Aus7+UI9WWfVBMFtXYkcTo/mtnejE7U7epj27a4C7gBsxTpFxHh9YM
         cjx8L7G9r5p/bSOqvHgKCX4yxBHprR3ncCExiGkatM/lLgBoq4bS9flhta2rHp/Jcnpt
         8GfqQl2szjrMqbJ6BK4JZY0K2kmNL8P3mKI1tiWzYVS9zf1LJyfYeeS+HHkxcB3UD9fE
         Dmv883hI3OwRHLmAj/6WtpvOtZPUYMNYKk+ZgNqwNSXH0xG395X38wdjj9vU4sVoyWmJ
         8vUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097316; x=1798702116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmOkwd1V+2mR5QieY37AHD0ssaNaiJW2ZaXxJY3D2Ao=;
        b=e2PMlffm/EtnyuEx/j07bK4QAf2vyHzWIGrd1Dee9R6Oi9T32wIEwVCy/kjvTrbq6A
         6lUWi9a/vn9vnXN3DInyjppyVFa7AwP7EuICdhBjK75Z/3BTrErxi5VtDnfNK/jr6Bzl
         8peiWp8spTkn8q/RyQuNWNh6EROdkB2SGqCvEh+FbfcDPVDD8HwXywrORijG0ZaIn+i0
         v2ME3yitOyXcaodfmRQ1m3HsAVYrSfa4gC7xEVtI8r5Q3j83UJL+Z3UIwBKBuaJJlYRm
         T4zq2I7vAVKjWsL4oO66tWQmiyiIGRRR/nrgdg6KiueVlq0ibc22QMT/IkLNPt3Bwm/e
         tbWA==
X-Forwarded-Encrypted: i=1; AL+hErFZqVEZehq82YfwnnmxZWEcXvcQASFKzHocrgI034AVZtv/osnjQ+xPB2Ufu+MiI+t6Q5MjP3wpKrodWRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAuklLOjl02rAqNKWsSfEXALrxPVIExQkfCJQ9LHd+lWDXfNlr
	/AsPSzGBB00C4vnU6TgiX4IxXmRePmafTdusTZvQTGvY2bgc3YuoNdUl
X-Gm-Gg: AZFdTZeonIfKgWQWEwysyi74ErOq8nGd9pOhj+1NG8lzNf4WgFhGGwvnq+nF4QZjB4y
	ZhmW2JbCN9BjyoA5gq1K40ZLpjaCdcf38VXd+biSrqOawRmEe8HwlzoMNeGyiFEqRcx6AZx3VmX
	46G0CswdBG5exgSdwzAtjSebOAUqmK5Ok9uy0T+XWdMjqcULb/QGCg4Q0+5cCKCyDyt7J98VIML
	prTH+tEKODnMyyxHLyZajR1dEqf/u3oi6fxgzC1myMKk7xKN+CWfo459jxU+VudT8bONKlQKK+g
	bu95QJoBtUHRqJ9iNUjLJwoWA0SZICQuQZnKuGzfjPzvRlUnHjxD/NuPVEbRCAL5LFRtsy8Qe+F
	t0Akkj07apTt/u5MGHa10UhaNV01TfAJP1imeYUpbORR4yPdhG8vIOwijVVYQa7gdDfpRmYBFZy
	MGRkUpnwI95uV6BnNfO2gVCm0B+bQrOuCT6rMATNYdsh9ObN9hw27FXqLrtdvLZyudaL4u1ULSk
	i+/Jns3cLoplSoY8SMUNPe2Zxs9W6hYDN00B2bUbZnqjP2icITyJGd78hgKwcMplicY+k2SijUj
	0U0PCMIKoOh7u1gnp1+sYRzgpupKCoxlqUN/JW4zLQNt8XTh5ci1cpMGHkRBNEAPHKG6X9w2D2K
	79pQnQOdrzkho
X-Received: by 2002:a17:90b:5806:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3bbbb7dc441mr6016774a91.61.1798097316388;
        Wed, 23 Dec 2026 23:28:36 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm12953103a12.12.2026.12.23.23.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:28:35 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH 2/2] tools/nolibc: fix sscanf() when the input doesn't match
Date: Thu, 24 Dec 2026 12:58:26 +0530
Message-ID: <20261224072826.255416-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224072826.255416-1-danishkhateeb03@gmail.com>
References: <20261224072826.255416-1-danishkhateeb03@gmail.com>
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
    Tested in the same way as patch 1. I also compared 32 sscanf() calls
    with glibc, and the results are the same now.
    
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 20 +++++++++++----
 tools/testing/selftests/nolibc/nolibc-test.c | 26 ++++++++++++++++++++
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 00a95a267d90..d51eab9960c9 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -866,6 +866,9 @@ int vsscanf(const char *str, const char *format, va_list args)
 			lpref = 0;
 			format++;
 
+			while (isspace(*str))
+				str++;
+
 			if (*format == 'l') {
 				/* same as in printf() */
 				lpref = 1;
@@ -879,12 +882,14 @@ int vsscanf(const char *str, const char *format, va_list args)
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
@@ -894,6 +899,8 @@ int vsscanf(const char *str, const char *format, va_list args)
 			} else if (*format == 'u' || *format == 'x' || *format == 'X') {
 				base = *format == 'u' ? 10 : 16;
 				uval = strtoull(str, &endptr, base);
+				if (endptr == str)
+					break;
 				if (lpref == 0)
 					*va_arg(args, unsigned int *) = uval;
 				else if (lpref == 1)
@@ -901,7 +908,10 @@ int vsscanf(const char *str, const char *format, va_list args)
 				else if (lpref == 2)
 					*va_arg(args, unsigned long long *) = uval;
 			} else if (*format == 'p') {
-				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
+				uval = strtoul(str, &endptr, 16);
+				if (endptr == str)
+					break;
+				*va_arg(args, void **) = (void *)(uintptr_t)uval;
 			} else {
 				SET_ERRNO(EILSEQ);
 				goto done;
@@ -924,12 +934,12 @@ int vsscanf(const char *str, const char *format, va_list args)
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
index da008684de3d..90f402c0b9df 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2243,10 +2243,36 @@ static int test_scanf(void)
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
+	if (sscanf("foo", "%d", &i) != 0)
+		return __LINE__;
+
+	if (i != 1)
+		return __LINE__;
+
+	if (sscanf("foo", "%u", &u) != 0)
+		return __LINE__;
+
+	if (sscanf("xyz", "%p", &p) != 0)
+		return __LINE__;
+
+	if (sscanf("123 foo", "%d %d", &i, &i) != 1)
+		return __LINE__;
+
+	if (i != 123)
+		return __LINE__;
+
 	/* test single placeholder */
 	if (sscanf("123", "%d", &i) != 1)
 		return __LINE__;
-- 
2.98.0

