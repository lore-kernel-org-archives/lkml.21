Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962605;
	b=3LGxcrBIUU3ehNkruZBXELJJOIeeYCGr71AO+v4/F9NT45stoX2EwviVlxrfbqJ+3he3
	 6R2WKWWE0DioWSnjsaw1DsFsbnya9+UJBjmZ4fX9sX5GNfPHG7+NlRod1FlOGkwL3HsXV
	 VSr7iZoYjjger3L1DFY8SIFmghk8gW9Rt4z7y2Yw+43HgOhC0zCIerhPT5VhQKPyUXqMS
	 HR9ZNb5HuGSQiyA7J1kLBAlx6fsQDRHbAsd8G+M7gpeoKdrinGnqHrWH0dUg63pmrcXpr
	 cP7MBT54BIc884kcAYIuLwWU23JgF/adSKwtVXWmr3dgJt2m07+kDgwsWJ56n8EEq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
	b=lXhVFHwqiCfKPH8tsw7DZuhaMK0OuksaPGNuF6uIPMlEk9TA7GypYLplshjqQjrJ/TeV
	 Np5TUqcjQjO9MMBBYurVsdnL+kln6nJKoWBTGFP6qgDcpWeAY/aybtm+pK8S1xcIOCjMW
	 2PmslAzI2hlEFXlpL2+Bn805pLve5RNgUTIC7eFNOXQJ6Hp9Z5JDjja2j6k2MVK5dwmAv
	 Ueex2m3oMv6TcZfkbCYa4Lt3QHWH0j00cD4qNH9VCg8B2LJ4LlOjggjxRyl+LnZnFljd0
	 kSz4W5cKrYARftSiQZFD2fZ0eXfGQu695uzhpXd85s+3ugvL/9nMkzH6gxAyZqo23OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88FE606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88FE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVTSWEVv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10099025e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962603; x=1798567403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=UVTSWEVv8c0HBchz4BcxZznsKOtwRwtMqcKmx/FU39QFGLXW/t+Zk4kQSPgfpEWjdS
         hl/AudWstoqxeXlh+WQv7PnFrfnyEmOG7TUkOQEhh5I6+AApc27VTnztxhXJ33KFIhgp
         xRSK+rPzvau4yKKzeXm77A3TTlCnwvRJG0caQUJfbFcrLMCtXEhFVm6PdW+pBF2bUUjv
         RxJgY34YjWTM5RiWSsaNl6iG4P+LRarCxZBEAZ24B5Trg7OLAGB34Tm+Z4YQ6L4ZbTxI
         Y+FRVAGREII+om1SPhGzNqhopUdx18uL2FeK0mW56YfdIx4DgMJZm3V268zAJvsjR2CQ
         +tRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/70GvcZyVU0+vWvHml3Qsdo7PH0uyPMBMVUz/v3kcI=;
        b=lpvsFgXNJX9fjuw3WAUlG9DZ01xOFoFkQQhhXBNJWSTorTL/WPse6GL9LByVF6a3U6
         zyIDl9r8n5XSUan6tppf4RXQUIqxL3ldfpre9mZRrdhfyBSy+PU/XcGijEexBmfYVd5g
         nf/R3s0ASEepCfwdrUMwD5x8KeBz2xraoc2BFpI6VwvhHBKyLIsO92A6Ja2UIQbE86yv
         b7dmJMcOHEFUzL+JkG4m3ZvsNJRt68MLLq71a9VSmGVMY0Vfj8QM5svpp+y4NQthFj40
         c1ZcVZyTIAU+8mmBsokO0qGSPeeOvXwmNVCol9sfF++o0ZYo9i7xxdbEIasyjRwpv6SC
         qHeg==
X-Forwarded-Encrypted: i=1; AL+hErFoSIR6LHNzwSoK6O/o2Ie7z9cptOejP12vZ1+KAX0j9Wwump0/Ejs7SEvLcCV/gMl4zj05aNoMTpi04p4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQZyyQgr/FyRQEIzYwuUvziLgxfeHyjLGWbSYnaeTHyKuX3CAv
	WW1BiQWGvI3hyAuXuSQWNPbNCgf8cx4EefYrPiOe3RZRXcaR2uCVSPDQ
