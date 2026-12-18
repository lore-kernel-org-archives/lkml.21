Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599568;
	b=jEOVdU0F+Zm9iT7Mie0fkHQhsm44v5Ua+2ikQmt4ZMRtuUGoiVbzJyvKHa7JUROnh7Ny
	 oGWTxPnK4IeE99SGEg5XI53cieGEuroKJlUAg1eRGXBge0MiWePNbUo8asv7K3wmHzgDh
	 U6BEdh6lwRpigAz5KhELhxMqO8W6JaRW0BHGEAfr4cB5e37MGckfXtyNIFNG0VVLyS1zR
	 lqtHwboJGbhIoUJSVIE+/ebZRf5IkU46QP6g5FSu/2+Qj9MJWdsq2u6N0bxNptKMRXhgt
	 z362EU9Z9SRHrIetZeBMwTmLnHSOALFSgJVK8qB2iqPcZ5UU/hHn3Dh22mC/IqiymfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j969tAxyPKm562C3OUHraJAACfI7g/nPiAAP/g/1dW8=;
	b=Tto3B2TV74JDNfCgOWUAAat2z+UaB6yn9gJl5uC2vTOB916yj2mrs4N7t0kszK+hcnfh
	 iaXa8sJgkEpr+peGRGEME/gRCyzVkm1W7Hyynk8Zzq3gLGSow+UERMH8hqEAFZbpV8asr
	 LZ3+qB8eK+6HdybT1OdRrepB/SJxoOp7uMHfo8xuMu/gDPgraXLy9FhPvbXslfrl4vW8+
	 sfpLR8KF3mcTRl38um1fY7Deq55u9xPJKVbtstyQgw50wlOdYUSGR/Plyfa8NfaPGWjg4
	 9fTLAyYeh6s4eprsBvZ5ipnddukeykXqAEDnfF69lfKZTdTWnphVj6/rYvZ9aFcSOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=GYtzzEWw;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6513606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6513606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=GYtzzEWw
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1402612a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797599567; x=1798204367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j969tAxyPKm562C3OUHraJAACfI7g/nPiAAP/g/1dW8=;
        b=GYtzzEWwt7mRIV8NySnk8UYncEfcQ1pmxLzVgL3pF1F5hIOrHn80M50sjMwUOpxPHy
         Q7D04eRCvrFiFBF4T6nMWCN6poWYFmOepZN9xWVeP6NPsTKb/mwHKlTy4Gcq9xdjgrfX
         oyFnB8bRyK3pAHBV1u1ooRLv2ZuTZVc2Xkwc8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599567; x=1798204367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j969tAxyPKm562C3OUHraJAACfI7g/nPiAAP/g/1dW8=;
        b=VaP4w//hU4NZrPrQ7wFENvXLSZuq4Vh/LS8zBOlb7rWQ3S7Wflv4o4wy4A32YiZ5dc
         G1N4mdfwq6+BOTpYK/cDXf1JICDy+SLOzwLuXXmJerS/TsBgoUFIZ+BmAd/0TI9+vcOx
         moIBA8gaUbAn1iqRTvR7BHBpZ5afXDDWkxwr2uU9YVdCgejiCwF1B9d41OyXkhpXN6a8
         CoMzQ7/PVgspnJH3zMn6GE3FO6HYWcyGwCwvb1XGSWODNDeJBKpSFZD1Kqd1bwgsgfyv
         NKf2pt2DF8EBV7R0r4W3kICPXJJeMdA3bKLiBOz67OzE6IOEKSaADv2+fzpvxMQWMqP5
         Tulg==
X-Gm-Message-State: AB4q+uGXunQwvPrcpum8ZO/Pkfi16/Sc4fetYI4/8N/9Zmn+5yZOOe3N
	wMob05kTzXvo+Z32yTu+VXaAO5YGghc7s1XVVrH06gYUvllG3QtUn7Kh1kz+60s6TD4=
X-Gm-Gg: AZFdTZflU4J/njYVUBdmWE4o8qUeWjS04ZPkYQcVQBapiXnczBkJUMcsR+kZ16KC8xl
	gsqlVCfB1PmCD/ORe2RFW1xi9wYAxyIwdV67z1yU9LcsyW0DKwHRODc+ty+gF/1nlibFDKJTnfz
	jo969SQr/lokONtHztYY+/ul4aP0GzWKuIbTetKC8hCaMjjzATrVjvNAgOpSVAkZxua5gGddwW6
	4AbmrgLczOMAdbIltwI0TYkLts+9uCy3R3NbxSqY7OhgX2i+52nCmZKdst0rmkPTPNuQdNf7fq/
	3197CC76D8amKO4gOgnJNxGOVNXV4wq5iiQ6mZHOMwUxhvxHX9SN8TGm8HCcyupC2WGVKSx0omM
	iukddkr6AAU2ieeCX3Auxb43iIPtXn7SXWCX5op/c9RXPGgZeE/SbSG1s+nemVxml4ldPoYG2Ow
	e8/9SA49fI78yalt8DG3v/a/q26GgAU+WNAnC6Ieqo5PJybKhRywLzB57CROUPodCuDaRm9Ud+x
	CQfc2KmjMRQhHB5DGpRNHPCHnxsWKgiXUwpwED78MeKvZseRGf/jHEU1SLy6bVNP8XODdqIwmAw
	TMGgGajkIo7eC5SGqVtBYq1lBpCGerP+n1PQQGY43bGYEsAbgzmFr9lS1dpl8w2yKzZ7EXJfYw9
	T6otHCl+ml7JCrcw0
