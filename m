Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527529;
	b=FQoFQWvEj3sg48G3v7ypQCpkJqyavU3tu3t38IHLwrPK+HV21f9BNV2v+DzOE3gP2kyd
	 0xHkfSuAiwVnI2gprmvWdqxpK1ntL19xqQWNcQapRRLDgDRWM2Z1etuXM2Ka1KvsX62td
	 1XUp3WbgpltVmyeDStcouxGxKT/M2CJAY1pHg1JFiAo/CrD/2W6QnCBJWU5aCmVHLBuq7
	 q43OyW5aUyDeCLtBIWzH77reZ8fHGZCjjvBzqAjcPj9uzD0SdY+lKRzS6YoKi2Kkp4lLL
	 +NQgDhkLRVBmvx+h2HByjP3JWnGlqueUFJ0+WywExyVkJWq57wS6bv9H3gARaMa/0kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
	b=IeB7OQy4iOHLkIfewYzrcoCCwYohKdRGt9C7rdm5UCoakI9hJqgA7ScVkWUVjqot4ITi
	 SMEbul3CgOS4d7pNouWh0Vn44+zTR3e8qIuJxjopUSiWol4rnRf37uuL6xOcf4J7eOCh+
	 B8qTClV0KevCEplCo80LgvK17s6lYdnawVZ10r1+wKcmlJ7SKRkQ4gEFOz5gHi3RakMnV
	 IR3MJp6FRpkReC0NKFWamVwlQ0V9eVjoTOvsaAjTyrGrbFqqsud3xqTrRg0XruGWC0KUt
	 WTjtKh9G7GCB6AUdfkY9tqoezQOtxe/4h1ZfM4N8Ux3foM26X/H9w/GmXjzK22+h4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81B3606C0A4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81B3606C0A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eursWYbA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd81927addso8462385e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527527; x=1798132327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=eursWYbA6CfgX6Uv9Loh2UhKJMOnvmvmAX2ypMWWZ7kCbkd+B9WnVMc5MS6Z8SEB/3
         +CZoknvZF+TlL9KZ/k+xLxGH1AhnCAKNzJmRXwBpNMwIEP7J46INgEVIy9A0kyK2N5KY
         q1kPGMbUbCq/n2o3ose6yPO8tMIIWg45yY0dOJ8mBjeu2OvD+N827wlDoCsSdudH0o4I
         ZvDrrhBXAzuVQ0QIPztf4qUZTsOtPEs6hsJaTiMEiqjqKFMzu5Lq1vouFX/pM3yFgnny
         tQRlYYS9rfJE1KvwbhWrbYu9W7JVvFrIa4048WGXmuWFzqSZZR47c0MrEC9UWtwdDn7U
         sMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527527; x=1798132327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCNUow5jX5Kmb4hC5sB5sFZPSWHM2kXqbwYCHXceO18=;
        b=N5hwpU8ResDO5auwTaJeaBnflhQuZ1mQwIUeTBjXSkvviXfWal21aNG0/qeP7B/wAc
         O4rkSkI8rWPNoxC8NBsB1I43YLilgz6ZiyDto+PwNZS5ulJ299F1gtTkk9LXoKtZRYvR
         +0AM6lJQzcgQBZmLO1+CUP/BSQYAA1eb57dX+woe5wBlYbUjfSfs+Eeu4YMxmzP62QTU
         nUgm3A4lmTSr7HtP4uVP4+hjEvYgDlDNDC/K02lLKhicB9McHd6Mut1A1l4r2rHExJDg
         +upCi7/uDH9Mu7JfD12D79k2KGgJA+JOGYSZ2BwknWOXsdvkdkM2Qp14VGrtDghA75yP
         B1Fg==
X-Forwarded-Encrypted: i=1; AL+hErGsZwzz7i3iDjh3nJstpvHF5dbBfrp3uA1cDJZFifpzGqVy38MSm7ttye3B2R2d+7rm25xeO94pn1x13SE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEygohYtmxeYTowH5cqeQY67ere4IXteWqcO/6WVXlCscOCCPfN
	XUbYC/G3EN3nJTOtbkklMaLLR6f2+K26CauwUIlTzcgn3pUd280zx3B4
X-Gm-Gg: AZFdTZcLex4CM45Ip8Sv+yqV2NPRSJoQRicKk6nFJWzsdPqyjNe5fcQYf7yZLJxMUNM
	7cv1UVGoMGBWVw5PXFSG3F49PfGqPLBcR0Bo3E1DjxEHbQ+zhKMaInLWiZy4hiiyC2mq53AO+K/
	olFxPxBNAJrnHTPz4TicQhG0miMDypmZZmEy81biiBwGp4Q4J+Sg/Tc9qShxD9GqUCKNcSkHrEM
	vg35m57m6uJNDcu3rSYLwKa5qovGUazj4sAeptOmwtAd447lkKnRe8X5+px/4i561BL62oitsOZ
	/MfrDsQ58O5MskPHxo47yhv7Rek5BRIsCv8aYm6vxfgvTI7fzY4aQ7uSsmN9zKDZvuARjj/P1Lv
	/+U6BjN62gI7OAV/gpm89J+0Wz3rjmdmqhOv5fG0XG89L3y/wSOCc5/rxap6fQR65Z8Hwb8WIJT
	ePqb2b5aiR9a25mYJ885EY4J4NkM+6WW4T3KXuYW02M+8VGF4YJOH1m3Cv+KSB/EvetJoE0DkK+
	HZu2Km3u7BCyfPOmDW1j73Nin7WBJ19OgA3JG/7JwHiDpIE/UaRjPXSl8OyDBCAlZ70EystY3Rl
	QBGE7cfMYz3uu5fqHBTS3GphRrnYhAzVqnCMbyCmx0y0EYbk7b4VRkygTEIeTVmpNStB0eIzimA
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr48172965e9.3.1797527527329;
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm231244205e9.3.2026.12.17.09.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:07 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:15 +0100
Subject: [PATCH v3 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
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
Message-Id: <20261217-selftests-refactor-v3-25-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
that a signaled child does not also produce a misleading exit status
failure.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c |  2 +-
 tools/testing/selftests/landlock/fs_test.c   | 10 +++++-----
 tools/testing/selftests/landlock/net_test.c  | 14 +++++++-------
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index b1a729b94e7b..4cb30b943aa8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -637,7 +637,7 @@ TEST(cred_transfer)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Re-checks ruleset enforcement. */
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a1d361686de4..7e55b62a653d 100644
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
 
@@ -5464,7 +5464,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
@@ -5486,7 +5486,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
 	}
 
 	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -8040,7 +8040,7 @@ TEST_F(audit_layout1, resolve_unix)
 	}
 
 	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 51bcb4740dde..e194fd78d8a1 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -903,7 +903,7 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1274,7 +1274,7 @@ TEST_F(protocol, connect_unspec)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/* Closes connection, if any. */
@@ -1373,7 +1373,7 @@ TEST_F(protocol, tcp_fastopen)
 	}
 
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	if (client_fd != bind_fd)
@@ -1528,7 +1528,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1571,7 +1571,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1642,7 +1642,7 @@ TEST_F(protocol, sendmsg_dgram)
 		return;
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 
 	/*
@@ -1677,7 +1677,7 @@ TEST_F(protocol, sendmsg_dgram)
 		_exit(_metadata->exit_code);
 	}
 	EXPECT_EQ(child, waitpid(child, &status, 0));
-	EXPECT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(1, WIFEXITED(status));
 	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
 }
 

-- 
2.56.1