X-Gm-Gg: AZFdTZeXv5HRsnu4Brpol3sZNswEsyAtQYOSDZyyV0oWLLK7CXpjwjaBDGbrJdGibFQ
	Cauzctx5/K9FQev6TDEp8fHbn/BEOJnJWl6nDLlJ0twuLk6bb0yAocfFtjBHjPEbDRWDhDX83td
	I+jqDITjonHyQg3Zj+FG6w/uiiZjUxTGQHKGEIo/C6ZKOax3A4oM1EcOmq4HnD7eNwrS00X8fEl
	WsYCTLyg/MZzOpoM/vAkHguZbduCxEaU+MKqWUyyj7TDzkcv76o9+Mhv7ug01/WPulz4I/b1yzL
	FRbxUkQPC4nMPbD7dP7Y+J+wKhojqY65zzNVC5kPmJ1S/LXHCNDfq6qslKtfAbtY+FgfAswHcAn
	H58pwGrkejDPweRG3vF8Psd206V03cpHxN/+p+cbTTDEhX41SJxC8JPXYZwdp11qRYmqUIrKEQn
	duzp5j+RGwprnMXBJm3q5jHdSHDsttbefXQaI7sb+cPomBqIKjQLQqgv6Sj2Vvg4oPIjfD95ugA
	2e0ia8303eTErTGAMxZOGVofrre2mghzpYBTnY16nOrRRzijw1Q+CS0mBnQRIdtya/oWJujDawV
	ShE34jRWaSGGOaFLmOc5NuuXRyvE/T32eJUa0Rs/65uikv8s1bUgbkDEjDZiMwIuwMKtKV/ABa6
	S6sLiiCVDHZf4M73TGrlW
X-Received: by 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr46774845e9.5.1797962603189;
        Tue, 22 Dec 2026 10:03:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm84708205e9.3.2026.12.22.10.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:22 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:06 +0100
Subject: [PATCH v4 1/7] selftests/landlock: Assert helper results that are
 used afterwards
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
Message-Id: <20261222-selftests-refactor-v4-1-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Some helpers check a result with EXPECT_*() and then use it:
cap_get_proc() in _init_caps() and cap_stacking.two_layers, and
landlock_create_ruleset() in drop_access_rights(), create_domain() and
create_fs_domain().  On failure they pass NULL or -1 to the next
calls, which then fail with misleading messages.

Use ASSERT_*() for these checks, as create_scoped_domain() already does.

Keep EXPECT_NE() for the cap_get_proc() usage in _change_cap(),
because it does not result in null pointer dereference and is used
during teardown.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/cap_test.c                  | 3 ++-
 tools/testing/selftests/landlock/common.h                    | 4 ++--
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 0bc248cab5f6..ca648375cfee 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -519,14 +519,15 @@ TEST_F(cap_stacking, two_layers)
 
 			ruleset_fd = landlock_create_ruleset(
 				&fs_attr, sizeof(fs_attr), 0);
+			ASSERT_LE(0, ruleset_fd);
 		} else {
 			/* Second layer: cap allow or deny. */
 			ruleset_fd = create_cap_ruleset();
+			ASSERT_LE(0, ruleset_fd);
 			if (variant->second_layer_allows)
 				ASSERT_EQ(0, add_cap_rule(ruleset_fd,
 							  CAP_SYS_ADMIN));
 		}
-		ASSERT_LE(0, ruleset_fd);
 		enforce_ruleset(_metadata, ruleset_fd);
 		EXPECT_EQ(0, close(ruleset_fd));
 	}
diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index 9789e17069f8..59f6d28db272 100644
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
@@ -229,7 +229,7 @@ drop_access_rights(struct __test_metadata *const _metadata,
 
 	ruleset_fd =
 		landlock_create_ruleset(ruleset_attr, sizeof(*ruleset_attr), 0);
-	EXPECT_LE(0, ruleset_fd)
+	ASSERT_LE(0, ruleset_fd)
 	{
 		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
 	}
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index 36eb926484de..1553011b0ed1 100644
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
index 0b9e678b0a29..33339910dce9 100644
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