X-Received: by 2002:a17:90b:51c3:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b9701cc387mr4470312a91.19.1797599566676;
        Fri, 18 Dec 2026 05:12:46 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22493324a91.6.2026.12.18.05.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:46 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v6 2/2] selftests/nolibc: Add a basic test for fallocate()
Date: Fri, 18 Dec 2026 22:12:33 +0900
Message-ID: <20261218131233.89595-3-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218131233.89595-1-daniel@0x0f.com>
References: <20261218131233.89595-1-daniel@0x0f.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since we need to take care with 64bit arguments on 32bit machines
the first few checks are to check that the arguments are being
passed correctly.

If those pass we can be pretty sure the arguments being passed
to the kernel are safe and a massive file won't be created by
an allocation.

Finally, we try a small allocation that shouldn't fail and check
that the resulting file looks correct.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 72 ++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index f3d0d27cdbe1..e329794031f3 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1074,6 +1074,77 @@ int test_fork(enum fork_type type)
 	}
 }
 
+int test_fallocate(void)
+{
+	struct stat stat_buf;
+	int ret, fd, err;
+
+	/* Create a new tmp file */
+	fd = open("/tmp", O_TMPFILE | O_RDWR, 0644);
+	if (fd == -1)
+		return __LINE__;
+
+	/*
+	 * Try to punch a massive hole in the file with a small offset.
+	 *
+	 * If the arguments are passed correctly this will give EFBIG.
+	 * The flags prevent an allocation happening if they aren't.
+	 */
+	ret = fallocate(fd, FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE, 1, INT64_MAX);
+	if (ret != -1 || errno != EFBIG) {
+		if (ret == 0)
+			errno = EINVAL;
+		ret = __LINE__;
+		goto end;
+	}
+
+	/* As above but small hole, massive offset. */
+	ret = fallocate(fd, FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE, INT64_MAX, 1);
+	if (ret != -1 || errno != EFBIG) {
+		if (ret == 0)
+			errno = EINVAL;
+		ret = __LINE__;
+		goto end;
+	}
+
+	/* Try a real allocation. */
+	ret = fallocate(fd, 0, 0, 42);
+	if (ret != 0) {
+		/*
+		 * EOPNOTSUPP means the filesystem doesn't support this,
+		 * the two above tests shouldn't return EOPNOTSUPP because
+		 * the EFBIG is returned before any interaction with the
+		 * filesystem.
+		 *
+		 * Mark the test as skipped but getting here means the
+		 * argument passing is ok.
+		 */
+		ret = errno == EOPNOTSUPP ? -1 : __LINE__;
+		goto end;
+	}
+
+	/* Get the new stat. */
+	ret = fstat(fd, &stat_buf);
+	if (ret != 0) {
+		ret = __LINE__;
+		goto end;
+	}
+
+	/* It should be 42 bytes long. */
+	if (stat_buf.st_size != 42) {
+		errno = EINVAL;
+		ret = __LINE__;
+		goto end;
+	}
+
+end:
+	err = errno;
+	close(fd);
+	errno = err;
+
+	return ret;
+}
+
 int test_ftruncate(void)
 {
 	struct stat stat_buf;
@@ -1754,6 +1825,7 @@ int run_syscall(int min, int max)
 		CASE_TEST(dup3_0);            tmp = dup3(0, 100, 0);  EXPECT_SYSNE(1, tmp, -1); close(tmp); break;
 		CASE_TEST(dup3_m1);           tmp = dup3(-1, 100, 0); EXPECT_SYSER(1, tmp, -1, EBADF); if (tmp != -1) close(tmp); break;
 		CASE_TEST(execve_root);       EXPECT_SYSER(1, execve("/", (char*[]){ [0] = (char []){"/"}, [1] = NULL }, NULL), -1, EACCES); break;
+		CASE_TEST(fallocate);         tmp = has_working_64bit_syscall_arg ? test_fallocate() : -1; EXPECT_SYSZR(tmp != -1, tmp); break;
 		CASE_TEST(fchdir_stdin);      EXPECT_SYSER(1, fchdir(STDIN_FILENO), -1, ENOTDIR); break;
 		CASE_TEST(fchdir_badfd);      EXPECT_SYSER(1, fchdir(-1), -1, EBADF); break;
 		CASE_TEST(fdopendir_notdir);  EXPECT_SYSER(1, (uintptr_t)fdopendir(STDIN_FILENO), (uintptr_t)NULL, ENOTDIR); break;
-- 
2.55.0

