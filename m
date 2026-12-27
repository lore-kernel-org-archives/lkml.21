Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351527;
	b=TmI38dKQy8MsaMnkQNEOURwv4HJ+/JyAY5Mzz+6+FEXzRnikxD0WjOGSOWedOGODei3e
	 JPYiLbdoi//Nqo981ptFcjuqQoFYd8bEVLiYqhO72k+6mTobS1Aq4zsalreY8gEHoQY5c
	 PZoNysgnQi/0joSQPU8lDo0klCQDRNxAqG32u7mt0Ph8zlOgBEuiIi1gMQXQ2MXxxKIKR
	 bS4LcVzVRxk9JgwgJvZK7E7LmAMUZJjLZzoQrZ04S4Yj/qivAus7P/owLoVovff9PR/IV
	 5vzU8v03xcEXLLH+KF7ihLWc5HO2njFoKMkJ4RXuHY+/8ENHRszz9KQufuzDZd29CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
	b=CiTePi7rX8CYUzcn4MzCRb5FdLWo8Rq/jalAkUShB5k4sSKC3dj74Yo94G0c1utv9/X1
	 QdTQiVqi5grXp7jXM6FLbLsCP4vL9IQuEmQq7QPAufKFQnY5cUQHDxsgbfYgDfrXUpM1H
	 FERX7nRBWJ+sr+xxodF6L7cAkjtVtxBr88XJj6tmNWdiNeKAP7W33rOgvhJrBGIYYMqYJ
	 dXMXJl+xpcAGsYaCsBMfaCXVk8mYjaUCvCUTuPjcnu3fNDaA0G4C0GUXk+KiFrLDX4wyQ
	 /tIdg05AyLQDrhBSbi78/UDiZBLt97gn2FiB05iTS3uUGAE5W4L+KjUTFCM7FdVrUrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8VYLBwl;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D982D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D982D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F8VYLBwl
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7a7d28898so22572635ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351526; x=1798956326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
        b=F8VYLBwlsfeTKB/RB1z4iRNpF+ajccKlyiKZq4gkSvKZeTWugb6lewh1X2N9ezI0RD
         Ihr6+3qc15yv+GOQojdl3LS85pwBKua6EmGC1dLe1DZbaPGtT1dmqiin3dVUZc5/KkAN
         LTb5nPNnlIlIAoKIn2uWky44yOIUDuq81UE7YiZ21iSFp/z9ITiNT2OwfB3E0r1BEQuw
         Q7HrwWiUkFK5RLkAQ98j05+xeI1FWpAy5sL7IOdFytpMq0xFDNYZQXZzqY7M3otZ3y1S
         m/DYhCmlVQCk9iykhslC4S1JSJZf8Xv/u5zFpY7shA16ZruDL3HyIH13hm6bgRfwLkk+
         fIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351526; x=1798956326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ic6FrWI5/zsBKyxIlF9931rpe1JeDY96eYSQwO6GJPw=;
        b=npYx4BzLetPrIWtx8zT0zGm3yKkEn94L8O7L53gyjT7Rr/0FfpaUZNComLANopd8ln
         jJkaMMa3eQLSncQD0/+vDxwKTDEDxEc8cHsyEEOHftyAZyAK/BnfkvTPHlqEkKEhTpXo
         d//RVNojt58/1L2fCHm7TQrWqawqghmrOByjApDq1Gy69MZhqv6eaBWBEeyUznTY/QUM
         OrM26MObPlGff5fdl7LOSXsyho1EuKk8p2N5LT0xKq/kPFDvKuzSsFQIDEPR1eRRIPq8
         Ls2cRUa1XCdRsgRHSAgppfjgkOIKtrItWptISl7+EcP/gevs/gd37HO+quPaoJQOR0DE
         jArw==
X-Forwarded-Encrypted: i=1; AL+hErFSSjqDKqd7/pGTwM4Kj3kd1bSaMmcF0UlYgCnFTL7PYjfcAmSsg6Hb8gLz0Zr9FAJIwnnswUaUy++ggwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtX9/MD8JI4GNT5cER3iEPqzxIUZYRvzq5Bk5p39jxV1JGJ648
	S+EB9uC6IqlPHLD2MLdX26RfYq1vBkJz40KNVpvkxZg4rIExeKOD8zgw
