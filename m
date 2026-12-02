Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251486;
	b=NbCxy2j7GaM6qN5MQTzLTOFohBMcWWaLQBy41ZjX8Anh2b4sZRtjgujwirHUnXJj3cgX
	 rLZNqPW1IEfTjfI+QyykFsD/SeBldTlhgyxCTeyA5BgrkTtc1ZcROKmH4YFHYer8Bi+LI
	 psTFHcBQ85+NNEppF8TNXpuVnXtdtH+euFJtL96Nq4jb2wJDW6fVuUkgkh/+9lMjhqZvF
	 evaLVb2vTrbvwIFGlyo8RRPnDZ6oeAn/CFm4R23VORw6KIxk9x+dOzwOxk+7TMtVld+nM
	 awdCOo5T9XW/diY8pc0hk+Yxpyb1ZD0qx359LgRDoVR2w8oXkJtKDGoBRIu3PjAOLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
	b=2vwPZnEGHnwlb+ZNLwwlUH/gImHCaOKx1h35ws/ydPPh17U1EHwHJUTpsVFC9W2ThuU8
	 TfFlzkdhmqhvYFIqgXEGxXc52Z5iUTgxWa38LKkTPGx4YVx0X8YP+LUkUuuwSoydwRF6G
	 /m8BEOksKPzdRFXEnMdLofz7GhiYm+4M7kI1rX0grHeLcpPiXyQqi5IpQd4Nty68OsQ1d
	 R+AoUW2LCwGmx/B3toB0dgzf24f+Ni5/KLEMy59ChZ5DX86mDow30YrBIBOR8xU4+Sax3
	 OuvekLkMFypp5VAMN5tqtzIIpyBtH/HVH8afB1fesHj/KLETp0gloKr+NoUL+1snQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46883606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46883606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j5aA1nHn
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da69e7c31so15588413d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251485; x=1796856285; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=j5aA1nHnhpzF9ka/ls8mKngoGkstVIL4YJqbVBF5y4zlshqHwN1Y/NEvyvM460fNNm
         Ql8XMJy+7NyNNHMbgCgyiky+j7VmJuc240MV2ObNhy0X7ufPs5coWZuTeiiOnBrYzor2
         M85bFOrirmI9++ps47eui8cCzNDRbHEQEl9Ns=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251485; x=1796856285;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyGJAbbLwIUDMcOfQaYYexeIbB0UeTeit4/TG86RwKk=;
        b=XiHYPjT9HoR4u08wjwr9i9hvgSDNvgaU/T1Lmn5vHhzc5OwhEzcpY0TFNF6B+jF9Yw
         hIQodM7y/gbqtYV5jID1Lb2ILm/MbN06dW/FzeiiVQoiUs5Tb8M1dpgwyth8g+4qPXA0
         UfTg83QM7mxsOLfpMfPK7GXBRmD//yeswLYW9O3BMMVAEBodUoYKmy8vWQ1wsSpvKAJo
         zoDxkPspcEKvk9/ZOSTPousj7Wnld+qfksrkC3Z0W81ebUsFD6IL8FEnV8egnhnfZ6xw
         M1V/N4Bae+fdkpA7rKML+HoWhWCRceAIoLvCjwLJCiU7jQvqVhdFM00n7ZeTY8W/MWSp
         5DuA==
X-Forwarded-Encrypted: i=1; AL+hErEeYebNd6ezTGXNZiXfGigSC1K/RtVePn8R9IzumhOg0xPDYR4htBJBsbELIscxCWctygN9HwrtjvJs1GQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qj3EKfu6KN2ZPjlkP9+XULsVfckYv257CS+ShnqaZES8vpGpl
	YQu7Pa/p9jq2Cq0HvJ+rsKdm/ur30XksTb+m9t2cvfFaS1SdVMeBGS0RmP4MZ0aB2Ho=
X-Gm-Gg: AZFdTZftRmTL5k0W2CUrR14M4Tz3WZ6NI3Ay47ONQFRSe3zhClQ3rXNZjrfQl1ggk26
	IpnsaS/NN5Gx55JcqrLnJ5T9P+des0SYd13tAAUxBBmVcxLFrr9E+DP18cnBo6JerpcJ2OUJma0
	IBoqmr0lUSGhyWKD4vhCu3ccgXjw7uVrZI/3ROW34sMDEnJ1jItezz8cGI6J0ttCbGtAUDAAb8N
	wNfoW1Gt6w0+6pPSl713mzmevOYQhqRXZWdCmPcm1PpyWBF6tH9e2Q6ftUxF3ooMj2vKMgaatBN
	0F4llGcdMbnlkgdwBoEql/trclMqMHudqok8GgabD7SbM095aqVZMZL0qQlt3PPU9SNP16pmisO
	A6fPXJMzPql2Fu2JA7fcytnqPRChbVCEUHV14OlJ5+nrQoRp6Chbq2lH6YZD8LNgoByfenBVHb7
	7JWgkB7QNziipTR8/JseyzH6yeVziNt1x6lXOGcq/QotRzdw+TvkhGE5/SweeOtmYnFcSKcmnj0
	WSy1ZYDn7VL91kTCFf87xSWsKzvDMnbr+idgZEouRwCP64BnRO3Gh67GSOwjSJ3TVAQHPwzGVBu
	yf4vgDsToZZmY9LJJhThHw09Pbm16k4Ocp1dkVis8+3yjTfQbmlqngkVd9Ivs5Ju5sscEqLcYQT
	LZ6p2I4HLXOdv46xs+1kcIFeAJXuXxggS15DZhnJoe9z851TOkJBCa3m0MQ4faV3OwvjFRHjboE
	GVss7GggYPJi9eUuO/Up4/Qk2DkT4tCR29xbd7GDS6mH6OODS3ToodpopQQCUN6PAaGQ0iHmauW
	7WmDcRd+rw4Ae4xC2WUbw+KpAQVWaocirHp49H7bcWH
X-Received: by 2002:a05:690e:4881:20b0:67d:c1e5:90a0 with SMTP id 956f58d0204a3-67df42c30cdmr13540399d50.11.1796251485458;
        Wed, 02 Dec 2026 14:44:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm18678643d50.5.2026.12.02.14.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:44 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:42 -0800
Message-ID: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    linux-kselftest@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-api@vger.kernel.org,
    sashiko-bot@kernel.org,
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

Check that command numbers outside the ioctl tables of /dev/liveupdate
and of a session fd fail with ENOTTY, not EINVAL.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../testing/selftests/liveupdate/liveupdate.c | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 2dedd5fc2534..e6ed7a4142ff 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -530,4 +530,43 @@ TEST_F(liveupdate_device, preserve_many_files)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+#define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
+#define LUO_NR_MAX			_IOC_NRMASK
+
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
+	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE,
+					LUO_NR_BELOW_SESSION_BASE), buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, LUO_NR_MAX),
+			buf), 0);
+	EXPECT_EQ(errno, ENOTTY);
+
+	ASSERT_EQ(close(session_fd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

