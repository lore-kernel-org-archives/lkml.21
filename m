Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290046;
	b=lKgtCrYhHT6L/QXSHmtNjn1/BFsXWvrCbaWOiSPwsMd/E7+01I8Lk4RhYlBznSGMCsqs
	 HthDAYjhuzALsAYRL7/sdnQbaGVzyU0rO38iC6ycAnpnleKW1GXuWNDOvexoITyhV8hmH
	 c9ZRzTLG+8yljSxP37s5ARm5bHSUBZSaL8n4PEzm2TrBTrhtWBg1vRUeQC2l5vBZvsI8r
	 DBq7QJz8ppl5prz29RVSBWhImsWFKjbdoCGUqLv2MTJQMXYnO3dpJTzpDHhIaWrW6rZIS
	 tPdCLWRw3bJksKdZn8ReUzQZ/YXH5xa91SeFKtqaFaWs50OlRZ5r0piqP2Wd7+uxp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
	b=syEPrkNKQV+BOSucR/N+yxWa7mxToqTtA5jr6iJjQVnug2aUfA2B3LBKpmntfo1TuTUp
	 nI/ABxCP7IrBoEZqQyhik3Zi0QlaIhMYTD7RfuJi0Sf87aXXA3aPbG9z6T+HE+F4aRL+R
	 +5CTToC9bWo3lthNBqwbruCEM16/FkIoZi6WzsN/sJelKoU7/QdWnUq0Qc+leEVkgH1Sp
	 AsNAeEkL1V5ndiZV+qP8ex3MK8eSSDFyuueaKGJrc4R64MMKD250yEuKekjeSbtahTkNk
	 hf7To38urFK9swYif4ZQnrYW89Hrt+JrebJA7sFfmfL1JUBAaSfI8716qM9qPGhxWEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00861606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00861606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f262056765so1933059b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290044; x=1798894844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=ierRgFYkgcmRPSPZGHql1+SljnPh7aobj6NTJjuKXSgQ903nTs8Msiji2skZnx6M2G
         NdTEvcQtGirHec+aSIvJz9c6HT5D5N8qRRSf0x7rBSDF+et4yGOnxG4yL8s2k3BipyZm
         n2vZWMjh5GXXZrDYMP1Ng80h7Y/2j6TiA1+ugOFOwwcNPTK6qfRHmPRX+bKCbVdr+Rxm
         dBKjVSNBjj68CX4dWz0uD2agZlMha1iMusUfI5Srx397QbDnRiyd99SehqamDLOTprm0
         kmvg8cY1nGi6+emJLt5/GYhboPd089ka5+jxSc/KIigGU1b//ilmcaZvRFSbfo81cSSj
         8mPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290044; x=1798894844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=AymqQKhAUaGMPIc+Ymd09m2voYKkBivHNADPjlNq2RyRJgB1FlS7RGOhIVcyHsw7sn
         IHrzCcGLVpYHTtBrjn0P0p8Dqd9V+1G++NBlvoe6kvAQCVK7e4XFOtHYV4J4Oystynsu
         eyLByqhgXRNOLlzMYusmnK8Yl3MeEoOmiRI1y8JydsgzXQxpn2qFK3bk1PaSpbyB+ZDW
         yDx2Vo9ocS8KYX5oTQo4QoJb2kTddZvJx+P6g9Nv3Q05gVRzgXcr2vrbhyBXV6DMlCiq
         KST7+tP9fuBQdVWyk00+JJCZ0T1sbU8QRgoZz4RZPkHGzdHLteofY+Mu3lwI/CQhehtR
         9Chg==
X-Forwarded-Encrypted: i=1; AL+hErGYG0O2If2oNLw/fM6aptEhtcatbA9eN1M+6nlKM0Wr7BxUKrasiJhWDr5jnUHifTO2mb7VZQg2JoYpbE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQw0pRAYIH1ljd6DAIoYwE0kWkkSfVFTMojnyrmL8sn9Kxlp74
	1EKQ4MdCxSSPPv2kGVkJhG9JS9Xd2BF/nf7pvQ/Pmzso7fav2y7vdlQg
X-Gm-Gg: AZFdTZe1Ze5TNcB1NAsdP+T5yiiNuvZwaeUWLE/0971ytZHnOBGmQZeRVDjbkzbF9mq
	jk65PLqyyxvnpVHJ2OaaVS/QD6DuKQd24Stb3+piLG6A2ua4c/NQYyYkRoFcp21uzD8wP5/GMoy
	uMcrSRDNg9eqMA/rD9pk3xC2l/mjNRJvSOrp2W9Nn9XWQ8xbUPYcED2LBNOd0gqOA3U9V/EtrLa
	cq9I2ei4gdEWb9Rcg1ySiZpLFIkWC+03/ADrxZg3ocpwxGz3bwEAryicPrC7TcFXo815bZkvoy9
	2ry/gD06whhu0oQOct26vaTiwvnxETnCLMPumhVP/zQegj7gyNQXroMVxgqxF4m5xxezPLjHEmw
	E1M+nTPdTGJaAun6/tl9TqFm6HjIY78xbouKMz+V9qzz9vNzE9NotHAvxVWQnzIQOe1/IcK0gGD
	0zr3hoDUcD/GPYW+IyWqnepmLqPlOZ9oMoLUa1jrRRc2f3x9TGLoy6gWywCbqsR8lETwy3QVphZ
	1WYg1/k13JqRqktRQc9W7fOUQgO+rb+gAmh956Gb+YG85RMhYZF43LTDuCwz18mWIOjK4kPApUo
	ZQ5RwyX+DT4FbwIKWNzsjA2Z3WqMAANwnHv0XUouuTNW8EZTPUv3wtZX9rg=
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr95336015ad.4.1798290044228;
        Sat, 26 Dec 2026 05:00:44 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm148431775ad.60.2026.12.26.05.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:00:43 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Date: Sat, 26 Dec 2026 21:00:19 +0800
Message-ID: <179829001994.15208.2866272516152050934@gmail.com>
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

Exercise the sysfs comparison through sysfs_match_string() with one
and two trailing newlines. Check both sides of the explicit count
boundary with __sysfs_match_string().

Place a valid entry after a NULL in the same array so an implementation
that skips the terminator can be distinguished from one that stops there.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex helped draft the test and run validation.

 lib/tests/string_helpers_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079..fc1e3ff58 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -8,11 +8,13 @@
 
 #include <linux/array_size.h>
 #include <linux/bug.h>
+#include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/sprintf.h>
+#include <linux/string.h>
 #include <linux/string_helpers.h>
 #include <linux/types.h>
 
@@ -621,11 +623,25 @@ static void test_escape(struct kunit *test)
 		test_string_escape(test, "escape 1", escape1, i, TEST_STRING_2_DICT_1);
 }
 
+static void test_sysfs_match_string(struct kunit *test)
+{
+	static const char * const names[] = { "red", "blue", NULL, "green" };
+
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n\n"), -EINVAL);
+
+	/* Neither the explicit count nor the first NULL may be crossed. */
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 1, "blue"), -EINVAL);
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 2, "blue"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "green"), -EINVAL);
+}
+
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
+	KUNIT_CASE(test_sysfs_match_string),
 	{}
 };
 
