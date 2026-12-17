Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527493;
	b=TPrLB4347k999rsArHEl0s62SMaGdSplmaqJVTk1mCXuc8PMPsI72S94LRanylDjLb93
	 twF66FnxEpJXHxy1u8LNPavo+gWssM8FdEwWRo04U7Oyz2NKdEmRMelYyodVkkyR20IKV
	 TlRALOY83nISmV17K8OxT07XZP9HlKJf5R4Djbkl16c8Va2zK/83K0BbI6rw2SSeYheiP
	 9l8GeTEOXyKyzHkxr9sJV0croFCtShmEYI9HUXJ/hpfrRGzie0J7tQ4Uab3JfVdHYFy+9
	 QP17RDvZ5pujbKty/UDQkc4fqaq0T8N0f98Vx/lhCPO0yaeuhI5VSnpPmg8bNjMaNSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
	b=RzSEYZx9ughQJI+yICLl+gN5325d0+84Gw7tJYb1Zvw/A/o6bNOeZ6CF2KyD2mHTwhNT
	 YT8ZbqPBL+JC1wchx9PnOn2adwHcxGOfCebXrJKqzH24od1687qtAE9HUD4Sc/9mSyXfG
	 Ow5+H7CbHctAKWTn9IofE9AJzlmF6hXF0mb+/AuZRwyYINPwazvkNvYNn6EZ/UTOxWf8K
	 pyNgSiOoGbmcWrniQS8IMTGDDWmut9DbuPF2VsVpzcDP3jMZOKVY6tlD5XOKiIl+R6m/A
	 QNuw4XQJ1qwKDOrAnaOz2LKg7ml5ObJqNDpDbo8dHmBlZY5FGTbXLJ1kT0edJXx1yBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28088606A6B6
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28088606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upme29bR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9827885e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527491; x=1798132291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=Upme29bRynwk2pt4Q0GADBvDaAnb25bG+0z4P/EMjZScaTa7rnrUzZpEplOmltdZ7x
         VPzj7fxulgo86clIBd0xDBxT9LVCHe4xC8RSU93wz1QD6PHVTgXcWxGO2qUj3mDtL5XP
         RQT6oJDOno9OaGBQYCWUnpQ/f4VRAB13+24+Wimr2wJqOaDuI0aN4Q1iQhPjYLAZq78Q
         nrqxRALRgmLxHptZ3DVjdUWSzdxi1+E6l2Sk9wV1qvNLjFuYmrHroCG27kciHHESu22W
         RI5420NOu0ntc1nJsQuXvGlRzdAFaFp39Anrc6tJGz9OpDSu16CakBoQdDDaQLDhDUh+
         Zaeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527491; x=1798132291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9tuEJM5R1+6ylELPIWk8kJsKJxf7IQcxYuE5tIqN5c=;
        b=FaoQa88uXSS7iVbUWCrMUBYu2/Y/+J1TsvvX8vjKZiuJ8WW746pilETCycrjLcB3vJ
         +KB2OE7Th5TLkkIwOLJb70sIIGrVUNP0WHxa6FQUcNAn7qRwN3FUsONYk3j9abzIalc0
         YzwJWJtGN4OfAKaSfASiREXnr9Lgo/qNZdsJjM5KBWe5BiXnsduTqAsR0Ev9F91tagt3
         nyw1MFx5wKQfAd/4NsllFWmZKOFHoNZnj0MaydX2ZdgbiGngwou/Bj0TLf6LcjAtopnr
         Rfo1Gh4kgyEzGGzCCVSu/WVtEukEXTqgu2FRcA1U9oK1etoexIinlO5jlgyeJDJNIQKQ
         DEIg==
X-Forwarded-Encrypted: i=1; AL+hErEJLEhNYjY3fM5LBzaBi8vwqT0gIsDL1trEMThuimz7W1CTmizPdFgnhPviXxEziQRJo4O/eXf9/oC2+l0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELlw5WIHT2qoAxGkAC2aRgg+rZQBLie33jemtQJ0LoBc32JFp2
	4rOzGPz68qgt6UHnY3Ihti9e+8KP52nQTxBgYsQBO5QBqf7x/0PsUyAK
X-Gm-Gg: AZFdTZfV/+Z/UlbFBiYjgPV/xRbCzdL3yua9ZLiM8gcY0Nfc6I3cRbSmcENzJDtvJqV
	r9cj7n9gkEQaQVPl5vBEBU6dXeoTkrmj+foH5iAMVec163XBGDEQ63mICbcDGA1xIgLEYh9XLur
	/z4j9IswN1SrAti4LFsOEEJCd4X4QjtmTfG2I1V1m8DYdj1zYuSXYqOjk93qbXZFH+DRyOP5DN1
	Xib3OiZ4aUdGUMTyj3tf8o1JDIov7vszVzkQYyatxlvVwxRr8vVub/xYIVaRgH0rT2HgFBTD9uf
	NqY4bRO1cof3XFt7ak6xiAb6QwQJDXacMSWpLMucAfa0mewlTSiIO2KKzAaYgdcQWh5H9U4jMtM
	EvoxQQFsETKSp1GV/MLkB1Jah//aQTavjnRguCwfW1p/PbmU53p2t8iMhjUUBqHT4wCUj3VYeGi
	8trwtK1LMc+x7Du4kzwiLbeeFeMq3zvhZwMyfRt195cUfiN9STnD1fof0iwCUD/jGqDF73NGFX6
	UoSwqe11mH44qBLuTZGtTyUn4rChfc17uKnmpuno+btASwbbk5IOLb/CYTdb0tBIGF2KRU7H71n
	+Ne7IS70A3DuAr5WNapWNQOKWNkPkNqB1z2ILVEEqXPgOk/Yiiwk4LBrBgy8dYJ0d1jwsc6yqAQ
	=
X-Received: by 2002:a05:600c:8b2a:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bd9e0d8af4mr49807615e9.27.1797527490509;
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3687802sm2937265e9.2.2026.12.17.09.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:30 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:54 +0100
Subject: [PATCH v3 04/27] selftests/landlock: Zero-initialize the buffer in
 inconsistent_attr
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
Message-Id: <20261217-selftests-refactor-v3-4-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

This buffer is passed to landlock_create_ruleset() a bit further down,
expecting an ENOMSG error.  This is only guaranteed when the buffer is
zero-initialized.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 89c0d96607de..0bf8632b725f 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -25,7 +25,7 @@
 TEST(inconsistent_attr)
 {
 	const long page_size = sysconf(_SC_PAGESIZE);
-	char *const buf = malloc(page_size + 1);
+	char *const buf = calloc(1, page_size + 1);
 	struct landlock_ruleset_attr *const ruleset_attr = (void *)buf;
 
 	ASSERT_NE(NULL, buf);

-- 
2.56.1

