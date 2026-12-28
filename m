Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499940;
	b=T3FMl+jJfFsl8h23iekJ3LHYdoiGOYrtOTprAwkTg65j9Sfp5n93seJM1mS7YGJXI3Np
	 X1PNIXkZC9/iK1kIrU32r0wkSIg/kq2BYHgcAEE1JkleL56ms8JffoTGid1muGSRy3FaW
	 5qQYEMm15/XNTbU/U0D8k7gfRV/ArAxz/RcZcSFqvaES7ivIlfTd4PE0twN83dTGtNRx+
	 3OZD0CfbVsC93ld24/IJ8W5SaNdXjpc7GALp7hOj1xs6LDvxTmSPC0MRFy3WCuvcoh9oP
	 DAmDaZj0v4nUlE2Iq/4iBeLfUaHGe+wr4j75bCcR5Xz8t6RUn+QkcOyZnwNglI3DsZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
	b=dODcids6irvv5w80jdFMeUjeBDqXaGwfKJwUw2N4ncujQ+LIs8comL0CPeoBh+DPpnR+
	 Xnp60bxKcdFA9rA2aEdg6ZrHTUGeRgx86RYgQSZIG1/a3ifCS1LFcllZ1NTB06lDGGxh9
	 DvDMBSCQhKyRCU6Dqsc43pgAvBQ0hSJoEG0iDvyGeMcW2yroYYNcEoyAtKV5Pay4AyopY
	 Q5rL2Ay0pNP72zbpb93jEsMj75dibuRkNapDFOB4tHJ/ZoTAJyT2e9CJRxRzvpklC8dE3
	 UzYlRLSnmwOyQWqtr0kNnliJYz+0CBgD7+nXtnb7lpnxHq90xzxLk58g/FjAxcsqQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbp7VRPK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C031A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C031A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbp7VRPK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so38554445e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499938; x=1799104738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
        b=Hbp7VRPKQiYm7T/5qUW9KAup5jC11f9s6yKkWyG77WytndLeVAsYTnhkwS+zI2Y9Qm
         zAfeoSmn9524TfFmYLtZcwwGf6gBe48/FB4NI/kOuNnGTSqh/Z5bg46dklPd0VWDXIFs
         c2Rv+Ont/XGOyq0OLoAw8Lce9iubN4ABcId/ojd0hYTDhmkO0cTWsqLGVL0IP/3kn0zt
         pUXWTeNhHkWa16UCTeG8WWdfz/8xOc9MeoDmTctaJinsLvjbjPuFOw60xlmIHcCTtxsy
         xawmIxNoY6aUiXRmt+IQZ2+CfmNoCDwx9C064FcSVOgnWzD+KUEE3GdwxRH9ea6bQoGi
         rDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499938; x=1799104738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
        b=kKF9D4KKn0s7vEV3Nh+cSaU1Kv/mJXsE5DRYdN5y+RCu3SyfMbcvr0CvkPLRT0taKT
         V4L11P3GXU8NFNaFOVFA042A60tGIA6lYUSU80FEel4sOYKee7bhg0zo3eqG7QtyIid9
         1uuXAqEWK2b1oWKPBNVU9+qOCugMMhLqUZOYDKgWKbejfDrVtWMg9ObXgtbm3xj2k7XJ
         yj661ND2TlnldqaSQA0RzzIS6r4JSeh0wSoBl9AWap6ctQpwsxRv21bZaVREGex4yxz5
         28KMiJacMrn1tW9hYEIYZznDKcIgLkCfxsSIhsks1M0R4tubF6jv01RONOLgAfGOpVFN
         MynQ==
X-Forwarded-Encrypted: i=1; AL+hErHvz8mRsNNZlL+ae75IK2ao43wAOluaAwla0cgLvX5VSoX9PPLQOiNQ7VGsfmmTDjizkX41nW6VxVHWnhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFch8nQrqbNIzJYrKoFa+YLUmIECLI3xPeoZmZLgdly8jOgWmej
	5lyoMs1Ts2drdyZkxijRUqPDiXV5oHkBvKrhORAihOdCVC0XNRpxhNmn
