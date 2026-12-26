Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309420;
	b=YAcq0LLMVMX3s1spdLphIBo3SGxDvLph/WKBpKjYAJMes5cFXDwWhlZB/aXgD5UQdIEq
	 aAzNBV4QleYZZn0VnYsMVydnWcnSBMURG+HvNdrTMoWNnm4GMMbFdCpU1csWMBDYNg4Tr
	 QJmRFOERPaVVB8J4KeRIN/4ok9W2Hu6IwkTrlUsY6Ue5Xmz8pG0ew674eZA0sAY+B+EyF
	 f3F+EPJ3BlV1lgh5+y6Mkx8AnLQGPSzqdumA6QT4Tfw9Ep2YOIL7/xm923nFefsRkCeAE
	 BFEnzvaz1lTpsvcMTEXGYs4KiB/KmXPIt3bF9BlWqXGzqfw4+LI+ZTYBfpubODdGxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
	b=BbcQ+aXeXTcnek8XJGFqGqpbNQNxuSvYUJcoe81dy68J/fo8tjidHeU8RwsvF3pQlUQJ
	 yGBnmziuXScjvL05+FulMsIQu1vFskH92N/Muu4lelPT2hLo56oiiMS5BWYI4IEXLWJvP
	 mfmjJSi/3U8AhEefjHj0ZjanpZ0JHUAJvy2e8LUM6++rPeAuOCaxs0zDyq5ShIX3Jm0Q1
	 RcPhhn+pO3y1KGe1m6c1s3pmmlQ/L2T4e8tmbIX3viAcBq1mCruDz100AEl61rh/kfMuf
	 FHmkARY4Rr29wsyapUDJZ9c+o2gTheZdbmVFtPbMvsI/V4g3MbnQ+CqXNm5M6VHICPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ao/4N588";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBFE606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ao/4N588
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so25909095e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309418; x=1798914218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=ao/4N588ZLd4nIP3idFSGFIaT2KXdVlHtw4g15LNwTbGquUPABhADGDannak4D7V0X
         aNUov4xxu8mNWIUQA3is2KPJ0BECXHBexoy5oFmwvZLXF22Swxn4SRyf+DNgxea1lBFj
         p0IJ1A4IKDPk5pzMdvJsLT30PlTSukcIB4JavjLJoF0mBnfkkFy43BPQrP0LXaMoXbfi
         S4jXaSe2TXTpcIRj/+mfmHFCo6RxqhW6c/H274JYo83mlW11nJkWNSEnioarAM3Ok+LM
         +8BoN2M7i4d57lJIQ/rNXglcRkCyhyDnNUO1kE12telZIN0nlIvov/zfobmRIVeHqXnx
         +SVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309418; x=1798914218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=whPaZL0hMFYTTDNbhcLvRU/qk3L5JZI0iga+obHlrqKmHY2vioawlHqArCFB2JoA4y
         2HPV6I8lWYE1fms/1srGsDrGvoYQzNXEXi8qvI8ZrE3yW7wrN+Cxo1h0tNBLGKQIRx48
         y7/VOoihXvDiKJIK/L7NytsJYy28Q6kS6TeGnrEtH5BcvUV/ifcjV5vxAPDBQi1aEziJ
         40nNCr2/dBZ1KIPnwteneYM8oEs/rNL7GZoEOLjD/hEQcH/0Ogkz8TTAwCQMdV1BZCXL
         /9TYc2u4wXfNEdb9I2cG3U+NxTPLST+LLht0Hg1fYQnosIlv2W5Ak8Ska0E6mXcPzc6v
         JAgA==
X-Forwarded-Encrypted: i=1; AL+hErE/5aKbkHqjnJr1R1BaLS9qhVpMGObakH3e7BgFxvnWl1v/4nffVP2OekSK5i90hVFVUZ2pPpVyTr5cB3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFasCylgySLFpI5nuB4/1mLn7jmbKbp96Igxm71QNis8uIN+yLH
	CEGtJ/LU9ezEqs/r6UiO7zCFuKvoDPtNqvh0GQAERD17GIgz+7U1B+19
