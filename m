Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594728;
	b=5pc5JtTNtaoA11U4qntnZkKQ5P3A05Auo5uhLHoIYQ3PDgXVgWvu1N30tjYq76r0llgE
	 z32tZwc0nGDz/8MuTcy1JNJ6b+o2VoMk+F50nTg86GPEj/DaIElhL7zfqaLfWe2by5mtB
	 l7P1hfx9we8yFF8jODs4EuZjPFjnH9lXAJ5drlt85ErrVw7OcCsdBsY7JTHarRoTgJvpH
	 YoZX78ZgXM1LFVr2MmdHPCdQ4dcVO1cQpBLKMVRqXvrrittykpyZW9u/oTr/HpWw73wFw
	 2EbFm6gOSsN7s17NzDZ5IXbHAoyUNdV0FjfTzm+fktzaQyWF3Psjaof6HHC3OfS44sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594728;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=t5rnJ+YVfN2JbcYXwQEUzCUT8hkK0Z4e9iIJePNeoU4=;
	b=Ccy273yX09HP7MANLDjleBU21ROLBiJCFKJG11Jd2ev7c3/bg5hZ5/dW/Fxm1C3zXS0b
	 GXMuWW2ExbnzbmL2Lhtp691ncGXLKZ9DrkpKPa6kDTqfu9uB3M7yLexa4S5381oU+vqvi
	 RyVsSB4SZ6EmpO/l1Ps2Ubs1obyjV09jhLwLHOZKf4G6u2twHrFyEwu3QvH56OtcY0mi9
	 Y0PpQbqQNZN6BeEId5Cn6rwjz+2gbYIYMH57pw/2vGj251y7dphe04WHeCPPqItIH3Xr2
	 p2EZ+S5dGcq/GUI4oc3fEy96i7PhFj2MgpCTcVxInPN8rMmjFQYE6wKaFnKuvt1lURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DK6eV3qN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gEkf2b47;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490F1606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DK6eV3qN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gEkf2b47
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797594725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t5rnJ+YVfN2JbcYXwQEUzCUT8hkK0Z4e9iIJePNeoU4=;
	b=DK6eV3qNHpuiKPHOK8Iu5HAe76XSIhGNOg2+dPm4ZWL1KgTiqr4Y7oaWmllru8L8Gp1gEV
	lK097tF2QfUYZytoeDb6vc0AXjquN5RKNCPi5XqXaf2XHUTvmBP4pHbbZc2Nag1jUlKoN4
	OQDBSh/ECPXBth25voUbPSMZV3jk7MaeNLmT+mMeojDS4Gb3I+itS2GEkAQ/jdrklGsaKh
	Lv02tz2oHdQrMPZ20TLjCJpJ6WN2hrp1QWX6IE7UUw5DBCjsOoxnBgVD9kd6LRBFjb2iPC
	u6YYIvfTrxI7GrqJcHtnSPgJ9YSTdG1B5o7xnAGLkz2jgYMz0cZd4GzwsjbN9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797594725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t5rnJ+YVfN2JbcYXwQEUzCUT8hkK0Z4e9iIJePNeoU4=;
	b=gEkf2b47XFe1THkaKHPpAw8noyu4zVWoyPxdoQykDlU1aXcdWuT5TQE2urOpuS1pY/CFq/
	coKmXPsh22HTvpBw==
Date: Fri, 18 Dec 2026 12:51:57 +0100
Subject: [PATCH] lib/vsprintf: Correctly format negative timespec64 seconds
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
Message-Id: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQBBvSXqV0YXSiU2gqmRgE8
 e6NunyL/zcQSkwCz2aDRIWFf7FC3xropy6OhDxUg1HGaqMdFpkTxxww0thlLoSZv2RbVF65u7d
 qcI8ANZ8TBV7P9et9WRb/oT4fP9j3PyYCsDF8AAAA
X-Change-ID: 20261218-vsprintf-negative-time64-0b085b60d89f
To: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: printk@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594723; l=2088;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=FZv6VmOplGK8zvGS+SxGci8C+G1khaVPTNEcnc47Rpo=;
 b=qe1c6KJFHtkVc+H387f6aJO9e5Nk6UaLBV6FJeF3/ie5Qf4ky5xmlLErLJRBNNdwfeE85tTZ8
 gL0jeuMedD/AG8CcrAu0D4ayk9MAUp7HQjt1gqpedGM8CfEp6Kxfqtb
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

struct timespec64 can contain negative seconds. Currently these are
formatted as their unsigned underflow equivalent.

According to the documentation:
    The %ptSp is equivalent to %lld.%09ld for the content of the
    struct timespec64.

Fix the formatting to print signed values.

Also add a test.

Fixes: bccd5937447f ("lib/vsprintf: Add specifier for printing struct timespec64")
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 lib/tests/printf_kunit.c | 4 ++++
 lib/vsprintf.c           | 8 +++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/tests/printf_kunit.c b/lib/tests/printf_kunit.c
index 290d59b22c29..0fa41c00778a 100644
--- a/lib/tests/printf_kunit.c
+++ b/lib/tests/printf_kunit.c
@@ -572,6 +572,10 @@ time_and_date(struct kunit *kunittest)
 
 	test("2019-01-04T15:32:23.011235813", "%ptS", &ts);
 	test("1546615943.011235813", "%ptSp", &ts);
+
+	ts.tv_sec *= -1;
+
+	test("-1546615943.011235813", "%ptSp", &ts);
 }
 
 static void
diff --git a/lib/vsprintf.c b/lib/vsprintf.c
index f44c4eeb6629..199f2acdefdc 100644
--- a/lib/vsprintf.c
+++ b/lib/vsprintf.c
@@ -1989,6 +1989,12 @@ static noinline_for_stack
 char *timespec64_str(char *buf, char *end, const struct timespec64 *ts,
 		     struct printf_spec spec, const char *fmt)
 {
+	static const struct printf_spec default_dec_sign_spec = {
+		.base = 10,
+		.precision = -1,
+		.flags = SIGN,
+	};
+
 	static const struct printf_spec default_dec09_spec = {
 		.base = 10,
 		.field_width = 9,
@@ -1997,7 +2003,7 @@ char *timespec64_str(char *buf, char *end, const struct timespec64 *ts,
 	};
 
 	if (fmt[2] == 'p')
-		buf = number(buf, end, ts->tv_sec, default_dec_spec);
+		buf = number(buf, end, ts->tv_sec, default_dec_sign_spec);
 	else
 		buf = time64_str(buf, end, ts->tv_sec, spec, fmt);
 	if (buf < end)

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261218-vsprintf-negative-time64-0b085b60d89f

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

