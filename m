Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724300;
	b=NxulxcR7ObttFhveCXFLSZ+N8hSrR63BiG9oZxaQ9ClTo01nzZfOdHRLZZgf+z7Dp1z6
	 tEfv+/NjExG1RLF+Kkb1U2Z92zKh8ZAVnVK53zyUy5vXhnuq3rPtbEUFHY6rayhQ4TSlf
	 diSjVlkNxJGcTBJ1gnwv/eKRVb0UPQtNt1a9k5tef5+5m26UiVuyDnRQULux06ktydV+i
	 4kq+TNokGyROCAu0Ha/lpNpi6vRX3LiCM+jBS/zyRxHlBAL69kGntob+dyuJS0eSgsJKG
	 5/Lje5Iu1qqy8CGlOyLHABywn/+znwRkNNl6Cp+eZjPTQXSpxT7lSw+U45nB4AEvMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724300;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=i1FPz+stGv5myjlotD+ruTlFcS4vqofNuXVfaeYh8eU=;
	b=NU/IEzF6XRWXH13yzT744kud0pSfqOVc08pKibaWP/zGakdyv8g7vYVQ6b1GYZ4xC4eJ
	 rwv5VOuZl+eAn1iWDVf7ZO4B03xByf8PGLPUyJOCPrRw8dmHO1ll9YeMPIqBwfVUxpfry
	 GBQP32PwttyUqSIEEdlGPAIaG9ObP4Z+vKUoh/evlLFFCyj1AW98xkFjXURuftmlxldWR
	 Eh0vQgbU6wdA/kKhjvqFETOpYHi6l2U8NwzXpTsGVPEH2tfx/N8VL7nAGTFqXH5ME1Phs
	 OUMWWXx/DNpEMqBPJAJjDxnEK5zo5huWrJh6+UK5FTzk89faTNYNqu6D5SmcytdyxIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iXk7oNi+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75645606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75645606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iXk7oNi+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 95D4B40E0149;
	Sat, 19 Dec 2026 23:51:37 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id NkZ1Xr-FOvBk; Sat, 19 Dec 2026 23:51:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797724294; bh=i1FPz+stGv5myjlotD+ruTlFcS4vqofNuXVfaeYh8eU=;
	h=Date:From:To:Cc:Subject:From;
	b=iXk7oNi+64PBBsqGA6XV/l+VHRwHO9Hc97rw4Sa570DMcn2T0Yj/KhYM7gbDoTLHP
	 BFC8C0MaNiXogrLeaEy98btLx6In/1996Xv/yWh3NKIJ/4PTGTS0FPEKwKQcB0fT/I
	 DcGLBxoPMdGQ06mxWzKRclAQq1pMjPNeEKdiXhgW/cOwxoilxjvs2GdtKffyhKpezb
	 814HrP+tHAWpt3C1JRiqDpa2PcN8/jYOjzbNcvrNM958U30gSBvfCcdS6wZ9+ZANkn
	 Od+xnXozRu0V84V5UisaCFHeoX9cP32ERvJi+OXrkgfrLpQYyEK3h5zFJWOOBxYeO0
	 FRoIUpGMy08hRCbPkNqvCUhCw28N0maVDejMvlXEEullaot4g8eUTCLeBL+w60UV4F
	 3JdIwqTU8uP8HonTC/6UO6i7lRm2n5SFcpz31eebVbmH7FYCUeRbuur00Psw0RlKM5
	 i+C3f9VI+iPRsAc4/5uPfkHrhHQTpejkNrlQ6YIM07qwjeitKPYyMh6AOGWWB9phjC
	 q/sMwnIcmKRNBXKMlVuuz/+qjKdMVAs5qC7XH467oOAk2tRkH5sa4Cf+S+KwaAAhWB
	 7vL2xWCPRTX9/Ps1CVTMDBX8YY2s17EaDHG6crFnyV6Uo3uZTAz6vY9HR0xtGDRdSS
	 jOpcqzSOpvaUHU3A4mmADp1Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8C2A340E00DC;
	Sat, 19 Dec 2026 23:51:30 +0000 (UTC)
Date: Sat, 19 Dec 2026 15:51:27 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/misc for v7.5-rc1
Message-ID: <20261219235127.GAaycYf_LFqdRROoJ4@fat_crate.local>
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

please pull the x86/misc lineup for v7.5-rc1.

Thx.

---

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_misc_for_v7.5_rc1

for you to fetch changes up to 8ef08ee1b5d1ad2ccbeaf50e12265c2a04915903:

  Documentation/amd-debugging: Update amd-debug-tools URL (2026-12-02 18:53:37 -0800)

----------------------------------------------------------------
- amd-debug-tools URLs update to take advantage of github automation

- Fix TDX file patterns in MAINTAINERS to decrease false positives

----------------------------------------------------------------
Borislav Petkov (AMD) (1):
      MAINTAINERS: Fix Intel TDX kernel file patterns

Mario Limonciello (1):
      Documentation/amd-debugging: Update amd-debug-tools URL

 Documentation/arch/x86/amd-debugging.rst | 4 ++--
 MAINTAINERS                              | 7 +++++--
 2 files changed, 7 insertions(+), 4 deletions(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
