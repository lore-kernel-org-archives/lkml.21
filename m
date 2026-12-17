Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527497;
	b=ev98ab20dSuB9pafjwNmhaJ5Wo16SGxbWOE/Vywb69V5V2kbdh1arX4r976nBpvosqaF
	 7pTBfIV3fWNR8iD/b4ptT45Xuo22gAydMbXTYRAJa/psKNVBsifvsPM25611imn7/3EdR
	 wsPpEe4GT/MsuAdIWiex35cgBIGFFU73jdRPmprwOuSeanqSa4zXv3Jo92tqzv2FNonop
	 vzPoEr2yrTb4w94ffHd+wiSZm5QNniiy+Wal9l3XrzA/NAUR0jV38OhKe3DWPNrmMavmx
	 yzSr4mEkYoVTXF0Tgffzf1iBA2JJGhFXjC0jD1Ag3MJeeUZ8gBhhvmkVZAv9EoIlr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
	b=c+GQ/qgGcG1w5l2Xsq1T3MnztQBO/Fd5bvUL4x2m1u4rPdXfemWjXfi5XlRAn+zLfSnw
	 x0zbxBIq95diARpLTHPqOe5r4/eW1i2YCwYmu6Wv1Kznr8wxkyRnsK3cj3QlmQIfJsgdC
	 dnKqs3WgRss1/DnMM4Oxe83FAM45P2xjvftOgDjqu9hb3mSvY8mPJdqQDn/26idbQj9+j
	 2o1WSLbQ1BkyhgEGwxXiC/Xuzvx6IZQysJneAIwDF3ulCdRfRzVMaHHx0KP/55tLtyddT
	 SDcv5NqpXpdNYe1AYEQKcC7eFYEX3fiMidQnMBFz1i3NNVvHbLiYRJmUGcppkZRRyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F341606A695
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F341606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXpUmI5k
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9828915e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527496; x=1798132296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=EXpUmI5k6tR+0zkhMSbKZZas7WZIfsfWJc45o26Ctu+FJUP/abP4GW+5QD/8R/0gGu
         4GVukXPYUa3XtYK+BAqzJY2gGWDz1pEB5eFOEl0ptIy9Sj/naUQMB9Xf34xoAd3hq/mZ
         4LVgCD+FqwFX4mrzTxtvsl+KCEz04q30nd9aIkdDiaf2H7tr1aLN8VbJoyOvgXfTMitd
         XjKjc+8QYukCDMx5EbtpI570SqGOlgWhjhE/8eVP1jitOdXOLj6+5ge7wewZgM7Fb1r5
         EeMqVy05S6OtOGhdM/pgxL3dEWudCT0kgEpOj9MkQyXWub2CkX6lyrhjD7IBE4hduMXq
         HF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527496; x=1798132296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhK/q79p9ACDzMc36WCGEho47R4FooECA0ie8LUDjBc=;
        b=KhAbmNP4mR5OmvcTpb6EudvFDW0YoBhw02hW3vcj1U33Bqj19Q173j0JHNe01o2rCo
         CKs6CqwA6ws0n43WQNjxnYnw0KKlwDze0jPRf90wZHwxoveHUmkTDAtQwOCewXYSw0WS
         yDoKMmxrhbiPOkjOKX+ea2jOFVs1g3aH2h8Q+w9yyNwySrZzm7oIgM2Hkpu7FIxG/6jX
         lyTkIM31J4kw+Q+kM8Bc8kuZYXnKduqBME2YwbdzkBlbBVFxNEvsTL3UsYo2midaxAxQ
         SYRMiSawLZYMmQnA5nRHGlHUeVO+EXqibdXrcw8BGLppcbK7uGkdhpdLCq2sFBQX6tOe
         JhVQ==
X-Forwarded-Encrypted: i=1; AL+hErFMiKEgj5DNgPyKIan63KDhUkM/+BUJLz2HJxthg70FTtWrTeb61fJcNo34PJBM8m71w8v5QWr8T/jDwTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Hzh3LLMmGVfsrrJuq1iVSwLDiaVt4v3UcsT7SoW7RRZ7GBKG
	TGBkeIrCWntiP5RnegBeqF9LLSiig+WqLmNwS+F28RjliC20jMXyIAn/
X-Gm-Gg: AZFdTZd1aYZE5UedUYNJrFMPcflgUq0vTDVNzRIMirkChgK3fmfH87LGKxPt2SWzcxZ
	S0C/N43vE5WAShRkqFOPWO23bcBAZxYvhUjbQ58yAJowCKdLdJHe9gC3giyD09T8XyAoZrMKw/i
	jlm4zos9IBf+Kz4hpWt7ue2GWpzFcmlTfrRtch41xmDrjhw5OeZDUwmi254mimcH0qom6fjj/0s
	lCt83G2+FyFy1frsoNuxhf4hjhn+OYYBu21htFiABuX7NmB6xiHD/EQW02Y3cdHeXL7g2URBE9J
	GEU3Uvajd9FXKOqZL2EQfJFIW3UUmvExprPRKhDGbSEPns1bpg1AfPoKpPJql8eZZzK0dGfpWXG
	L0gCUtn756e7FGhCkwD+il3AgrfAp4ddM+mGXS5btuWRDziCmhytFdx8F9eFMrTDanUzeYATTv2
	hwLS+hPAKGgKABHI7ijarmczWoNKg7vhbXGqhR8glhYfmSbp/3ouwCl75FhbkKC8vwN1cvcSMpk
	FWvM29ZtbFcdv5lVSfGJ39kBX8p/R74RtyxpN3+/oMhNQfbaUmDP0ALpGojh6Jpj9kuJ+n5oNEM
	Y4HxFMDNQTDj+iokZ4ooQ3uOfe9rbUylssM1sE/QW0lXkQa0tyCuZg2jJmBQX7EPUUMhcUHkcsU
	=
X-Received: by 2002:a05:600c:1987:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bd9e0cb125mr47863455e9.20.1797527495586;
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm145136185e9.6.2026.12.17.09.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:35 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:57 +0100
Subject: [PATCH v3 07/27] selftests/landlock: Fix the ruleset_fd check in
 empty_or_same_ruleset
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
Message-Id: <20261217-selftests-refactor-v3-7-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

ASSERT_LE(-1, ruleset_fd) is always true, so the test does not check
that creating a ruleset with an empty handled_access_fs fails.  Check
for -1 instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 48c1f896dc9a..fb7db4e1cdf3 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -1456,7 +1456,7 @@ TEST_F_FORK(layout1, empty_or_same_ruleset)
 	/* Tests empty handled_access_fs. */
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
-	ASSERT_LE(-1, ruleset_fd);
+	ASSERT_EQ(-1, ruleset_fd);
 	ASSERT_EQ(ENOMSG, errno);
 
 	/* Enforces policy which denies read access to all files. */

-- 
2.56.1

