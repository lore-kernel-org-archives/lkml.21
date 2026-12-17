Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527522;
	b=DpdyZ9wcHsbReanf37HO6ZE8wOl46KgnrAEX5FyI+6Z1N6Ki0mcvtj/QLcZVWkgYqn8H
	 H+BPCmCCHj1x4rAqRZB7rCRqM8CVJT2taL6KJzDkM+Dwju79Mh3E1rdEdKSAktHalXPq0
	 DQchUWY4hfVMw6rIrRYqDxV73n+eI5UwODXdfudcNp9w9nwj4r8q2ygyNfLf3+9e22Agr
	 kSak1rsjUBS+I52lbPTI5H3DrgLqoAVwZh1XezuEdygW/p/ifo7/gfmh7bBFLcaJVnGHk
	 622fSmV3wFZ/LaTgiLmxjf6NLJJTQI/83NRTRx91xbnOxM9M8LTUe2d9khhK3m1g8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
	b=VwceC5MA2Jo7x79pKDzkKiMwFIEGVJyNMs5f0cSLIIyYdNawjYuDTY/daD6LDlmV+LRw
	 WDDYh/lcB3TcEHoaT7xVcLTAYMY8VZA0yJ6j+uVgFI7VmTXslShm0Ugc2KRTFZUnO92c9
	 /8ttBG8xLI37cHOmzAkF9M1j5CumhAocvn2yWE98VRTLmn8+pzY39EcirCPyBR6bE5NTn
	 fvUrMaByzb/dNItCoFWkQtmI7XpBf0hiG+P5KGg6oPGo3afSaRRef0RXPIILmVjkc54XH
	 IJpETEXAszXgUHXp1OXOPOE8fzAT+jhQ2fmt45kkjqVpHLciPxHFObimu/SLgUEKw0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A026073679
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A026073679
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz+b3v2Q
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6841575e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527521; x=1798132321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=oz+b3v2QGTcvA6/vdIbCIgd6SW/QWX18889A92NhUjNCPS/mLIJECWJB6dgFXT1x9W
         EBVV4NwTHpcv+jQNWoMjxUtWkWn1ii+bPaxfGEWiH7/3tnkWR5wxC3mB3Wlsz47FawJU
         D2OM+JDgjOHtmMPXz0ZXRWxXrhQMOms4lEh1Ma5Y4u9zxhhV4V2D/EPRJi3xCryNfxWA
         DiHUf03y372a/4IgLfw3s3CFg/guz9cmtOC5Yebga8+jCpLW1zxh1gxff7stnbzPyAaz
         VphPfhktTYM5HbCSKoU1xIJvfLBZgAOWXiOv0Oc5klYF2u6c3TvXtvoq4byi3E+BaL6i
         Livw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527521; x=1798132321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGkzb1dXCppOEz1N5iYboRlJIOmc5VQPc+mEDGnqNM0=;
        b=ANuus5L6YYL0edAwihD+EQcALBsdfIyVjkn7mEpXI5hp/Ei1vgSzdEWZwioDCLJDm4
         POVQRN/n6xGFxib+RQiDhcePjlMUwTUvI4auniCmj+x8+UlMMnXY5O+QVArXAp62Dbk8
         9eswIBL7f2u5FwYq4VjfEi0tB+rsmmtjQ0R4uyBKf5Efow0mLzAEjI923p5DOZHK3afX
         fZ1htQQzxc5Kgi0aIyHmmYwqqjDQaRwHDL6L0drJjlkM02PxusaMcm2gNr5g17MJ4sKi
         E/01E7RyT2YXZ3zxWojdXB7r3+QBZO19PCQK5hxRtNPEiNWlu2GbNrZtVztrvjfJWpDW
         ICIA==
X-Forwarded-Encrypted: i=1; AL+hErGI0LVz7ruEVfoPKjCg7ttpoMbQ5pEpk+4995XVZrI21rRzdM12RMpvzGiImUrsbzsIXK9t+heOHZYfnVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYF79cdJ/KLmk8F6FJuo7jOAaUB+5/jFbhksOD2ondSCrdtia4
	hg3uWUkFlJhpnoov06Am13nli2j9X99YpVMi52LTmo6s7ht4GfNMyDye
X-Gm-Gg: AZFdTZdnv0MgGJbyUsTjtYUmFUEZ65W9mzrHNwx5M+B3kTR5UFdHhXNjlNHxxmCIrV8
	46AV7rEH1Lz43w5QwZmm2BXEE3v+lu0QZe0Drnp+Oj+3OV6z4lKJivWBzC8J+hpcs+P0KW+KLU1
	mjrlSu684SSZgydNmKd2gZNnBcgpXmMPpb4wmDCFXOMTQZv0AqQM/3rh3OnbQvGCKNk/zpie0wg
	lqT4bL03FlBF+DcDWK3hDoOrGJ3ctRqcyMCpFju4PKzRs7QBYK9ax404QFug7r7PpVfXo+iKV9S
	4xbMZtnMDSBUoGyC3OBpD2BdMtqZuIo+G724cNCQnKEHuLZn6wCRty8pHYNWE9gI2KwgTBsFp50
	a96CBu51wwyz5Y5QcrR8GXk859R8L36q5ng+pfYTKy5CHMma64iZEHG2SNrluGK04ltkk5oGPp7
	RUbBLTca7Sr+KVzlDTWtNG5RjXxNPJGxPBptPKauOxvEW+Qrt8xE69exOgvMzycKrcWzd0V/770
	8Ba6xooTYEe4K2XD/Of6k4vK3icpbzmasZVcT4mjB06KPfW8K5/Ay1k2VuEmwGSqFgz1Gw8UHnr
	S9hZiwPavFN5KGlz4whWAsd/v7CEpfk+dHZ4PkMobX314owB5xdVPtDiHRtgZLq3uKM8WHk9R/e
	nPPg3w8IxVr5R1Xyg+ICS
X-Received: by 2002:a05:600c:3b8f:b0:4bd:93ee:fd9e with SMTP id 5b1f17b1804b1-4bd9e0ce0e6mr40679645e9.21.1797527520508;
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm4040435e9.1.2026.12.17.09.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:00 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:11 +0100
Subject: [PATCH v3 21/27] selftests/landlock: Use _exit() in the
 named_pipe_ioctl child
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
Message-Id: <20261217-selftests-refactor-v3-21-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

In the named_pipe_ioctl test, use _exit(2) like in other places.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index a982db01a87f..dee91d942061 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -4327,7 +4327,7 @@ TEST_F_FORK(layout1, named_pipe_ioctl)
 	if (child_pid == 0) {
 		fd = open(path, O_WRONLY);
 		close(fd);
-		exit(0);
+		_exit(0);
 	}
 
 	fd = open(path, O_RDONLY);

-- 
2.56.1

