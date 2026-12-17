Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527515;
	b=h9BfR5ndvN1pn3VQnrS4jn+TnEa1PuGBzwwp9HcKqC9Zmt7VgoulC+BjwkoRzhzH4WQy
	 08kWcqa4XGXfT0qF3vygozajEKpC01UrDlcLhSCH9E5x0Dbd7ofHgBC0HFig2shRfb0xQ
	 CtTL3+wRd0eXUyKJq4AFS7r1sbEFZM5gxM8YG+T4b95gLpUGMNyzL7KmvuYXIdRAkZ1Xz
	 XK+ywJFoPuC+wcmXk5sVPAGwWZX9vboqFiE6qdRwWk9A0gIXPy36dW8h0+tHuAoW7OnhR
	 HG0GJ1/BRcnHKqvAKqdOsQiPhku5HvwImf8blZGNJBiYFIfdJ3DRpMmYp1w5CgJ4stg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
	b=hQ11jjwb5fVObk2j5KV7wVkW2xFfxnQgP7uc7l7Q3pR9ngc27r44Iy0JAgp0ms+N/Y36
	 9IGVHsVwLo3VCjFVGsc8eB+5ajrpoXqNnYXsez92KZvSKObFawOaGQZOkt4P74ASoHUB7
	 KLN/+MpifbDjmNBmWATKtRGkLXQ+Gwbkq+abhjrgNU3q9o+dByFLUd9tp7g6aUHonKOqM
	 zx7vPwgifsaRtRPvq9m1LtOhaOuE1QXQLETe8mjVE3k2BJ6efncFeplLaQWf/pCANUnZd
	 CXMzAgSSZMAG+I6wNN44yJmuu5j2P5v1pT+/8WAbvrD/DlCsiF0WBGLQQL8iE+7sTqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6C66073679
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6C66073679
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJFQ1pUF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso779770f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527514; x=1798132314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=KJFQ1pUFYU+NsiW4/ZKKNpFkfbtxS2xeO9bSR0TK4HX13hdXjUqP95VTGt1CC1t3fj
         U2FMtV089jeS56npysjc0Xnqqj19mGUDXg2HIVfq6hN7NzDCW7XzA/yCOKjSvBnIYlAp
         29jxoJbaPmAdZ89VorUMLlPiQVFclXFbaXjNAFF/BxNJ6kVRb+RgCUjDLULle38zfSda
         ZooTGjDOmpyche86HFuWSbvPqDM0W5XAljyc7isZiykyGjhVClEvXWlKC4iHcvPjvDsn
         19dn2sgDSbUn1IlC+3YmQkVA999yF7UTZ0TrX/LNE7uzei/WBUnoDTJTMaCmi1bVGkkl
         J8Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527514; x=1798132314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZNP9neEBNVz9Yvb5pteuF5TmtDo/ttpgCKplm3md80=;
        b=EX81+2RW7rloQQJIsRU1B9CIr4dLmAddONa+y8bZbwC09tmLBn3+Kgar2lX9Nliqj7
         sEKHGvofPmbkMAqvC4CQZrHZ0ki4NcYXkiU5skiA9UOyUPqjIZkGDnAu/hgEda1eMw1l
         D3bG+P8f3XecEBbMKFnhF5imLT7YtdhpkppVECXrqHpAcu2Ci9fXz3mNTXnwT88K5KyD
         6QSlntAjXbJDJnSzLtrnuSDAcAxufXYsZ4vLI3KvESXoeNyClmUPuwmOZyvtLdBER/Nh
         jwJwlXMPWTATcleQhHcD/ubs0zOIAwdkm/z0u6JcN6hmMlia5Wua7wFPx5S6Rrvdfqqa
         DmmA==
X-Forwarded-Encrypted: i=1; AL+hErHXuONW+KHZdlmfhz9OV0YxzT8qUR2Ix7b5pxz/NmdxjLSzKFa7CFe4RWEW7sSCwkH8DESLQOqYY7w53u0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErvYUd0n0aEsrvC1bln48aIXwukzZ4zU6B3p54EHAOTnYRZw3L
	crNRyRqCzw7SgUB8Fozl6ApMHqGTSBIrC2lv/U4pEVFuONeMlml7b9LF
