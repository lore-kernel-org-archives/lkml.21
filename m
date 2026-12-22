Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962612;
	b=Rrwod3WSoa52OeZanxX1rF/FU+ba8bSqZB0W240SOEKGmPQfpyt1OXCb59rYCJ/kP6f6
	 DPTfRtHK6bbYvqufP/xr8/TvFvO82OMSxuwTzIn1oBdhJsyTeny5aDqI5EvUpqvNc3XdA
	 ZqM8ogzF5ybVTjd7IF9UCdakYi2A2rRSRD9rDKAvaRCJjeYQyjWMkfqXhKhzdjdhL5qAB
	 WTroPCB5tiM5u5oFwWhRP+sojJ5sPWyXfMyQ5uOCyCePrXLSWhr5fhEUEP8D3RddJe1T7
	 T0TE1kc780yM0Y/57UPp59Uu47XQrlEj2qZRDpqKFH2l3bjGXoS9kVyYjIeJIZOwqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
	b=NL3P1IeQMNEE4cl+W1Tp5KJ2QLJc8gtemIRov5TZXostEgnP6eHihCR2InmGNonBm+eB
	 zOez6AFbLEVXWT2/DccWxusvphR4drKTDZzTbc5w/d9kgNtus5AcFWOTFVkHWgsxmEysb
	 oqLSEkmEcr4TGR6kW/49xB5YTpqPPZ8Z/5++heJt86ChfTcuEq4e7YRwWfFgqpAfDDWSN
	 7l3aNnyvdOQ1Gyq8KcfJsy71flRCGEsatU1BZlBBmWnutQ/mOsUnuyL67JQgj9Ibcuoh9
	 cSCV+9DLWO8PhrWKg7cxq11uqHPXMaC7Wpsk9+EbC38Kc1MyF4E1G93iAhrXeOXQvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5A5606A6B3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5A5606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juQo4cUC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso565442f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962610; x=1798567410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=juQo4cUCuLCSQ67fKCrtkv5mUWGBBAuk+ZaOvYUhqrCqGxh3hulBuAgmNxDKZg7l2/
         GTzBaYbAIyWb1/32XOCDN8IjLVqjHO6Dze7tGEKWwRhfbQZg74cdXGx/nBH2aPsxFsK3
         DlPB9oAdEO06w3pWU8heJJS9gZU8SVGFo8Hi5jQKbSYsVMZmZ0WJqtUQdIGzc4YVGZSV
         R9WHjtNctdO0q6Hp493rRnIoSrRgzr9HURyhEp41woPk00z/B28g9H5SNBTTjTtI71CO
         Wm6g0GyH1Fia12uBZx2cSOlghwaqfQWneObvf88nkGpQ6ApXRI7nC7pBLwy9WXU8wEuQ
         61tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962610; x=1798567410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgZvFYYUXl48I4fywbpeaaAh4iWJwOdOCW5kQSS/Igg=;
        b=FIsFyaXi3juFIW9AmFZiLNnNrr4ZnkNOja0bQbIi944ok69rN0xRJ98BKXQ+9Rh1/m
         rHuZVL33eIyTgLD50C7G2FjXKl85SVmVIPsxOu5YlcknXMO329F9BkfrRo93a4hww64D
         k4sJYbg6gfTuxWNBHET1OfVfY7nSsxG6mklOfmhSrIT/TLF9q9X577giHkNUCjlIwI2T
         BaebV1Two40sjqT7q72I/u4Mh9U3tQPq2hQxbYMWrR9q4worXcm7oFHJrydxY3Cd9mCl
         ydejRCON3L4BDM0HPknERtrg7FxJVcZJYYdVi5wVhpD2ytSuST1u/5+SjQXHsYki6GO9
         1aDg==
