Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527508;
	b=Zwg6/Llk4eKEWSo0+lG3ktSFLIVVzirr9yGtS4HojEhw24F7Fovy4lqkRmmJF23Y03J8
	 QXj351upwfDQt2N4v6IPaYtLV6/2Jq3D2GPjb/kdC0cwQyLeddXROijUomDSMB6YDIN64
	 ojG1uSTGCSrvrY6+JQIw5yUoaC4YFj4xW5xVym9EgS7pUubEpZQq4YyO6yRAypdcpoaDr
	 265qd3JuLANUmoOCIQlJ6DRGsh14hKX6dkzmKt9k+wR2KsSWY/HagNQ3nkpai5voZz3Ro
	 fLmd9w8IKLiyjJtAjMYhdBvnNq+3FM9jmmwQxjMFEx5lQMF2HeQEqwjS++YQLRSirYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
	b=W4XhrsboJODomAoBFTf/OJ0oKVV4eGjVMNqkR/IJazd5fmCW/u9goeOvdY8ndxKkxlvb
	 KmICMLv1MSavhsg/t3yBttcOy6Mpk8Lk3MNta/O5ElglH+xMVDIEa51T696nONKKIxlnn
	 f9zIednaLyy/sysazguBXkg3pjVOMA2TpQUp3XcnYztqiN+bsg6h6Tx3NGsa9+35VZFVG
	 ctYjJGge0LVkMbNdHHsQWcPpZq6i5GncYV+3nyZUJIG4rXhuAj3jCPhWkLTAGBm8qXbQA
	 A9zdiM7wA1b4sq+jTsyHipM/bWUTUSEgn0PkeX09FpgdejcGExNcC5qUlY/UC3tuRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B5C60A5BE0
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B5C60A5BE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so582590f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527507; x=1798132307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=0XUSNV1erc11rBYUal0ObNxTa30d8NRYw30SisCxGlK2s2rExCqqt7Rl6tx2aENZG4
         WX2DXc6nmzybr5QXFdmXfY1J+s8u0rwXGpNPl03DdLdTYClr2FmOOUHV1E7KQswTDP/v
         Ppyww7twoGhy15bbckrNBTu4YfJSttzhKFDvFH+cTmGfH96D0s9d5iVzbHWuHbkAzZgv
         u1jtxEhQynBQzpLTPZUqQ5YNxg3RWqZzIKHOlnV6FieNuf9oO1GYifjVYY5UkemtlcBZ
         92Km51VlR75vylbFPtVtp47JKqv/9sp/vF7z3mP/JGU1P/G7YhISRet+rqCVMmbMNgvg
         jOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527507; x=1798132307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=y7Siuzb+RVIsmjvcXsxA6+5QHuJkqp5Guc/QYE9JSvUcV+b1fxHmFYEINACm5l1nzQ
         /PC8Cv3PLtT/WvbAIZgA9LQsAqK6A1DKXqiaKFvpNT7R/cmaY4JuaSrJDylXONtptgeo
         DHWroRPYJAO70NO1xJH/1nAWbHrxxACB5/TREEC62Yv2+8h9aaHeg/F1ilDoHZmoePJL
         Vkxlb9PYFmcrgHLMDj8aDp88hoJ0zonpcoGZo7c/S5jCwowDT3y7TwFivUPaU/kCoYt0
         2kfj6wt4PO2PJp7JmN3RpyshyAJFxdTVjf/xVOVjZNP1x75XRNW7AIOlyuMjT41Qy1Ul
         Mm+g==
X-Forwarded-Encrypted: i=1; AL+hErHUmhmOAb3pSDjcdJSHe6JSmvsBU+IXWBghsXggrFBUkk9FPEkVFk9f/fy4subEfD04f4KBCh+prtJb3CU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ+6UeE4qeJPFJDSBZtbqDfJv/BAdjWsyCFvut+3U7w5YWNcns
	peKOhm4p9r5DNUqkmCfaglQAs0UWy7MBmICnxbrWU2eq3AHOJ8X9/Ajm
X-Gm-Gg: AZFdTZcBqqHrEN5k5EmnFZWIberDY+adyy+8UeYmhJA14Sho2ZQWz9o8mSS0qNZRKZ3
	gYNoQmjTjWmbkqbJQV2Zb3RcwxsatkzIwFORdnPSxRp3QnAY76QUTl6/iwGCpTWpNUSBWUjcJnK
	9aaqBUZdBJpIplJvy9ZIAz3SdAwiOIc2FLjiWfzYxNGqXQLMAPNzj+aKWQr8/XfVXtDCRwkP37x
	LDoEAh0mrNxqexbInS6tcbJtpBY+secUfccjGwfir2+VDIcs3rvNE0hhrU3l6KDeC5AEcDE+NMr
	ohMCe49dXvwJLr5SGmWpUlYaJKrFntsadfH/lkfbXq2rGoZrV2f0Xu2lk6xLqtBJELVu7kzQDgx
	rDP2f7g7DtmQXo6+HEqLWWl5CsHSGaZ6/OcVLRlkhW4iF57CxxCTXJBbHK7hk8wiyhY/QaMCC1H
	M2mWVL1bXzYxtgZYnQDlKyWgLXbOdKw9PxWC3y+PlAfuTNEJRPA+cPr6093enbpytjVuIFYNkuS
	A5Grgx5aIfr0PtLt9a1uRlmh+SmPtNFAWJEf/Az1Y34WE5QWyxQv/ctNuKg5RGev1bkTcVKOoCe
	zTgfnvzrZypDD4pj4rLTbMJ3UhWa2gnPb5moZ8R7xJooYy8FmXDF0Svyb2+8tLjC2HhQByA8two
	=
X-Received: by 2002:a05:6000:644:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4ec1e9f0900mr4284451f8f.52.1797527506732;
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm14853636f8f.51.2026.12.17.09.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:03 +0100
Subject: [PATCH v3 13/27] selftests/landlock: Fix memory leak in
 audit_init_filter_exe()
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
Message-Id: <20261217-selftests-refactor-v3-13-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_init_filter_exe() does not free the buffer returned by realpath(3)
when the path is too long.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d428ce802f49..1e533b4e26db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -507,8 +507,10 @@ static int audit_init_filter_exe(struct audit_filter *filter, const char *path)
 
 	/* No need for the terminating NULL byte. */
 	filter->exe_len = strlen(absolute_path);
-	if (filter->exe_len > sizeof(filter->exe))
+	if (filter->exe_len > sizeof(filter->exe)) {
+		free(absolute_path);
 		return -E2BIG;
+	}
 
 	memcpy(filter->exe, absolute_path, filter->exe_len);
 	free(absolute_path);

-- 
2.56.1