X-Gm-Gg: AZFdTZf/Zr2ZvpgNjm8vs3PacJRXNfu2mShBFJIBFpyoZGHddMDjmP/DhX9mQnDNTlv
	GAn4AxfKJ6wpAOetonMFwW9HdMwdfDVhZiwXxzaNDgV/9I9PCbl3dEcbiDnCxdYsI1vb/DSKj+h
	lMoPflKJHBfB7fg46HcKh4/sacb5QeA4BWF/KeJpcHEZJZ8GX63t2MU3+5+K3dwQzvlBYp9cVHN
	fhRlwSPGSh4xVog+jINJqp8xouv3iA2uHPvFD7YPTLDJk+/A/UKDUPhlW4k0hKi1wMPF852uAvf
	LpJ4o5S9nflpKKzTvRge5LcmoCh1EPYCU16KeLdr2zqDYyvuaUoX6ZM0jzQCyyvuGONRUZdGT3E
	Rfl1Ko8+4Qo3mCqbed6gOBM/cQPeeAV3ozFvFszZlsG+30aHN5UyevV3EQ4YSQ9O3TB4sPS3Lmo
	WRTkhFX9K6BRsP6bC3GgqfHFoyIFOZQGmldKegp0I5K0+ZTQB4YEBpGjFQRaZUaqjb2pE2HeW5B
	EZta1//gFHPLH8S6L5fv+s1SqQOjsLyX7xPglD1uXpjXFFUlDVRe51eKn5kGGYulHN9HBVdUAiJ
	SVR86NPDv9Ba2zFTV1jbOUp6AUqbssiJLlXN4T/qFfmXvR1jkd/R88NR0k6qnm/2eKb1LJDyMLc
	=
X-Received: by 2002:a05:6000:1ac6:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4ec1f679c80mr4657873f8f.50.1797527513533;
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3328175f8f.1.2026.12.17.09.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:53 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:07 +0100
Subject: [PATCH v3 17/27] selftests/landlock: Fix SIGURG handler setup in
 scoped_signal_test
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
Message-Id: <20261217-selftests-refactor-v3-17-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Drop SA_SIGINFO, and rename the function to setup_sigurg_handler()
without the parameter.

* Drop the SA_SIGINFO flag: This flag implies that we use the
  three-argument sa_sigaction signal handlers, which is not the case
  here. (c.f. sigaction(2))
* Remove the "int signal" argument and rename the function:
  The function was already specific to SIGURG and this is better
  communicated through a different name.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_signal_test.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tools/testing/selftests/landlock/scoped_signal_test.c
index 0f88a6af9c72..66fec3822812 100644
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@ -392,7 +392,7 @@ static void handle_sigurg(int sig)
 		signal_received = -1;
 }
 
-static int setup_signal_handler(int signal)
+static int setup_sigurg_handler(void)
 {
 	struct sigaction sa = {
 		.sa_handler = handle_sigurg,
@@ -401,7 +401,7 @@ static int setup_signal_handler(int signal)
 	if (sigemptyset(&sa.sa_mask))
 		return -1;
 
-	sa.sa_flags = SA_SIGINFO | SA_RESTART;
+	sa.sa_flags = SA_RESTART;
 	return sigaction(SIGURG, &sa, NULL);
 }
 
@@ -506,7 +506,7 @@ TEST_F(fown, sigurg_socket)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 
@@ -612,7 +612,7 @@ TEST(sigio_to_pgid_members)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed parent is the protected (out-of-domain) target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -629,7 +629,7 @@ TEST(sigio_to_pgid_members)
 		EXPECT_EQ(0, close(sync_child[0]));
 
 		/* In-domain positive control: the child must be signaled. */
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		signal_received = 0;
 
 		create_scoped_domain(_metadata, LANDLOCK_SCOPE_SIGNAL);
@@ -737,7 +737,7 @@ TEST(sigio_to_pgid_self)
 	ASSERT_EQ(0, setpgid(0, 0));
 
 	/* The non-sandboxed thread-group leader is the SIGIO target. */
-	ASSERT_EQ(0, setup_signal_handler(SIGURG));
+	ASSERT_EQ(0, setup_sigurg_handler());
 	signal_received = 0;
 
 	ASSERT_EQ(0, pipe2(trigger, O_CLOEXEC));
@@ -1062,7 +1062,7 @@ TEST_F(trace_fown, deny_scope_fown)
 		EXPECT_EQ(0, close(pipe_parent[1]));
 		EXPECT_EQ(0, close(pipe_child[0]));
 
-		ASSERT_EQ(0, setup_signal_handler(SIGURG));
+		ASSERT_EQ(0, setup_sigurg_handler());
 		client_socket = socket(AF_UNIX, SOCK_STREAM, 0);
 		ASSERT_LE(0, client_socket);
 

-- 
2.56.1

