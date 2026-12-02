Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194430;
	b=TiTu8LoIMwdnIabaXBVa/qEvYbEdtPGz0u5lsftrrXuBgSn+wO+jU8kXoOT9EPYIahTZ
	 nQJr9/pbll9lfmGQJh/nICgtflEPPhZZbdV4gYBmPTPp+vnbQmPECxFphwWCVon2ZY9fF
	 65VP8T9dbLL7E3VSQwJoqgdlRhR6vLcNwA3IyQCi9UqyLDLl5z4E+M4BBeKcMREBhLQgQ
	 WMxlIVSqFwFKVg6qHwCJTGNRzTwDFuTJjIUeUQ4L5tAkuDPqIqJ63X8BaUybI97y9tiCu
	 VB/qnmyHmmwCQzlRVJgYtJKZ0erZgklo9LBNu8aaWL9XQcKvG5EYwZFS2hw4X3e8a3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
	b=WKQ5zAK7JndGd6yS34/MFp3e05L4MG2crnwQ2Nt67oU83YqnDuklCEmyFTcbpcyb+4IO
	 Suh7iyXdKCKJ2shiN/Y3oLJsTPGkqSbN6ViT0fuhCeiQwypWirgOm4r3s0eZpJ42a5SqF
	 fHTLkX/mVtYOnjdW6kGojYbKVWdnB6gAgzqrX6jSDLAaJApnfpfHbG5qifZACZgf33VCG
	 A1+1NdX+16ucZ2GMvEvhdmAo0QE8MhJXgV/fd3EPB5ETLJPo+3jlbl5M7driQeRRw9y2J
	 ej2aqsaASX24br90tduuiB7UVhy+GNzzwirtY0MxcI/pe0lytJLqeQOBIervRxtgaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEC6606A692
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEC6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qbokJr+w
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b502b9b702so152274437b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796194429; x=1796799229; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=qbokJr+w2Rs5CxcJbWuSLlpMDi/dt68fdjL/3qKYWq+MAdOGsJvJg/cvrbQxy40AJy
         ijT5+Cz+XijgPXB9/ZjViS+ZuR11H082DmnM28KSuM95cVlkv/sDCdic+xu8qTJU+kUO
         mZllIcsOm1SfNwdcpcJ6cNu6/M5bq+zqCiv1M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194429; x=1796799229;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PW+u3oJ730OQnWHc3qLixCV3o1ErjMhwI9zGbp3q3U=;
        b=Ix+tbim+aucSQH165cQ8K5n4pav3OHRuGcEmfLT5Nggn7ushlo1K+C5H+0EZexnOBP
         Sps7QVZKdd9i5eqbaYC0XgKibe4vmUW8PfdvLV9KWAL78BC5XmaSlDFFl+v0n94xDqYL
         mI/W1VdMYl7Ipmw89rYzV+9PgBEbsZsw3B5XkKYgDrznojNJDxDj53/bj6kvSZUNppGC
         WV23goG4ePK0OEajVnRVeZ701OoCttqRnJw0PI55+hrFy2cgM1RHvub3fMUbqG5i/50z
         a4cQteeb96nOVGhESnbliTgeVwArgWfmicEdanETnd3iQy3Mj6FrjEKPFUCKuC1CeyOc
         N8Bg==
X-Forwarded-Encrypted: i=1; AL+hErGutfzv+VwiVNeCJS+wA86MTW+gAQtOfQY/ySLNX6c+r6J6GaDKmTZ1tCoNxyFmm3ze83U129NlLR2rT3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zU2fHcK7aTGF+/rxVVHZjN8VHlG79qEgS1MCOVXGUuaxcg5xe
	Pq7eEogzpgfYTXMgEpHBA3egtB9AP0C75GcMl4oFtxUtd2I/m2SbbotXYPL7sN0Sv6Y=
X-Gm-Gg: AZFdTZc5NT0TpzQKeHYc1LO0t4PUOtclifDEIPMyiGL0ZZQ+cfBe5tDsy0K6/LjVxjO
	VpTiVB8jtjCRgrP5f45inOqhgulC0akae4hXEOkcHPOZ4dBGUTV16oT24VD8V1rxGjobYUrDrlf
	KeBDmEwH4YvhSjYOucj2TY5VpA5nlMyTbJiEX5PefG0K9Ki9jcBxwAbmRqHfADEIzM8Xpbf5GmI
	uwZg7cOJt96Ma5nKW4huZU5tXbQIM5hP/ipSl9ixYoECLPoaveuVszaitAu+sW6lDS+f08cNECn
	UxKcKgl4trseKTiEZzWNb+JPuFNaAj/kcKP6IEkerNZjUpa1IFr47+lUmC1Ll5HLoC72q5RO7n7
	CVF/bHTbs8NvsJ6yr/mM2hF4JywkqddHtRU8SzwjrTRvtxukYKXzCFElv83sqXPg2NMnPBuktmN
	kdvStimAw6+BzsfIxcxq7efouxXDPqlYa2ihdT6r1N+bLhtqI4ivwQ10/jRf1XMbZbceAa7EVqX
	tvicrwiUkHqE91RgP+lzEkECJsCMZntKQXIf89R/6ji2UWif2jLXbxW5Q0Sx1djT2g8ED1gABWi
	Z7miH42NVP2HMUXo6rkMQG3HQoeDr4dZo2K/mE4013FeNyLWvd04GmOKCQNCQWwWv/BYO5msHnk
	LAUzL02PZhIhMAdA6f75LmEdPJKWcX/q7ZwiqHNXWLZ2KB8gdaLbCVrlhbRTH7S7fhGnIHbZ4Ym
	n6PmVlEOutZ3nmVJXbMFzpf2QF3WaMwQgGj9V8uomoXVxb+shQpON4oV8UkGi7cmY4gLUS4Ou7B
	cxAMz166yFGr9KTkMQ/hN4=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr17396897d50.125.1796194429497;
        Tue, 01 Dec 2026 22:53:49 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm17683780d50.10.2026.12.01.22.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:48 -0800 (PST)
Date: Tue, 01 Dec 2026 22:53:46 -0800
Message-ID: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
In-Reply-To: <cover.1796194107.git.chris@chrisdown.name>
References: <cover.1796194107.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..8df62fda4710 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Unknown IOCTL Numbers
+ *
+ * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
+ * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
+ * known command with a bad argument.
+ */
+TEST_F(liveupdate_device, unknown_ioctl_number)
+{
+	char buf[64] = {};
+	int session_fd;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
+	ASSERT_GE(session_fd, 0);
+
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

