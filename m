Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527489;
	b=b0KfY8uzjN6IqUgNTlqh/XpMC5obNcigLHadLSu6AbueWf1KitDY7Ht8KfGXjAvENq5S
	 KKxYyZEM7ccczT7TAu//psR5VO+RYrLhV65TgqkWdQLAmvkKGIKK7eX76XS8n3LXDns+U
	 l9WnsSM18aKiroCUxO337aQx5BwGE2mXBpklyRzyFzgzM0kGw6N8NnrtJbSEKG3IoRuOP
	 UKlfQmJrDsK/91Ygqkb9TlbWjo02qkRj4qX1r4vytY7xc1UXHMQDjZZ32o4UxU10JtMsI
	 MKPYWWv5uhMmzH0rbmkBwOMPWoS9hEda0O6+7XWdEnW4pjA06WHDkVrb56aDHzTqmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
	b=i2J7iGTifTY4CwK8GYW2dtu6SsDfOb0nGC4edvy4PZZLPHMidkcXpC2/BUUxwLjQy4GZ
	 Oj/aWk6v/+5wiLhAsLsmS2LPSoTxEI5JSn5tUcNRoaG7+QjzhxvaUeINCnGfVVR2kGU8L
	 jnNRYQYiQ/EvBkxIFlTZXOIjDH+ombFQozl6Ul3HDwF+7yO8QPjNq4rLrj01rS+s+Egr9
	 n9+eOx1ezldKrcO4QTWZ4nodkF7QQ2JPxZmgbhO4NhI4l+D1sR3NyYz8/Mxn2QI+4/v21
	 /dC3L5dmNL9VYc8KH6eFMm+NDqUDWVHOjiRHlWJaepfA9M2zwtG14Wted6nb8X7V48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015EA606A692
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015EA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCaN9jSM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7535755e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527487; x=1798132287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=OCaN9jSMD4YDesfG+4jlmBDQW9Db6orw6nUJnKTUbbL0vLcC9i69JTRJ11A+SG7L9l
         vIqluat9XDrnfHdxhmU7b9m2BDjR/QxwqWrT6Q+ZVilQuqyC7y/MxFlNeeBS/ijO/xkx
         BzxiWAQF6KJpH1p3WMHfAwlsw5inkAKW3NDRvr26kyQkb5yzo+MJztjU3A2nJIEfTgFP
         HM5P+ZnuivaIkT77ltr3VWERmYepL/Y2cinS1ZSGLcPgqwRZnJcTdYZsirWkfN3cNC9W
         DwUo44GuQE7SG9Fq5n/QNSCAnH8vU1sJCAGPs8h14YJuCGXM9akicQTEf3bbv9VTtmvz
         xMoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527487; x=1798132287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0naJpRAN61k8reZ9sSf6jKRKY0FdX5QYKcnzLapHB+k=;
        b=wh//jyGU17jOSXTgbawtgGYK9qqpD5n6X/yTTvpUk1JPOqJO2z6UENJP884uff+8/H
         461ODPGgxM8PmycqMMqVIfWaqfW5uL1ow+lxgAnbMM9AYwp8rosXh04hJpFyAoRFfSjH
         TVEmcYXSGdRu/xlyJoDBuTx2wT1znf4Xhdzxv0y/oWBuNaaeQApO6Y4HqNLk2HkGf4lz
         1eTCjZKgUE8tCsqlRE2ays9CDnK3f8NibznnOrxh+CdO6tnGMUh2MiWNq7glZt0+pF4b
         s/MnYEYtYvA3P3b20NVUiby0YOqX/LJnfJqY09PlB9Dr445zPOVzuIXe/hmepYiyadM1
         nRNQ==
X-Forwarded-Encrypted: i=1; AL+hErH5mfwThmTCK4muU5pzqyVRVthjoT3fY8ShPWjIe0w6qSI0F0LfKwISwYCbDsuoy0BS/CDF+1OCvk2I7Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIBoaVdvjqrP+uaa7AQqe9PkkmT/ZbdKBtSxu3JZubJGddGEAe
	J7aDq0Kisl4Y5MiSDYtLusQ+FiuO1vx2ZKPl5rUE4WYCZbWJWVD6KUCf
X-Gm-Gg: AZFdTZflIhR04rozTIi/41h361AIVp2qQ0Rn6gX58CMHvFasZv2DmIe2HH+Ahy69S1u
	LzO/RnpXLfq3bGTFm9Onmz9cJSr7oELRNmPc84RGA4COzhXbWTDGlzhNlpqbDfOj1aLiftSGSPb
	qDgpUrnK7TheO7hCcTj9RNR9uNAUtWs3ZvF8MkTRI6whueywmn3hCsSwEkEEUj6QOyVeVBRHxYx
	sW6iBV1H2qHZeo2NzB2DVVfhkyU9Q5+ZMO5G/z4R/mtW2trgCQm9XQP20o3qkn9CSoN8lZpUxKD
	xy/dA2OHMHbPYaQDgA8nhvdOs06KAM+9ikT2/4thznefouhHKsiF3p7EVFZ0rD1l/SwCh7VoRoK
	WVNS886g3PoHaDGdmOMxSrSVGIbBq6vFW1kVejTCo/XSh3H2fhwWHhYf6+BIDOKBig7eXcEX+qn
	H0UIjXrsLLh6TRXrXuT37UroZNjcir1RGpw5MVl1wwiS8nNvUaBt47iEmLhfOGAL7qYxE1qMLfq
	LjvqDU3r8JKU8NAouihN5yinEu3nj7oUPnKwECHTFYEpqbzHl5T7637aZY0eUi7kqvH91TmeugY
	pY4OTICZqqAr9O2IWpG8UP+W4d0WGLtla+dfsJKji9LDbHlNBLbB+R1aHHYnmmYq+GCFOlxfjfg
	=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr35528365e9.19.1797527487146;
        Thu, 17 Dec 2026 09:11:27 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231208925e9.3.2026.12.17.09.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:26 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:52 +0100
Subject: [PATCH v3 02/27] selftests/landlock: Propagate EXPECT failures
 from forked children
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
Message-Id: <20261217-selftests-refactor-v3-2-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A failed ASSERT in a forked child calls abort(), so the parent sees
the child die from a signal and the test fails.  A failed EXPECT only
sets _metadata->exit_code, and a child that exits with a fixed status
of 0 hides that failure from the parent.  The child in
trace_fown.deny_scope_fown has this problem.

Exit with _metadata->exit_code in that child.  Do the same in the
audit.log_subdomains_off_fork children.  They only use ASSERT for now,
but this keeps them correct when a check becomes an EXPECT.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c         | 4 ++--
 tools/testing/selftests/landlock/scoped_signal_test.c | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 4bea8c880a4d..502a0825d877 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -314,7 +314,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
@@ -347,7 +347,7 @@ TEST_F(audit, log_subdomains_off_fork)
 		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
 		ASSERT_EQ(-1, kill(getppid(), 0));
 		ASSERT_EQ(EPERM, errno);
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 
diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 259cdcc8aa5c..47307dd2e242 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -1090,7 +1090,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
 		EXPECT_EQ(0, close(pipe_child[1]));
 
-		_exit(0);
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

