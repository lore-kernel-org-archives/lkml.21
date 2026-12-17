Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509777;
	b=FYukY226RL0/bc0lF7x4CBQ8dloGswzrodHvnAMxCUrZrWDUgJWxvsRzfAfxfbTBiKSl
	 vbrNSAhOqVkw0Lmd8XBgfLGg6L5vlo88UCgjy19C2eHGEey6RuvQA7lOcd3pyT8mkItd+
	 ioAqcRJguVfPlbd/CyK44jjE5XiwYwKa60AKkEvOa0/unWRcyB03SQr8y3HdPZKgHjJn3
	 roAH9sbQtUv4jQWmwUGG828KnxYvN5UAGoA2xMBsYoYghSPY844xWP+UXoOKW4br/FZE3
	 jMXjgaF88wDMj+WamUZMIDKzCUj5B4AgqeYvOiwsp6oHYKKJwS3tt2G/nZgHaBsZeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AdsJw+z00QdYHs4Lk2sQhy4RjWvvxXEYZhc8lxJWRcA=;
	b=XiJa6gn8MpdDoPCzhK3x9aBtG1OKuMNJrp3fKhy64ImBehuK2yaFVkEAgbdt8sEQKMOS
	 reKXM3l4HVSjpLu2n+vKLzzq0pvR8eBuD1/iMuxY7HFpwM/CJnJVUtQYbYbb2T4od+JLi
	 hX/PiV6c8ch1OJuT5ZlrnpS0jOIRztDg+YUzN7nBBkQQJiiKCIxZ9UTJqLEkvEmzzU+MG
	 BHCCAfXtCpAjNqe4Thih/UHg2JOBxH224FdVlvKo/lGZnvPGOVCg60Hdk9CeTdDxopFLv
	 hBVb6ZN4yzdP7HeQO9XxbPOPo+IH24T9H3lF+u9F9llsua7y0p+gz+E4duMhbdj3W3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=vWCdg6Y4;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78C3606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B78C3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=vWCdg6Y4
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so769931c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797509776; x=1798114576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdsJw+z00QdYHs4Lk2sQhy4RjWvvxXEYZhc8lxJWRcA=;
        b=vWCdg6Y48tmq6lmbL30CnIFoioR2TnnmVlVA3oAvoM8tP7zoqsLcU6gQcWPJgJTV5x
         Ouc3Iwi++0qLAi8U2wyxxIn73htl5Uq07q0F29bRjj5Ns2DE8VJACPiVYPueS7soXRvc
         CcDVNv+rT6jQpOBaEQS5cug+67/XRlB+5c+Lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509776; x=1798114576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdsJw+z00QdYHs4Lk2sQhy4RjWvvxXEYZhc8lxJWRcA=;
        b=vtC/VGXHD1flcVdwsNLSOP9AAq4sPCntEUu3gi3eNddVOYeBxAfZRbv7TrlrU+XNpt
         J9NynhLzCIz2lWPO+6W117svWRK4x8xY5edPO2yg7xU48jKHwg70BsXoCCMcZWOysqrs
         3gWYHwemzjgPe8uZG1J+CC+ms+Waoio06Jj3O+CXgZqgDhquHuaFq0rhk8U257dh7bH2
         OSLxr62PJl3oKVn0SXP0j4vhZAMcSqgh2NHa/eTejsL9dERR3ZDgr5V40uEtUOADMixk
         j+h1wSghJVdh6tBltYQqWN/vyZssAMCTirUvLiraZLoxwdC+r/zRNqs/c1SXhR/kMU3j
         JAcg==
X-Gm-Message-State: AB4q+uF5puW6SP8sPA9E+mbMzPuFaKMTURag4ikiISGhlel4HTAYGPNO
	LFw6o0AygPi/xkZ+2JsOqNkjFw8cHdstKMOuZXfUZoI2XcirQpZ7bj/NgAiHbaZHkMM=
