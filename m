Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527505;
	b=I+FtfgNY7mU32HnluYerNDvM7aYz2yzmDQ2NlJYXL2MCnog/3+pYoXBPcorZMDvbi3Zq
	 iIdPH6Bp+6DZH4CF8Ya/5+Yyqh6hrmpKCPgeJw+Oi9/5FgBqkPuBJgkjlUs3vsh6z1UkY
	 OfXW9xYzAYd0rakwYJ3j3rgBJcbIVZAZ1HTQiQ+9KLigV6AedoCrbaJFVUEkCkKRi39Ng
	 wbyCwaGAHCvBvr4IVD5nV7tNuBJCrvXduhVaxuLDrLLiKwGevy7mQjfYbb/DP/MalL0I9
	 uInDTrfed6utI5c3S3DgI8AQJ17V/V1kylnsO6PTpBkMBHz8ncbRrY15ElJSFI3GYMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
	b=dbn6GeMOyakyk60f9P/aSxo0Y+Pg2hcNOtCwpiYdGyZWp8iUDL/W4mm8nInuYLowYu5w
	 Y93VMJ6/KOCpxwOJ3ids4qbJ9Cn+2a74QnFxhqypniuwm7fGyBWTeM3HLKWLsu0F9ysLP
	 lWA/M9lU4PGtSMVpf4X8D+qrad3RLz7NoShmmGjxT32qK4xSPMEVvwEsmxP1CKyd8KbGA
	 UwHXDMvpoK4TLnlBpDZv2Iwx9u8sIJzrjsitLlwb9y0dHciYles0LhIrtUzwKjCE7jFKQ
	 y4qcCWuDERqVP0Y1isA3xpPXxYDlNNl7sMJvYfO5JtOxF5xgYoGXZJg4SohXmqF8hqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0C360A3831
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0C360A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndrey4W5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so6486875e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527503; x=1798132303; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=ndrey4W5rtQAgEDeqDbWPmsehji9xX0GIE9F2I3F8lbTxytmhiu6SV+CsfdK8vEW8x
         oSly7DXfHH16U3vV/NfqcNkTv+/qV1dgSoENezEXpDGs7UQ49Vv/BDX8APwV8Cn1UweJ
         mPO2qdKPwEw5vg7O6DDJ+EECIUHj2oP/JS9tJkHBSPv7EnQZj3qTW4ZY74hgXiOnPOY/
         c9MGQ4Y76ssOeekwAhFuYcPdl7uhMswiofEgpzqkFTAJe4DhJ0OrPY2/yPD+MXR76IQs
         kfHWsOQiT1UoKrWdE0xJC3ED/GPY76DeS8W0Q3Bgn/LQ+CSJq4OEMLNfqybeoXE+MSx7
         cxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527503; x=1798132303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0nFAdaH1wN5KSoMhPNrSkMndpau2aJY8gWTQ5I8+wQU=;
        b=jzboRWYwPFuNDLUkWiDxm/H42W6ADOFStF1mCuoWg7u3pkcgpoLfAr9ocWiyu5v53O
         LpcO2by3W0Rk9qfJN+ZtNLO1qNjxiApw95gl2uroEom6eZuDdjKp4MZEiN8vqjMZ2z9i
         XF+TOUNXrwQl62nhKdAx1HgdQe6+Kp/D6oN2zRn2R8b2nZQcELowyXuF8QtTKt4kDV3z
         44BxyJihzJkBzi7tizqswQLV7Jjs8hyKEE0O3OdA0nkppDBSX6EDDPoRxbf3SFhokgGB
         VNwTHBkwoL8iuH3wAJju5b/Vo32EOTt0uV7tWbEhi+5Spw2U6mngrish65ltqeTARekF
         rGBQ==
X-Forwarded-Encrypted: i=1; AL+hErExW7JVKBUPd/2Ism09lSteTha3CQgW+8sGCz0dq/uUD28GBzTQScztsRlAwgTYqWPZBYclqJlXcF1hgZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uElzo7RQ9JUR+BOkPMtIkGqWdN8kZLQQnz/272FvYmM4ykTfzOQ
	R/FPGnJDnDJFfRL2H7/p5zlsOpwpmhUVW5YKoKGwHuPmmxA6SkRpWX3n
X-Gm-Gg: AZFdTZfxtvEaoEFJN/YdtgeTyQpWyratVCofS0XEbUSTWo3I1Z2onP8uRGWmjuJ0PqP
	8wuvTEwizBL0r+CJmM0mRtR/YAXBK48s4FlaiXEtlBmwr997G+JjINYdOEAw87PeZ9RhHmbmKPf
	0MDO5PMTDUSiX3xEME6hWWB4dO43W3akF+y2aVzWcQJ9cDiLJzSoTYrD0iPmYxwTOYukKsgxiqr
	jGpKVTWs1MMyfXBrATO4XmcTXUK+N36G8tKVZ8gsotcBfEAHtNvJeiTQ14L6pNLFSQtcIuO7f7v
	A7XA5hgeS5WBC2SkqXez1+mLh+K8sT4lcy4Rt7NtY15aoUDkRUqQj32kdg0MCh888uWttw8aaO/
	75wD9V5JEof6v36HmB87FkR75gESyJjgF12/5g90Ov0AoLpwItBBPKOOBaNEy0kQ2+ES7qzLG3f
	+bJKDwOAWzCLZC4wYv+t9/K5NPTJ9dxd6/HDlfGi9g+LNWS1BFr31/BI11BIKQWa4sBGyJCdUPf
	h8Ft149xk/S2Qa4bn2gxiRfxwwg2E5sv73JR3eVCd9nT+lTPn6c3Z53G7oNfQdSfDQ4eIK4E+hZ
	e1D0Cu+192Wjd4lN67XnNCLkSyHDCi/XpcjIgKN/03aLQuFYF9G8DLyseSOO3QtZOMWj0cF3pRw
	=
X-Received: by 2002:a05:600c:6308:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bd9e0cc8e0mr45290115e9.16.1797527503341;
        Thu, 17 Dec 2026 09:11:43 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm187251905e9.9.2026.12.17.09.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:01 +0100
Subject: [PATCH v3 11/27] selftests/landlock: Assert helper results that
 are used afterwards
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
Message-Id: <20261217-selftests-refactor-v3-11-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and _change_cap(), and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next calls,
which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h                    | 6 +++---
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 28375d0383d5..d26002a8ee16 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -57,7 +57,7 @@ static void _init_caps(struct __test_metadata *const _metadata, bool drop_all)
 		EXPECT_EQ(0, cap_set_secbits(noroot));
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_clear(cap_p));
 	if (!drop_all) {
 		EXPECT_NE(-1, cap_set_flag(cap_p, CAP_PERMITTED,
@@ -93,7 +93,7 @@ static void _change_cap(struct __test_metadata *const _metadata,
 	cap_t cap_p;
 
 	cap_p = cap_get_proc();
-	EXPECT_NE(NULL, cap_p);
+	ASSERT_NE(NULL, cap_p);
 	EXPECT_NE(-1, cap_set_flag(cap_p, flag, 1, &cap, value));
 	EXPECT_NE(-1, cap_set_proc(cap_p))
 	{
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 10371c1830ad..b951889cd6ca 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -37,7 +37,7 @@ static void create_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 5e8224623780..55a1599819c8 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -40,7 +40,7 @@ static void create_fs_domain(struct __test_metadata *const _metadata)
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}

-- 
2.56.1