X-Gm-Gg: AZFdTZeo3MC4b3YGdV1+R41hx8NMH4fDzTl7UpiEwWZJ9zC4f9tJ8vPyBDThHl+0fAL
	cFcil0fnYsSjQTYgXvjU2IJZRSZ4bxIsbVyE5LaX4b5rFwon8pQobY3Cbhd6k7ggcASlSDnWqvT
	KvzGxR48twUZTNWYnBXmAoPdcL0wNxq8x7wS5zxzo41bhQ5QIwcSGOXGO8AX2QzpLxatA1o2/ZX
	tpcgNXzj3mW8zMAxlzWATb0pa7X+d2F4Va2nPdzrmpHulaLGwnhfI7Yj/NnrsP7CHEn9v4UFxCp
	7NkFjoWohKprbGuchY4M1/BsKp9QoLVRzyYQnJforx7ymo3Kuz/cO7BXa08bNEHFihRWvuYh4jg
	5Ers1Zjpw3ADLxIvI2/7iZsgFsfkisJNi82MLCr6zAJAG0BD4aMu+qVn+Kw5hln8tZgHHCxXI/H
	ui54kprvXA7BPXI1cteZgtdXekPDUAt2XjXYtax4oJ6nDa3XME/mZTE1cJ49+XWgtmlg4TBEi3S
	mMRuneywQmoByorDNvRqIDGULj4G3fUhCRIkhz/USxgGn+K9HVEF1nJI8IvIK9NEZZ6h7mAGGOi
	f2N9SW8ZVulY0aB6Rt0YMF2FGr9gouqCmpeGNtfyi0geVNBN1pM96en9wj0BO77p+BEsrJ1Vx2h
	INIFh461nVebYUvfte5ZPbSqaKoAa6IqA4cS62S3pAQbnlSo41UD4vf5t5LpVZk3FDQlFqY4kZZ
	pwpeX63UE=
X-Received: by 2002:a05:600c:474a:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bdcf8b0ab4mr372832475e9.23.1798499938127;
        Mon, 28 Dec 2026 15:18:58 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm732908965e9.9.2026.12.28.15.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:18:57 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Documentation/amd-debugging: Document gpiolib_acpi.ignore_wake
Date: Tue, 29 Dec 2026 00:18:53 +0100
Message-ID: <20261228231853.88852-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The guide explains how to find the device behind a spurious GPIO wakeup,
but not how to stop that GPIO from waking the system. Describe the
gpiolib_acpi.ignore_wake= option for this.

The section applies to S3 as well, so drop s2idle from its title.

Drafted with the help of an AI assistant (Claude).

Signed-off-by: Lenart Kos <koslenart@gmail.com>
---

Notes:
    Changes in v2:
    - Fold the text into the existing GPIO section and rename it (Mario)
    - Clean up the commit message (Mario)
    - Shorten the text and reuse the GPIO 59 example
    
    On a Lenovo Legion Pro 5 16ARX8 this option stops GPIO #4 from waking the
    system. Tested with S3 only.
    
    v1: https://lore.kernel.org/all/CAFdvZNtFYLX4_=T6d3LOdPwQXGjrVAe9Ym6Th_ZMtc=sL1cFMA@mail.gmail.com/

 Documentation/arch/x86/amd-debugging.rst | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/x86/amd-debugging.rst b/Documentation/arch/x86/amd-debugging.rst
index 6ebb3c862..fcfd8cf04 100644
--- a/Documentation/arch/x86/amd-debugging.rst
+++ b/Documentation/arch/x86/amd-debugging.rst
@@ -74,8 +74,8 @@ needed.  These commands can enable additional trace data: ::
   # echo 0x0800000f | sudo tee /sys/module/acpi/parameters/debug_level
   # echo 0xffff0000 | sudo tee /sys/module/acpi/parameters/debug_layer
 
-Spurious s2idle wakeups from a GPIO
-===================================
+Spurious wakeups from a GPIO
+============================
 
 If a GPIO is active when waking up the system ideally you would look at the
 schematic to determine what device it is associated with. If the schematic
@@ -131,6 +131,16 @@ to determine what PCI device that actually is. ::
 
 So there you have it: the PCI device associated with this GPIO wakeup was ``0000:c2:00.4``.
 
+If the GPIO should not wake the system, its wakeup can be disabled with the
+``gpiolib_acpi.ignore_wake=`` kernel command-line option.  It takes a comma
+separated list of ``controller@pin`` entries, with the pin in decimal.  For
+GPIO 59 of the AMD GPIO controller: ::
+
+  gpiolib_acpi.ignore_wake=AMDI0030:00@59
+
+The ``_EVT`` handler of the GPIO still runs while the system is awake.  This
+works for both s2idle and S3.
+
 The ``amd_s2idle.py`` script will capture most of these artifacts for you.
 
 s2idle PM debug messages

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