X-Gm-Gg: AZFdTZd1SUezQ+Wrpytteuu/pPUv+Bxu3lRoLiE7bof8GE+qFM3Yk+mJcoqwRIy0SPu
	Pequv4+M9722nGhdta2VIZtdbzIWS66INTLAHP9NutALFexeKe3ggKrVo3Twmso+oDym030oe7U
	vHtfZyqqXi9IC5bB/22f/91BSS/oAAbOjD16atiNebd8g1V8EeMA9x2tkCP8BRBEiySMW32GPIx
	0AfvQrJPhzTeFdfpOr9Xw6QFvMk1m8vdHxXSNp30j7sx6VtGONlyLzGRGG8GGXdZoqmbJPRod7T
	hrQP8tMA/EkQ7DdpHUPhwJFGA8i5/RlxmQtmlQagBtlXlf0VCX7I+dkBBhxrlUPS32xpMu6p9ND
	7C1R93pHIA+goLrjXDybYRMC2nk6yjd29g8jd3U0KDqE/4qKn7zliT4SR1LVdMIbHfbX7r6bXbj
	Z3LOsyUIsMNfZUAQuCEore6Opn1fPAPX2dNASSaXDwCR8IrMU0GIOabZxM8oLtU6G9Vq2hOSUjF
	Ta6mBJiNHxJZFtEBMfMGWfpd/VtxAeqyC4h77ZOZ5v3ET3oAkBrfkq6SsVNvhX9AXRhXkOlM1Xd
	2rgI0+t/hCbhwJf42m6/mEZNuG4vJcwTw9/sKsRhuSSWifMhM063ml9Uk3Qjr3B29v5pnRrJ1c+
	APSst/u+/ZP0XgubkZOQ3pkJ2ipzONtsdnp9Aqb9qinMjMVMJkaMBdClOX839PME+mJYmSvuJYV
	d5d9cpBBVcfR0DosefhAYnrEemC5C5Fifni972RZtk+SSpUzeONNRmFUKP2hzDZ10oBgpQEvTqM
	9Y=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr255840435e9.24.1798309417811;
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz. [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm18048651f8f.3.2026.12.26.10.23.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sat, 26 Dec 2026 19:23:36 +0100
Message-ID: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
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

Commit 28187dc8ebd9 ("ARM: 9025/1: Kconfig: CPU_BIG_ENDIAN depends on
!LD_IS_LLD") disabled big-endian kernels with LLD, because LLD could not
link them at that time. ixp4xx_defconfig asks for a big-endian kernel,
but a build with LLVM=1 silently turns it into a little-endian one.

LLD supports big-endian Arm since version 17 [1], and commit
ce3267a39a92 ("kbuild: Bump minimum version of LLVM for building the
kernel to 17.0.1") made that version the oldest supported one. Remove
the dependency.

ixp4xx_defconfig was only built, with LLVM 17.0.1 and 23.1.8. The boot
test was done in QEMU with a big-endian kernel for the Versatile PB,
which needed local changes.

Link: https://releases.llvm.org/17.0.1/tools/lld/docs/ReleaseNotes.html [1]
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
I have no IXP4xx board and QEMU does not emulate one. Mainline does not
allow a big-endian Versatile PB either, so I changed its Kconfig and the
register accessors in asm/io.h for the test. That kernel boots the
OpenWrt root filesystem for IXP4xx in QEMU 10.0, and KUnit gives the same
results with LLVM 17.0.1, with LLVM 23.1.8 and with GCC and GNU ld.

BE8 stays behind BROKEN. When I allow it, an ARMv7 kernel linked with LLD
23.1.8 boots in QEMU too, with the same KUnit results as from GCC and
GNU ld.

A test on a real board would be welcome.

 arch/arm/mm/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/mm/Kconfig b/arch/arm/mm/Kconfig
index ae4ae680e..856c16d4c 100644
--- a/arch/arm/mm/Kconfig
+++ b/arch/arm/mm/Kconfig
@@ -773,7 +773,6 @@ config CPU_LITTLE_ENDIAN
 config CPU_BIG_ENDIAN
 	bool "Build big-endian kernel (DEPRECATED)"
 	depends on ARCH_MULTI_V5 || BROKEN
-	depends on !LD_IS_LLD
 	help
 	  Say Y if you plan on running a kernel in big-endian mode.
 	  This works on many machines using ARMv6 or newer processors

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