X-Forwarded-Encrypted: i=1; AL+hErG87kRW/fVnFqtNp2nNTman6jAc4MnDLziOLOz6vrKzRsu27TA8x2mEOEJk0iodgSGjJgoixj+rQElLJ1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpeBAHD7TvwMAAAeIcm0hf3GGdMJCLGyNQPONuamHk9LJZcv+a
	e3S++GiWL+IW8GECDVwCFzjxfh68flrj7icuQDkMC4IKYNzxOM/jQzf0
X-Gm-Gg: AZFdTZfh3c+eFm4/akGQMw0+Ec4Z+YDKWCP0eTCJsPOwOvcBipHHvr8NwEUWJAirRqY
	9nEFr9wv2qZT956XxUHGB54tHJDj3oPDjOQIlTWubnGfF09IYCTz8wDFG6MOm2nGRiX2RkZ/K7U
	LQ8qruEoTjkufwtdTrbjnPLDdEExWVIJh/iia4kLW78/PTsJoRS8FUnMLGtRgXP6mXWuyl0Xmjh
	x9TIwGU5/pxOk1FiIgTgVLrSicseoCxcIcpgoeK6z0szWs8kbUWjPlrxHuvLyykhtYcJojlHm3W
	MrwgqtXuSf0TXSU/2G6CiBLqbbTKCY99DTuo90/IvuWWhNztas+xY5FZjeW2EZfGjsWO8H4xVz2
	Ivx/Y7bzSU83KeyhWXTqF6+2ma/K3Q/TwGH4uwlb1MihmBtmntxYT6y6uH5R6CEbv/NT0U6Tnc6
	mAPqyaDeDGSfe7rSWvtG3JriO9HUhSB1xOGGOIeAMlUIW/VuD8WLWstJiyY/Oz2NogelGUQyphP
	zHoHlLdl+DuC3vUUPtLsOC5M1EAtgHlWtpiXGZDSv1zhY4hT474oCf28kH3Mr7dK4sZkAyLS9W7
	OtiZpV/1F4QaUL+o1eOWCljTyfkNpBvsFNA7Z24R4fcvcT8DjbqiL4ewLyKarLYQzR1VqBHHoIg
	=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr57941845e9.24.1797962609779;
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm259270375e9.9.2026.12.22.10.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:29 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Tue, 22 Dec 2026 19:03:09 +0100
Subject: [PATCH v4 4/7] selftests/landlock: Assert waitpid() and
 WIFEXITED() before checking exit status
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
Message-Id: <20261222-selftests-refactor-v4-4-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
In-Reply-To: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

For the same reason, check with ASSERT that waitpid() returned the
child's PID before looking at the status.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  4 ++--
 tools/testing/selftests/landlock/fs_test.c   | 14 +++++++-------
 tools/testing/selftests/landlock/net_test.c  | 28 ++++++++++++++--------------
 3 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..148de98a4a54 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -636,8 +636,8 @@ TEST(cred_transfer)
 		return;
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 857210c6e300..3c3ca8162976 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4695,7 +4695,7 @@ static void test_connect_to_parent(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Clean up. */
@@ -4794,7 +4794,7 @@ static void test_connect_to_child(struct __test_metadata *const _metadata,
 
 	/* Wait for child. */
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 
@@ -5463,8 +5463,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5485,8 +5485,8 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 		return;
 	}
 
-	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8041,7 +8041,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..24592f965ed5 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -902,8 +902,8 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 		EXPECT_EQ('.', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1273,8 +1273,8 @@ TEST_F(protocol, connect_unspec)
 		ASSERT_LE(0, client_fd);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1372,8 +1372,8 @@ TEST_F(protocol, tcp_fastopen)
 		EXPECT_EQ('A', buf);
 	}
 
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1527,8 +1527,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1570,8 +1570,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1641,8 +1641,8 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 		return;
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1676,8 +1676,8 @@ TEST_F(protocol, sendmsg_dgram)
 		EXPECT_EQ(0, close(client_fd));
 		_exit(_metadata->exit_code);
 	}
-	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

