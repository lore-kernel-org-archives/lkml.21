Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961133;
	b=fntv2OwhY3BDyLKwO4p/HYy3ktwKziQ7zAUacdDLSo5k+UXCHHE6HvdEH7fIBdxUfk4e
	 SeRXg4T0lG7QLARaMI25k1E65drvegoXLoCvGgnT5fjOjhM27vEN7CdnV16oPE3Flq6MF
	 3oxRVS/GbfIqFv5zzTrExPe3ump5kjK+LDeEGB4/u9OyeibNm+eLKyX4acWxQXrJE7uHO
	 YHBLBepyeXDgZ4kIgk2l5aNEL5VS4JMyjhadb1ogyFIxj8qXxleAmFo/R5aUfksOQoyeO
	 fWmp9CGHO8QSITh4Nnp4xmkXtrLMZ7xutJ10zLOS3xBpvJdbbH4M3xNxzzRfcPJfSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SZdN6dshXYfbgkY9OBWNO4K7FhNsSbepe+tCDR5jFvs=;
	b=2ODXw4Kuwga9Wj6Ti94Asw/t3CA93HTR5pbofw6RRL17UktzFdWB517keJ7BDE7IVj/e
	 kU1ME7bJmLJ31dxg4pN7R6pfUUByMRzMtqOCUOh0dfJIN296auooCweGXZUouJ4G8+tyW
	 kpP2mIO9BmmyP1+BeKsLjP/kJwWKQjtqh4ZGl8wGp4zRq6aBz6Sx7twVeanT+LhuchNTj
	 WW7E7WAKeWoLxPF0hvwpsIQwnqQPCk5NN6jzlLApcqpMrsTBdIev0B/YlDWMMLKJIbDpT
	 0CyKte2ZuyImf2Dm2lVAp7BkNZ6Uwn7qaPsaxjbFMfd3OnM8gWfq7agQW/HnYv38VQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsfk3v3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A084B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsfk3v3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFA91F00896;
	Sun, 29 Nov 2026 14:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795961133;
	bh=SZdN6dshXYfbgkY9OBWNO4K7FhNsSbepe+tCDR5jFvs=;
	h=Date:From:To:Cc:Subject;
	b=Xsfk3v3Vu3dU6f6uk1q9tKfGKra8gSOyJH0m1vZAat4foCWHuQICidVLtIWTl0ELZ
	 LI5BcOOM628Ks2vKG5zFeVPg//irjNcqjRY7wWu+n/FEv8gFCEL08LtY2BU9czKsq8
	 +87jFH6fcPrw/5YqSpmIcwkg320oLgyuz/mWGgXCcrLooGJHccirJwk01ci01owxWx
	 rwRCpuZdKQ4vCTm4Aak6EAyN3txJW5wBmy7F4RO2WXDjaC7exYcDrPt3y8K1PKUC8m
	 25TVsxtMkNKuVhQKUqauQrdU/XZBBnmi5ZmqcnrV6oynhs/qVbsdLy03xCnJGlETYK
	 0gEI8/29GJ9MQ==
Date: Sun, 29 Nov 2026 15:05:29 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [GIT PULL] x86 fixes
Message-ID: <awwxKdMGhr2vALcy@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest x86/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86-urgent-2026-11-29

for you to fetch changes up to d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9:

x86 fixes:

 - Make SafeRET robust also against NMIs (Atish Patra)

 - Fix SMCA bank lookup in amd_mce_usable_address() (Yazen Ghannam)

 - Fix the FPDSS erratum on Hygon (Shance Luo)

 - Work around XSAVES Erratum 1386 on Hygon (Tina Zhang)

 Thanks,

	Ingo

------------------>
Atish Patra (1):
      x86/entry: Make SafeRET robust also against NMIs

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Yazen Ghannam (1):
      x86/mce/amd: Fix bank lookup in amd_mce_usable_address()


 arch/x86/entry/entry_64.S            |  7 ++-
 arch/x86/include/asm/nospec-branch.h | 83 ++++++++++++++++++++----------------
 arch/x86/kernel/cpu/bugs.c           | 39 -----------------
 arch/x86/kernel/cpu/hygon.c          | 32 ++++++++++++++
 arch/x86/kernel/cpu/mce/amd.c        |  5 ++-
 arch/x86/lib/retpoline.S             |  6 +--
 6 files changed, 90 insertions(+), 82 deletions(-)
