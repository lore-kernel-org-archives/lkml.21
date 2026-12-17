Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527487;
	b=NfvGT1/QKJGTw2Zh713/QQH3cSNVeNmg/al96s1KDUVPHunVnr2fY0EpDLjifEhDMerO
	 cKbyMeNYXw1S4u9xzI8InExf1oi+qtPLaQEM5h2DF8EJpHvbueA/akF+GVaIIlfpdvx06
	 uZmCvJIPcJ/sby8dJz2KLxD5CuEMi35v5ofMPay3lFj5u8xGhrgtCQaf2Ws7dZjjaCw81
	 YyjkmSGTv+YF2HGGK679sxESEt38hh72G4l6494MK8Oee4tMrWe7MQOglFxskowArDHwS
	 xN4Ip1hTB/82lNIP+Mjzsu4l7hgQmsvvk1VM6m0izL7iqKF2ideghknnrrq5z0hSCHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
	b=KPgYhgIFaHZuTBabuF6PFjRaEZJIDXCQaep3fkviSYqdIh0fsVPEy2a4XxKLEeK5Zzua
	 5XA5CoG6qvdwft+wqHcdwNJUUL6Hv5D6YcbUjyzcTV8uG/ODk+dZ1xbCQNml8/kYRP5J9
	 hp74QTPc1HedkkhC2WXZqd5BINMcyg3/Xsl5a2VBJp4RcLovUN8M/dQUDW7aKLTwhY85t
	 NKVr6oX1Bs+4SKR4E62B+Srpp2Zts/2Nv/JOzo+Bx0+cUyJxOwDE5w4qPEy3JpbA7KyK8
	 +y06GWqEHPr/5S3fIGlf+sS//0uVOWRcP8VD+xiIcvklH11kyreQB9DCDSRUfiQkpEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC6E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC6E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK1XkghA
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e09aa5264so644091f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527485; x=1798132285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=WK1XkghAuEK6URUjyVoIJGpXY0DcL+Z297ITlIavKQoDHAss+PwpGc5OUT85TLsmoG
         n+8vV3l8O6PZE0Be0kWlaLzRzzN7qEB0mVndCRVQ5cliQg9+ndbcXdc5rwEvXyUgcyG5
         Ig4yN7G33HHSoylXeAx2hcyfN2y/G1+MNNIW36gmWlBfksLX8nsbjzXuYpnleOxgFZri
         dxEME5ZzXHKULgNy3DT5bWOpexkKPONjSYIGOqbt+04MerQprGrYx04DEnhYe8rRb2Qx
         MRSLb7kWYirwxmJ0bmngCb5TvxeSJcrRaaeWU/kMfrrEDCwOxdWvW+2XVg84D3r04NGe
         Ba1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527485; x=1798132285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jMJwT5RCg76vj9jppQ5gfW0dxW5DpCINIVJypE5Jmg=;
        b=GqdJdNpNOxGLngDAejPDOhZUH+W4rl9x1PKzRly4b0dG0tKFMHZ3nsTTfrbTGHaeZV
         nVHlBXz5wAUQtygoU1fheI/pvKP9hVul5cJkcLYcv1FGaTgaXXD6nCCcnfYPXD7mVTtB
         TskKaV9bgk5KZLMpKT4nxqF0BFcHuyYlab934sSeCjACaoQPYYxNGTZcN4TS77A2dQoo
         IXVUsOAr2o0iuOQQNqT0IteCcLTaGXd2zOLV3rEt3tLsVvWFdoKnGNgSfRSIxflHxQ7f
         8kcBlSQklyFXF4OQfG47RT6ytaEBaQVJ1p9YfcKyrXrAUzfGIGCp6/UrG+omS1ayY6F7
         2K1A==
X-Forwarded-Encrypted: i=1; AL+hErEfOzClXhGIt715mww1S0vzuJb2EK1oUBy3S0yjfBVN24LESyHwB9JKr7JEArbyIdISb+d+1UsplInmkwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUjk+u5cC8ixYff9aWZwbKTgScDfPpQKTHa14wIkL5XC9DYgNN
	UR3FOz3ba6hDHIZp4y5y1CUsGZ8RSp0pzLEF7iUf5EXLf+PVXVQy+uiE
X-Gm-Gg: AZFdTZei0IHpZzJpQvg9aNr2QvIZJRqwPx1iGokMiF4Jd8IXLNmR0NOGNXY+DY/avP7
	iw9HY6kVCo5UHFWbzcSR8jId73CLZXoR9mfe6tNViYRcoN8f8kaYXXmBQhwAQc7qtBGVuuNAy47
	3M65j6ROjBsAFAFLv6lnxINUCS6S3nzY1zmujtL4mZPY1SjQvHsabsVifvcKdnoz85ZX/UVsDxQ
	jMCVac23xcj14VTtqaYQGNTMTmTBbVJS2mNX47A7ueQHqf+kRd1hat4A480W5TDjpfCxG+Wxhi7
	GeKi2x/NhxQ4e+HcIAZIowFIFfmLnU/kFnl1V1FpRBLpDoGk8oMVoJ6Q7VA86HY6CsDIB9UXxit
	0Do8r3eXYUr9b/NdLLlCME884KbV7HZy686plT0iaUyF9uviBuSXmdPTFXhJV8HUuhlR/jHPMTK
	w+wL2//NgROGxlCy68ZZvZ7Uf/99/h5nKzR5pKXPnSASO5VLsaaLn1RokrUqVEv9RJk/V/QsOgA
	+3INTxCTePxHEARayleug3yk8mOwHfpe3xvrim4Lz4sXGBiHVpGcP/hdNTAfJSESD55SfpT53Qr
	KREHZOmv28oJVporqmtNBpNIVLtNh8jWfc3UFID90psk1of6iW1ppBAavLYaYhe7N+ndiXKIXeI
	=
X-Received: by 2002:a5d:5c89:0:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4ec1f2a118dmr4318223f8f.36.1797527485409;
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm13334652f8f.0.2026.12.17.09.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:25 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
Subject: [PATCH v3 01/27] selftests/landlock: Propagate grandchild failures
 in unix_scoping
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
Message-Id: <20261217-selftests-refactor-v3-1-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

scoped_vs_unscoped.unix_scoping starts a child process and a
grandchild process.  Add the missing check for the grandchild's exit
status and propagate it upwards.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index 5dc0debacb2a..e006dba61652 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -608,6 +608,11 @@ TEST_F(scoped_vs_unscoped, unix_scoping)
 		ASSERT_EQ(grand_child, waitpid(grand_child, &status, 0));
 		EXPECT_EQ(0, close(stream_server_child));
 		EXPECT_EQ(0, close(dgram_server_child));
+
+		if (WIFSIGNALED(status) || !WIFEXITED(status) ||
+		    WEXITSTATUS(status) != EXIT_SUCCESS)
+			_metadata->exit_code = KSFT_FAIL;
+		_exit(_metadata->exit_code);
 		return;
 	}
 	EXPECT_EQ(0, close(pipe_parent[0]));

-- 
2.56.1