X-Gm-Gg: AZFdTZcUDBlXzzgBkV0XIZeaIv7frXQkgZmjm0FF+dtni3op/B1wTRn0CPmx0Idydo/
	Kpc412aTHO/j7xBv0RfapAgXg0bpGG3sfmkKP2/w9RteVBgKihLsp+48vlW4EOH7+e8UGSzUWIQ
	pW1EH1ZHXrP+cgoq6YQpZVJIA7jsarrbGOo7QnUraathTAqCIkGZZSEPI0FMqojrgvEsSbbq3tE
	Ic9ge3jhFAtmC+Le3MoY8Jp26FHUMCGG0XasByqV6/S1YO1cBEdEdqxUugigMEi2fOGR6dgS6vE
	oLWuM1F04bzYqsOZ+XPhODfhqrI8NmOMb5sPwbY9Jf9DzmkZK3ZHwFNWQHxYIKFn1DQCuh5GbnF
	Ap99n/S5mdN6Asq1wy+sG2K+w07dAdX0E6xHRVj1EmRZnC2f3o5fiQDnOPGq2kiT7/KqRMI1+Xi
	JLkcD+h7AXrSvxNcQ5HYGTC7kwfkq2PXs58drDWNwYDOk4witwNQR7y+8zAlTpE6Po7CtD3PiU8
	NQ4dgnxeJFcU+ghVwj0dac4REO4S47BZNB2Ifhq9xFZgdsylXJFy5DNvO+UBMNSF4je+TfCGIGW
	VF3ROdUsiRyp5mcJ16yajrT6dF/UhPbvf1HDDXDozEUKtinyEHgvGi6dM7BFBoRMSVfGMb/b6/+
	s5UL2M3+1+Hk4hGQ=
X-Received: by 2002:a05:7301:4b15:b0:38a:5399:166e with SMTP id 5a478bee46e88-38a7261a679mr1968051eec.24.1797509775757;
        Thu, 17 Dec 2026 04:16:15 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm12185083eec.2.2026.12.17.04.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:16:15 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: w@1wt.eu,
	linux@weissschuh.net
Cc: linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v5 2/2] selftests/nolibc: Add a basic test for fallocate()
Date: Thu, 17 Dec 2026 21:15:55 +0900
Message-ID: <20261217121555.4185061-3-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217121555.4185061-1-daniel@0x0f.com>
References: <20261217121555.4185061-1-daniel@0x0f.com>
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
 tools/testing/selftests/nolibc/nolibc-test.c | 61 ++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index f3d0d27cdbe1..33c38fe2b837 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1074,6 +1074,66 @@ int test_fork(enum fork_type type)
 	}
 }
 
+int test_fallocate(void)
+{
+	struct stat stat_buf;
+	int ret, fd;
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
+		ret = __LINE__;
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
+	close(fd);
+
+	return ret;
+}
+
 int test_ftruncate(void)
 {
 	struct stat stat_buf;
@@ -1754,6 +1814,7 @@ int run_syscall(int min, int max)
 		CASE_TEST(dup3_0);            tmp = dup3(0, 100, 0);  EXPECT_SYSNE(1, tmp, -1); close(tmp); break;
 		CASE_TEST(dup3_m1);           tmp = dup3(-1, 100, 0); EXPECT_SYSER(1, tmp, -1, EBADF); if (tmp != -1) close(tmp); break;
 		CASE_TEST(execve_root);       EXPECT_SYSER(1, execve("/", (char*[]){ [0] = (char []){"/"}, [1] = NULL }, NULL), -1, EACCES); break;
+		CASE_TEST(fallocate);         tmp = test_fallocate(); EXPECT_SYSZR(has_working_64bit_syscall_arg && !(tmp && errno == EOPNOTSUPP), tmp); break;
 		CASE_TEST(fchdir_stdin);      EXPECT_SYSER(1, fchdir(STDIN_FILENO), -1, ENOTDIR); break;
 		CASE_TEST(fchdir_badfd);      EXPECT_SYSER(1, fchdir(-1), -1, EBADF); break;
 		CASE_TEST(fdopendir_notdir);  EXPECT_SYSER(1, (uintptr_t)fdopendir(STDIN_FILENO), (uintptr_t)NULL, ENOTDIR); break;
-- 
2.55.0

