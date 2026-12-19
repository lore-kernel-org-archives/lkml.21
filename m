Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658261;
	b=Sa8hOj7CVhF4ljVMBdu6lBVsUzO9/kniKFnrPW8g3TBTgi46NW5HVEd22RawwKF7+fCe
	 GRYgWD8dSb2bKQl5uDSIvbZk4YRU6eRmqZItDtuN6ZbvRjrWZA4+Qo0xAIjKaeHyq2bwa
	 OmyQUIPBK10ahr3TmHlnF8rdMH0ruapZD7uBp1TC9myv/3qin0hentVf9n1B2R535kaLo
	 sG4E7UzLQ65GjJ2LRIwIJzFg3KC+G+4Mv0tKo0MJAM+k6N8Ui3KsOfljEDLsVc9jgTwox
	 sPL9S8+by7HnnxTc5UW0XQxLVPvpePkg8YzsY8iqcb83bCfrVc0SFM2NYvhR/WlbLDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658261;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=TF9+Klb9UkAboRrvxVIxGhdc0m2Ug+VHZTGEqDfPsDY=;
	b=ab9JXZX5FxkBG4wR0qpTwhqWdlBMOTaMD6+RXn/OAm3R7GEMiYBCS8jjRvDKoMVHvBae
	 PDearZi6ZPgJc0Cwu2YUOxrsfTd79Vssn1SfmajLIZn8CyVV0/ZX+2vWvKGWm6tzxGHYh
	 gpHa/u9UNLeaRiuarLK2OzL/nR8IHGb4RyaV/asiPfBO/xlXqbOOqdTUoj4DCEpTPHYtG
	 0hKWy+RoaSGph2Pt7HL2clpqXZC58Enek03B/nANc8/53rioQ+z6YqO+V+557p1417ucx
	 ALaYoR8Gzbgb57LvohIhF5T++t0/tKY51yNPJfXgXKfTCWRrWGu7m9GFUBzU4UT0uBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Qxb8iRR5;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199BE606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Qxb8iRR5
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 465F440E015F;
	Sat, 19 Dec 2026 05:30:58 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id P1ync5Vspdu8; Sat, 19 Dec 2026 05:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797658254; bh=TF9+Klb9UkAboRrvxVIxGhdc0m2Ug+VHZTGEqDfPsDY=;
	h=Date:From:To:Cc:Subject:From;
	b=Qxb8iRR5PRVwt3pgzxyO7goIk/TZPIYS9tsWbZeJbq9o8VRFMjVJwSDIb0VsOE/6B
	 z/PwjV7RlMsrMmkwFVaxex4w/XrShHIxc106lN4BA2QXT07cC5ElcBCQJYFxj8D9DJ
	 gY7OdMl65EEjlcTSBod4fK5/HWFNQoSK37ee5k7eSDk3HE6zcUdg4L5etIbZIrjsKf
	 hGnIucZCAwYeaHkXMKcs64ZD9V6WCTafblZuLOt3bz+PYzitBNOrSlJ4+RTE+TTMNz
	 2WN8YbcGOo+NhYuHSLmK9BAIuLIpvBfWlyZ2cHFY38PMEFtppM+bEqldGh4u56SEFl
	 E7QY2x5ty1TznWEfqttJuA9q9k9hz1aAulOdDwZT99/iMhNf7xilcRGJ4PX3yfKs4G
	 zl/FHw+3IkEXchSBlyk0lp1khzxocZzaK+FDjUj0McmvwxARCDIOE4esNxAkYWHrfB
	 aLUEOjX6xoSBVKqTtSAi2XR7Sh+oMLfSsUKjT2tuql2chKuCQ7GpHer5LCcRjIgGkD
	 g/W4/1ItaNeE/3BY9+6xLfIFZ/jyB3HpPiT6/4xlXsPC3eTviVnJ8KtcsuUe7/YP9q
	 igAJB2WAUZucDSUZYXl7EErpzuf0GE6oid0ewopo53CM/9SbEam5aJU+xzpvExNOKM
	 e6vz5G9VEjXp+Hy+wJcSos4Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 163E640E00C2;
	Sat, 19 Dec 2026 05:30:50 +0000 (UTC)
Date: Fri, 18 Dec 2026 21:30:47 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/cache for v7.5-rc1
Message-ID: <20261219053047.GAayYWh2dY9xpab8Su@fat_crate.local>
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

please pull the x86/cache lineup for v7.5-rc1.

Thx.

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_cache_for_v7.5_rc1

for you to fetch changes up to 4eda883fd24d2c663211d61c23f9daa8fc8ef98f:

  x86/cpuid: Define Intel RDT enumeration leaves (2026-12-11 19:54:04 -0800)

----------------------------------------------------------------
- Cleanup CPUID features handling related to resource control. Centralize and
  concentrate the enumeration into the resctrl code and remove the bits from
  core x86 cpuinfo machinery

- Preparatory work to support multiple controls per resource

- Cleanups and fixlets

----------------------------------------------------------------
Babu Moger (2):
      x86,fs/resctrl: Rename AMD resctrl MSR defines to use MSR_AMD64_ prefix
      x86,fs/resctrl: Use a consistent log prefix

Nirmoy Das (1):
      fs/resctrl: Report unknown schemata domains

Reinette Chatre (5):
      x86,fs/resctrl: Remove unused non-linear bandwidth delay mapping
      x86,fs/resctrl: Remove unnecessary non-linear MBA configuration check
      x86,fs/resctrl: Move MSR_IA32_L{2,3}_QOS_CFG scope property to x86 resource
      fs/resctrl: Drop unnecessary is_mba_linear() helper
      fs/resctrl: Drop unnecessary parameter from resctrl_io_alloc_parse_line()

Tony Luck (6):
      x86/cpufeatures: Add missing CQM feature dependency
      x86/resctrl: Check if monitoring features are supported
      x86/resctrl: Centralize monitoring feature enumeration
      x86/resctrl: Apply MBM quirk during feature enumeration
      x86/resctrl: Delete resctrl_cpu_detect()
      x86/cpuid: Define Intel RDT enumeration leaves

 arch/x86/include/asm/cpuid/types.h        |   2 +
 arch/x86/include/asm/msr-index.h          |  10 +--
 arch/x86/include/asm/processor.h          |   4 -
 arch/x86/include/asm/resctrl.h            |  12 +--
 arch/x86/kernel/cpu/amd.c                 |   3 -
 arch/x86/kernel/cpu/cpuid-deps.c          |   1 +
 arch/x86/kernel/cpu/hygon.c               |   3 -
 arch/x86/kernel/cpu/intel.c               |   7 --
 arch/x86/kernel/cpu/resctrl/core.c        | 132 ++++++++----------------------
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c |   8 +-
 arch/x86/kernel/cpu/resctrl/intel_aet.c   |   2 +-
 arch/x86/kernel/cpu/resctrl/internal.h    |  14 ++--
 arch/x86/kernel/cpu/resctrl/monitor.c     |  80 +++++++++++++-----
 arch/x86/kernel/cpu/resctrl/pseudo_lock.c |   2 +-
 arch/x86/kernel/cpu/resctrl/rdtgroup.c    |  10 ++-
 fs/resctrl/ctrlmondata.c                  |  18 ++--
 fs/resctrl/pseudo_lock.c                  |   2 +-
 fs/resctrl/rdtgroup.c                     |  13 +--
 include/linux/resctrl.h                   |   7 --
 tools/arch/x86/include/asm/msr-index.h    |  10 +--
 20 files changed, 141 insertions(+), 199 deletions(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
