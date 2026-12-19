Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711196;
	b=BLbFYdisS4YdEiEseQl7yo7uiIsu65Vnqe13MCGFXZOgZYD/xFApUBvhGglaT1tXjjvM
	 KUIgH25vzaSqouuH0oWZXu7QtHkfHmfMR3Cam/YdVcVKvlkqMIdOqnXRn4beaEOXmcNv6
	 HNUPqJOgo0A/G9dm0ZHDEXxOBOH4PPypFn/cG2mign1re02RejGeRwi2/hLdugO+4Kp2e
	 NIMFG27NveekWkKA1BEsGNSr8uTHD+TMbpbZLMeYZUkffJBNmC8De8eikBWbCrVKH/+1K
	 8H1kJ8UT/8RY/krk7BKnsLj4BRvbuV/25BFU6hHx7xGzZi2SOMA2MOlzKS1IHzjpJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711196;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=ukbSi3csu4sn3wU22/UjdX2V9WyZOU5fQWs0zRPxNRc=;
	b=HMmAXjNNn3rGpAiEl++HsyOC09SdlTxmFRbbK70jqzlA7SdDJyjcIZpaEyw13jPGbl+K
	 ViVstkwJlikNzLMBwK46fKsHwzm2btIZJHMXlvzKvO6Bf9DGe0jJ8x9b2LtVU7Ojl3D6J
	 R5WgVVmCAzFwhUoz+id6Enje2ROLqb0JbMdgkOFXuA2IaIQWWHXQ7dKpM84BUZ7amf3EI
	 I6mUGlx1/gJ1UpRIdsbfyFu48mx98eGoK8gfgzAUDPSLfxAs5YkVBZJgIgal4+aS60qLc
	 ItYxaowKihjBCa43ZtEjb+KF9NAmPGk1SRuKNRhMshF6n6IuF9Kt7nVmBUMspp9DHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CSc1qrQ5;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D200606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D200606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CSc1qrQ5
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2DA8340E0149;
	Sat, 19 Dec 2026 20:13:08 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id Rew5EqFy5Fec; Sat, 19 Dec 2026 20:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797711184; bh=ukbSi3csu4sn3wU22/UjdX2V9WyZOU5fQWs0zRPxNRc=;
	h=Date:From:To:Cc:Subject:From;
	b=CSc1qrQ5EefMZqP/rA6YM+MWukJ8SIJ9/d4QDZSGb5CkFgqsAxqMQUZPh0VWGtPjf
	 TqxIjwOjAFwR3UO/+Mn2pT+zhntwXwNtmegGRKhTki9IxitKe5g051QssVwdjSQ6/m
	 FlAx592p32Lh/gNEgqCKBeEAlv+EtyZNcSP3V1SvVGoWbhsadkmnWa1ifS5U/SugWT
	 2NvrkUeeKk8rq5G/XLkyZr81G52FeaJIFnqh8OaJAJx+m3hnFXBrpBvclbxHe78G7N
	 bMxR2zcYbU+7WjM9ZuRPLLh8hdB2mleJfcZIvbNLQ4D7vPekDUC192Y/B3BWNSMGoR
	 +jwgRrs1T7g9ACN86mwqz+IxmKF4gsdVDImYHA+F9Hlfq0NnUiIDUm7aEQ2Y8edc5P
	 /lRjgloXXK+lywEzzWdYx0Q/W4uCWbywU0rgW86JKxhk6E4hQuKuxySxXrMbYVMH+F
	 ql6bXXrrsr/+jsCsK4chQcCTWq48pqARc5HF2Rx/5g0uXdql/r5sEXcbBVQ2fjU9xI
	 PAT8mCa8U7N4JOFD22hxIiUHKDWYJSMYPksIeF7rcibfob3+sUKLPIUQmqu7UIoACA
	 utYeqVKmGQ6wogopsGZ8Oq9Mv91RBWMV21Ax9DK7JbP68W+L52iyd4SIjLZvjYjOTc
	 pnzo12LseeG1qVpSs3dW1CQM=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6D4E040E00DC;
	Sat, 19 Dec 2026 20:13:01 +0000 (UTC)
Date: Sat, 19 Dec 2026 12:12:58 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/cleanups for v7.5-rc1
Message-ID: <20261219201258.GAayblSsDd4lEecHVu@fat_crate.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi Linus,

please pull the x86/cleanups lineup for v7.5-rc1.

Thx.

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cleanups_for_v7.5_rc1

for you to fetch changes up to 57964216f9f6a61e4ce43f6826bb975c12cc3c87:

  x86/setup: Remove the BIOS memory corruption check feature (2026-11-12 15:02:36 -0800)

----------------------------------------------------------------
- Remove the BIOS memory corruption check feature: it has been broken for
  a long while now, no one noticed and even if, checking the first 64K which
  the kernel doesn't even touch, is not very useful

----------------------------------------------------------------
Luiz Capitulino (1):
      x86/setup: Remove the BIOS memory corruption check feature

Sohil Mehta (1):
      x86/bugs: Replace RFDS model checks with VFM ones

 Documentation/admin-guide/kernel-parameters.txt |  23 ---
 arch/x86/Kconfig                                |  30 ----
 arch/x86/configs/i386_defconfig                 |   1 -
 arch/x86/configs/x86_64_defconfig               |   1 -
 arch/x86/include/asm/bios_ebda.h                |  17 ---
 arch/x86/include/asm/setup.h                    |   1 -
 arch/x86/kernel/Makefile                        |   2 -
 arch/x86/kernel/check.c                         | 187 ------------------------
 arch/x86/kernel/cpu/common.c                    |   4 +-
 arch/x86/kernel/setup.c                         |   4 -
 10 files changed, 2 insertions(+), 268 deletions(-)
 delete mode 100644 arch/x86/kernel/check.c


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
