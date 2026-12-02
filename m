Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207942;
	b=20fo4qYMq5PFHGGufc1i8RBKASSONC1Dq174b6czxr9oTBcT9lxm2gxv0WXcCpVr0rTM
	 uCh8GF0fvmttly7x9Zva0gICq/iRG3SjtJ/QJehxetpMG5I+K6JfrWKsY9TzFIgvFc8wN
	 3X7zFApmLZlRT9ckRkpL+XtOdTXTnji6C0n4N3Mb6MOdgmF+SGJljvrEGRV//9zpR3rgP
	 HOjrmhRk2/lJIUW0buPTssEYgjPlzxOCaDlk1Dr6bMJWcUzkL1hQpb7sxLjIU7cFvatYH
	 smGB/u0eSg27Px6sJzlAvqOUjQgLSOoEgEBFEQRWeduR0XkG+7Qs5Wl4BWn/DkVUTuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
	b=QGGtStnUySM4U+aijVnYvu44N3fDZxRIV8f1mgOfCWtXaAe0rNTprgE3EEeimquao0Zj
	 3f58mcoBvjx3LkrqpkvgfD+MWfJiEMmHKGQ3hGsP4mAWbleWX4usgFgJW5x3XPs+HoSRy
	 HRVfB8gPh47DVM2k0btDIZOL3bkW+QZ5f8IRhAihie0nppgVxPgG7DxcVqRDqvBMyyBvJ
	 DA8C4u8KWZCq9LSRqYSqVCoRtOhBh64zxzzW4Ao6Kk85ozeAxlvJy/v1Ftmh39jp0Ki99
	 C2e79OD/S0e5lwxODMSViY95hSA9AeF3LmiWP4q0Fcca87QtfONrKM2qVA9o4oTit2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T49g1jyL;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D383C606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D383C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T49g1jyL
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7710012c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796207940; x=1796812740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=T49g1jyLL/Hyuu/EprX4ybLWXmJAlWaCpQfOIRN9f/lSmj+RJgLFiEgI9vp8Vemext
         igKMJftl2mgbp7JOuCgGN1Hnc0CPyjTRrvAPLMXeE8A+7wZH+50okGprZbirI3ul8Y65
         0+H/hKQeJ7tuxWpXAdmT0rBxcoEKEwGeNNjxks9cDfoSWcAMNa1omYiGQK30gdS0EO1Z
         sL8oACEzQOZ3XnAuoYnd6YM5xJ/Mi8bzh7OqvcB+/d3eXP+xL87hDhnTZ+DWuBiHJ9j9
         BJEs+0tHbmsAHSnj5b392/cqwTPHV1XgNQDWFAkgO2Iqjj13fYYCDFHl+H2ZmSwlymbi
         XpeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207940; x=1796812740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=tbilhNbhOp9qaeXfWr5woXKnCoccscAPqdIH3KmY12QVilYpODOgd1TSOXrL+5h8/x
         bhOKn5PhCg3uolUmLuzDJ+tOfizej0LnIs+Z+Avs/pS524Ai1L015CBC7vsjGqXjMo1d
         +eo8nLMQjBnNjMTtrQoxDBjHpnYVQyYOHNTUgHCQZMHBo3qVu3uLaRI9+LyA5iKtCG3/
         xh3K6PxhS8TyN6hVa5vlpQ9nipuI7LwcvBZnQ581jGInW2uA2lUSsQrztOTRX0UAswG4
         ysmN2X5jlO8U7CjAvv596e2hX3cU2iRFH72x76Ih2s+t4XdWQtzsCSfb/N3YSCR2nZ1V
         8QCg==
X-Forwarded-Encrypted: i=1; AL+hErF2oAj6CzPXqQ1wYj+B2uc+s6Yr7rMiL1UjsQB4gT29ZeIlOLqr3Dy/sSi4/2mmuXmnhT0qRMpwO4ahwYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ue2tq8J1e+L6xdpR2b7l1OvU5xPXfJAGen3pIfojz19MPJlSP
	3GhpyDox2WyuRCv/2s29svuWQKavSwARns6P9une/+/HGxshAvOTU0j5yEX2t7NcLQ==
X-Gm-Gg: AZFdTZf4YCOX1gvPVjNK5lh50EULkCtwsNUAo6JSRusdofzRuJG2KrW8AuexdCH5AJA
	ZWsJHop8H7kwNMTKZwdsnj4LuM/YyhMWFaozOmmYOeVPsNjyyOx31S5539nfkIdDFVfHAXaEYHn
	/H/A536iGHenG6Zmm4YWwAiLW/WaCsA7NwPcPTp40ebo0rj5nkl7l6CthoOu+aVa27xHpJjJEoJ
	Z2sR5UGk8fYgQvv61MGNPBkEim+jc4dLh8B3UOlJASn4wMFTRc8NtNlN0lw4IaBRi3DScfuVp8K
	46Cq/vYDAdNy/QZkGjTM8Do9Q+s0DfdUvDp0HOjvi/nxEgyY552ftV6cOakwcjSEJpnrWqdCioH
	ti2ClDGJlE1et4mMvPlkZxJyP61UVncGzttPlVJmwvZgqsjBOLvCsdE4Opm3cVXkIU0em2w+2V5
	IqQ3My0cavJhSAZvggE5s9ZdBU9bHQqrM2mPQdqHMhLdvbb2boc8pReMenKmGlvtwSEC+u5CRch
	y0Vort4LimzVU+BUPb6wcNRnFnC3UDO7L+kgP0atO9B2OmvrIm1gDZegVYVtA7w7FmiMi/9d3nj
	oTNyRsmuD5I/cUEnnWu0FMBWq4+FmCCCmIRNIiAZnzB3jZ/lhJ0z5dF6L+WesvkR5Y0Z2scTXnR
	ZCft70RHudj5qQJt4Iw==
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr3714965eec.38.1796207939833;
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm58172718eec.4.2026.12.02.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  2 Dec 2026 17:38:53 +0700
Message-ID: <20261202103853.3885406-1-jjc@jclark.com>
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

This reverts commit f918e380449880824c415a39214b553aa7f64d5d.

Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
This exposes a bug in onboard_usb_dev, which loops in deferred probing
for about 90 seconds during boot, and systemd goes into emergency mode.

A fix for onboard_usb_dev has been posted [1] but has not yet been
reviewed. Revert this commit until the bug is fixed.

Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
Signed-off-by: James Clark <jjc@jclark.com>
---
I am sending this revert at the request of Thorsten Leemhuis, the Linux
kernel regression tracker (see the last Link: above).

Tested on a BeagleY-AI: with this revert on top of
v7.4-rc5-48-g693c2e04e3f1, it boots normally.

 arch/arm64/Kconfig           | 1 -
 arch/arm64/Kconfig.platforms | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..dc4292f29a7f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -196,7 +196,6 @@ config ARM64
 		if DYNAMIC_FTRACE_WITH_ARGS
 	select HAVE_SAMPLE_FTRACE_DIRECT
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
-	select HAVE_SHARED_GPIOS
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..c52dc955df5f 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -37,6 +37,7 @@ config ARCH_APPLE
 	bool "Apple Silicon SoC family"
 	select APPLE_AIC
 	select APPLE_PMGR_PWRSTATE if PM
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for Apple's in-house ARM SoC family, such
 	  as the Apple M1.
@@ -336,6 +337,7 @@ config ARCH_QCOM
 	select GPIOLIB
 	select PINCTRL
 	select HAVE_PWRCTRL if PCI
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for the ARMv8 based Qualcomm chipsets.
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1

