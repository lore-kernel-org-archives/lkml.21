Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527513;
	b=0fgzf7tDbhekNKawjO3yawkvP77/6H13rg8WqtVuKTdY3NjW5Fj/DUvFbXrz5BH6H8EH
	 dPvaba9CqcJskQBvROooSQZ6LkuE4p9JEXees6dxOpa/yAuxhmjTSo0NKQ+SCsYCeaIA1
	 y8UPY4HGLYgKoiBbxwdBz4H+glIal+jDK/nLGPy6cW7wa7HwAVUui9Z1hWzmNxkagxaC7
	 4amGW2qEOk6ycxJyx4IzKI6sy1EtaPJGzaqyWfLG21yS6LHpJt/CgI8qPr4UZkv5dK/BS
	 +v0mUaAMJW2XNXwu7jwVzKXA2n2bHXYgQOVC+fYqk1oYCNXWQbVJeZaoLK9/g1ecuWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
	b=qBMP34mN/SVSHXDTHQde4fx1uNKFPMX04Mi8MDonCGn1WV0KU5Imtgo3jAddbnebmAJ6
	 Yz5schG07J2+KpJ3xVptHAix8MQUhLYrXWDtLuvUA6LruvNXb8DiAvvh82zxviZJoFuV+
	 XcZY2Ms9zacIlhLZuFtbZcxbc5zAFOOv7JkrJyLE4Q7nW6ZRYS077arqdxlZcaF0/XYoB
	 iB4IEyuTKuiloXBkD2ghAAcl9xvdyevVXYLnyKvYXzb21P417ma76Gculoewbdyz4QQHc
	 n7rYufmJjLn25Irixh/b7POM3Hhc7GDfOqVQ6sebjgXGDipHWYvq6rAmKHR5sDXMSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8964B607365B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8964B607365B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9LWn5QK
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8247085e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527512; x=1798132312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=I9LWn5QK9GptWTS/J27+h1gU80roVUSdfwcfRIjAkIIAmepxu7xy1wXnXvmnVJoXIK
         Mzj05Yoivdmja8CvYrenZnKgGQ+Px4tZ8l9eQubKqCKyzQXjTR2HzfUcz0QJtbRJsmLN
         vp7YOithkHPiWuZXP1t0MTx8QJDQO4xVrGLe8XZ8Mk0r2VeekuuFxugmC0p8NWamyRws
         sgEfEK5zsF5p1EJ4ERemgPXWDf4KNdDY6rv4Q+mSUNYQ+bsZuTQwAxM/s6tRE/LZMCPl
         fVJ8lOKHrFI6Evo8J+Ss9lMqj8cJe8JrOz+idhWoK2IjsLMI4cuYXt4ZsJy7K6OxOEpZ
         PTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527512; x=1798132312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j95LkKtDhiRoOqSwEUfEYbnA2D8YtcaKjvCdMdfkMEs=;
        b=yhwLnghkkd5kaOdenXDCWc8QxVE9wJ451QnEq9H+Jjnv/SVZD7elyLShgbniiQ6O5F
         ivjmH6epmvZFqNvpzmNb0088xFhr0730GtwTG0V9cDpIUL9G0jgM+rTIJVXBpwwwrsFL
         xPlt4WiToxRQhqahRw3tpQq/OyNq6lvGbVvy1mVMIk8paKNLmaaYZvUFwUCj1YqWRmrW
         IQixb/j4GRmfpu6yu6sH4YPLTi3gEvZ0B4PVAZa0l8Rys005hA6ivC7tuIy0wRlTCrjJ
         RWUbXrOW6yOlazR5Zr0dmltR2ine2NIBY2lg60aWWjquT36FGv53pKpoUzFuzzYxE5KD
         27fw==
X-Forwarded-Encrypted: i=1; AL+hErGP6AwMX7RiPIeSValgeiDPPEd+fKMfB/A2gp1jQwSNiEiz7Waw5AGsVog4lwDhTQc3VqWnwpvkN82dEwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/D0uTJFl49PbWajQunmzT7R0cAgf46kAdWE83CvA5Iv+o9hEm
	snOtcQnr3knnqZopJSwNIB9ERGMvVRLdtqnfp4vWBFayFPL926kyREiJ
X-Gm-Gg: AZFdTZc+haG+ZfmuRUaavNfCaLbHTk9Uxub4MvngqVEVGvrlQd7SirMyd4kkS38/E+/
	S+bVPEVTAYpbpOmYpYtjeva+0IEB4zUG4SBfnCxRHsvcARs7Nf59YspuaSRMAlAi5AhNdM3DQKY
	ZfYMaQDoCw7uLx6LN+0wqFKIKO9VxMrJoE+0vKBSbdZycNagTjeJkkKnInRX0uylFmkuv7sCO7z
	H9FGAzLPZzTSHSxEZeRM9OrykfW6Mex2TjAOFzvYdYvypUsBfY3nJPbmMPO1SxnnaGGROEFOFvl
	7U1Elr5oXLA1GGGv5EOlA3yQzNGcAjy0lnwuG+eDSBCn/B/CFecbBSH2cAsQiAfcHs9vDTCwzZc
	kDwENtOi2bMM+Yp5JYAN98CmXZyTyLJNzyQMw36r0+Vvt1+T9O8HrdB3/H6QBwI2e1dYkqWpDVm
	0tw0t962mOBy01s9D50Om4tRna9Gyex17rQKZBaHQjt96TZWX0mjtDdR98qytgEjQl4d343H7mh
	JEb7rLO/hedfrpwKWUs67/bcNGne6b7BKZ4e1xzR73fqXLs74O2kG/sTEEpPCeuHM9/zjTe32vZ
	P0Wi5wlkbBP+huhpUovF450kiGOtNbmlMqkuvQK4sTvS+W5t8hFcIb8sEyypKGbA239hoIZXjos
	=
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr42280265e9.9.1797527511913;
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm2235475e9.1.2026.12.17.09.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:51 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:06 +0100
Subject: [PATCH v3 16/27] selftests/landlock: Check errno for combined
 VERSION and ERRATA flags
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
Message-Id: <20261217-selftests-refactor-v3-16-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The errata test checks that combining LANDLOCK_CREATE_RULESET_VERSION
and LANDLOCK_CREATE_RULESET_ERRATA fails, but not the resulting errno,
unlike the other checks in this test.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/base_test.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index a6d355807dab..9a1d5b8aacb8 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -136,6 +136,8 @@ TEST(errata)
 			      NULL, 0,
 			      LANDLOCK_CREATE_RULESET_VERSION |
 				      LANDLOCK_CREATE_RULESET_ERRATA));
+	ASSERT_EQ(EINVAL, errno);
+
 	ASSERT_EQ(-1, landlock_create_ruleset(NULL, 0,
 					      LANDLOCK_CREATE_RULESET_ERRATA |
 						      1 << 31));

-- 
2.56.1

