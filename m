Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725798;
	b=pGIEs/VF708MmBCtbfhViHcd+p2YlUALjJQeR7p8Q6iS8SV2Pdqd3OAa4Bp3cp2OjOTo
	 Wl3cXQPwI7faZhgCbIqIwKcMcflczWYnKFUvK22e5XBokYUDj62CMwf3GUMjBMX5GFXWt
	 c+CxA8YDkX+hYbxSzyyHGzfQE/GDBu6KXR3TppKGeflHcDzMgsh+L3dHM6BG03TxU/qvo
	 fgDr6paZrIzAVTk6wZo4xBY8SO5V0Co4aouKbzy/qrFwPkJceW90hx6frv3jx/SbA4o0E
	 mJqtrIxLsphJ/vgQ2ImTvxsMboyK+H8oqCnG1+RC9Q2+0WQdSCJ7tBiq9YFGORuvCzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725798;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=nS6xgoIVP5Ac8tXolZEYAO7Q5YDPqWmQ7bUjgf2hZ+0=;
	b=0SOl4t5g+SHRzKHXpihBciMjA8pZKJ1dRCmD9LNTzNk2/ttyYPD6L0UNTMGB7XYcKsdn
	 CgZn7nSlzbA4o5gqqz9QPBtddvDkUbVaP8fkszLSgZYtLEekKHmvv7b0XdfqkRn/JcrHi
	 PDOOlCA4JqGPE1GBikoFFEbWZW51IFNYN4jb9CbDkaye1bvTYj+2MX4gRcBeiJSoWyRqD
	 6yeFlJa0XAAbZTLdY7ppDGzZCEbBGCO10e844qGfFD1avtLWD/9mPd3QBS9FrVLglA90+
	 fIp+T15LL1eM4UDkBXsGTDwXSXGP/esSF/UXfFivV458u/V9DT8ZYWJAB7u0HznJuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=d7RdKEJw;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ADA606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ADA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=d7RdKEJw
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id D5EE440E01B4;
	Sun, 20 Dec 2026 00:16:35 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id IzUje8vltDXs; Sun, 20 Dec 2026 00:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797725792; bh=nS6xgoIVP5Ac8tXolZEYAO7Q5YDPqWmQ7bUjgf2hZ+0=;
	h=Date:From:To:Cc:Subject:From;
	b=d7RdKEJwRUScSjatMNfrcaK7puNglMtfWwYikA3A5B4x6KT7Mlr8oU4SI3/4IMRBg
	 f+fXLO3JCeVfKPifY56h05WYJdpEbW280R2kADbikIloMr1BHG6vS1ns4Xqit1EhtD
	 BLFg8p6LCz4HGgu1CovJtd0FLF14/JOSbNHL1RZiXrVjtflW5ITAZgAItL3RmPXAGV
	 lkKpB7TVDwWdqMwD+bFfI/CGx+yE1TSi0TT8RFmv4sbCi1CWxqpX0rPA2IQ6Gx0014
	 BLig5zRMcA5sGZtMc7+71xudAgx+Fv0mMe0pGGv/HQ2AFSOHz6EPWWAKtySWQ8JynT
	 o25HNmO81ZPXtjzO8x4LswGkaXhypWu15NDSuH07ZkjMkh2M8ony9J1sX4htyermOC
	 GYmEUDhXgA6C2FdkBxsppfQnvr+bYXma5DHs/OpP/sNOTlygWRKXKRvFPjWdvr3hrw
	 4FECQbu0ETT3c+/ZQ+i/Hqs5/S9bVAViv7Szh8G5xsdTjBfxOto3BuMIEZnEGItt/9
	 zuTHlX/WinwMpkstqbH3ZqFhfQobmi1cPS9qhVEhX+ADXfc/DWCDkdd1eJbFkgS1oK
	 EKxU3jkoKh/FGmLiqDWLboXpGhJvFMqlKyqZ94LEdCEZSDIrjrZcVXK4SgvobV6oy4
	 OZyiQmjmP9lx5ov4RdTUkXsA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id EBC5540E0149;
	Sun, 20 Dec 2026 00:16:28 +0000 (UTC)
Date: Sat, 19 Dec 2026 16:16:25 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/sev for v7.5-rc1
Message-ID: <20261220001625.GAayceWWpEp8Q30mTX@fat_crate.local>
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

please pull the x86/sev lineup for v7.5-rc1.

Thx.

---

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_sev_for_v7.5_rc1

for you to fetch changes up to 0d4aa2a4f846391aad4ba8c14f42096a42b41635:

  x86/sev: Add guest support for Enhanced SMT Protection (2026-12-03 09:42:20 -0800)

----------------------------------------------------------------
- Add the guest side of Ehnanced SMT Protection - a feature which allows
  a SNP guest to control on which logical processors it can run and share
  a physical SMT core with other threads - think: cross-SMT spec attacks
  protection

- Fix kmemleak false positives when handling RMP descriptors on SEV-SNP
  hosts

----------------------------------------------------------------
Breno Leitao (1):
      x86/sev: Fix kmemleak false positive for the RMP segment descriptors

Pratik R. Sampat (2):
      x86/sev: Add Enhanced SMT Protection fields to the VMSA
      x86/sev: Add guest support for Enhanced SMT Protection

 arch/x86/boot/compressed/sev.c   |  6 ++++--
 arch/x86/coco/sev/core.c         |  9 +++++++++
 arch/x86/include/asm/msr-index.h |  4 +++-
 arch/x86/include/asm/svm.h       |  8 +++++++-
 arch/x86/virt/svm/sev.c          | 10 +++-------
 5 files changed, 26 insertions(+), 11 deletions(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
