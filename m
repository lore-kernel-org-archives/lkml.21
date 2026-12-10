Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898438;
	b=A2KJBmpuyKohX1BDkn6Yu22fP7LK0/fxmUFqFZCJ0R5L2sTH3ccNc5Mviuu5XbOSywJR
	 f21S4XBQ26WV4EBeEEeHbgO5w6Q7hFtm9me8zCYKf+VzSTvLO/GrKC1k9klD4xfKvL++1
	 u3ZlT6S3AybkgIIIKYA257FtFLGJ9a5sjVQhIKxgS4PY0kPjmVYzwzsuwADIrEEb3GM+C
	 9OYlEHCtSumt4FGnNrk9ZeAIsZbaJxLz6zaPXsBhjN6x4vsTYTbkX3aWDDdBgBAcWxDdi
	 evuYz3Z81YU3HvAV+jcOZxloEF+2f+vM/27Z/GGoJAvhdEV7+Liue5JM/6LI8yaA1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
	b=JwVnnlblV6lxQyik710RCx0gZx1Vki/Ri8JstCcZZM8DXaU76V8E70+NDwM3lonFFipA
	 ah8NLIABY8WzhWDjfA+PSo0v9StmsciEKAaC3nI9j+S//RHY5cFBak4IxcVho4QOhNVtm
	 fF/lMV9svsmilwmLSxAlDGV3T6uMb+ryErOeyAh3EK5/JmF2SPdLI8LSvU8gJaUkxbXMM
	 jZUNO1rd8L+AorpGdHdMoDNVvLhGd3y94iZyKj2yVN4qoj9uFKQ9yTD5lSMo1bLz/+wPd
	 uNoZQBUFhJvXWEa0egju2cdnp7Mp8AvrXtxpZcYwsBiKjFc/MptkfmY/AqQMcPZebgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=D5c5CmqI;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBD4606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBD4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=D5c5CmqI
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1067766a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796898436; x=1797503236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
        b=D5c5CmqIHDLKjSDaMT9hiNQSkTqZVRKDMQDQNdDh1WQs/KOK1UUaoAZm6iAlxbw8gE
         W8Y1QHEn1oCkWXnzk0cd6fpfzxOVXJ7EsAerOgNfKKmp0gTHgHq3UCwFL9mFil/fsNux
         66oE0junqpvE6y4XQMof2Du4VuIFaq/dYyd5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898436; x=1797503236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZkSjFSswcuGRno8l1Wv3mGKfcix1SU36vupFfI7yzk=;
        b=O/mPZ2AjC5iYIqJASTDU9WHIeVh/wu5dnJMI6tEgpX/aPLZCxqujNopD9WI1HrBa5g
         dLSWFrHNepjjZnE3fjVDP9WWXBXAQ5a2I8RomydvOy26hI0EgpZVqoiLrk/QpsaiT9RU
         Imgufgip7SbGguxlmPujlNC1Z8ZJ9PKVaAv9oA53d9ReFkp5UZWkdiDyFP+hlC1zpswX
         346XyOJvUc99G7GFaNEFD1aZ/93WcUY7Ht/xR/tmUwlrEPzUQn5QqBV+rAXVC/89wKn7
         T/SXwDEEQpiPEBGlKtoI/wEzvM9HFO1M5tee6vVvVMJloAt8TWqAfFM6RjvwOAMr1aog
         BbLQ==
X-Forwarded-Encrypted: i=1; AL+hErGyBOTy+xMJCmAtpMp06b6kTHVdXFer1U1+Ku/FzvMMsQZDGJnuFjq16hoawMPZhifF5y0OLhsP9pUSo1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEZS/yFHnR7YTvG/7TRGbOHNxEwXxvzRHbwJJ1Rp7lAx4N+7sT
	NZxD+b9C33qwmGKGfkUvUiSSQNphpdEA2jyWv0bLVHlnsCCsecjpLvrEO4FRuRrV4Nb5tGlF7Qq
	mXIM6GDI=
X-Gm-Gg: AZFdTZfiHdvLKF4xnDdi52zeydfu2322/vmM/RnHWBSHdLV9PuoQH2+sdAwS0p2YGhR
	vCj6bfp/qxOZFZinnPR/+Qcyevydei8NE6AOuK3D69l0tDb/wwG7thHkP7fmn14dFxEIRJmpVif
	GYbZCVIqynNwIZUhCgjy9ELQ34AjvRK3DcQ6o+74Y4+QlDuiev2hm2FVzNKcqN+ogwiVvp1dMHN
	uruGNelKu/skK/46GwH2OcjgbLrRarjCimh6bXOL0EPaxg6X/kHMaYhiiuvcaSH1hsbK8p+0F1r
	Mbt4U6+uwOoRMyP+rmsnYTFT6tWUnaYdYph+YoiW8/qgaNhPg5SOWNBditYDNTryozbunuW00Zz
	KZFJIZIY4eUWeyEwHkJ6A/3OAi77NswUH6Vj6Oo+qtqK3MYOrXKNT7/swmo/KWYtMQISph2OZB+
	YPhzo8J1e6eSbS5V0IonEch0weUaqNWNDy+W8PTBnBW36B/Ja6cJ+2/Mjv58YFV0wxUc8AhrDZQ
	kxlDi4RR/drXhlTuifspNcKjob1Gx31vjp139KURpyD8rhnaDhE/4/ciPBzyprE7ETNRsQWH1N4
	vq5prXA3UuE0aoliPLjA4a7nQ8t9zs4B9BoYlxMKM4R8m59MV3RgpxMeGQmbUdAv67h1qw==
X-Received: by 2002:a17:90b:2d84:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b86f310e12mr5638021a91.26.1796898436449;
        Thu, 10 Dec 2026 02:27:16 -0800 (PST)
Received: from shiro (p1780023-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.207.120.23])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b89d35857csm3472449a91.3.2026.12.10.02.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:27:15 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org
Cc: gerg@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH v2 0/4] m68k: Add 060 PCR info to /proc/cpuinfo
Date: Thu, 10 Dec 2026 19:26:40 +0900
Message-ID: <20261210102644.3643649-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Apparently the rev6 060 can overclock to ~100MHz
but mine seems to only manage ~60MHz (I wonder if some part
of it that other OSes don't use doesn't actually like
overclocking...).

I started to wonder if I actually had a rev6 and noticed
you can't see this info from /proc/cpuinfo right now.

So I added it. The only messy part I think is the FPU
asm changes to stop m68060.h from breaking the build.

changelog:

v2: Address the style issues from Geert.

Daniel Palmer (4):
  m68k: Add and use wrapper for FPU inline asm
  m68k: Add and use defines for 68060 PCR register
  m68k: Add helpers to read and write the 68060's PCR
  m68k: show the 68060's PCR in /proc/cpuinfo

 arch/m68k/atari/config.c       |  7 ++--
 arch/m68k/include/asm/fpu.h    |  6 ++++
 arch/m68k/include/asm/m68060.h | 36 +++++++++++++++++++
 arch/m68k/kernel/head.S        |  3 +-
 arch/m68k/kernel/process.c     | 19 +++++-----
 arch/m68k/kernel/setup_mm.c    | 24 +++++++++----
 arch/m68k/kernel/signal.c      | 63 ++++++++--------------------------
 7 files changed, 88 insertions(+), 70 deletions(-)
 create mode 100644 arch/m68k/include/asm/m68060.h

-- 
2.55.0

