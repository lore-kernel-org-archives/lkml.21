Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075872;
	b=GIG9EAnubATeA3XPsg6gTtNrEGjumHQePT0+brOKUOB9WY+ZJ/itRTztHH+Lw+jtplfc
	 g8TaluO2X37D6b0is4RPbk2NI8zsU7Z1Ylr69O5zgj05NEnZVGpYKLyZHQe+LmTLUQbut
	 z276LqKnlcgCYOhTA4HZEY4VbLwDi+Qb+IL4vpb/AMWnU5zzAprWYT1U31+4o5vGDOTN4
	 VVCjqOpe3eP4CfAuq4DposrHylAPpzQFJHdFz9N9BQOHSJX5WfKaVQZkHqjzryOuFu/Om
	 GGARkhviB1kjsfNu5Hs6u2wXrzMHJMnRTzaHEzcimt8PjWDAsGDtkG0zGpBBx+Dnvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
	b=OMld613suxqt/HBl6thk/7gbuskN1SG3v3OMChAbAaW8vYZjRe+wJXMwVq36VEXXOYZd
	 SAxlom88F92hg3sFpxPt/KL6S1VRqTyjcRRfEI8fukA9yYMXUrftOVlspenzKq8aQ3ThC
	 fAnX8BQ33m/fvKu073TvvUTIteUHx6xI2nWIGwvm6oV17L3jVgoJ7bNBi/M1B72oYlH7w
	 +MeIrsTRcbpvGc6DaYXEri/WOF/LPZBzbwinBfWUvy/GlphP3SwewKntCnblj+L+vNk9g
	 cOhcP6fTyGW+00cAypc3TI7QR5vnn/HEQN6vIr6SEB05StliFNln4tyO6Z0P8WdLi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9173A606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9173A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9Ir28Qn
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86649c36fa0so2141633a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075871; x=1798680671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=a9Ir28QnIKyXpQ4xTcTc5Oo5wKhwjwNx7z0ed37oUkFXTBvXZqT5M5UvOS2xBzDmHz
         Ck3J8NrpAkflIZxg+LitXmNibdpOwbEEdALP4BPoAxcNtd2r4J4dgHpvFjNsT5Ud/MSk
         66iFNquam3Zyy/T/X/kHJF9WZRNRmPcOPCmjbwX6NaRWrM2KlusjNiIGVifENtvk+2F4
         BrFojBgSAJs9XSnH9ZZ+JMyFTK9HDZH+4OUyPq/ba+Zb9AdEHdOwL25QagtT7KYmOGl9
         cWa7dJ+XlQjm5hW6+973rbjrkE0OBluKsys/eukxACC+66veWSUvjBLhOpyq6c8dJ++w
         Oibw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075871; x=1798680671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=MPMjHUo9vT7tj7gXbcCBSufBJ2WeNca9GEg5hYUPEJ3VdlxsZGnyT6mimiWKQyOiI5
         hQGkXdr6XsEzJZrZFSv1phG2XO6RdR1RlQSPZ8Fu4ji7vGtL8G3B5eoer8Tjk3AJaKjB
         ZW20X8689BiellUEp8u4E6PqdUSyDkqSELE/4JIwlIhgmJcXKbPzsLxhvmpc5ISzzXlH
         rI8A4dslhA1CtgdQf0ZYa58ZsUfSbrvOnHV5JtrXItVgPcazCq2DcjzOr2Z6pdh0GvZn
         m9OxFUxAiPh81qtEkx8cc7CK1H+goguT+70AERI7WIrZIwvas/g4uJZIuhWBUGY4abKc
         6Lew==
X-Forwarded-Encrypted: i=1; AL+hErFxF2CaJr/PMW+2mTfxrUQLwjPtcD4e0FRsTYHfo5ZwWJBZ3FHBNiWHvu9n7/I8Qqao6PK8nV4I6AHKD1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrpxb9zdCuPB/RFaJw7t3+eYVcgJhkLq9kcSaLgPiPXb5Z0j6A
	YpNX4y9XcQ3b/ZbPcVuOdWU5fj6CWlRoxoWgaXKyaTLxQY2j8C0ljAnv
