Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654327;
	b=qlWK41o387D5ZYKIqOYxtTRYvpSi3n0eeUljn4fTMBK3iH+yMwuLTXVBaKkqW50xsddz
	 GMJWeehvm5FhN9f7LXXipmofVFnHuj6l9Ho95SMnJFh5t5cyt9myeQDDkLpEoDv+cDP7S
	 8BqdJeMq4WG3XGReUgVVjM2S+dcytJnPpnA5+7R31LS0Ii7XHeT47KNNcWCPm/L72XqzY
	 wX/nzcr6Vy5t+w4zB13o3G3KfthwlIgDfDPGckYXZlYIQBn3HPS1xRSI5Arb2h42kgvyR
	 jTNSB/LULd8K6tqLFb1P6vWenNI1nluHFQxBxcA8ZZ4doUZfe17AHJqzsdChjOy9nJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654327;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=8cnNZOnG7v2VGcDPP35XWppix9CSpGc1K9CJi5xv8vk=;
	b=IaAxWyXbjgclMfsVnrzZwmmDby4M/lDTXxLXr5kgRsvePSYeE0hQOTmNtPZwMLSg6iLD
	 pKiAs3NcL/d3SzA77SM+4gAyh/k1MqvLxsuvWHp26wpzLQCr0+vKHNc1a42pb+NodOctl
	 w8mNHAtS0CxguHyyJQoyOucH4LGUIMy/kZi2YBF6IQAX2HKjAbcMK25BHWDFVE7Sauumk
	 D6/q12N8EObOUqm0SGgm8wjd0UTmae5uvinqkeOw+/jJUWgHzM1JAPcBQI765wubQU39Z
	 bVgKcJu2AYOQU1GCXGZ1mfXh/cpvQtU5gbPd3rbsie1YrhvHYDhaTgI42jS/aqq8bNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="iQN6Vy/p";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40383606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40383606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iQN6Vy/p
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 08F2140E015F;
	Sat, 19 Dec 2026 04:25:24 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id E9vm_GFUrzZN; Sat, 19 Dec 2026 04:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797654320; bh=8cnNZOnG7v2VGcDPP35XWppix9CSpGc1K9CJi5xv8vk=;
	h=Date:From:To:Cc:Subject:From;
	b=iQN6Vy/p7xsCnsWIGlVH7z1NVzp82SRBnT4cXPFHR8HcBklPCaHOuvQvv1FnZcITF
	 KhgC8CXhKyiOi+abks3h7+Yh1nYVowEQ/LQ8K/X8cR2nx7flt6nTpUSqBrwRWpIOsn
	 AUL+DxGK+frpC53BQgv6qfGAIC9xTyshCQg08DLo/CAUtt72BsZ3N6ON7yJOmpkIVJ
	 jHrJA/QjHeaz5A34K+wuS7W5p470lSPUurQr6dFUWvkpTKO2jpGGHC1HbT8pN4VTZY
	 wZr9QG4YsjmmYT1qPKt0rHDTOpgeW8+MyOHAwY6SWnmXfknkYyHOG9kNis+vNuYuGi
	 tHNcxZaNJngUMvufr/GHEolmsyyAqO85dXEByUOnZa7te7yGUkcUB39QjSO78xrHQw
	 SAJDsTj8LzeZSZrHMSRXHAePUUDaWkzWBRarQOIDh3cBMWnBeAi8C95LvZ1WEHVJTW
	 p67eFgsZnl33f3kDo8RrLDW/4DigjJORQn7k8vZ541bZ/9eALUSAMPs+8ETUFyLmzt
	 qlx6GZAvmGZmfgQ8csRmuWqNEPvygX31I0yVkoDyZXVrDTHMNrxwka3OHTc7T9JmmF
	 NjIkkdM6cypuWN214EJrQyQLarBkiD4mmmjZ/IjMkGo6LOaUd+Yep5ua3Z/LG1MByL
	 C8srif9guQLaYjBjWd8FhBGg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DDD9C40E0149;
	Sat, 19 Dec 2026 04:25:16 +0000 (UTC)
Date: Fri, 18 Dec 2026 20:25:13 -0800
From: Borislav Petkov <bp@alien8.de>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
Subject: [GIT PULL] x86/bugs for v7.5-rc1
Message-ID: <20261219042513.GAayYHKUD7GUb5SG2x@fat_crate.local>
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

please pull a x86/bugs change for v7.5-rc1.

Thx.

---

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_bugs_for_v7.5_rc1

for you to fetch changes up to e4e26d3aaf03b361447cefa1cf4ef0bb08fffdf8:

  x86/cpu: Mark CPUs with BTB context tagging as not affected by VMSCAPE (2026-12-06 22:16:28 -0800)

----------------------------------------------------------------
- Mark CPUs which tag their BTBs with the context the branch originates
  from, as not affected by VMSCAPE

----------------------------------------------------------------
Borislav Petkov (AMD) (1):
      x86/cpu: Mark CPUs with BTB context tagging as not affected by VMSCAPE

 arch/x86/kernel/cpu/common.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)


-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
