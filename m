Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652593;
	b=znQUrOzxiCdbtsL3Kz+45u7pxzDslaW0kcUFhdkTlB6oZIfjf1EfJOitUXeFVOKL3fxB
	 PJXJPMAeWSuji3pieXPDG4eQajhpAFolpntVYzBH0QFysDD7vN040adzGeEw++9G008Qy
	 WoXwcRXzk2eXsmPHcaE5tWytnRqWR9PVcD0vT1zYAYsMPPd5qtJKih2iHsoMyHK38qeTf
	 hO2QUFCKCd1xokxYSrBlsZG4Mc3QZ00pu92KloyCJ6Dxl0rPvm8Av3y0uxVNso3oX4tSr
	 SrrwSJJVqm8L6yPf5lqQKu9TgYkizJgnTzov0h0zhDzvM42oW76a+fhU8Madrr00FNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652593;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=CIgiKq5xel2BJo6+AjyIF6dPmXUD7kxTDGPmlVKpA64=;
	b=TRfWa9JMQUk37Loyi+0+jcGCb1oEck5wR8ieXJv5+iBwCSjc1OlkgPnMvxMmOEwuJpiF
	 qfoAz6LeHe/ZDdggzfnURJaGZfOdR63FrNAaNZabaMI6lEnuG2uJpTgHBaKQNB7qGsCeU
	 JxzPstergcsw7jWmx3DTXRvuqydIDYM47ouaYRtdYrfGrcPuEsUOsSUHFCZ6FQkv8JhXM
	 2A0MSszbzMxE6rRi1aLP1SbeEmMsnWxD3SDi7kCZy5ngN9KNaTAo6BUFdVpzOux55+Qfl
	 hfGMvn9rDNMXCsRF25ReWAzM41BdgKP/IBH0NWklhkjnHv7ErKl9ewS2APwKL3RpQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="E/S7F9K6";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BA9606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=E/S7F9K6
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 239C940E01B4;
	Sat, 19 Dec 2026 03:56:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id uYnnQ2wxVJCn; Sat, 19 Dec 2026 03:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797652586; bh=CIgiKq5xel2BJo6+AjyIF6dPmXUD7kxTDGPmlVKpA64=;
	h=Date:From:To:Cc:Subject:From;
	b=E/S7F9K6K5QeDfQFI7TjcDC7FugYgWaUGHM0ii6nyyhbJCcJ4hrXrp+zhJBRb8pjk
	 dRaUls1Ov4Wcyrt7YWNS7zgHvICGOz7F25QESHn7o+pKcKXk7zmgkQHpOjjjSfKae1
	 iA3zFN33R+Ey7Yxo1d9XBIvscLU/CBDXrHp7veaVWh97kfbTbQaDyNZu5QIlgi4gE+
	 N7vF34Q4uPCNDP82WE1W6j+H+wrtzh7KHmVJZXijsyF3+tt22dSzi8qfift1Oefl30
	 rsSypu83gdBIN1vnaTPfoCiHB5JazPsx8s+RlO7Jd1p1RXU/W1HFsPkIkve/r0q/3z
	 /+CNx1K5NzuE+10hL2ZRSjlRO4AnuWZduufge+0r/u0oqSo1i4QDX/GL/VWAKFOAxn
	 msmdM5EbyZ6FGSWC6ZalCRe4P9in1VZMoSOzeFelOKALsj9mPnq0PCI4mGb6TDGDj7
	 Ql/MJYD3idoetMHnKvIAhVYJ1uRyvhH5KgcWIkINmvdZgFzAqao7fPeVHx3kgbugOV
	 vFEwxh88+rHAh9tp45zu2dobg7L6oCkGupIUGoq32oI83U9RY5Ig3FCLwCrqDDfv4z
	 3KqDgHDN9g7k39ZJb/HRRXPCZOfM99xzJErbhXec2AtNRq/vMMoiV5T2P1teDGkfmC
	 t84V0+TEFYO7yc2cbMzb+CHM=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 690AD40E00C2;
	Sat, 19 Dec 2026 03:56:23 +0000 (UTC)
Date: Fri, 18 Dec 2026 19:56:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/apic for v7.5-rc1
Message-ID: <20261219035620.GAayYAZMcGR85wWvq_@fat_crate.local>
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

please pull the x86/apic lineup for v7.5-rc1.

Thx.

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_apic_for_v7.5_rc1

for you to fetch changes up to f8e3789db8f8d4214da7a3fdfd936d23a9aa582d:

  x86/apic: Use EILVT register count from APIC_EFEAT (2026-11-03 17:19:04 -0800)

----------------------------------------------------------------
- Make x2APIC the default mode when hardware supports it. This
  accomodates use cases like kexec/kdump where initialization and
  disabled features can confuse the kexec-ed kernel with left over
  interrupts from the previous one, which the new one cannot handle
  properly. Preceded, of course, by a proper APIC initialization logic
  cleanup. Work by Grzegorz Jaszczyk.

- Accomodate the APIC glue to support an increased number of EILVT
  registers in anticipation of future AMD CPUs support

----------------------------------------------------------------
Grzegorz Jaszczyk (4):
      x86/apic: Rename init_apic_mappings() to apic_finalize_early_init()
      x86/apic: Consolidate early APIC initialization into apic_early_init()
      x86/apic: Remove redundant check from x2apic_phys_probe()
      x86/apic: Switch to x2apic driver early if x2apic is enabled

Naveen N Rao (AMD) (1):
      x86/apic: Use EILVT register count from APIC_EFEAT

 arch/x86/events/amd/ibs.c          |  4 ++--
 arch/x86/include/asm/apic.h        | 13 +++++-----
 arch/x86/include/asm/apicdef.h     |  2 +-
 arch/x86/kernel/apic/apic.c        | 49 +++++++++++++++++++++++++++++++-------
 arch/x86/kernel/apic/init.c        | 32 +++++++++++++++----------
 arch/x86/kernel/apic/local.h       |  4 ++++
 arch/x86/kernel/apic/x2apic_phys.c |  9 ++-----
 arch/x86/kernel/setup.c            | 12 ++--------
 8 files changed, 77 insertions(+), 48 deletions(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