X-Gm-Gg: AZFdTZeeO93stRhf7xj/HNj5VNAytMYbglVZjGWhIbT+WrfFqOKXULtDlu/kUTl2uh1
	k4geFB4kc65whQ0ea6RavYOedtE4l6OKynEuGYtUbF7zXYqwqLy/mmODEZ2u91tO+LL45yoPqSe
	6O5jYUZCoDmXr9m15sFcS6yj6EVwAKd0f8heBYvSvNcJ0gf93jGfgbj7GpN0Y5MtYHJjIoACRT5
	0gg5CeNCpaxtnaRTe4Tik+FFT8MbLJ+HCqGR4aeailgH6YWNMAAxq7Tfi/6a1UdWsE6/9ukgxxl
	BVY48sLuHG29Icb9CfixXFLIs/MPwFQFaI3vrYsmvXtSo+AOzA/QLUtBujAunyk8FXfFDBkb6VM
	deuH6Shces6a77wah1YX5bmsCPFW68MBB9TdFm4HpF4lotYyvSeU/0WbgOjsuhJlyqoOb3t0NJ5
	OLfE9OIrPkKDFeImQGFNu1tvhbn/BRryoDA0E+0qc0sg5CB46DHSSEufZJhO+JXYVkYR5/NMVl+
	ERwl5ZZA0T1oHA+NZROITowlRQo4TZNMS3SQosvh4nTUz9w1Gf7e02vdWSIMki/X3noWqGkNyw+
	9007sw0V8XEsVGii6wykTJiMYAP/UQkICwtjJLbeH47mmEfcypzXZU1OhVh23A==
X-Received: by 2002:a17:902:cec1:b0:2f7:6742:1caa with SMTP id d9443c01a7336-2f772124a36mr135256565ad.22.1798351526086;
        Sat, 26 Dec 2026 22:05:26 -0800 (PST)
Received: from l3g0land.localdomain ([49.47.195.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm127211375ad.56.2026.12.26.22.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:25 -0800 (PST)
From: Saikishen PV <saiikishen@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	Saikishen PV <saiikishen@gmail.com>,
	linux-kernel@vger.kernel.org,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH 0/2] i2c: core: Handle SCL read errors during bus recovery
Date: Sun, 27 Dec 2026 06:05:12 +0000
Message-ID: <20261227060514.2259-1-saiikishen@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Generic I2C bus recovery can report success after failing to read SCL.
The first patch propagates the read error through cleanup. The second
adds a KUnit suite that can inject the failure on a chosen clock read.

I ran 14 KUnit cases on x86-64 User-Mode Linux under WSL2 at
902b6b938e50. With the test patch alone, all seven cases that injected
an SCL read error reported false success and failed their assertions.
The seven control cases passed.

When the first SCL read returned -EOPNOTSUPP on an adapter without SDA
readback, recovery issued all nine pulses and returned success. With
the fix, it returned -EOPNOTSUPP immediately and issued zero pulses.
An adapter without SDA readback still completed recovery after nine
pulses when all SCL reads succeeded. All 14 cases passed with the fix.

All 14 cases also passed with CONFIG_PROVE_LOCKING, CONFIG_LOCKDEP and
CONFIG_I2C_DEBUG_CORE enabled. The run produced no lockdep reports.

I built the test as a module with W=1, with I2C both built in and
modular. Both builds linked successfully. Each emitted one warning in
drivers/input/mouse/synaptics.c and none in the files changed here.

The test uses simulated SCL and SDA callbacks. To repeat it, enable
CONFIG_KUNIT, CONFIG_I2C and CONFIG_I2C_RECOVERY_KUNIT_TEST, then run
the i2c-recovery suite with kunit.py under UML.

I used OpenAI Codex to help draft the fix and the KUnit cases.

Saikishen PV (2):
  i2c: core: Propagate SCL read errors during bus recovery
  i2c: core: Add KUnit coverage for generic SCL recovery

 drivers/i2c/Kconfig             |  10 ++
 drivers/i2c/Makefile            |   2 +
 drivers/i2c/i2c-core-base.c     |   7 +-
 drivers/i2c/i2c-recovery-test.c | 169 ++++++++++++++++++++++++++++++++
 include/linux/i2c.h             |   5 +-
 5 files changed, 190 insertions(+), 3 deletions(-)
 create mode 100644 drivers/i2c/i2c-recovery-test.c

base-commit: 902b6b938e50b59e47d86d701f9ad36f24d57a48
