Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981677;
	b=0M1FvSfFw8+Z0gtOc92+GaUoSPRe5dNa5IXER3HN1RjG1ogymfgIhFRT3sL956Ty5Vvu
	 7t1a5VTnhropPv9RIZQTI7W5Dc+0XabExrgo3OWKVU2+GAXgADyTe12N1ZRKfk8WTDfyN
	 +qRVO3OK96TWHrhEC9pgJZcaLp1DzZDr7AnilBUHSDBTaSfdVH3gLGuoWbk4JkvszVy9n
	 uPowqwIuNHnw6gSGBbuz7DZli6KAw1v9QEjGQ7rrZy9wQAFTNgaZJWRMVlgFLUJowFZKV
	 25INCxXdmjLyavCCFg7s2N3p4ZYyvxR8xIGPiTOJgtCR//6EPwjq9Jku70ckG3F1Apg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981677;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=iIEXuCrnj5tRRpbGvSle5ddS/eM2pTReZsoZFy0rU5Y=;
	b=a56D6ZLgasIHnhutuZGMwJg+dLz5sfmicPLSt/MOr8yDvZUwzDMt9Eqh38Iboc10LdaG
	 v92OrB4/oFQOp+YfEz7DRwi+XPuKOxg1UgWv8AGAFUHdOW/t1zxGyPPoNCMJAYjfc6s+l
	 I/8ESKSMJEMhPydOOyWiCToXJtF/nxhEh0Lm3GGgl2+IQZspOrpnpat+prQExl8OUWRh1
	 VpJ1wZZC7qFbQuiaJVPV2TkDMoG3IC4i+yvbhqNj+5aDIO5twetHYPg8TJIoj9j0PdFRd
	 9LMwvMj5nXqU2bIdMuO7rcse6IJFTZWMMo7P1yY0cPJQHnaoSWWpH3SBfgay+Wy7RIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10455606A31C;
	Sun, 29 Nov 2026 19:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10455606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1CAB740E01DD;
	Sun, 29 Nov 2026 19:47:54 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 0T9CbqTzal61; Sun, 29 Nov 2026 19:47:50 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 0CD7340E00C2;
	Sun, 29 Nov 2026 19:47:45 +0000 (UTC)
Date: Sun, 29 Nov 2026 11:47:36 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-edac <linux-edac@vger.kernel.org>,
	lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] EDAC urgent for v7.4-rc5
Message-ID: <20261129194736.GAawyBWJc0eugiHAJd@fat_crate.local>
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

please pull three fixes to the EDAC versalnet driver for v7.4-rc5.

Thx.

---

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/ras/ras.git tags/edac_urgent_for_v7.4_rc5

for you to fetch changes up to a95cfe28d0d96b68826498aab90e494b9f6bd22c:

  EDAC/versalnet: Fix use-after-free in remove_one_mc() (2026-11-23 19:09:57 -0800)

----------------------------------------------------------------
- Fix error handling paths and channel name truncation in versalnet_edac

----------------------------------------------------------------
Prasanna Kumar T S M (1):
      EDAC/versalnet: Fix device_register() error handling in init_one_mc()

Shubhrajyoti Datta (2):
      EDAC/versalnet: Use designated initializer for rpmsg_channel_info
      EDAC/versalnet: Fix use-after-free in remove_one_mc()

 drivers/edac/versalnet_edac.c | 55 +++++++++++++++++++++++--------------------
 1 file changed, 30 insertions(+), 25 deletions(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
