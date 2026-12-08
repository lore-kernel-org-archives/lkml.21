Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711016;
	b=sRI6YmV8r+8S1tyseFY5zheVriGzUV5uIMWpmZxSvO8SoTiulDEuv+55HV6vaNf1t7Rj
	 KBbxlzAdz0EK6sgRTUt+xDWs9mFbeMfjKfjd05NbVaCYgDNprypZlZ2EIfXgQX+A6D0KZ
	 8yo7tS1KPfnZJE6T7iRYvqrEbLuuqDbBs3EkfM7TLA1Mz1nCsqj9JVrI5NTVAQ3PzyolZ
	 V295kPIlpYp7nDpDYZWMZj4ktJ5mDktG6mJAqzkrK2qbmFtPa8psnQEuFwgL5vQhVGCd9
	 eQwS6bb3wQg1HtOmRsyDheKkVBrIwnn1XNp05weK+c5fxcdeax2FKxPQFuPydM/Ps4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
	b=p8uMl+iEiaMkdz4tH5sbYCCvm4BZP58aKczgIdsmPSwWa9nJotyTTgx2aEcxlMtloZ+T
	 X+w7pjVLWkJQ7JE297apYQ31/N5uD2ysK6Uph1KHlY6f6WiTCvvCvO92FPXJxXXoIxnEe
	 QuZORNiFIFlitP2QjVicOOLG4PR0IbCwHoerYN6/i3MSAp0bh7S6/o9rlORezgmFUE0Uq
	 sZKaLemVQ5oD+k2fAOZn5H2Keiio0/2UEjOO+iItzo7/fooKTG9cPtCH9XOWn31YTSeBd
	 98CHe+jMefAaWSxBR97sGFlO97uiU1YUzfLWZAj6EAQZ8i2Ybck9d+lDoO8lKtgCGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E668606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E668606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzLhLd5A
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b30cbfa628so23929427b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796711015; x=1797315815; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=KzLhLd5AsSv1JJ9e29CH9arVti3dvq48NfMLl9vBr3aG6gNf44f5oyERGxgN3eUQQC
         8YR1MuYFHHsZOlozY7Yp+mMFyDfYRFjxhKtOTHZygSsqfBa0XOOfOfwvomLJpwQb+kWR
         tv8Gm3O6FYdp2EsnPxo1rXjRxs7ZJMIjs/+3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711015; x=1797315815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPQHZ0hZJz2cpaetitYyEteltecVC53aTEpxDcr0UkI=;
        b=0OKLCoiQUTsbRrCKXqdX0Ef9YvB1SxLITbD7VRtTkZtdhMZjb+hyoQBw3t6nVo7Pzx
         qA4rHD8CMlNBLzoC+G6DlmvwamKatDzXeQFjkrGJiPohiL2PesWTOy/vumP3tv+tEWJf
         313nHKM5vUYw5S28Hc+K7ywzaqimsvWPdZ4uH8LMiJeqdsjjcH+AJNyO64XkNKyQ7esW
         97tSq2pvxJuYL9kHmTFCthPO6qGLTmq7S1r94G+8jn6HD7cyAxjAAff3czz2l20rTlQr
         YvFClNv3S1kEDfW07r/hzglMPBISprq4PTdyW3inWh03Tv0Cw9U2nttXAF+G81f0M17g
         ijmA==
X-Forwarded-Encrypted: i=1; AL+hErGB7Va8SCPTKBo+Vl2VKolH6cicpndCAckFLsPeQk7CXWAa+RMJHFytSwyGq7X6foSYg3kXYQsqJKRQelw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzvwhsELG2njl+wnLZirvIBV+TLbwm/fIQUPvFuoT+22W3zQVQ
	U6v6c6bqs4X6DnbjJ0Coq7om8mE5y0lif4TW+UZYFQw9pQlLvhzHPtjHpgapyKz6cxg=
X-Gm-Gg: AZFdTZftpOCqn6gADceDaW9Fq3BHyKhZHgT+v42GEFl1Y8MOPyVJ8OKLmj79uYjZWF+
	ZNjw1mO1EHuQGhVzMaWKw1xQPMwDt86E9YZSBeK917jmRnThyM/jAK+peIdUF7DQM/QacLNDS1M
	AQhS3hsgcPJBU+cPAXf2gB9igQmfIVab5ZkpUc2vLGq26ZIOLSv/U2pZPEqUIL1OUs2HY6s88OU
	LwlVnio/7GVFXB/8fXIdijYRSbtCc6YJdBbDhm+O6fOETzU8P7Y6M2vivFqyedqNOajchPxzpLe
	pXAcNiVx+Ln1Hc31MNoginTOGfu/KgShTBkGUP/W6AJbRh+cvMLPaMZEcawuaiUKLkm/0V8knT+
	pWaGCkHfU5TV8RA6xl8mSz3+z4XGzeFxpzFkZVFJaTkd0rnj7qYBLtl9taF+mVXDyiWTJ/FC56U
	LMZY8vZqwYGX9GGchOXaCLnZtfGv0ykCimHg6CzDBA6HPAfHKyjuSc7AHJYH3KibyLNbb7JWMfT
	vMouYQnt3WeVf78WnYkFKkYlkBlx7kt60Nnb2sUTh/k5bkYVENWWXWjL4o1xoFx84/LyndQ5PNm
	51OuX3j92GCNnrXJYGJ5Qh6PxR6i4kgFWc9JP+DWoQXGQdC7DPCj1TNuKKIRIQJ7aXq5MVmC353
	0H48a6fcgUpGrPV+30hGMG/QBMoncFNcX078oo1yt7Mpc58m9sUFtS8j0P9RHRhdayFfnZ/Pedf
	aEdH7D2woh5mHpaYckt6FQv9a+iNlC6V+16a5a69mgOwQ+QroUAFSNHVSP4Fma4DlllV98l3QSf
	y4trPM3LZta841tTgLUurVl20/2wLvUTElhg3JHuiTY
X-Received: by 2002:a05:690e:4882:10b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-67f72441eb1mr3917000d50.89.1796711014509;
        Mon, 07 Dec 2026 22:23:34 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1b54fsm5835604d50.15.2026.12.07.22.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:23:33 -0800 (PST)
Date: Mon, 07 Dec 2026 22:23:29 -0800
Message-ID: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls with
 a NULL argument
To: Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>,
    pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Check that another driver's command whose number falls inside the ioctl
table of /dev/liveupdate or of a session fd fails with ENOTTY when its
argument is NULL, and that a known command with a NULL argument still
fails with EFAULT.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..f3d4589d3915 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
 #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
 #define LUO_NR_MAX			_IOC_NRMASK
 
+/* Hmm, it's another driver's command, but with a familiar number! */
+#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
+
 /*
  * Test Case: Unknown IOCTL Numbers
  *
  * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
  * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
- * known command with a bad argument.
+ * known command with a bad argument. Also verifies that a command whose
+ * number is in the table, but whose type is not LUO's, fails with ENOTTY
+ * even when its argument cannot be read, while a known command with the
+ * same argument still fails with EFAULT.
  */
 TEST_F(liveupdate_device, unknown_ioctl_number)
 {
@@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 			buf), 0);
 	EXPECT_EQ(errno, ENOTTY);
 
+	EXPECT_LT(ioctl(self->fd1,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd,
+			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
+	EXPECT_EQ(errno, EFAULT);
+
 	ASSERT_EQ(close(session_fd), 0);
 }
 
-- 
2.56.1

