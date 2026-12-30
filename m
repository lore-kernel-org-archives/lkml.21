Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648535;
	b=Vyayjx2EkdOBJQw2amXN9B8MDketPfm7IiFJnun8eoar2BwAsXJ54nPVKz/j4RkpHBw+
	 lpXo68V5P2FEikkXD8phkTU4rCntSQ6MTt2/AMF7P82Uu4SZ0wdipil64H8HFrWwMfXty
	 2gcqt8v+V9MeAqmkJE0rqfSEdmkhJ3vyLJAGZA1Zd8pNUqCZDKEdfTAQeOyM2NQ82Of8w
	 8/UJPiwz3x/+fDFTn1O+cQn2UacmVdjMsQu471IUujc6NQKhVPVpKufKwnPoMcu7b4Xs9
	 uvNirm+Q6PqeVbnHwyp3blfG8CcJMacXOndvirVY27Io0VihPwSNcl1/vmZQG4hodrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648535;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ciL/yB7sCoby56TjZCKGAzedpIkLycG2WR34/l8knpQ=;
	b=tgmTBzKdRp5Ji2RajtEwMei1fejmrR2/Cb/r9QcpfEZkGOA+7n1og3ip4oXOBUjmMsT9
	 w7UNYLaJcBWmLkXRUp33lX+5efcFtQCKsE6Cdg7E5URqT10nqRAIaUI3/RjS8tLzT05C0
	 REH600HIskFNPsXQgGcb2yH6Hsb9mLJjSItVj7ue4REbNot+IiP+fV18umrP/li6mKyJh
	 LlA5bBurVI8/gimpAxgiRrQoHXX1nlzVvmm+kmj/UXZNnwanKI+EaSRUNMgh+LGC6EDDU
	 jRxfMg0VBiejtpN2GpBibAlU2GG17WUK1x4S3eaTpCG6+ZT2GBEewN6alTPctBTRH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fN9D6bsV;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F64B606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F64B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fN9D6bsV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798648531;
	bh=k3t+0z7I1cDqoQBwLRsnwm6IcXrTqfLYhwzU3jwKzsQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fN9D6bsVMOGBQv8fsjzWo2SvBRg6/M0HjjOEQdtELV8J/BAHVhB4uT4hsNkGojxGa
	 2oVKG+vBUAf8g0Cd5gZgShbHgrT6oxzJNqZplB6oxuujhlW210YOJqlbf4/1hB521V
	 2Q+SrblFKZKdHEs8SZVPjkhX2l6oV262LhpLnhgA=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 30 Dec 2026 17:35:28 +0100
Subject: [PATCH v2 3/5] selftests/nolibc/strtox: add support for strtoll()
 and strtoull()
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
Message-Id: <20261230-nolibc-strtox-overflow-v2-3-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798648531; l=1677;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=k3t+0z7I1cDqoQBwLRsnwm6IcXrTqfLYhwzU3jwKzsQ=;
 b=1/UG5eUDj6BJD/s936SSiWL+v3QQWzEB4YmK6ktU30fzVNRHz4zSB5nLJbwY4p1p+K0aM5G6l
 6reypppLGpSAZZJFAzQjUcEV5MnJsbN/GHOFWRXIqYqUvwsVxIVlsZP
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Some upcoming tests will use these functions to test the core strtox()
functionality.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index d16fee218279..642990a30178 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -651,6 +651,8 @@ int expect_str_buf_eq(size_t expr, const char *buf, size_t val, int llen, const
 enum strtox_func {
 	strtox_func_strtol,
 	strtox_func_strtoul,
+	strtox_func_strtoll,
+	strtox_func_strtoull,
 };
 
 #define EXPECT_STRTOX(cond, func, input, base, expected, chars, expected_errno)				\
@@ -668,6 +670,10 @@ int expect_strtox(int llen, enum strtox_func func, const char *input, int base,
 		r = strtol(input, &endptr, base);
 	} else if (func == strtox_func_strtoul) {
 		r = strtoul(input, &endptr, base);
+	} else if (func == strtox_func_strtoll) {
+		r = strtoll(input, &endptr, base);
+	} else if (func == strtox_func_strtoull) {
+		r = strtoull(input, &endptr, base);
 	} else {
 		result(llen, FAIL);
 		return 1;
@@ -675,7 +681,7 @@ int expect_strtox(int llen, enum strtox_func func, const char *input, int base,
 	actual_errno = errno;
 	actual_chars = endptr - input;
 
-	if (func == strtox_func_strtoul)
+	if (func == strtox_func_strtoul || func == strtox_func_strtoull)
 		llen += printf(" %ju = %ju", (uintmax_t)expected, (uintmax_t)r);
 	else
 		llen += printf(" %jd = %jd", expected, r);

-- 
2.98.0