X-Gm-Gg: AZFdTZdQcYQJ/rMEMvWnybwqNxLrjTg4Qnts/2ON274tXvhbyjs1m3NnMVzzssUmqC2
	my3boWiMN3R51tZV7jp0HEYZ18/8Fqmijb6hdvHZ1yzDHlqfZwRKdTBUhIxOPN35c3cnXea4SE9
	Wy7C5f0f2dr/A+n7YXY03+mLOjKtnUrKl+vUxusyqmCdnuoutsPgGuOJBLps+xOyXLxsQgwZdFy
	Fj5889tmGZQTFDaSxKMDeJTT5q9WVTH6rZMHTr4ZJhb3auR87jBnjtGGAWbYbkEW+1LJh/7wQS+
	BSi2zyWGyd6kARit7nD6tChMdOkp8iUPo5+7wZzqG5Vw6tkESs00lcl5HI1kHI58qNulIWfJHnd
	FFS1A+sT37aW5tcwEsdnLX0Na3EcRBD2Cn6SC32e++PfNYnAgHOHJHytM6mfXq0KreYtNhQ1pQp
	CIT2MhI/ykxM1azD4QP4U4hobu/31lNxGai11vsHlw6/6akSDeqyGDEuurlGEUxstOpKbNsSCFG
	PM2LAR7ANx0ObYISPZNJd2Gl16XaxaR+dQTG2MGx7pUha6WPonIExZhi0+E/Uflz2ukT1x0bSqf
	VyJxIvT1eQb7194dbsz85XgGDmg6oPTuTH9Qef0rFCOxh9KS9+r8x6yl5QZo22BmXhbcyZTsbpd
	6WID5bBSsnGdFu0XrVwghAp8CCwfio5To6N3f6stDpC9qfq6Hxa+64JmY47x8BsdB4QRY4pxMkO
	4qEemCPLlaBAMB
X-Received: by 2002:a05:6830:4414:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8667b3eff94mr6333829a34.17.1798075871514;
        Wed, 23 Dec 2026 17:31:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 00/12] clocksource/drivers: Release clocks and mappings on init errors
Date: Thu, 24 Dec 2026 01:30:16 +0000
Message-ID: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Several timer drivers return from their init function without releasing
a clock or a mapping that they got before.

The first three patches fix leaks that happen on every boot: the tick
clock of the Exynos MCT and the unused third timer of Integrator/CP and
Integrator/AP. The others are about the error paths. The boards have
other timers and go on booting there, with the clock left enabled or
referenced.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

All patches except the one for arc_timer were tested on next-20261221,
on the QEMU arm "virt" machine with test-only device tree nodes whose
registers are plain RAM, and exynos_mct on QEMU's smdkc210 board.
Before, clk_summary in debugfs still lists the consumer handle, or
/proc/vmallocinfo the mapping, after boot; with the patches they are
gone. For the error paths a test-only kprobe or an incomplete node makes
the init function fail. arc_timer is compile-tested only. Nothing was
tested on real hardware.

Yuho Choi (12):
  clocksource/drivers/exynos_mct: Put the tick clock after reading its
    rate
  clocksource/drivers/timer-sp804: Release the clocks of unused timers
  clocksource/drivers/integrator-ap: Put the clock of the unused timer
  clocksource/drivers/imx-tpm: Release the clock when timer_of_init()
    fails
  clocksource/drivers/orion: Put the clock on init errors
  clocksource/drivers/pistachio: Put the clocks on init errors
  clocksource/drivers/qcom: Unmap the event registers on errors as well
  clocksource/drivers/rockchip: Put the clocks on init errors
  clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
  clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
  clocksource/drivers/arc_timer: Put a clock that cannot be enabled
  clocksource/drivers/arm_global_timer: Put the clock on init errors

 drivers/clocksource/arc_timer.c            |  1 +
 drivers/clocksource/arm_global_timer.c     |  4 +++-
 drivers/clocksource/exynos_mct.c           |  1 +
 drivers/clocksource/timer-imx-tpm.c        |  5 ++++-
 drivers/clocksource/timer-integrator-ap.c  |  1 +
 drivers/clocksource/timer-orion.c          |  4 +++-
 drivers/clocksource/timer-pistachio.c      | 16 ++++++++++++----
 drivers/clocksource/timer-qcom.c           | 15 +++++++++++----
 drivers/clocksource/timer-rockchip.c       | 10 ++++++++--
 drivers/clocksource/timer-sp804.c          | 15 +++++++++++----
 drivers/clocksource/timer-ti-32k.c         |  1 +
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 12 files changed, 68 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

