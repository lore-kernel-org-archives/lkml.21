Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639082;
	b=t+PYOQgRybHMYMqOLyQbAhcWW2MwPmALqltgnRWiNnRCsKsMTvgk1OcILTjh/flPzTfX
	 MBUMhdoFHpmdkmXvzK1ld1cl1rYM5OeVQ29tCO5k8ijzL9FpYVa0OCf1MrVNmTyT9dOSU
	 8LInV5Cdg0/rLwNmLkKtxnW1rTCe3ks3BEy0/s+PZvJOupaUKT7EKFEcuXhKL2OJI6R56
	 OiToUbOgZvP5uOz2g9gZjJtz7GJXvzMh5RNzdTX0RdIX264UJVOg6Fkc1eRHOGQukB0x+
	 c5LzYBIpbwZ8L1lZ/n+HHTVq5iqfJ+BFXOo9jIE62TJTCaQO71Bb3woUtanktV+rxpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
	b=htyVGzsQ2LZg4nqn2la+KOO7IcIT14lzS4oX9Gy5nG7vo1NnXJzf2FPZk1Qq5bfDJ7hF
	 809Eo9tJGVzk7aQllnUbkSJr9xgAqbmBNC3XqbQqH6o3jcn5zxs9P2s3KI6iLXxF+YZaa
	 JhKzT2M4hG0XRrRNXdaTurWAEmgeT01AEVOpll8QjSZTdJcZCPI4AqzUNyDWIUvWiApbp
	 aw12h8eOAHLX87nJZtuaJLS1wjBkLbeIUhtik5Bm7OmxK2+z1xAXyGqZ727CbUYtZ2js+
	 f9Q/C9xfEnESLJrX2SsecreoE5UWMwgbbQimyKJt9l9En1k3b13one5VF2dCFYMTI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZQHhaR8;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445DC606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZQHhaR8
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71dfc4d5104so4088527eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639081; x=1799243881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
        b=iZQHhaR8Y02jkgKWhHe2mZ7cWI57N+1Wt/4mh1g4iGCCIr/UCIuwFqQblCBFp09+Zz
         Z6a/kG5zNh2i9M6gor7972i9jF+v7OFbc8BSZkqQPDrQoHXMoDu7oCzGqm3arh3j2esD
         2ZhFRQOilMJNhNGDKHvp/OVpBStIJdifuXTAOxjNJKOXw6OxSxkfnvIlksh/RQk08DTQ
         QKQe6oFI1fJ0gprEISJP1qRWvmJPXDSoH694VD0LIqJ7xiqsjWGw1gjAXa7kUh25DHzl
         i41vl6SCpMjA2Ij4JlbniV2eqKCF9gTYkqamkgMls9cFAVFHM3/kmMvexffbqDTn7nIC
         LGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639081; x=1799243881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
        b=c6/0fP4ufsa6Uaj8drVUmZwkybWV3EHrXtc8XbpvNX3SMe7fPv5x7c+VJgVnw4NxOL
         k9k4+fYvFBY7/yrDz9o4Ivnp22LRekJ8UhL1a7tvXcUF6nTjpSijuRSQoacqLN3yeJOA
         04NFTGg5Q9QbJbsN98Ohqj/DJq1s69MjUQLN4yqUE1MMaaZ5wft/USghXgRXhwNzkUw9
         3iThsPy9j01JUhi+0qoJU3Y5R/C18NCnfntN187my2z58vt18pVbBCXKYiKFVFsu9nYc
         DRF60DyTtfk9JKiY4IST7qDterlN4at5UZOVgaIi9cJq7BTyBa3GeSA3JcGl+uADkWme
         E6mg==
X-Forwarded-Encrypted: i=1; AL+hErHGxg676fGQmzJ0y3aAVhCme+wzYB5uTXeUO5QwgHu3izhT+KvGBJSLNYf1rx8WOBod2zh8BAhY6HpcF/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmEfBGUMbwHpUHEqLXRnMpbZs+gasA52S9KpjTHPJr9aNd347z
	ahRhGKcSm1c3XUEMZ96y76ILhwguXNzElghxXdJ4tqmBYC+l8CsSsCwMfydKog==
X-Gm-Gg: AZFdTZd7Zx4kUVGd6Qw4+4i6xhwNYpARTSISy71sfW12mud9vgxl3EIoj3qo5r4I2xc
	SjF7qt24SV5Im1Eojm5/H3x2Bmmu0Iz2benz8yBEDUim/D5l9Qu9HeqCiMzMh5K9EdLmAkRG+VR
	WBB22OdBcp+61VytNNHTZVjhJJDSwwHKqyVyxXlxGQqgbKYg7UBj2r4KTAXHSx9JxsPDDqdcUdK
	RgZWcc5bL0ElMquTMuq7heesDftAAJe7jmKkVp/sEOyCd4/EcLIyTf/WdmMwGkf75/1n0ycsFwC
	N2jJNCBkiMF2LaKBxg1w0OyP6bdHJ2bBp1ZIMn3/ZvTn8cKcyY5ImawthAQcbTVpRnY/bT2Hroo
	qes9+i/0r4240cHACsaVunCxo5p9dWt3byXVFY327fzFNBr6gZcV87EQQcsGybKtp1BfwIad7jE
	PF1r6nVeNgFf02D9akNlQTmhLZpYaATwqzJI+EFDxb89ApkCpSCQu7QLMNeM7euV8n8Rk36tccX
	6p2Uqoc2e0C724zECGMuVyPjOGreiEYKNRfePV/GnqdzwyllrZ3xAg+xk1nezP8hXr+6xpWAKRU
	mjmke/80TkoK6aHjyTE9WauLWCf5cekV1eMIgi3pJg6bbBwBJhKx06BDIzMGC6wJYmFgVZqVG1C
	TBD2BIdIe5uwer3qhkQ==
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr18945841eaf.32.1798639081221;
        Wed, 30 Dec 2026 05:58:01 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:59 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 4/5] tools/nolibc: skip whitespace before %% in sscanf()
Date: Wed, 30 Dec 2026 07:57:46 -0600
Message-ID: <20261230135747.406694-5-danishkhateeb03@gmail.com>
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

sscanf() has to skip whitespace before %%, like before the other
conversions that nolibc supports. For those, strtoll() and friends
already do it.

Do it for all of them, so that sscanf() can also tell when only
whitespace is left.

Fixes: 22edf1f8d4dc ("tools/nolibc: add support for [v]sscanf()")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 3 +++
 tools/testing/selftests/nolibc/nolibc-test.c | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 00a95a267d90..2614f9cfc3df 100644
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
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 6bbd042df432..0a7a717f13b4 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2278,7 +2278,7 @@ static int test_scanf(void)
 		return __LINE__;
 
 	/* test literal percent */
-	if (sscanf("a%1", "a%%%d", &i) != 1)
+	if (sscanf("a %1", "a%%%d", &i) != 1)
 		return __LINE__;
 
 	if (i != 1)
-- 
2.56.1

