Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029342;
	b=WT6DFJvXnHscgXqAKFh52pQRBBfD4pBlB662Kp27mZbvVaV4DqyAtCMd9/dHTWCvqqAu
	 Y9VhyK9RfiogITfbpfvXwJjKxBckHtYx3buCSrGcihSlo6APcMAEk1OWxpUJ4qY2m4E9J
	 DKQ+iQa1KACO2MEMtlPT2ezm3pjS4USm9lNgU4bTCcOFp2QgI1J9oCYgRBHcRN6gL0DaQ
	 jD/NOgTHF9YNvcEmTIaTT12vOUgPiMdKYRODDkgFuSqMSQ52iOAMIZJIGapK8RIGndB9k
	 UDr41z/T9LCmUsly4jjBmqbsx4Z6Pv2SZyY+5LgabWQc5YmBQ/obiNERxnE+TC2auDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=tUt3gKTThjX/xYM7i5G1Ef01IEn3KjfHgqajDeLdpTo=;
	b=VLGvprgIUKZmjSoHsvOkL7Jw0Y8zTiuIZatrFuvFBsUXyZYtcOOhkNSsFX81/bfuGamf
	 tAQXJAopINJpAFgY7VsnAk63WQfUvh8TE7+mVmksaiGlwOlxaZW8T/zm78sLSfdUcLkpv
	 Ml7bBWTrUL31phVffJcISPrM2wSgDWg7lZllGZbz8bUfq1kbUc53pBVC2oZijSpIJMIaZ
	 gEhWm/6+tFI3KzMATuRaPTygTDfaKt+UwLW5ZtMNqL+b+cNl8mSbI9Yu+kqrCpKr5j2H0
	 A5TjVr8i27gWqDr+kUZObZ9+66yMKnl9xm7L6CBbgcRBhDEYHmP0YHtZwQhShCjIs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eycm2Fie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F347606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eycm2Fie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854ED1F000DB;
	Wed, 23 Dec 2026 12:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029342;
	bh=tUt3gKTThjX/xYM7i5G1Ef01IEn3KjfHgqajDeLdpTo=;
	h=Date:From:To:Cc:Subject;
	b=eycm2Fieso4fRalrz2MYFftPMhWpdjpun9V5XDEUtUETcvDLkYj8T1ZTdCA6tuqwI
	 fSmnhen1zVx6bhq91F6RCUI5srHqoWc7kyD/NF3YM3mefCcKODBLNVUyfeX0aO+/7q
	 Xsk9yo3p7t82YwXFM1EPhEH0tU63Sr98ZG0L8XNKdlErsKNadnylC0dggiRtTg/RXR
	 ZBkPIl+pY5XH7Hkl0RDkP+E5U0WtBU++aCB5K5MF7ACTtGQF8nK6eXMSqMZRWlKnmq
	 uesPRIOA2RcgHN2B0jA8whChcTfEi3fUMNWnh0ObWb6BeOYVqkyY9XPczYlpMWZD4q
	 /vAA83y46fVlA==
Date: Wed, 23 Dec 2026 12:35:38 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Daniel Thompson <danielt@kernel.org>
Subject: [GIT PULL] Backlight for v7.5
Message-ID: <20261223123538.GH13269@kernel.org>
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

Good afternoon Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  backlight-next-7.5

for you to fetch changes up to 01d9ef1664902eb4ac8baae59b0f596f9e6460a2:

  backlight: qcom-wled: Avoid AB-BA deadlock in wled_module_enable() (2026-12-01 12:45:22 +0000)

----------------------------------------------------------------
Lee Jones (6):
      backlight: lm3630a: Request PWM device before registering backlight
      backlight: aat2870: Initialise driver data before registering backlight
      backlight: qcom-wled: Cancel delayed work on probe failure
      backlight: qcom-wled: Manage teardown via devres and remove wled_remove()
      backlight: qcom-wled: Check for auto-detection callback in wled_ovp_irq_handler()
      backlight: qcom-wled: Avoid AB-BA deadlock in wled_module_enable()

Manuel Ebner (1):
      backlight: cgbc_bl: Fix cgbc_bl_data kernel-doc entry

 drivers/video/backlight/aat2870_bl.c | 43 ++++++++++++++++-----------------
 drivers/video/backlight/cgbc_bl.c    |  2 +-
 drivers/video/backlight/lm3630a_bl.c | 12 ++++-----
 drivers/video/backlight/qcom-wled.c  | 47 +++++++++++++++++++-----------------
 4 files changed, 53 insertions(+), 51 deletions(-)

-- 
Lee Jones
